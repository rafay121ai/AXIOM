-- Rollback for 20261128000001_lock_screen_default_full.sql. Run by hand. Only the default changes back; no founder's setting is touched.
begin;
set local lock_timeout = '5s';
alter table public.user_settings alter column lock_screen set default 'short';
delete from supabase_migrations.schema_migrations where version = '20261128000001';
commit;
