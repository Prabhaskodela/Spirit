# Spirited Workspace

A collaboration app for class teams. Organize courses, share files, and keep conversations in one workspace.

**Live app:** [spiritedworkspace.vercel.app](https://spiritedworkspace.vercel.app/)

## Features

### Course organization
Create workspaces for a class or project, then arrange them by academic year, semester, and subject channel. Add course codes to channels so members can find the right space quickly.

### Team chat
Chat in each subject channel, reply to a specific message, add reactions or stickers, and mention classmates with `@name`. Members mentioned in a message receive a notification.

### File sharing and Memories
Share PDFs, images, and screenshots with a channel. The Memories gallery keeps workspace photos together; large photos and screenshots are reduced before upload. Uploaded files use private Supabase Storage.

### Notifications and birthdays
The notification menu surfaces new messages from other channels and workspace birthdays. Birthday details use only the day and month. Browser notifications can be enabled while the app is open.

### Ask AI — on-device
Ask questions about channel files using a local Ollama model. Saved file summaries are included as context, and you can select up to two files for a fuller review. The chat stays in the browser; use **Share in #channel** to post a response for the group.

### Spirit AI — online
Use the separate Spirit AI assistant to ask questions or attach a PDF or image. Requests go through a Supabase Edge Function to Gemini. Its chat history stays in that browser and is separate from channel conversations. Availability depends on the configured API key and provider limits.

### Member and workspace settings
Members can join additional workspaces, copy the workspace invite link or code, update their profile photo, and see storage use. Admins can set workspace photos and chat backgrounds.

### Admin tools
Admins can manage members and invitations, review workspace activity and storage, and inspect channel files. The **Free up space** action first saves selected older files to the admin's device, then removes them from Supabase; backed-up copies remain available on devices that stored them.

### Device backup
The browser keeps a local copy of the workspaces opened on that device and refreshes it periodically while the app is in use. The storage meter shows when the latest backup completed. Signing out can remove the local copy, which is useful on shared computers.

### Access and data
Email and password sign-in works across devices. Supabase row-level security limits workspace data to its members, and files are stored in a private bucket with short-lived access links. The workspace owner cannot be removed or demoted; only the owner can delete the workspace.

## Run locally

1. Create a Supabase project and run `supabase/schema.sql` in the SQL Editor.
2. Add the project URL and anon public key to `config.js`. Never put a service-role key in the app.
3. From the repository root, run:

   ```bash
   python3 -m http.server 8790 --bind 127.0.0.1
   ```

4. Open [http://localhost:8790](http://localhost:8790).

For an existing database, apply only the unapplied scripts in `supabase/updates/`, in order. See `setup/` for local AI and deployment configuration.