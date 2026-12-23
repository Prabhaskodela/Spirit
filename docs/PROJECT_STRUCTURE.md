# Repository structure

Spirit is a static-first web application with an optional Capacitor Android wrapper and a Supabase backend. The repository keeps the web entry point at the root deliberately: GitHub Pages, the installed PWA, the service worker, and the Android packaging script all rely on these paths.

## Top-level layout

| Path | Purpose |
| --- | --- |
| `index.html` | Canonical web application entry point |
| `app.js`, `ai.js`, `backup.js`, `pet.js`, `spirit-ai.js` | Browser application modules |
| `app.css`, `premium.css` | Application styles |
| `config.js` | Public Supabase project configuration |
| `assets/` | Web icons and brand assets |
| `pets/` | Pet artwork and its catalogue |
| `vendor/` | Third-party browser dependencies and notices |
| `hub/` | Legacy URL redirect and its service worker |
| `sw.js`, `manifest.json` | PWA installation and offline shell |
| `supabase/` | Database schema, ordered SQL updates, and Edge Functions |
| `mobile/` | Capacitor configuration, Android project, and packaging scripts |
| `setup/` | Platform-specific local setup helpers |
| `scripts/` | Repository validation and maintenance scripts |
| `docs/` | Project and contributor documentation |
| `.github/workflows/` | CI workflows |

## Why browser modules stay at the root

The web app is deployed as static files. Its HTML imports JavaScript and CSS using root-relative project paths, the service worker caches the root application shell, and `mobile/scripts/build-web.mjs` copies a known set of root files into the Android web bundle. Moving these files into a conventional `src/` or `public/` directory without changing and testing every consumer would break deployment or native packaging. Keep this runtime boundary stable unless a dedicated build-system migration is planned.

## Database change policy

The canonical schema is `supabase/schema.sql`. Incremental changes for existing projects belong in `supabase/updates/` and must use the next numbered prefix. Files in this directory are migration instructions; moving or editing them in Git does not apply them to a Supabase project. Apply only updates that have not already been run, in order.
