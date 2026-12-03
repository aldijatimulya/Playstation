-- PLAYFIN: jalankan di Supabase > SQL Editor > New query > Run
create table modal(
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  nama text not null, kategori text not null, tgl date not null,
  nilai bigint not null check (nilai > 0), ket text);
create table pemasukan(
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  tgl date not null, nilai bigint not null check (nilai > 0), sumber text, ket text);
create table pengeluaran(
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  tgl date not null, nilai bigint not null check (nilai > 0), kategori text, pos text, ket text);
create table alokasi(
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  nama text not null, persen numeric not null check (persen >= 0 and persen <= 100), urutan int not null default 0);

-- Keamanan: setiap akun hanya bisa melihat dan mengubah datanya sendiri
do $$ declare t text; begin
  foreach t in array array['modal','pemasukan','pengeluaran','alokasi'] loop
    execute format('alter table %I enable row level security', t);
    execute format('create policy "milik sendiri" on %I for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid())', t);
  end loop;
end $$;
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
