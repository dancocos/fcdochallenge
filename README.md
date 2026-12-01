# FCDO Challenge — landing page (dev copy)

Static copy of the page embedded at <https://www.neartuglobal.com/fcdochallenge>.
On the live site, Wix shows this page inside an **Embed HTML** iframe
(original source: `www-neartuglobal-com.filesusr.com/html/f6a92a_4012e2ec….html`).
The whole page is one file — `index.html` — with no build step.

```
index.html               ← all text, styles and links
assets/hero.jpg          ← hero background photo
assets/fcdo-logo.png     ← FCDO logo
docs/application-questionnaire.docx
docs/barrier-briefs.pdf
docs/faq.pdf
docs/privacy-notice.pdf
fetch-assets.sh          ← one-time download of the files above from Wix
```

## First-time setup

```bash
cd fcdochallenge
chmod +x fetch-assets.sh && ./fetch-assets.sh   # pulls images + docs from the live site
python3 -m http.server 8000                     # then open http://localhost:8000
```

## Publish to GitHub

```bash
git init && git add . && git commit -m "Initial copy of FCDO Challenge page"
gh repo create fcdochallenge --private --source=. --push
```

Optional preview URL: repo **Settings → Pages → Deploy from branch → main / (root)**.
(GitHub Pages on a *private* repo needs a paid plan; on a public repo the PDFs are public too.)

## Common edits

**Text** — open `index.html` and search for the words you want to change. Each section
is marked with a comment banner (`HERO`, `KEY STATS`, `IMPORTANT DATES`, `HOW TO APPLY`,
`DOWNLOADS`, `ELIGIBILITY`, `FAQ`, …).

Dates appear in several places — when the deadline moves, search for `21 December`
(stats bar, timeline, deadline card, meta description) and `15 December`.

**Replace a PDF / the Word form** — drop the new file into `docs/` with the **same
filename** and commit. No HTML change needed.

**Add or rename a document** — put it in `docs/` and update the matching `href="docs/…"`
in the `DOWNLOADS` section (the Word form is also linked from the deadline card in
`HOW TO APPLY`).

## Pushing changes back to the live Wix page

The Wix iframe can't see this repo's relative `docs/…` paths, so before pasting into Wix:

1. Upload any new/changed PDFs to the Wix Media Manager and copy their URLs.
2. Replace `docs/…` and `assets/…` paths in a copy of `index.html` with those Wix URLs.
3. In the Wix editor, open the page's Embed HTML element → *Edit code* → paste.
