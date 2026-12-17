# Spirited Workspace

A class collaboration app for organizing courses, sharing files, and keeping conversations in one place.

**Live app:** [spiritedworkspace.vercel.app](https://spiritedworkspace.vercel.app/)

## Features

- Workspaces, semesters, and course channels
- Group chat with replies, reactions, and mentions
- PDF and image sharing, with private Supabase storage
- Local AI summaries with Ollama
- Optional Spirit AI assistant
- Role-based admin tools and workspace backups

## Run locally

1. Create a Supabase project.
2. Run `supabase/schema.sql` in the Supabase SQL Editor.
3. Add your Supabase project URL and anon public key to `config.js`. Never use the service-role key in the app.
4. Serve the repository root:

   ```bash
   python3 -m http.server 8790 --bind 127.0.0.1
   ```

5. Open [http://localhost:8790](http://localhost:8790).

For an existing database, apply only the unapplied scripts in `supabase/updates/`, in order.

## AI setup

Local AI uses Ollama. Optional Spirit AI uses a Supabase Edge Function and Gemini API key. Setup instructions and scripts are in `setup/` and `supabase/functions/`.

## Deploy

The app is a static site. In GitHub, open **Settings → Pages**, choose the `main` branch and repository root, then save. The published URL will be:

`https://<your-github-username>.github.io/Spirit/`

Supabase row-level security restricts workspace data to its members.