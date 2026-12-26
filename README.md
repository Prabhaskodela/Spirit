# Spirited Workspace

<p align="center">
  <img src="assets/spirited-workspace-logo.png" alt="Spirited Workspace logo" width="112">
</p>

<h1 align="center">Spirited Workspace</h1>

<p align="center">
  A shared digital space for class communities to communicate, organize coursework, exchange resources, and learn together.
</p>

<p align="center">
  <a href="https://spiritedworkspace.vercel.app/">Live application</a> ·
  <a href="docs/PROJECT_STRUCTURE.md">Project structure</a> ·
  <a href="docs/DEVELOPMENT.md">Development guide</a> ·
  <a href="mobile/README.md">Android app</a>
</p>

---

## Overview

Spirited Workspace is a collaboration platform built around the way student groups work. A workspace brings classmates together; semesters and subject channels keep conversations organized; shared files and Memories keep useful material accessible; and optional AI tools help students understand their study resources.

The project is a static-first web application backed by Supabase, with an Android application packaged using Capacitor.

## Features

### Workspaces and course organization
- Create and join shared class workspaces.
- Organize a workspace into semesters and subject channels.
- Keep general conversations in channels that are not tied to a semester.
- Invite classmates using workspace invite links.
- Manage workspace members and roles.

### Real-time collaboration
- Chat in subject and general channels.
- Reply to messages and use quick reactions.
- Use emoji and sticker reactions in conversations.
- See member presence and typing activity.
- Keep track of unread activity across channels.
- Share GIFs in chat.

### Files and Memories
- Upload and share PDFs and common image formats.
- Open shared files from the workspace.
- Keep workspace photos together in Memories.
- View workspace storage usage and manage stored content through the admin experience.
- Images are optimized before upload where appropriate to help conserve storage.

### AI study tools

**Ask AI — local Ollama**
- Connect to an Ollama instance running on your own computer.
- Ask questions about workspace files and study material.
- Generate summaries and explanations from supported PDFs and images.
- AI settings are configurable in the browser.

Ask AI requires Ollama to be installed and running locally, with a compatible model available. The default model configured by the app is `qwen3.5:4b`.

**Spirit AI — personal Gemini assistant**
- Ask study, coding, writing, and general questions inside the existing workspace.
- Attach supported PDF and image files to a question.
- Each signed-in user connects their own Gemini API key in the dedicated Spirit AI settings.
- The key is encrypted in the Edge Function before being stored in a private Supabase table; it is never stored in browser storage or returned to the frontend.
- The Edge Function verifies the signed-in user and workspace membership before generating answers.
- Model selection is automatic and managed by Spirit AI.
- Private chat history syncs across devices for each user and workspace.
- Only memories explicitly added and approved in Spirit AI settings are used for personalization.

Spirit AI requires the database update and Edge Function secrets below. It remains optional; the rest of the workspace works without it.

### Personal touches
- Choose an animated pixel-pet companion for the Ask AI experience.
- The selected companion is remembered in the current browser.

### Accounts, permissions, and data
- Supabase Authentication handles user sign-in.
- Supabase Row Level Security (RLS) policies control access to workspace data.
- Workspace files use Supabase Storage with access policies.
- A browser-side IndexedDB backup keeps a local copy of supported workspace content on the device.
- Workspace membership is checked by the Spirit AI function before it processes requests.

A device backup is local to that browser/device. It is not a replacement for a server-side backup and may be removed if browser storage is cleared.

### Installable web app and Android
- Progressive Web App manifest and service worker support installation and offline app-shell caching.
- Android app packages the web experience using Capacitor.
- Android includes native Google Credential Manager sign-in integration and native PDF handoff.

---

## Technology stack

| Area | Technology |
| --- | --- |
| Frontend | HTML, CSS, JavaScript (ES modules) |
| Backend platform | Supabase |
| Authentication | Supabase Auth |
| Database | Supabase PostgreSQL |
| Authorization | PostgreSQL Row Level Security |
| File storage | Supabase Storage |
| Realtime | Supabase Realtime |
| Local AI | Ollama |
| Optional hosted AI | Gemini through a Supabase Edge Function |
| Edge Function runtime | Deno / Supabase Edge Functions |
| Android | Capacitor 8, Android WebView, native Android integration |
| Android build tooling | Node.js, Capacitor CLI, Gradle, Android SDK |
| Web app delivery | Static hosting, PWA manifest, service worker |

