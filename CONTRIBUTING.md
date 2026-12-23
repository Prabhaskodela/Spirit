# Contributing

Thanks for taking the time to improve Spirited Workspace.

## Before making a change

1. Check the existing issues and pull requests for related work.
2. Keep changes focused and avoid unrelated formatting or file moves.
3. Preserve the root web entry points and asset paths. The PWA and Android packaging scripts depend on them.
4. Do not commit credentials, service-role keys, signing keys, private user data, or local environment files.
5. Do not apply database migrations as part of an ordinary code change.

## Local development

Follow the setup instructions in [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md).

## Validation

Run the repository validation script from the project root:

```bash
node scripts/validate.mjs
```

If a change affects the Android package, also follow the build instructions in [mobile/README.md](mobile/README.md).

## Pull requests

- Explain the user-facing problem and the approach taken.
- Keep each pull request focused on one change.
- Include reproduction steps for bug fixes and screenshots for meaningful UI changes.
- List the checks you ran and any checks that remain outstanding.
- Call out changes to configuration, permissions, storage, or database behavior explicitly.

The pull request template provides a short checklist to help with review.

## Reporting security issues

Do not publish credentials, tokens, or exploitable details in a public issue. Remove secrets from logs and screenshots. Use a private channel with the repository owner to report sensitive security concerns.
