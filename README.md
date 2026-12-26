# Nainne

My page, photos and blog: https://nainne.living-the.life/

Plain HTML, CSS and a little JavaScript. No framework, no dependencies. `build.sh` turns Markdown into HTML,
GitHub Pages serves the files.

    python3 -m http.server      # look at it on http://localhost:8000/
    ./build.sh                  # rebuild after changing a .md file, needs cmark
    git push origin main        # deploy

## Files

    index.html, gallery/, camp/, 404.html   written by hand
    blog/*.md, why.md, stuff.md             sources; build.sh makes the HTML next to them
    build.sh                                also writes blog/index.html and sitemap.xml
    assets/                                 css, js, fonts, images, photos

The page head, the links row and the footer exist in `build.sh` and in the four hand-written pages. Change
them together.

The browser blocks everything a page's `Content-Security-Policy` does not name. Only the camp check may
contact other sites, so a new service has to be added to its `connect-src`.

## Keep in mind

- No shadows, animation or accent colour. Light and dark follow the system.
- Text has WCAG AA contrast in both, and anything to tap is 44px tall.
- Blog pages load no JavaScript.
- The camp check requests nothing before the button is pressed, and sends a rounded location.
- That location lives in `sessionStorage`, so it goes away with the tab.

## Write a post

Create `blog/<name>.md`. It becomes `/blog/<name>/`. The first three lines are fixed:

    # Title
    2026-12-25, privacy
    One sentence that says what the post is about.

The word after the date is the section of the blog page; `topics` in `build.sh` lists them. `, updated 2026`
can go between the two. For a table, write HTML: `cmark` has no syntax for it. Run
`./build.sh` and commit the `.md` and the HTML together. To delete or rename a post, also remove its old
`blog/<name>/`.

## Add a photo

Put `photo.webp` in `assets/gallery/` and make the smaller copies. Skip 700 if the photo is narrower.

    cd assets/gallery
    magick photo.webp -resize '368x>' -strip -quality 75 -define webp:method=6 photo-368.webp
    magick photo.webp -resize '480x>' -strip -quality 75 -define webp:method=6 photo-480.webp
    magick photo.webp -resize '700x>' -strip -quality 80 -define webp:method=6 photo-700.webp

368 is for phones: on a 414 px wide 2x screen a photo in the grid needs 366 pixels.

If a copy is far heavier than the others (most 480 copies are under 40 KB), make it again with a lower
`-quality` and compare the two by eye. `photo_8` uses 50 for both 368 and 480.

Then copy a `<button class="gallery-item">` in `gallery/index.html` and change the files, `width`, `height`
and `alt`. Keep `sizes`: it matches the grid in `gallery.css`. Only the first photo loads eagerly.

## Change CSS or JavaScript

Browsers cache both. When new HTML depends on the change, raise `?v=` in the hand-written pages and
`build.sh`, then run `./build.sh`.

In `assets/js/app.js`:

- `CACHE_V` goes up when a cached object changes shape.
- Weather comes from Open-Meteo, camp sites from OpenStreetMap through Overpass. No keys, but both licences
  require the credit on the page.

## License

The code and the writing are [CC0 1.0](LICENSE): use them for anything, no credit needed. That covers
`blog/`, `why.md`, `stuff.md` and the HTML made from them.

Not covered:

- Photos, in `assets/gallery/` and `assets/img/og-image.jpg`: © Nainne, all rights reserved.
- Avatar: cropped from [a drawing](https://www.pixiv.net/en/artworks/111319418) by lmay, FeBeiW on Pixiv.
- Nadeshiko and Rin, characters from Yuru Camp: drawn by [inishie](https://www.pixiv.net/en/users/16722).
- The logo.
- Fonts: SIL Open Font License, in `assets/fonts/`.

The avatar and the two girls are not mine. They belong to their owners.
