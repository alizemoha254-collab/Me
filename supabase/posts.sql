-- Example table with row level security

create table posts (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) default auth.uid(),
  title text not null,
  is_public boolean default false,
  created_at timestamptz default now()
);

create index posts_user_id_idx on posts (user_id);

-- Switch RLS on: nothing is allowed until policies are added
alter table posts enable row level security;

create policy "Read public or own posts"
on posts for select
using (is_public or user_id = auth.uid());

create policy "Insert own posts"
on posts for insert
with check (user_id = auth.uid());

create policy "Update own posts"
on posts for update
using (user_id = auth.uid())
with check (user_id = auth.uid());

create policy "Delete own posts"
on posts for delete
using (user_id = auth.uid());
