# JJ Holmes Borehole Pumps — Website

Marketing site for JJ Holmes Borehole Pumps (Gauteng & East Rand). React + Vite frontend with optional Express API for quote submissions.

## Quick preview (Windows)

**Easiest:** double-click `preview.cmd` in this folder.

Or in PowerShell / Terminal:

```powershell
cd C:\Users\JJhol\Projects\JJ-Holmes-borehole-pumps-1
.\preview.ps1
```

Then open **http://localhost:5173** in your browser.

## First-time setup

1. Install [Node.js](https://nodejs.org/) (v20 or newer).
2. Install pnpm: `npm install -g pnpm`
3. From this folder run: `pnpm install`

## Commands

| Command | What it does |
|---------|----------------|
| `pnpm preview` | Start local dev server (site only) |
| `pnpm build:site` | Build static site to `artifacts/jj-borehole/dist/public` |
| `pnpm run typecheck` | Type-check all packages |

## Project photos

Real project photos live in:

`artifacts/jj-borehole/public/images/projects/`

To add more photos from a folder:

```powershell
node scripts/import-project-photos.mjs "C:\path\to\photos"
```

## Full stack (quotes + database)

The quote form needs the API server and PostgreSQL:

```powershell
$env:DATABASE_URL = "postgresql://user:pass@localhost:5432/jjholmes"
pnpm --filter @workspace/api-server run dev   # API on port 5000
pnpm preview                                   # Frontend on port 5173
```

Optional email notifications: set `LEAD_EMAIL` and `GMAIL_APP_PASSWORD`.

## Where the code lives

- **Website UI:** `artifacts/jj-borehole/`
- **API server:** `artifacts/api-server/`
- **SEO location pages:** `artifacts/api-server/src/routes/seo.ts`
- **Images:** `artifacts/jj-borehole/public/images/`

## Keeping your code safe

Copy this entire `JJ-Holmes-borehole-pumps-1` folder to OneDrive, Google Drive, or push to a private GitHub repo:

```powershell
git init
git add .
git commit -m "JJ Holmes borehole pumps website"
```
