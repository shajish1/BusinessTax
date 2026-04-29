-- Run this in your Supabase SQL Editor
-- Go to: supabase.com → your project → SQL Editor → New query → paste this → Run

create table if not exists amway_data (
  device_id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz default now()
);

-- Enable Row Level Security
alter table amway_data enable row level security;

-- Allow anyone to read/write their own row (device_id is the user identifier)
create policy "device can manage own data"
  on amway_data for all
  using (true)
  with check (true);

-- Auto-update the updated_at timestamp
create or replace function update_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger amway_data_updated_at
  before update on amway_data
  for each row execute function update_updated_at();
