-- APPLIED to live main on Nov 28 2026 (Rafay's yes); version recorded.
-- Lock screen default is Full for new founders (Rafay, Nov 28 2026: signal pushes carry how an email connects to the founder).
-- Changes only the column DEFAULT. Existing rows keep their value; founders change it in Settings.
-- ROLLBACK: supabase/rollback/20261128_lock_screen_default_rollback.sql (run by hand).
set lock_timeout = '5s';
alter table public.user_settings alter column lock_screen set default 'full';
reset lock_timeout;
