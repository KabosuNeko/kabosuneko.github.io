# Nainne

My page, photos and blog: https://nainne.living-the.life/

Plain HTML, CSS and a little JavaScript, served by GitHub Pages.

    python3 -m http.server      # look at it on http://localhost:8000/
    ./build.sh                  # rebuild after changing a .md file, needs cmark
    git push origin main        # deploy

`build.sh` makes `blog/`, `why/`, `stuff/` and `sitemap.xml` from the `.md` files. The other pages are written
by hand and repeat its head, links row and footer: change them together.

## Keep in mind

- No shadows, animation or accent colour. Text has WCAG AA contrast in light and dark, tap targets are 44px.
- The browser blocks any site that a page's `Content-Security-Policy` does not name.
- The camp check requests nothing before the button is pressed, and only sends a rounded location.
- Its credit line for OpenStreetMap and Open-Meteo is required by their licences.
- After changing CSS or JavaScript that new HTML depends on, raise `?v=` in the HTML and `build.sh`.

## Write a post

Create `blog/<name>.md`, run `./build.sh` and commit both. The first three lines are fixed:

    # Title
    2026-12-25, privacy
    One sentence that says what the post is about.

The word after the date is a topic from `build.sh`. `, updated 2026` can go before it. Tables need HTML.
To delete a post, also remove its `blog/<name>/`.

## Add a photo

Put `photo.webp` in `assets/gallery/` and make the smaller copies. Skip 700 if the photo is narrower.

    magick photo.webp -resize '368x>' -strip -quality 75 -define webp:method=6 photo-368.webp
    magick photo.webp -resize '480x>' -strip -quality 75 -define webp:method=6 photo-480.webp
    magick photo.webp -resize '700x>' -strip -quality 80 -define webp:method=6 photo-700.webp

368 covers a 414px wide phone at 2x. If a copy is far heavier than the others, lower its quality: `photo_8`
uses 50. Then copy a `<button class="gallery-item">` in `gallery/index.html` and change files, size and `alt`.

## License

Code and writing are [CC0 1.0](LICENSE). Not covered:

- Photos, in `assets/gallery/` and `assets/img/og-image.jpg`: © Nainne, all rights reserved.
- Avatar: cropped from [a drawing](https://www.pixiv.net/en/artworks/111319418) by lmay, FeBeiW on Pixiv.
- Nadeshiko and Rin, characters from Yuru Camp: drawn by [inishie](https://www.pixiv.net/en/users/16722).
- The logo.
- Fonts: SIL Open Font License, in `assets/fonts/`.
