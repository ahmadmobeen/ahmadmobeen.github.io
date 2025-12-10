You are helping me convert my existing static personal website into a Jekyll-based site suitable for GitHub Pages.

Current situation:
- This repo is: ahmadmobeen/ahmadmobeen.github.io
- It currently contains at least:
  - index.html  (a full static HTML page with <html>, <head>, <body>, etc.)
  - style.css   (global styles)
  - CNAME       (custom domain configuration)
- The site is currently a single-page portfolio / CV site.
- I want to keep the same basic look and feel and the same CSS for now.
- I want to add minimal Jekyll structure so it’s easier to add more pages later.

Overall goal:
- Turn this into a minimal Jekyll site with:
  - _config.yml
  - _layouts/default.html
  - index.html using Jekyll front matter and the default layout
- Do NOT introduce any JS frameworks, build tools, or big theme changes.
- Keep the existing design unless something must be adjusted to work with the new structure.

Please follow these steps carefully and generate the exact file contents for me.

STEP 1 — Create a Jekyll config file
- Create a new file in the repo root: _config.yml
- Write a minimal config with:
  - title: "Ahmad Mobeen"
  - description: a short description like "Machine Learning Researcher – Computer Vision, NAS, AutoML"
  - url: "https://mobeenahmad.dev" (or the correct custom domain if already in CNAME)
  - baseurl: ""  (because this is a user/username.github.io repo)
  - markdown: kramdown
  - theme: null
  - plugins: []   (empty for now)

Generate the full _config.yml content for me.

STEP 2 — Extract a shared layout from index.html
- I want a shared layout: _layouts/default.html
- From the current index.html, do the following:
  - Copy the entire HTML skeleton:
    - <!DOCTYPE html> line
    - <html> tag with lang attribute if present
    - <head> block including:
      - <meta charset>, viewport meta, etc.
      - any existing <link rel="stylesheet" href="style.css"> tag
    - <body> tag and anything that should be shared on all pages such as site header, site footer, etc.
  - Replace the content area (everything that is page-specific) with the Liquid placeholder {{ content }}.
- In the new _layouts/default.html:
  - Use this pattern in <title>:
    - <title>{{ page.title }} | {{ site.title }}</title>
  - For description meta tag, if there is one, use:
    - <meta name="description" content="{{ page.description | default: site.description }}">
  - For the CSS link, use the Jekyll helper:
    - <link rel="stylesheet" href="{{ '/style.css' | relative_url }}">
  - Include a basic header and footer if they exist in the original index.html body, but keep them minimal and reuse original classes.
  - Ensure there is a <main> element containing {{ content }} to hold page-specific content.

Generate the full contents of _layouts/default.html based on the current index.html, preserving my existing classes and structure as much as possible, but replacing the main content area with {{ content }}.

STEP 3 — Convert index.html into a Jekyll page
- The current index.html is a full HTML document.
- I want index.html to become a Jekyll page that uses the default layout.
- Do this:
  - At the top of index.html, add YAML front matter:
    ---
    layout: default
    title: "Home"
    description: "Machine Learning Researcher – NAS, AutoML, and video understanding"
    ---
  - Remove:
    - <!DOCTYPE html>
    - <html>…</html>
    - <head>…</head>
    - <body>…</body>
  - Keep ONLY the inner body content (the actual visible sections of the page).
  - Paste that inner content below the front matter.
- Do NOT change text content or section order unless absolutely necessary.
- Make sure all internal links still work and still point to the same paths.

Generate the new full content for index.html after conversion (front matter + body content only).

STEP 4 — Ensure style.css still works
- Confirm that style.css stays in the repo root.
- Make sure that the link tag in _layouts/default.html correctly references it using:
  - <link rel="stylesheet" href="{{ '/style.css' | relative_url }}">
- Do NOT rewrite the entire CSS file unless there is a real conflict.
- If you see any selectors that rely on the old outer structure (<html>, <body>), keep them; the structure will still be similar.

Tell me if any small CSS changes are needed for the new layout and suggest them.

STEP 5 — Optional: prepare for future extra pages
- Suggest how to add new pages later, for example:
  - about.md
  - projects.md
  - publications.md
- For each example, show a tiny scaffold using:
  ---
  layout: default
  title: "About"
  ---
  and some placeholder markdown/HTML.
- But do not actually create those files yet; just show me examples.

Output format:
- First, show the full final contents for:
  1) _config.yml
  2) _layouts/default.html
  3) index.html
- Then, list any small CSS tweaks you recommend.
- Finally, show example scaffolds for future pages (about.md, projects.md, etc.) without changing any existing files.

Very important:
- Keep everything as simple and minimal as possible.
- Do not add any JS build steps, package.json, or node_modules.
- Do not change my visual design unless required by Jekyll structure.
- Assume this will be deployed via GitHub Pages with the built-in Jekyll support.

Now, based on the existing index.html and style.css in this repo, generate the updated file contents and instructions following the steps above.