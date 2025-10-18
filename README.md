# DandelionPub

Sandbox repository for experimenting with AI coding assistants such as Claude and Codex.

- **Live site:** <https://ivoclarysse.github.io/DandelionPub/>
- **Bookmarks gallery:** Published on the site with thumbnails curated from `bookmarks_18_10_2025.html`.

## Working With AI Agents

- Follow the localized `CLAUDE.md` guidelines (file is gitignored; copy from the repo if you need it).
- Keep edits scoped to the repository root—avoid touching `node_modules/` unless dependency updates are explicitly required.
- Prefer small, reviewable commits and reference related tasks in commit messages when applicable.

## GitHub Pages

Content for the site lives under `docs/`. The main branch is configured to publish `/docs` via GitHub Pages.

To test locally:

```bash
npm install --global serve
serve docs
```

## Bookmarks Export

`bookmarks_18_10_2025.html` contains the original data surfaced on the GitHub Pages site. Treat it as read-only unless you intend to regenerate the gallery.
