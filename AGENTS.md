# AGENTS.md

## Cursor Cloud specific instructions

### Product overview

Single-product **Next.js 11** frontend (lead management / mini-CRM). No backend, database, Docker, or `.env` files. All data is static (`src/data/data.json`); forms validate client-side only.

### Services

| Service | Command | Port | Required |
|---------|---------|------|----------|
| Next.js dev server | `NODE_OPTIONS=--openssl-legacy-provider yarn dev` | 3000 | Yes |

There are no other in-repo services to start.

### Node.js compatibility (important)

This project uses **Next.js 11** with Webpack 5. On **Node.js 17+** (including the VM's Node 22), webpack compilation fails with `ERR_OSSL_EVP_UNSUPPORTED`. Set the OpenSSL legacy provider for **dev** and **build**:

```bash
export NODE_OPTIONS=--openssl-legacy-provider
```

Alternatively, use Node 16 via nvm if available.

Production serve (`yarn start`) works after a successful build without recompiling, but build itself still needs the flag above on modern Node.

### Standard commands

See `package.json` scripts:

- **Install deps:** `yarn install`
- **Dev server:** `NODE_OPTIONS=--openssl-legacy-provider yarn dev` → http://localhost:3000
- **Lint:** `yarn lint`
- **Build:** `NODE_OPTIONS=--openssl-legacy-provider yarn build`
- **Production:** `yarn start` (after build)

### Routes (manual testing)

| Route | Purpose |
|-------|---------|
| `/` | Login form (Yup validation) |
| `/singUp` | Registration |
| `/painelLead` | Kanban lead board |
| `/newLead` | New lead form (shows toast on save; not persisted) |

### Gotchas

- No automated tests are configured (no Jest/Cypress/Playwright).
- Login/register do not redirect or authenticate; navigate directly to `/painelLead` for the Kanban view.
- External assets (EloGroup logo, Google Fonts) load from CDN; the app works offline except for those images/fonts.
- `react-trello` peer dependency warnings during install are expected and non-blocking.
