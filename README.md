# VA TALLY PRO v2 — Android + Windows PWA with Supabase Cloud Sync

## What this package does
- Installable Progressive Web App (PWA) for Android and Windows browsers.
- Two company workspaces: Vishva Alloys (OPC) Pvt. Ltd. and Bharat Alloycast LLP.
- Local-first storage with manual cloud sync.
- Email/password sign-in using Supabase Auth.
- Party, voucher, opening stock, party statement, invoice preview, print/PDF and JSON backup.

## Important limitations of this starter release
- Cloud sync is manual using **Sync now**. Do not edit the same company simultaneously on two devices; this first sync version merges by row ID and is not a full conflict-resolution/accounting audit system.
- This is not yet a complete Tally Prime replacement. Automatic double-entry ledger posting, item-wise GST invoices, voucher edit/delete audit trail, automatic stock movements, role permissions, and tested financial statements need further development and accountant review.
- Do not enter live business transactions until backup/restore and cloud sync have been tested with sample data.

## 1. Create Supabase project
1. Create a project at https://supabase.com/
2. In Project Settings → API, copy the Project URL and the anon/publishable key.
3. Open `app-config.js` and paste those two values. Never use the `service_role` key in this file.
4. In Supabase → SQL Editor, run all SQL in `supabase-schema.sql`.
5. In Supabase Authentication settings, choose whether email confirmation is required.

## 2. Publish on GitHub Pages
Upload/replace these files in the repository root:
- `index.html`
- `app-config.js`
- `manifest.webmanifest`
- `sw.js`
- `icon.svg`

Keep `supabase-schema.sql` and `README.md` in the repository for setup/reference. Commit to the `main` branch. GitHub Pages should publish from `main` / root.

## 3. Sign in and test
1. Open the GitHub Pages URL.
2. Enter the same email and password on both devices; use Login / Sign up.
3. Select a company, add a **test** party and test voucher.
4. Tap Sync now. Open the same site on the second device, log in, select the same company, and tap Sync now.
5. Verify both devices show the same test data. Download a JSON backup before importing real data.

## 4. Install
- Android: open the site in Chrome → menu ⋮ → **Install app** or **Add to Home screen**.
- Windows: open the site in Chrome or Edge → browser menu → **Install app**.

## Security
The Supabase anon/publishable key is intended for browser use only; Row Level Security limits rows to the signed-in owner. Do not share account passwords or service-role keys. Enable strong passwords and email confirmation.
