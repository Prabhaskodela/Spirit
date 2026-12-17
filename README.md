# Spirited Workspace

A shared workspace for class teams to organize courses, chat, and exchange files.

**Live app:** [spiritedworkspace.vercel.app](https://spiritedworkspace.vercel.app/)

## Features

- **Course spaces:** Group workspaces into semesters and subject channels.
- **Team chat:** Reply to messages, react, and mention classmates.
- **File sharing:** Share PDFs and images in course channels.
- **Ask AI:** Use Ollama on your device to ask questions about channel files.
- **Spirit AI:** Optional online assistant powered by a Supabase Edge Function and Gemini.
- **Workspace admin:** Manage members, invitations, storage, and shared content.
- **Device backup:** Keep a browser copy of the workspaces you use.
- **Access controls:** Supabase row-level security and private file storage protect workspace data.

## Run locally

1. Create a Supabase project and run `supabase/schema.sql` in its SQL Editor.
2. Add the project URL and anon public key to `config.js`. Never put the service-role key in the app.
3. From the repository root, run:

   ```bash
   python3 -m http.server 8790 --bind 127.0.0.1
   ```

4. Open [http://localhost:8790](http://localhost:8790).

Existing databases may need unapplied scripts from `supabase/updates/`. AI and deployment details are in `setup/` and the repository settings.