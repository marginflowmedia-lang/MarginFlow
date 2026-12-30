# MarginFlow Minimal Link Hub

Responsive Linktree-style directory for MarginFlow. Includes search, category filters, sorting, pagination, and a CSV-to-JSON converter.

## Files
- `index.html` — page structure
- `styles.css` — minimal responsive design
- `app.js` — search, filters, sorting, pagination
- `data/links.json` — public resource directory (10,000+ entries supported)
- `data/social-links.json` — social URL configuration template
- `data/links-template.csv` — CSV example
- `tools/csv-to-json.html` — local CSV converter
- `assets/` — favicon and supplied banner image

## Update links
Edit `data/links.json`. Each entry needs `title`, `url`, and `category`; optional fields are `id`, `description`, `featured`, and `createdAt`. Use valid public `http` or `https` URLs. The current five links are examples/placeholders; replace them with your actual MarginFlow URLs.

## Bulk import
Open `/tools/csv-to-json.html`, choose a CSV with `title,url,category` columns, and click Convert. The browser downloads `links.json`. Replace the repository's `data/links.json` with the downloaded file and commit it. Conversion runs locally; no upload service is used.

## Social links
`data/social-links.json` is a template. Add your real channel URLs before enabling social buttons; no real social profile URLs were provided yet.

## GitHub Pages
Keep `index.html` in repository root. In **Settings → Pages**, choose **Deploy from a branch**, branch `main`, folder `/(root)`, then Save. The current Pages configuration can remain as it is.

## Note
This is a static public website. Visitors cannot edit shared links. Updates are published by committing changes to GitHub. Never put passwords, API keys, or private tokens in this public repository.
