CREATE TABLE IF NOT EXISTS rejected_crypto_rows (
    rejected_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    run_id         BIGINT NOT NULL REFERENCES pipeline_runs(run_id),
    raw_payload    JSONB NOT NULL,
    reject_reason  TEXT NOT NULL,
    rejected_at    TIMESTAMPTZ NOT NULL
);