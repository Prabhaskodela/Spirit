-- Spirit AI owns its own private settings. API keys are encrypted by the Edge Function
-- before they reach this table; browser roles cannot read or write this table.
create table if not exists public.spirit_ai_settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  gemini_key_ciphertext text not null,
  gemini_key_iv text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint spirit_ai_ciphertext_length check (char_length(gemini_key_ciphertext) between 1 and 4096),
  constraint spirit_ai_iv_length check (char_length(gemini_key_iv) between 1 and 128)
);

alter table public.spirit_ai_settings enable row level security;
revoke all on public.spirit_ai_settings from anon, authenticated;
grant all on public.spirit_ai_settings to service_role;

comment on table public.spirit_ai_settings is
  'Private Spirit AI configuration. Gemini credentials are AES-GCM encrypted by the Edge Function; never expose this table to browser roles.';

-- Private per-user Spirit AI chat history. Membership and ownership are both checked.
create table if not exists public.spirit_ai_messages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  workspace_id uuid not null references public.hub_workspaces(id) on delete cascade,
  role text not null check (role in ('user', 'model')),
  content text not null check (char_length(content) between 1 and 30000),
  attachment_name text check (attachment_name is null or char_length(attachment_name) <= 255),
  created_at timestamptz not null default now()
);
create index if not exists spirit_ai_messages_owner_workspace_idx
  on public.spirit_ai_messages (user_id, workspace_id, created_at desc);
alter table public.spirit_ai_messages enable row level security;
drop policy if exists "spirit ai: read your own workspace chats" on public.spirit_ai_messages;
create policy "spirit ai: read your own workspace chats" on public.spirit_ai_messages
  for select to authenticated using (user_id = (select auth.uid()) and public.hub_is_member(workspace_id));
drop policy if exists "spirit ai: save your own workspace chats" on public.spirit_ai_messages;
create policy "spirit ai: save your own workspace chats" on public.spirit_ai_messages
  for insert to authenticated with check (user_id = (select auth.uid()) and public.hub_is_member(workspace_id));
drop policy if exists "spirit ai: clear your own workspace chats" on public.spirit_ai_messages;
create policy "spirit ai: clear your own workspace chats" on public.spirit_ai_messages
  for delete to authenticated using (user_id = (select auth.uid()) and public.hub_is_member(workspace_id));
revoke all on public.spirit_ai_messages from anon, authenticated;
grant select, insert, delete on public.spirit_ai_messages to authenticated;

-- A memory is used only after the user explicitly adds it in Spirit AI settings.
create table if not exists public.spirit_ai_memories (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  memory text not null check (char_length(memory) between 1 and 500),
  created_at timestamptz not null default now()
);
create index if not exists spirit_ai_memories_owner_idx on public.spirit_ai_memories (user_id, created_at desc);
alter table public.spirit_ai_memories enable row level security;
drop policy if exists "spirit ai: read your approved memories" on public.spirit_ai_memories;
create policy "spirit ai: read your approved memories" on public.spirit_ai_memories
  for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "spirit ai: add your approved memories" on public.spirit_ai_memories;
create policy "spirit ai: add your approved memories" on public.spirit_ai_memories
  for insert to authenticated with check (user_id = (select auth.uid()));
drop policy if exists "spirit ai: remove your approved memories" on public.spirit_ai_memories;
create policy "spirit ai: remove your approved memories" on public.spirit_ai_memories
  for delete to authenticated using (user_id = (select auth.uid()));
revoke all on public.spirit_ai_memories from anon, authenticated;
grant select, insert, delete on public.spirit_ai_memories to authenticated;
