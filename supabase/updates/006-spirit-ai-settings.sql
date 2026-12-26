-- Spirit AI owns its own private settings. API keys are encrypted by the Edge Function
-- before they reach this table; browser roles cannot read or write this table.
create table if not exists public.spirit_ai_settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  gemini_key_ciphertext text not null,
  gemini_key_iv text not null,
  workspace_context_enabled boolean not null default false,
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
