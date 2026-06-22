-- ============================================================
--  Webb Family Finances — Supabase schema
--  Run this ONCE in your Supabase project's SQL Editor.
--
--  This is the SAME one-table store Meridian already uses.
--  If the table already exists (it will, from Meridian), this
--  script does nothing harmful — "IF NOT EXISTS" makes it safe
--  to run either way. It will NOT touch or delete Meridian data.
-- ============================================================

-- 1. The shared key/value table (created already by Meridian,
--    but this guarantees it exists with the right shape).
create table if not exists app_data (
  key   text primary key,
  value jsonb
);

-- 2. Allow the anon (public) key to read & write.
--    This matches your existing no-login setup.
alter table app_data enable row level security;

-- Drop the policy first if re-running, so this stays idempotent.
drop policy if exists "anon full access" on app_data;

create policy "anon full access"
  on app_data
  for all
  to anon
  using (true)
  with check (true);

-- ============================================================
--  Done. The finance app stores everything under a single row
--  with key = 'webb_finance_v1'. Meridian uses its own keys,
--  so the two apps live side by side without collision.
-- ============================================================
