# Spirited Workspace

A collaboration app for class teams to organize courses, share files, and work together in one place.

**Live app:** [spiritedworkspace.vercel.app](https://spiritedworkspace.vercel.app/)

## Features

- **Course spaces:** Organize a class into workspaces, semesters, and subject channels.
- **Team chat:** Reply, react, share stickers, and mention classmates in channel conversations.
- **File sharing:** Upload and view PDFs, images, and screenshots in a workspace.
- **Memories:** Keep workspace photos together in a shared gallery.
- **Ask AI:** Use Ollama on your device to ask questions about channel files and summaries.
- **Spirit AI:** Ask questions or attach a file to the optional Gemini-powered assistant.
- **Workspace admin:** Manage members, invite links, workspace appearance, and storage.
- **Device backup:** Keep a local browser copy of workspaces used on each device.
- **Access controls:** Supabase authentication, row-level security, and private file storage protect workspace data.

## Run locally

1. Create a Supabase project and run `supabase/schema.sql` in the SQL Editor.
2. Add the project URL and anon public key to `config.js`. Never put a service-role key in the app.
3. From the repository root, run:

   ```bash
   python3 -m http.server 8790 --bind 127.0.0.1
   ```

4. Open [http://localhost:8790](http://localhost:8790).

For an existing database, apply only the unapplied scripts in `supabase/updates/`, in order. See `setup/` for AI and deployment configuration.