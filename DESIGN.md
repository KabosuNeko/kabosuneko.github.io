# Design direction

Quiet text: one narrow column, neutral grays, hairlines. Hierarchy comes from size, weight and space,
not from boxes or colour. The two Yuru Camp mascots are the only ornament and the site's signature.

## Type

- Newsreader 500 for the page title, one per page: 34px, 30px on phones. It gives a very plain page a
  voice in the one place that can carry it.
- Inter for everything else: section heading 20px/600, lead 17px/400, body 15px/420, row name 15px/600,
  secondary text 13px. Line height 1.55, tracking 0.01em.
- Blog posts are set looser, 16px with a line height of 1.7 and 20px between paragraphs: rows are scanned,
  posts are read.
- Sizes are in rem, so a reader's own font size is respected.
- Newsreader ships without its optical size axis: the file with it is 61 KB instead of 24 KB for a
  handful of words.

## Colour

Ratios are against the page.

| Token | Light | Dark | Use |
| --- | --- | --- | --- |
| `--page` | `#ffffff` | `#171717` | ground |
| `--heading` | `#171717` (17.9) | `#ffffff` (17.9) | titles, row names, focus outline |
| `--text` | `#383838` (11.7) | `#f8f8f8` (16.9) | body |
| `--muted` | `#6b6b6b` (5.3) | `#a4a4a4` (7.2) | secondary text |
| `--fill` | `#f3f3f3` | `#262626` | the two controls on the camp check |
| `--line` | `#ededed` | `#333333` | hairlines |

- No accent colour. Yellow stays in the tent logo; links, hover and focus are gray.
- Light and dark follow the system. No switch: it would need a control to explain, stored state and a
  script before first paint, all to repeat a choice the visitor has already made.

## Layout

- Column 600px, side margin 20px, 80px between sections (48px on phones).
- The gallery keeps the same column, with two photos side by side: a wider page made the whole layout jump
  when moving between pages. The lightbox shows the photos large,
  edge to edge on phones, where a swipe changes the photo.
- No top bar. Every page starts with the same row of six small links at the top of its column, so the
  way around stays in one place. The current page is not underlined.

## Decisions and reasons

- Mascots look over the bottom edge of every page, as decoration, one at each side of the column. Both
  drawings are cut flat at the bottom, so the edge hides the cut. They used to be the links to the camp
  check and the gallery, which made it hard to tell that they were a menu.
- Between them is a small note about rights: CC0 for the words and code, or the photos' copyright in the
  gallery. It does not say "all content", because the photos and the drawings are not CC0.
- Nadeshiko says hello and Rin answers in a few words, each above her own drawing, in a reserved space:
  nothing moves when the lines appear.
- Projects are rows with a full-width target. Descriptions stay on phones, because the names alone say
  nothing about the projects.
- Contact rows show the address itself, so it can be read and copied with scripts off.
- The forecast is a table, since it is one: named columns say what each number is.
- The lightbox uses the page colour and text buttons, and works by click and by arrow keys.
- The camp check paints the forecast as soon as it arrives instead of waiting for the camp list, names
  the place it fell back to, and says so when a service does not answer.
- The camp check requests nothing until a button is pressed, and asks for a location only on "Use my
  location". What it caches holds a rough location, so it lives in `sessionStorage` and goes with the tab.
- Pages may load only their own files, and links do not tell the next site where the reader came from. The
  browser enforces both, so an outside request cannot slip in by accident. The camp check names the three
  services it needs.
- The OpenStreetMap and Open-Meteo credit is a licence condition, not decoration.
- Blog posts are Markdown files and the HTML is committed. One short script and `cmark` do the work, so
  deploying is still a plain push and the site does not depend on a generator to keep running.
- Blog pages load no JavaScript, so their mascots stay quiet.
- The 404 page has the same header and footer, so an error does not look like another site.

## Constraints

- No shadows, gradients or animation. Hover changes an underline or a border colour, never size or
  position. With nothing moving, reduced motion needs no special case.
- WCAG AA text contrast in both schemes, visible keyboard focus, touch targets from 44px.
- No framework, dependency or third-party font request. The only build is `build.sh`, run by hand for
  the blog.
- No invented content: no made-up numbers, testimonials or placeholder sections.
