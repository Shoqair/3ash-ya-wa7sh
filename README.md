# عاش ياوحش (3ash ya wa7sh)

A personal workout log that installs on the phone home screen (PWA).

## Files

| File | What it does |
|---|---|
| `index.html` | The whole app: screens, styles and logic |
| `manifest.webmanifest` | App name, icon and colours used when installed |
| `sw.js` | Offline support: the app opens without internet |
| `icons/` | App icons |

## Publish on GitHub Pages

1. Open github.com and sign in.
2. Click **New** (new repository).
3. Name it `workout`, keep it **Public**, click **Create repository**.
4. Click **uploading an existing file**.
5. Drag all the files and the `icons` folder in, then click **Commit changes**.
6. Open the repository **Settings**.
7. Click **Pages** in the left menu.
8. Under **Branch**, choose `main` and `/ (root)`.
9. Click **Save**.
10. After a minute or two the app is live at `https://<your-username>.github.io/3ash-ya-wa7sh/`.

## Install on the phone

**iPhone (Safari)**
1. Open the link in Safari.
2. Tap the **Share** button.
3. Tap **Add to Home Screen**.
4. Tap **Add**.

**Android (Chrome)**
1. Open the link in Chrome.
2. Tap the **⋮** menu.
3. Tap **Install app** (or **Add to Home screen**).

## Updating the app

After changing any file, open `sw.js` and change `VERSION` (for example `workout-v2`),
otherwise phones may keep showing the old cached version.

## Current limits

- Data is saved on this phone only (no account yet). Supabase sync is the next step.
- The screen stays on while the rest timer runs. If you lock the phone or switch apps,
  the alarm may not sound on time; the timer still shows the right time when you return.
