# Database and row level security (Supabase Postgres)

The app talks directly to the database with a **public** key that anyone can extract from the app. Row Level Security (RLS) makes the database itself enforce who can see and change which rows.

## How it works

- A **policy** is a rule Postgres silently adds to every query, like an invisible `WHERE` clause.
- `auth.uid()` returns the logged-in user's id inside a policy.
- `using (...)`: which existing rows a user can see or touch.
- `with check (...)`: what new or changed rows are allowed to look like.
- Each action (`select`, `insert`, `update`, `delete`) needs its own policy.

With RLS on and no policies, a table allows nothing — a safe default. A table with RLS **off** is open to anyone holding the public key.

See [`../supabase/posts.sql`](../supabase/posts.sql) for a full example.

## Common mistakes

- Putting the secret (service role) key in the app. It bypasses RLS; keep it in edge functions only.
- Enforcing rules only in the UI. Users can bypass your interface; enforce in a policy or edge function.
- Securing reads but forgetting update/delete.
- No index on columns policies check often (e.g. `user_id`).

## Test before beta

Create users A and B. As A, try to read, edit and delete B's data through the app and with direct queries using the public key. Every attempt must return nothing or be rejected. Also review the Supabase dashboard's security warnings.
