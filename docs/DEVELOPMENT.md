# Development

## Run the web app locally

1. Create or select a Supabase project.
2. Configure the project URL and public anon key in the local `config.js`. Never use a service-role key in browser code.
3. From the repository root, start a static server:

   ```bash
   python3 -m http.server 8790 --bind 127.0.0.1
   ```

4. Open [http://localhost:8790](http://localhost:8790).

## Validate before opening a pull request

Run the repository checks from the root:

```bash
node scripts/validate.mjs
```

For the Android web bundle:

```bash
cd mobile
npm ci
npm run build:web
```

The Android packaging script intentionally copies the web runtime from the repository root. Keep the root entry point and its referenced assets in sync.

## Change boundaries

- Keep browser-safe configuration public; do not commit service-role keys, passwords, signing keys, or local environment files.
- Do not apply SQL migrations automatically as part of a code-only change.
- Preserve PWA paths and service-worker behavior when changing static asset locations.
- Update `scripts/validate.mjs` and the Android bundle checks when adding or renaming runtime files.
- Prefer focused changes and run the relevant validation after each structural change.
