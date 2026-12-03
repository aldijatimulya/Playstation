-- PLAYFIN v2: tabel tambahan (Unit PS, Kas & Bank) dan kolom durasi jam.
-- Jalankan di Supabase > SQL Editor jika schema.sql versi lama sudah pernah dijalankan.
alter table pemasukan add column if not exists jam numeric;
create table unit_ps(
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  nama text not null, tarif bigint not null check (tarif >= 0));
create table kas(
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  tgl date not null, jenis text not null, nilai bigint not null check (nilai > 0), ket text);
do $$ declare t text; begin
  foreach t in array array['unit_ps','kas'] loop
    execute format('alter table %I enable row level security', t);
    execute format('create policy "milik sendiri" on %I for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid())', t);
  end loop;
end $$;
