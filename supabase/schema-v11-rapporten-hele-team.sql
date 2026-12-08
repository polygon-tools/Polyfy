-- =====================================================================
-- Polyfy - v11: iedereen ziet in Reports en Dashboard de uren van het hele team
-- Voer dit uit in Supabase > SQL Editor, NA schema.sql en v2 t.e.m. v10.
-- Het script is idempotent: opnieuw uitvoeren mag.
--
-- Lezen: elke ingelogde collega mag alle registraties zien (rapporten van iedereen, met wie wat ingaf).
-- Schrijven blijft ongewijzigd: je kan enkel je eigen uren toevoegen, aanpassen en verwijderen (admins alles).
-- =====================================================================

drop policy if exists entries_select on public.time_entries;
create policy entries_select on public.time_entries for select to authenticated
  using (true);
