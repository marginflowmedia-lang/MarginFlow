# MarginFlow

MarginFlow is a responsive resource directory for discovering affiliate software and tools, digital products, online services, and courses.

## Public website
- `index.html` — public directory homepage
- `styles.css` — responsive site styling
- `app.js` — search, category filters, sorting, pagination, and resource loading
- `data/links.json` — starter resources used until Supabase is configured
- `assets/` — MarginFlow brand artwork and favicon

## Admin dashboard
Open `/admin.html` after deployment. The dashboard uses Supabase email/password authentication and supports creating, editing, publishing/unpublishing, and deleting directory resources. The page is not a public signup form: new Supabase users receive the `viewer` role and must be explicitly promoted by the project owner to `admin`.

## Supabase setup
The SQL setup seeds nine starter resources across the four categories and can be re-run without duplicating those starter URLs.
Follow [SETUP.md](SETUP.md) and run [supabase/schema.sql](supabase/schema.sql) in the Supabase SQL Editor. Then add the Supabase Project URL and public anon/publishable key to `config.js`.

**Security:** only the public anon/publishable key belongs in `config.js`. Never commit a Supabase service-role key, database password, or other secret to this public repository. Row Level Security policies enforce admin-only writes.

## Resource categories
1. Affiliate Software & Tools
2. Digital Products
3. Online Services
4. Courses & Learning

Starter directory URLs are ordinary destination links, not affiliate tracking URLs. Replace them only with links you are authorized to use. Display a clear affiliate disclosure before publishing affiliate links.

## Deployment
For GitHub Pages, keep the site files in the repository root and configure **Settings → Pages → Deploy from a branch → main → /(root)**. Deploy only after the required changes have been merged into `main`.
