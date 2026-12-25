# Nainne

Personal page, photo gallery and blog, served as static files by GitHub Pages at
https://nainne.living-the.life/ (the domain in `CNAME`).

No dependencies, no framework. Plain HTML, CSS, and JavaScript. Blog posts are Markdown, turned into HTML by
`build.sh` before a commit; GitHub Pages only serves files.

## Files

    index.html          projects and contact
    gallery/index.html  photo gallery
    camp/index.html     camp check: weather and nearby camp sites
    blog/               posts as .md, and the HTML that build.sh makes from them
    why.md, why/        why this site exists, written like a post but not listed in the blog
    stuff.md, stuff/    things by other people worth sharing, built the same way
    build.sh            generator for blog/, why/ and stuff/, needs cmark
    404.html            error page
    robots.txt          crawler policy
    sitemap.xml         indexable URLs, written by build.sh
    DESIGN.md           design direction and the reason for each decision
    assets/css/         styles.css (shared, colour tokens, font faces), gallery.css (grid, lightbox)
    assets/js/          app.js (email copy, greeting, star counts, camp check), gallery.js (lightbox)
    assets/fonts/       Inter and Newsreader subsets with their OFL licences
    assets/img/         logo, avatar, mascots
    assets/gallery/     photos and their display variants

## Writing a post

1. Create `blog/<name>.md`. The file name becomes the address, `/blog/<name>/`. Start with three lines,
   then write Markdown:

       # Title
       2026-12-25
       One sentence that says what the post is about.

   For an old post brought up to date, write the date line as `2024-02-03, updated 2026`.

2. Run `./build.sh` (needs `cmark`), look at it with the local server, and commit the `.md` and the HTML
   together. Forgetting to run it means the change does not show up.

`cmark` has no table syntax; write an HTML `<table>` in the Markdown when one is needed. To delete or
rename a post, remove its old `blog/<name>/` directory as well. The page head in `build.sh` is a copy of
the other pages' head, so change both.

## Changing the shared CSS or JavaScript

Browsers keep `styles.css` and `app.js` for a while, so a new page can load with an old file. When a change
to either needs new HTML, raise the `?v=` number in the four hand-written pages and `build.sh`, then run
`./build.sh`.

## Adding a photo

1. Put a `.webp` file in `assets/gallery/` (the original is the largest candidate each `srcset`
   offers, so keep it at the resolution you are happy to serve on high-DPI screens).
2. Generate the display variants:

       magick assets/gallery/photo.webp -resize '480x>' -strip -quality 75 -define webp:method=6 assets/gallery/photo-480.webp
       magick assets/gallery/photo.webp -resize '700x>' -strip -quality 80 -define webp:method=6 assets/gallery/photo-700.webp

   Skip the `-700` file when the original is narrower than 700px.
3. Add a `<button class="gallery-item">` with an `<img>` in `gallery/index.html`: real `width` and `height`
   so the grid does not jump, a `srcset` of the variants plus the original with `w` descriptors, and
   the shared `sizes` value.

The `sizes` attribute matches the grid in `gallery.css`: two columns with an 8px gap on phones, and
two columns of 292px from 640px up.

    sizes="(min-width: 640px) 292px, calc(50vw - 24px)"

The first photo in the grid loads eagerly with `fetchpriority="high"`; the rest stay `loading="lazy"`.

## Camp check

`/camp/` shows the weather and the camp sites mapped in OpenStreetMap around you, sorted by distance,
with a radius switch (10/50/100 km) and a seven day forecast.

The page opens on `DEFAULT_PLACE` in `assets/js/app.js` (Hanoi) and says so. It asks the browser for a
location only when the visitor presses "Use my location", waits 15 s at most, and goes back
to the default place, with a message, if there is no answer. The forecast paints as soon as it arrives, so a slow camp list never holds it back.

Two keyless services are involved, and both licences require the attribution the page displays:

- weather: `api.open-meteo.com`, cached 20 minutes per rounded coordinate
- camp sites: `overpass-api.de`, retried on `overpass.openstreetmap.fr` (the first instance 504s under
  load), cached 24 hours per coordinate and radius. The instance that answered last is tried first next
  time, which turns a 7 s stall into a 1.5 s lookup

Every failure is visible: a busy Overpass gets a line plus a link to the same coordinates on
openstreetmap.org, and a dead forecast says so. `CACHE_V` in `assets/js/app.js` prefixes the cache
keys, so changing the shape of a cached object cannot strand an old copy in someone's browser.

## Running

    python3 -m http.server

Open http://localhost:8000/.

## Deploying

Push to `main`. GitHub Pages serves the repository root as is.

## Notes

- The pages read fine without JavaScript, except the camp check, which says it needs it. JavaScript
  adds the Nadeshiko greeting, fresh star counts, and the gallery lightbox.
- The Email row copies the address and says so next to the heading; without a working clipboard it
  opens the mail client instead of doing nothing.
- Light and dark follow `prefers-color-scheme`. There is no switch and no script: the tokens are at the
  top of `styles.css`, and each page declares `color-scheme` and both `theme-color` values in its head.
- Star counts come from one GitHub API call. The numbers written in `index.html` are what shows when
  that call fails, so refresh them now and then.
- The lightbox is a native `<dialog>`.
- Fonts are the latin and vietnamese subsets that Google Fonts serves: Inter as a variable file and
  Newsreader at weight 500, for page titles only. No request leaves the site for fonts. The latin files
  are preloaded; a vietnamese file is fetched only when a page contains those characters.
- `404.html` uses root-relative paths (`/`, `/assets/...`) because GitHub Pages serves that file for
  missing paths at any depth. The gallery and the camp check use them too; only the home page is
  relative.

## License

The code and the writing (`blog/`, `why.md`, `stuff.md` and the HTML made from them) are
[CC0 1.0](LICENSE): use them for anything, no credit needed.

Not covered by CC0:

- The photos in `assets/gallery/` and `assets/img/og-image.jpg`: © Nainne, all rights reserved.
- The drawings: not mine, they belong to their owners.
  - Avatar: cropped from [a drawing](https://www.pixiv.net/en/artworks/111319418) by lmay, FeBeiW on Pixiv.
  - Nadeshiko and Rin: by inishie ([Pixiv](https://www.pixiv.net/en/users/16722)). They are characters from
    Yuru Camp.
- The logo.
- The fonts: SIL Open Font License, see the files in `assets/fonts/`.
