CREATE TABLE IF NOT EXISTS crm_clients (
  client_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT,
  phone TEXT,
  country TEXT,
  updated_at TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS crm_prostheses (
  prosthesis_id TEXT PRIMARY KEY,
  client_id TEXT NOT NULL REFERENCES crm_clients(client_id),
  model TEXT,
  order_status TEXT,
  fitted_at TIMESTAMP,
  updated_at TIMESTAMP NOT NULL
);

INSERT INTO crm_clients (
  client_id,
  user_id,
  first_name,
  last_name,
  email,
  phone,
  country,
  updated_at
) VALUES
  ('client-1', 'prothetic1', 'Prothetic', 'One', 'prothetic1@example.com', '+79990000001', 'RU', now() - interval '2 hours'),
  ('client-2', 'prothetic2', 'Prothetic', 'Two', 'prothetic2@example.com', '+79990000002', 'RU', now() - interval '2 hours')
ON CONFLICT (client_id) DO UPDATE SET
  user_id = EXCLUDED.user_id,
  first_name = EXCLUDED.first_name,
  last_name = EXCLUDED.last_name,
  email = EXCLUDED.email,
  phone = EXCLUDED.phone,
  country = EXCLUDED.country,
  updated_at = EXCLUDED.updated_at;

INSERT INTO crm_prostheses (
  prosthesis_id,
  client_id,
  model,
  order_status,
  fitted_at,
  updated_at
) VALUES
  ('prosthesis-1', 'client-1', 'BP-Hand-v1', 'active', now() - interval '30 days', now() - interval '2 hours'),
  ('prosthesis-2', 'client-2', 'BP-Hand-v2', 'active', now() - interval '25 days', now() - interval '2 hours')
ON CONFLICT (prosthesis_id) DO UPDATE SET
  client_id = EXCLUDED.client_id,
  model = EXCLUDED.model,
  order_status = EXCLUDED.order_status,
  fitted_at = EXCLUDED.fitted_at,
  updated_at = EXCLUDED.updated_at;
