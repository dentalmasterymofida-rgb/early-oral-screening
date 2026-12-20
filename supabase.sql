-- شغّليه مرة واحدة في Supabase: SQL Editor > New query > Run
create table if not exists public.cases(
  code text primary key,
  user_id uuid not null default auth.uid() references auth.users(id),
  case_date date, patient_name text, dob date, governorate text, facility text,
  age int, sex text, site text, lesion_type text, size_mm numeric, consistency text,
  duration_days int, healing text, red_flags text[], habits text[], notes text,
  triage text check (triage in ('S','P','B')), pathway text, biopsy text,
  created_at timestamptz default now(), updated_at timestamptz default now());
alter table public.cases enable row level security;
-- الطبيب: يضيف ويعدّل ويقرأ حالاته فقط
create policy "own insert" on public.cases for insert to authenticated with check (user_id = auth.uid());
create policy "own select" on public.cases for select to authenticated using (user_id = auth.uid());
create policy "own update" on public.cases for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
-- الوزارة: قراءة كل الحالات لمن عنده app_metadata.role = 'ministry' (يُضبط من لوحة Supabase فقط)
create policy "ministry read" on public.cases for select to authenticated using ((auth.jwt()->'app_metadata'->>'role') = 'ministry');
-- لا يوجد أي وصول للمستخدم المجهول (anon)
