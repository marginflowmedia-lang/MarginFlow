# MarginFlow Link Hub

A responsive Linktree-style directory for MarginFlow. It is a static website and can be hosted free with GitHub Pages.

## Features
- Dark, premium design using the supplied MarginFlow banner
- Search across titles, descriptions, categories, and URLs
- Category filters and sorting
- Loads links from `data/links.json`
- Pagination (30 cards at a time) for large directories, including 10,000+ entries
- Safe external links (`https` / `http` only)
- No framework, build step, database, or paid service required

## Files
- `index.html` — page structure
- `styles.css` — responsive design
- `app.js` — search, filtering, sorting, pagination
- `data/links.json` — your link directory
- `assets/marginflow-banner.webp` — supplied banner image

## Add links
Edit `data/links.json`. Each entry follows this format:

```json
{
  "id": "unique-id",
  "title": "Tool or resource name",
  "url": "https://example.com",
  "category": "AI Tools",
  "description": "Short explanation",
  "featured": false,
  "createdAt": "2026-12-25"
}
```

You can add 10,000+ objects to the array. Keep IDs unique and use valid JSON (double quotes, commas between entries). The sample entries are placeholders; replace them with your own official links.

## Publish with GitHub Pages
1. Create a GitHub account at https://github.com/signup.
2. Create a **new public repository** named `marginflow-linkhub` (or another name you prefer).
3. Upload all files and folders from this project. Keep the folder structure unchanged.
4. Push/upload the project files to the `main` branch.
5. In the repository, open **Settings → Pages**.
6. Under **Build and deployment → Source**, choose **GitHub Actions**.
7. The included workflow (`.github/workflows/pages.yml`) will deploy the site. Open the **Actions** tab and wait for the Pages workflow to finish.
8. Your public website URL will appear in **Settings → Pages**.

If you name the repository exactly `YOUR-USERNAME.github.io`, GitHub Pages can use it as your main account site. Otherwise the site URL usually includes the repository name.

## Important limitations
This is a public-facing static directory. Visitors cannot add or edit links on the site. To update links, edit `data/links.json` in GitHub and commit the change. Browser `localStorage` is not used as a shared database. Do not put passwords, private tokens, or confidential links in this repository.

## Customize social links
Edit the `socials` section in `index.html` or add your social anchors inside `<div class="socials" id="socials"></div>`.
