# MarginFlow setup

## What is included
- Four resource categories: Affiliate Software & Tools, Digital Products, Online Services, and Courses & Learning.
- Public directory with search, category filtering, sorting, and pagination.
- Supabase-backed resource listing with a JSON fallback before Supabase is configured.
- Admin dashboard at `/admin.html` for authorized admins to create, edit, publish/unpublish, and delete resources.
- Supabase Auth and Row Level Security policies. New accounts are viewers by default.

## Supabase setup (one time)
1. Create a project at https://supabase.com/dashboard and wait until it is ready.
2. Open **SQL Editor → New query**, paste all of `supabase/schema.sql`, and run it. This creates the tables, security policies, and nine starter directory entries (re-running the seed will not duplicate their URLs).
3. Open your project's **Project Settings → API** (or **Data API**) and copy the Project URL and public anon/publishable key.
4. Edit `config.js` and set `url` and `anonKey` to those two public values. Never use a service_role/secret key in browser code or this public repository.
5. In **Authentication → Users**, create your own user with your email and a strong password. Confirm the email if required by your Auth settings.
6. In SQL Editor, run the admin promotion query at the bottom of `supabase/schema.sql`, replacing `YOUR_ADMIN_EMAIL` with the exact email used in step 5. This is what grants admin access; ordinary users cannot promote themselves.
7. Visit your deployed site at `/admin.html` and sign in.

## Deployment
For GitHub Pages, configure **Settings → Pages → Deploy from a branch → main → /(root)**. Merge the code changes into `main` before expecting the public website to update. The admin URL will be `https://YOUR-DOMAIN/admin.html`.

## Resource links and affiliate disclosure
The starter entries in `data/links.json` are regular official-site URLs, not affiliate tracking links. Replace a URL only with an affiliate URL supplied by the relevant program after approval. The public website includes an affiliate disclosure; keep it visible whenever affiliate links are published.