The frontend intentionally uses browser-native technologies and ES modules rather than a large frontend framework.

---

## Screens and app areas

| Area | What it is for |
| --- | --- |
| Workspaces | Class or group-level collaboration spaces |
| Semesters | Organize a course by academic term |
| Channels | Focused subject discussions and general chat |
| Chat | Messages, replies, reactions, GIFs, and presence |
| Files | Shared PDFs and images |
| Memories | Shared workspace photo gallery |
| Admin | Workspace membership, invitations, appearance, and storage controls |
| Ask AI | Local study assistant powered by Ollama |
| Spirit AI | Optional Gemini-powered study and coding assistant |

---

## Getting started

### Requirements

- A modern browser.
- Python 3 (or another static HTTP server) for local development.
- A Supabase project for authentication, database, realtime, and storage.
- Node.js only if you plan to run the validation scripts or build the Android app.

### 1. Get the code

```bash
git clone https://github.com/Prabhaskodela/Spirit.git
cd Spirit
```

### 2. Configure Supabase

1. Create a Supabase project.
2. Open the Supabase SQL Editor and run `supabase/schema.sql` for a new database.
3. Open `config.js` and set the Supabase project URL and publishable/anon client key.
4. Do not put a Supabase service-role key or other server secret in browser code.

For an existing project, do **not** blindly rerun the full schema. Check which numbered updates have already been applied, then apply only the missing scripts in `supabase/updates/` in ascending order.

### 3. Run the web app

From the repository root:

```bash
python3 -m http.server 8790 --bind 127.0.0.1
```

On Windows, if `python3` is not available, try:

```powershell
py -m http.server 8790 --bind 127.0.0.1
```

