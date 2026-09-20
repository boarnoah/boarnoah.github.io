# boarnoah-theme

A minimal, xmin-inspired Hugo theme for a mostly-text blog with code embeds
and photo-heavy posts. Design inspiration only: hugo-xmin by Yihui Xie.

## The site/theme contract

The theme is generic; the site is personal. Rules:

1. **The theme contains no personal data.** No names, URLs or copy.
   Delete the theme folder's references to "Adipa" and it must still build.
2. **The theme reads only** `.Site.Title`, `.Site.Params`, `.Site.Menus`,
   `.Site.Data` (opt-in, never required) and page front matter.
3. **The site owns** `hugo.toml`, `content/`, `static/`, personal shortcodes,
   and, rarely, a layout override in `hugo/layouts/`.
4. **Every param is optional.** The theme degrades gracefully when one is missing.

### Params the theme understands

| Param | Purpose |
|---|---|
| `params.description` | Default meta description |
| `params.author.name` | Footer / feed author |
| `params.sourceURL` | Optional "Source" link in the footer |
| `params.links` | List of `{name, handle, url}` rendered as a link list |
| `menus.main` | Header navigation |

`exampleSite/` shows a working configuration; build it with
`hugo -s themes/boarnoah-theme/exampleSite --themesDir ../..`.

## Code highlighting

Fenced code blocks are rendered by the theme's `render-codeblock` hook, which
emits Chroma CSS classes (Hugo doesn't merge a theme's `[markup]` config, so the
theme can't rely on `markup.highlight.noClasses`). Token colours live in
`assets/css/syntax.css` (light + dark); regenerate with
`scripts/gen-syntax-css.sh [light-style] [dark-style]`.

## Raw HTML in markdown

Off by default in Hugo. If a site wants `<kbd>`, iframes, etc. it should set
`markup.goldmark.renderer.unsafe = true` in its own `hugo.toml` (see `exampleSite/`).
