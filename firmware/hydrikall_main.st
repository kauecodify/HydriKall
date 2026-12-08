(* =====================================================================
   HYDRIKALL - Logica principal de borda (IEC 61131-3, Structured Text)
   Offline-first: controle local autonomo; nuvem apenas aditiva.
   Estados: EST-0 STANDBY, EST-1 PRE_CHECK, EST-2 RAMP_UP, EST-3 PUMPING,
            EST-4 COOLDOWN, EST-5 FAULT (docs/02 §4)
   ===================================================================== *)
PROGRAM MAIN
VAR CONSTANT
    LEVEL_START  : REAL := 1.20;      (* m, cota de partida *)
    LEVEL_STOP   : REAL := 0.80;      (* m, cota de parada (histerese 0,40 m) *)
    DHDT_TRIGGER : REAL := 0.02;      (* m/s, taxa de subida critica *)
    RAMP_UP_S    : REAL := 15.0;      (* s, rampa de aceleracao *)
    RAMP_DN_S    : REAL := 20.0;      (* s, rampa de desaceleracao (golpe) *)
    F_OP         : REAL := 60.0;      (* Hz, frequencia de operacao nominal *)
    F_MIN        : REAL := 30.0;      (* Hz, piso do bloqueio R3 *)
    QNOM_SET     : REAL := 1.13;      (* m3/s, SET-QMAX default local *)
    SET_TTL_S    : TIME := T#15M;     (* validade do setpoint da nuvem *)
    TT_TRIP      : REAL := 130.0;     (* degC, trip de temperatura *)
    VIB_TRIP     : REAL := 18.0;      (* mm/s, ISO 10816 zona D *)
    VIB_WARN     : REAL := 7.1;       (* mm/s, ISO 10816 zona C *)
    WD_MS        : TIME := T#500MS;   (* watchdog de hardware *)
END_VAR
VAR
    state        : INT := 0;          (* EST-0..EST-5 *)
    level        : REAL;              (* m, voto radar + pressao *)
    dhdt         : REAL;              (* m/s *)
    fCmd         : REAL := 0.0;       (* Hz *)
    fMaxSet      : REAL := F_OP;      (* Hz, limite corrente *)
    setQmax      : REAL := QNOM_SET;  (* m3/s, da nuvem *)
    setStamp     : TIME;              (* idade do setpoint *)
    tRamp        : REAL := 0.0;       (* s *)
    fault        : BOOL := FALSE;
    faultCode    : INT := 0;
    autoMode     : BOOL := TRUE;      (* DI seletor AUTO/MANUAL *)
    pumpRun      : BOOL := FALSE;
    bufferCount  : UDINT := 0;
END_VAR

(* ---------------- leitura e filtragem de sensores ---------------- *)
level := VoteLevel(LT101_Radar, LT102_Press, LSH101, LSL101);
dhdt  := Deriv(level, T#5S);

(* ---------------- fonte de fMax a partir do SET-QMAX ------------- *)
IF (setQmax <= 0.0) OR (time() - setStamp > SET_TTL_S) THEN
    setQmax := QNOM_SET;              (* expira e volta ao default local *)
END_IF
fMaxSet := LIMIT(F_MIN, F_OP * Sqrt(setQmax / QNOM_SET), F_OP);

(* ---------------- maquina de estados ---------------------------- *)
CASE state OF
0:  (* EST-0 STANDBY *)
    fCmd := 0.0; pumpRun := FALSE;
    IF ((level >= LEVEL_START) OR (dhdt >= DHDT_TRIGGER) OR LSH101) AND autoMode THEN
        state := 1;
    END_IF

1:  (* EST-1 PRE_CHECK *)
    PulseTriturador(T#3S);
    IF ZSO101_Obstrution OR MT101_OilWet OR (NOT PowerOK) THEN
        fault := TRUE; faultCode := 8; state := 5;
    ELSIF (level >= LEVEL_START) OR (dhdt >= DHDT_TRIGGER) OR LSH101 THEN
        state := 2;
    ELSIF level < LEVEL_START THEN
        state := 0;
    END_IF

2:  (* EST-2 RAMP_UP *)
    pumpRun := TRUE;
    tRamp := tRamp + dt;
    fCmd := LIMIT(0.0, (tRamp / RAMP_UP_S) * fMaxSet, fMaxSet);
    IF (fCmd >= fMaxSet * 0.95) AND (ABS(FIT101_Flow - ExpectedFlow(fCmd)) < 0.2) THEN
        state := 3;
    ELSIF TT101_Temp > TT_TRIP OR VT101_Vib > VIB_TRIP OR MT101_OilWet THEN
        fault := TRUE; state := 5;
    ELSIF tRamp > (RAMP_UP_S + 30.0) THEN
        fault := TRUE; faultCode := 4; state := 5;  (* vazao nao confirmada *)
    END_IF

3:  (* EST-3 PUMPING *)
    fCmd := PID_Level(level, LEVEL_START * 0.75, fMin := F_MIN, fMax := fMaxSet);
    IF (level < LEVEL_STOP) AND (NOT LSH101) THEN
        state := 4;
    ELSIF TT101_Temp > TT_TRIP OR VT101_Vib > VIB_TRIP OR MT101_OilWet THEN
        fault := TRUE; state := 5;
    END_IF

4:  (* EST-4 COOLDOWN *)
    tRamp := tRamp - dt;
    fCmd := LIMIT(0.0, (tRamp / RAMP_DN_S) * fMaxSet, fMaxSet);
    IF fCmd <= 0.0 THEN
        pumpRun := FALSE; tRamp := 0.0;
        IF level >= LEVEL_START THEN state := 1; ELSE state := 0; END_IF
    END_IF

5:  (* EST-5 FAULT *)
    pumpRun := FALSE; fCmd := 0.0;
    Sirene(T#60S);                      (* falha nunca e silenciosa *)
    IF FaultAck AND (NOT fault) THEN state := 0; END_IF
END_CASE

(* ---------------- modos e fail-safe ------------------------------ *)
IF (NOT autoMode) THEN
    (* MANUAL: bypass K-102, intertravado; protecoes permanecem *)
    K101_Cmd := FALSE; K102_Cmd := ManualRun AND (NOT MT101_OilWet) AND (NOT LSL101_Dry);
    fCmd := 0.0;
ELSE
    K101_Cmd := pumpRun; K102_Cmd := FALSE;
END_IF

IF VT101_Vib > VIB_WARN THEN AL04 := TRUE; END_IF
IF PowerLost  THEN AL07 := TRUE; END_IF
IF LinkLost > T#15M THEN AL06 := TRUE; Sirene(T#60S); END_IF

(* ---------------- telemetria offline-first ----------------------- *)
IF TickEvery(T#5S) THEN
    PushBuffer(Snapshot(level, dhdt, state, fCmd, FIT101_Flow, TT101_Temp, VT101_Vib));
    bufferCount := bufferCount + 1;
END_IF
IF LinkOK THEN
    FlushBuffer(BackoffPolicy());       (* reenvio sem duplicatas *)
END_IF

(* ---------------- watchdog --------------------------------------- *)
Watchdog_Kick(WD_MS);

END_PROGRAM
