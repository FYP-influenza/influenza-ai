-- Saved brand analyses for AI matching.
-- Reading and embedding a brand's Instagram takes minutes on the CPU server and depends only on the Instagram account,
-- so the AI backend stores the result here and reuses it for 7 days, also after the server sleeps or restarts.
-- Only the backend (service role) uses this table: RLS is on with no policies, and browser roles get no privileges.
create table if not exists public.brand_analyses (
  instagram_handle text primary key,
  analysis jsonb not null,
  posts_analysed integer not null default 0,
  analyzed_at timestamptz not null default now()
);

alter table public.brand_analyses enable row level security;
revoke all on table public.brand_analyses from anon, authenticated;

comment on table public.brand_analyses is
  'AI backend cache: brand Instagram analysis (category probabilities, embedding, brand text vector, collaborators). Service role only.';