Open [http://localhost:8790](http://localhost:8790).

> Use a local HTTP server rather than opening `index.html` directly. The application uses JavaScript modules and browser APIs that expect an HTTP origin.

---

## Optional AI setup

### Ask AI with Ollama

1. Install Ollama on the computer that will run the model.
2. Download the model configured by default:

   ```bash
   ollama pull qwen3.5:4b
   ```

3. Make sure Ollama is running and reachable at `http://localhost:11434`.
4. Open the Ask AI settings in the app and confirm the Ollama URL and model.

The model runs on the user's own machine. Hardware requirements and response speed depend on the selected model and computer.

### Spirit AI with Gemini

Spirit AI is optional and requires deployment of `supabase/functions/spirit-ai/` as a Supabase Edge Function.

1. Apply `supabase/updates/006-spirit-ai-settings.sql` to the existing Supabase project (or include it when setting up a new database).
2. Deploy `supabase/functions/spirit-ai/` as the `spirit-ai` Edge Function.
3. Configure these Edge Function secrets:
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY` (or `SUPABASE_PUBLISHABLE_KEY`)
   - `SUPABASE_SERVICE_ROLE_KEY` (server-side only; never put it in browser code)
   - `SPIRIT_AI_ENCRYPTION_KEY` — a base64-encoded, randomly generated 32-byte key.

On Windows PowerShell, generate an encryption key with:

```powershell
$bytes = New-Object byte[] 32
$rng = [Security.Cryptography.RandomNumberGenerator]::Create()
$rng.GetBytes($bytes)
$rng.Dispose()
[Convert]::ToBase64String($bytes)
```

Save the generated value as the `SPIRIT_AI_ENCRYPTION_KEY` Edge Function secret. Keep a secure backup: losing or rotating this key without re-encrypting saved credentials makes existing saved Gemini keys unreadable. Never commit it.

4. Each user opens **Spirit AI → Settings**, gets their own key from [Google AI Studio](https://aistudio.google.com/app/apikey), and saves it there. Spirit AI validates the key with Google's model-list endpoint before storing it.

The Edge Function verifies the user's Supabase access and workspace membership. It encrypts the Gemini key with AES-256-GCM before saving it and decrypts it only server-side when a request is made. The key is never sent back to the browser.

---

## Android app

The Android project lives in `mobile/` and uses Capacitor to package the web application.

### Requirements

See [mobile/README.md](mobile/README.md) for the complete and current Android setup, including Google sign-in configuration. The documented build environment requires Node.js 22+, Android Studio, Android SDK Platform 36, and Android SDK Build Tools.

### Build a debug APK

From the `mobile/` directory:

```bash
npm ci
npm run build:debug
```

The debug APK is generated at:

```
mobile/android/app/build/outputs/apk/debug/app-debug.apk
```

A debug APK is for testing and sideloading. A Play Store release requires appropriate release signing and an Android App Bundle.

---

## Repository layout

The web runtime files remain at the repository root intentionally. GitHub Pages/static hosting, the PWA service worker, and the Android packaging script depend on these paths. Do not move root runtime files without updating and testing every consumer.

```text
.
├── .github/
│   └── workflows/          # CI validation and Android workflow
├── assets/                 # Brand assets and PWA icons
├── docs/                   # Project structure and development guides
├── hub/                    # Hub route and its service worker
├── mobile/                 # Capacitor configuration and Android project
│   ├── android/
│   ├── assets/
│   └── scripts/
├── pets/                   # Ask AI pixel-pet artwork and catalogue
├── scripts/                # Repository validation scripts
├── setup/                  # Windows and macOS setup helpers
├── supabase/
│   ├── functions/          # Supabase Edge Functions
│   ├── updates/            # Ordered incremental SQL updates
│   └── schema.sql          # Canonical database schema for new projects
├── vendor/                 # Third-party browser dependency and notices
├── ai.js                   # Local Ollama AI and file-reading helpers
├── app.js                  # Main application logic
├── backup.js               # Browser-side IndexedDB backup
├── config.js               # Public Supabase client configuration
├── index.html              # Web application entry point
├── manifest.json           # PWA manifest
├── pet.js                  # Animated AI companion
├── spirit-ai.js            # Spirit AI client integration
├── sw.js                   # Main service worker
├── app.css                 # Main application styles
└── premium.css             # Additional application styles
```

For more detail, see [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md).

---

## Development and validation

Run the repository validation script from the root:

```bash
node scripts/validate.mjs
```

For Android web assets:

```bash
cd mobile
npm ci
npm run build:web
```

Useful project references:
- [Development guide](docs/DEVELOPMENT.md)
- [Android build and sign-in guide](mobile/README.md)
- [Supabase schema](supabase/schema.sql)
- [Supabase incremental updates](supabase/updates/)

Before submitting a change:
1. Keep existing deployment paths and root runtime entry points intact unless the change includes a tested migration.
2. Run the validation script.
3. Build the Android web bundle if frontend runtime files or assets changed.
4. Never commit credentials, API secrets, signing keys, or local environment files.
5. Do not apply database updates automatically as part of a code-only change.

---

## Security notes

- Only use the Supabase publishable/anon key in browser configuration. It is designed for client use; database access must still be protected by correct RLS and Storage policies.
- Keep service-role keys, Gemini API keys, OAuth client secrets, and signing credentials out of the repository.
- Review RLS and Storage policies whenever adding a new table, RPC, bucket, or data access path.
- Device-side IndexedDB backups are stored in that browser profile. Treat shared/public computers accordingly.
- AI requests may send the selected prompt and attached material to the configured AI provider. Do not upload confidential or sensitive material unless you are comfortable with that provider's handling of it.

---

## Project status

Spirited Workspace is an actively developed project. Features and setup requirements may evolve; check the relevant documentation and repository workflows before deploying changes.

## Links

- **Live app:** https://spiritedworkspace.vercel.app/
- **Source code:** https://github.com/Prabhaskodela/Spirit
- **Project structure:** [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md)
- **Development guide:** [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)
- **Android guide:** [mobile/README.md](mobile/README.md)
