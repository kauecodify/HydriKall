-- HYDRIKALL - TimescaleDB: telemetria, alarmes, setpoints e auditoria
-- Sem credenciais. Segredos via Vault/KMS (${VAR} / <TOKEN>).

CREATE EXTENSION IF NOT EXISTS timescaledb;

CREATE TABLE IF NOT EXISTS telemetry (
    time        TIMESTAMPTZ NOT NULL,
    site        TEXT        NOT NULL,           -- ex.: 'alpha'
    tag         TEXT        NOT NULL,           -- ISA-5.1: LT-101, FIT-101, ...
    value       DOUBLE PRECISION,
    value_text  TEXT,                            -- estados EST-x, AL-xx
    quality     SMALLINT    NOT NULL DEFAULT 0, -- 0=ok 1=degradado 2=inválido
    source      TEXT        NOT NULL DEFAULT 'edge' -- edge | rules | manual
);
SELECT create_hypertable('telemetry', 'time', if_not_exists => TRUE);
CREATE INDEX IF NOT EXISTS idx_telemetry_tag_time ON telemetry (tag, time DESC);
CREATE INDEX IF NOT EXISTS idx_telemetry_site_time ON telemetry (site, time DESC);

-- Retencao e downsampling
SELECT add_retention_policy('telemetry', INTERVAL '180 days', if_not_exists => TRUE);
SELECT add_continuous_aggregate_policy('telemetry_1min',
    start_offset => INTERVAL '3 hours', end_offset => INTERVAL '1 hour',
    schedule_interval => INTERVAL '30 minutes', if_not_exists => TRUE);

CREATE MATERIALIZED VIEW IF NOT EXISTS telemetry_1min
WITH (timescaledb.continuous) AS
SELECT time_bucket('1 minute', time) AS bucket, site, tag,
       avg(value) AS v_avg, min(value) AS v_min, max(value) AS v_max,
       count(*) AS n, max(quality) AS q_max
FROM telemetry GROUP BY bucket, site, tag WITH NO DATA;

CREATE MATERIALIZED VIEW IF NOT EXISTS telemetry_1h
WITH (timescaledb.continuous) AS
SELECT time_bucket('1 hour', time) AS bucket, site, tag,
       avg(value) AS v_avg, min(value) AS v_min, max(value) AS v_max,
       count(*) AS n
FROM telemetry_1min GROUP BY bucket, site, tag WITH NO DATA;

CREATE TABLE IF NOT EXISTS alarms (
    time TIMESTAMPTZ NOT NULL, site TEXT NOT NULL,
    alarm_id TEXT NOT NULL,             -- AL-01..AL-08
    priority SMALLINT NOT NULL,         -- 1 alta, 2 media
    active BOOLEAN NOT NULL, acked_by TEXT
);
SELECT create_hypertable('alarms', 'time', if_not_exists => TRUE);

CREATE TABLE IF NOT EXISTS setpoints (
    time TIMESTAMPTZ NOT NULL, site TEXT NOT NULL,
    set_qmax DOUBLE PRECISION NOT NULL,
    rule_id TEXT NOT NULL,              -- R1..R6
    ttl INTERVAL NOT NULL DEFAULT '15 minutes'
);
SELECT create_hypertable('setpoints', 'time', if_not_exists => TRUE);

CREATE TABLE IF NOT EXISTS audit_log (
    time TIMESTAMPTZ NOT NULL DEFAULT now(),
    user_id TEXT NOT NULL, action TEXT NOT NULL,
    site TEXT, payload JSONB, justification TEXT
);
SELECT create_hypertable('audit_log', 'time', if_not_exists => TRUE);
