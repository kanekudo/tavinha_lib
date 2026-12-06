-- Tavinha Lib: execute este SQL no SQL Editor do Supabase.
create table if not exists public.books (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  author text,
  genre text,
  cover_url text,
  total_pages integer check (total_pages is null or total_pages > 0),
  current_page integer not null default 0 check (current_page >= 0),
  status text not null default 'want' check (status in ('want','reading','completed')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint current_page_not_over_total check (total_pages is null or current_page <= total_pages)
);

alter table public.books enable row level security;

drop policy if exists "Users can view their own books" on public.books;
create policy "Users can view their own books"
on public.books for select to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert their own books" on public.books;
create policy "Users can insert their own books"
on public.books for insert to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own books" on public.books;
create policy "Users can update their own books"
on public.books for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own books" on public.books;
create policy "Users can delete their own books"
on public.books for delete to authenticated
using (auth.uid() = user_id);

create index if not exists books_user_id_updated_at_idx
on public.books (user_id, updated_at desc);
