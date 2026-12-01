-- شغّل الملف ده في Supabase > SQL Editor
create table if not exists public.applications (
  aid        text primary key check (aid ~ '^[0-9]{4,20}$'),
  name       text not null check (char_length(btrim(name)) between 5 and 80),
  com        text not null check (com in ('PR','SM','HR','OC')),
  year       text not null check (year in ('فرقة أولى','فرقة ثانية','فرقة ثالثة','فرقة رابعة')),
  created_at timestamptz not null default now()
);

alter table public.applications enable row level security;

-- إزالة السياسات القديمة إن وُجدت لتفادي خطأ التكرار عند إعادة التشغيل
drop policy if exists "anyone can apply" on public.applications;
drop policy if exists "admin can read" on public.applications;
drop policy if exists "admin can delete" on public.applications;

-- أي زائر يقدر يقدّم فقط (إضافة)
create policy "anyone can apply" on public.applications
  for insert to anon, authenticated with check (true);

-- القراءة والحذف للمستخدم المسجّل فقط (تأكد من تعطيل التسجيل العام أو تقييد الصلاحية للأدمن)
create policy "admin can read" on public.applications
  for select to authenticated using (true);

create policy "admin can delete" on public.applications
  for delete to authenticated using (true);