# Copilot Instructions

## Project Overview
This is a personal academic portfolio website for Mobeen Ahmad, a machine learning researcher. The site is deployed via GitHub Pages using the `ahmadmobeen.github.io` repository with custom domain `mobeenahmad.dev` (configured in `CNAME`).

## Architecture & Structure
- **Static site**: Pure HTML/CSS with minimal JavaScript
- **Single-page design**: All content in `index.html` with smooth scrolling navigation
- **Semantic sections**: Hero, About, Research, Projects, Experience, Contact
- **Domain setup**: Custom domain routing through `CNAME` file

## Key Files & Patterns

### `index.html` Structure
- **Header**: Dark theme (`#111`) with site title, subtitle, and placeholder social links
- **Sections**: Alternating background colors (`.section` vs `.section-alt`)
- **Component patterns**: Cards, chips, timeline, tag lists
- **Navigation**: Smooth scroll to section anchors (`#about`, `#research`, etc.)

### `style.css` Design System
- **Color scheme**: Dark header (`#111`), light backgrounds (`#f5f5f5`, `#ffffff`)
- **Typography**: System fonts with consistent spacing (`line-height: 1.6`)
- **Layout**: CSS Grid for responsive card layouts and hero section
- **Component classes**: `.chip`, `.card`, `.timeline`, `.tag-list`, `.info-card`
- **Responsive**: Mobile-first breakpoints at 720px and 600px

## Development Workflow

### Local Development
```bash
# Simple HTTP server for local testing
python -m http.server 8000
# or
npx serve .
```

### Deployment
- **Automatic**: Push to `main` branch triggers GitHub Pages deployment
- **Domain**: Site available at both `ahmadmobeen.github.io` and `mobeenahmad.dev`
- **No build process**: Direct static file serving

## Content Patterns

### Placeholder Content
- Social links marked with `<!-- TODO: Replace # with real links when ready -->`
- Research section notes "organizing publications" - content pending
- Contact email has comment about future domain-based email routing

### Data Structure
- **Projects**: Title, description, tag list pattern
- **Experience**: Timeline format with dots and metadata
- **Research interests**: Bulleted lists in card format

## Styling Conventions
- **Spacing**: Consistent use of `rem` units (0.2rem to 2.7rem scale)
- **Borders**: Subtle borders (`1px solid #e0e0e0`) and shadows
- **Interactive states**: Hover effects on links and navigation
- **Typography hierarchy**: Clear heading sizes with proper margins

## Common Tasks
- **Adding projects**: Follow `.card` structure with `.tag-list` for technologies
- **Updating links**: Replace `#` placeholders in header with actual URLs
- **Content updates**: Maintain semantic HTML structure and accessibility
- **Styling**: Use existing component classes before creating new ones

## Browser Compatibility
- Modern CSS Grid and Flexbox usage
- System font stack for cross-platform consistency
- Responsive design tested for mobile and desktop