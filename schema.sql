-- Tabelle für Termine
create table if not exists appointments (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  salon_id text not null default 'default_salon',

  -- Datum und Zeit des Termins
  date date not null,
  start_time time not null,
  end_time time not null,

  -- Kundendaten
  customer_name text not null,
  customer_phone text,
  service text,

  -- Status: booked, cancelled, etc.
  status text not null default 'booked'
);

-- Verhindert doppelte Termine zur gleichen Zeit im gleichen Salon
alter table appointments
  add constraint unique_appointment_per_slot
  unique (salon_id, date, start_time);

-- Optional: Index für schnelle Suche nach Datum
create index if not exists idx_appointments_date
  on appointments (salon_id, date, start_time);
