# JobPulse Contractor App

Phone-first **contractor app** for JobPulse: capture jobs, before/after photos, voice summaries, AI drafts, approve, and publish.

This project is **independent** of the JobPulse monorepo. It talks to the JobPulse API over HTTP when that stack is running.

## Stack

- Nuxt 4 / Vue 3 (SPA — `ssr: false`)
- Mobile browser / PWA for MVP (camera, mic via browser APIs)
- Optional Capacitor packaging later (same codebase)

## Features

| Area | Routes |
|---|---|
| Auth | `/login`, `/register` |
| Onboarding | `/onboarding` |
| Jobs list | `/` |
| Create job | `/create` |
| Job detail (photos, voice, review, publish) | `/jobs/{id}` |
| Account (social connections, notifications) | `/account` |

### JobPulse API (required)

The app expects the JobPulse API at `NUXT_PUBLIC_API_BASE_URL` (default `http://localhost:8000`).

Run the platform from the sibling monorepo:

```bash
cd ../JOBPULSE
make infra-up
make api-migrate
make api-dev          # → http://localhost:8000/docs
```

Optional public directory (after publish deep links):

```bash
cd ../JOBPULSE
make directory-dev    # → http://localhost:3001
```

## Quick start

```bash
cd "/path/to/CONTRACTOR_APP"
cp .env.example .env   # optional; defaults work for localhost
make install
make dev
# → http://localhost:3000
```

Or:

```bash
npm install
npm run dev -- --port 3000 --host
```

### Env

| Variable | Default |
|---|---|
| `NUXT_PUBLIC_API_BASE_URL` | `http://localhost:8000` |
| `NUXT_PUBLIC_APP_URL` | `http://localhost:3000` |
| `NUXT_PUBLIC_DIRECTORY_URL` | `http://localhost:3001` |

For phone-on-LAN demos, set all three to your machine’s LAN IP (and allow CORS on the API if needed). Restart `make dev` after changing `.env`.

## Try the loop

1. Open http://localhost:3000/register  
2. Create account (user + company)  
3. Complete onboarding  
4. **Create Job** → private job name → after photos → voice → generate → approve → **Publish**

See `../JOBPULSE/docs/build_docs/live_demo_script.md` for a full walkthrough.

## Product rules (summary)

1. The **Job** is the core object.  
2. Capture must be easy (photos first, minimal typing).  
3. **Human approval** before any distribution.  
4. Privacy: private job name never goes public / to AI / social.
