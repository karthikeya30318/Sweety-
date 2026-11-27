-- Sweety database schema
-- Run this file against the sweety_db database.

CREATE TABLE IF NOT EXISTS users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT users_name_not_blank CHECK (length(trim(name)) > 0),
    CONSTRAINT users_email_not_blank CHECK (length(trim(email)) > 0)
);

CREATE TABLE IF NOT EXISTS glucose_readings (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    reading_date DATE NOT NULL,
    time_slot VARCHAR(30) NOT NULL,
    glucose_value INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT glucose_value_range CHECK (glucose_value BETWEEN 40 AND 600),
    CONSTRAINT glucose_time_slot_valid CHECK (
        time_slot IN ('morning_fasting', 'after_breakfast', 'after_lunch', 'after_dinner')
    ),
    CONSTRAINT one_reading_per_slot_per_day UNIQUE (user_id, reading_date, time_slot)
);

CREATE INDEX IF NOT EXISTS idx_glucose_readings_user_date
    ON glucose_readings (user_id, reading_date DESC);

CREATE INDEX IF NOT EXISTS idx_glucose_readings_date
    ON glucose_readings (reading_date);
