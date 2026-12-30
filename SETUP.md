# MarginFlow setup

## What is in this update
- Four directory categories: Affiliate Software & Tools, Digital Products, Online Services, Courses & Learning.
- Public directory reads active resources from Supabase when configured; otherwise it uses `data/links.json`.
- Private admin page at `/admin.html` with Supabase email/password sign-in and resource create, edit, publish/unpublish, and delete.
- Database schema with Row Level Security. New accounts are viewers by default; only an explicitly promoted admin can manage resources.

## Supabase setup (one time)
1. Create a Supabase project at https://supabase.com/dashboard and wait until it is ready.
2. Open **SQL Editor → New query**, paste all of `supabase/schema.sql`, and run it.
3. In **Project Settings → API** (or **Data API** depending on dashboard layout), copy the Project URL and the public anon/publishable key.
4. Open `config.js` in this repository and fill in `url` and `anonKey`. These are public browser values. **Never paste a service_role/secret key into this repository.**
5. In Supabase **Authentication → Users**, create your own user with your email and a strong password. If email confirmation is enabled, confirm it.
6. Return to SQL Editor and run the admin promotion statement at the bottom of `supabase/schema.sql`, replacing `YOUR_ADMIN_EMAIL` with your exact account email. This is required; signup alone never grants admin access.
7. Visit your deployed site at `/admin.html` and sign in.

## Publish
If using GitHub Pages, merge this branch into `main` and ensure Pages is configured to deploy from the `main` branch root. The admin URL will be `https://YOUR-DOMAIN/admin.html`.

## Resource links and affiliate disclosure
The starter entries in `data/links.json` are ordinary official-site URLs, not affiliate tracking links. Replace each URL with your own approved affiliate URL only after the relevant affiliate program accepts you and supplies the link. Add a clear affiliate disclosure to the public website before using affiliate links. Do not claim a commission or invent tracking parameters.
