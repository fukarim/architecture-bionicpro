CREATE TABLE IF NOT EXISTS prosthesis_telemetry (
  event_id TEXT PRIMARY KEY,
  prosthesis_id TEXT NOT NULL,
  event_time TIMESTAMP NOT NULL,
  movement TEXT,
  response_ms DOUBLE PRECISION,
  battery_percent DOUBLE PRECISION,
  signal_quality DOUBLE PRECISION,
  error_code TEXT,
  updated_at TIMESTAMP NOT NULL
);

INSERT INTO prosthesis_telemetry (
  event_id,
  prosthesis_id,
  event_time,
  movement,
  response_ms,
  battery_percent,
  signal_quality,
  error_code,
  updated_at
) VALUES
  ('evt-prosthesis-1-1', 'prosthesis-1', now() - interval '50 minutes', 'open_hand', 84.0, 91.0, 0.98, NULL, now() - interval '49 minutes'),
  ('evt-prosthesis-1-2', 'prosthesis-1', now() - interval '40 minutes', 'close_hand', 93.0, 89.0, 0.96, NULL, now() - interval '39 minutes'),
  ('evt-prosthesis-1-3', 'prosthesis-1', now() - interval '30 minutes', 'rotate_wrist', 118.0, 87.0, 0.92, 'SENSOR_NOISE', now() - interval '29 minutes'),
  ('evt-prosthesis-2-1', 'prosthesis-2', now() - interval '45 minutes', 'open_hand', 79.0, 95.0, 0.99, NULL, now() - interval '44 minutes'),
  ('evt-prosthesis-2-2', 'prosthesis-2', now() - interval '35 minutes', 'close_hand', 88.0, 94.0, 0.97, NULL, now() - interval '34 minutes')
ON CONFLICT (event_id) DO UPDATE SET
  prosthesis_id = EXCLUDED.prosthesis_id,
  event_time = EXCLUDED.event_time,
  movement = EXCLUDED.movement,
  response_ms = EXCLUDED.response_ms,
  battery_percent = EXCLUDED.battery_percent,
  signal_quality = EXCLUDED.signal_quality,
  error_code = EXCLUDED.error_code,
  updated_at = EXCLUDED.updated_at;
