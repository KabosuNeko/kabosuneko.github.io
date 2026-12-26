#!/bin/sh
# Turn each blog/<name>.md into blog/<name>/index.html and list them in blog/index.html.
# why.md and stuff.md become why/ and stuff/ the same way, but are not listed.
# Every page goes into sitemap.xml.
# Needs cmark. The first three lines of a post are "# Title", YYYY-MM-DD and a one-sentence summary.
# The date may be followed by ", updated YYYY". A post ends that line with ", topic", one of these, in page order:
topics="privacy computers owning fiction thoughts"
set -eu
cd "$(dirname "$0")"

escape() { sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g; s/"/\&quot;/g'; }

# page <title> <description> <path> <og type>, with the content of <main> on stdin
page() {
    cat <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="Content-Security-Policy" content="default-src 'self'">
    <meta name="referrer" content="no-referrer">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$1 - Nainne</title>
    <meta name="description" content="$2">
    <meta property="og:title" content="$1 - Nainne">
    <meta property="og:description" content="$2">
    <meta property="og:type" content="$4">
    <meta property="og:url" content="https://nainne.living-the.life$3">
    <meta property="og:image" content="https://nainne.living-the.life/assets/img/og-image.jpg">
    <meta name="twitter:card" content="summary_large_image">
    <link rel="canonical" href="https://nainne.living-the.life$3">
    <meta name="color-scheme" content="light dark">
    <meta name="theme-color" content="#ffffff" media="(prefers-color-scheme: light)">
    <meta name="theme-color" content="#171717" media="(prefers-color-scheme: dark)">
    <link rel="icon" type="image/png" href="/assets/img/logo.png">
    <link rel="preload" href="/assets/fonts/inter-latin.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="preload" href="/assets/fonts/newsreader-latin.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="stylesheet" href="/assets/css/styles.css?v=12">
</head>
<body>
    <main class="wrap">
$(links "$3")
$(cat)
    </main>

    <footer class="mascots">
        <img src="/assets/img/nadeshiko.webp" alt="" width="64" height="96" loading="lazy">
        <p class="meta">the words and code here are <a href="https://creativecommons.org/publicdomain/zero/1.0/">CC0 1.0</a><br>everything i know came from somebody. pass it on.</p>
        <img src="/assets/img/rin.webp" alt="" width="64" height="96" loading="lazy">
    </footer>
</body>
</html>
EOF
}

# links <path>: the row at the top of every page, with that page marked as current.
# The four hand-written pages carry a copy of it, and of the footer.
links() {
    sed "s|href=\"$1\"|& aria-current=\"page\"|" <<'EOF'
<nav class="meta links">
    <a href="/">home</a>
    <a href="/blog/">blog</a>
    <a href="/gallery/">photos</a>
    <a href="/stuff/">stuff</a>
    <a href="/camp/">camp</a>
    <a href="/why/">why</a>
</nav>
EOF
}

# article <file.md> <directory>; leaves title, date, topic and summary set for the caller
article() {
    title=$(sed -n '1s/^# //p' "$1" | escape)
    topic=$(sed -n '2s/.*, \([a-z]*\)$/\1/p' "$1")
    dates=$(sed -n '2{s/, [a-z]*$//;/^[0-9]\{4\}-[0-9][0-9]-[0-9][0-9]\(, updated [0-9]\{4\}\)\{0,1\}$/p;}' "$1")
    date=${dates%%,*}
    summary=$(sed -n 3p "$1" | escape)
    if [ -z "$title" ] || [ -z "$date" ] || [ -z "$summary" ]; then
        echo "$1: the first three lines must be '# Title', YYYY-MM-DD and a summary" >&2
        exit 1
    fi
    body=$(tail -n +4 "$1" | cmark --unsafe)
    mkdir -p "$2"
    page "$title" "$summary" "/$2/" article > "$2/index.html" <<EOF
<h1>$title</h1>
<p class="lead">$summary</p>
<p class="meta"><time datetime="$date">$date</time>${dates#"$date"}</p>
<article class="post">
$body
</article>
EOF
}

article why.md why
article stuff.md stuff

rows=$(
    for post in blog/*.md; do
        name=$(basename "$post" .md)
        article "$post" "blog/$name"
        case " $topics " in
            *" $topic "*) ;;
            *) echo "$post: line 2 must end with ', ' and a topic: $topics" >&2; exit 1 ;;
        esac
        # One line per post, so the list can be split by topic and sorted by date.
        echo "$topic $date<li><a class=\"row\" href=\"/blog/$name/\"><span class=\"row-name\">$title</span><span class=\"meta\">$date</span><span class=\"row-desc\">$summary</span></a></li>"
    done
)
# Split outside the loop: in a pipe, a bad post would not stop the script.
sections=$(
    echo '<nav class="meta links" aria-label="on this page">'
    for topic in $topics; do echo "<a href=\"#$topic\">$topic</a>"; done
    echo '</nav>'
    for topic in $topics; do
        echo "<section aria-labelledby=\"$topic\">"
        echo "<div class=\"section-head\"><h2 id=\"$topic\">$topic</h2></div>"
        echo '<ul class="rows">'
        echo "$rows" | sed -n "s/^$topic //p" | sort -r | cut -c11-
        echo '</ul>'
        echo '</section>'
    done
)

page Blog "Posts about privacy, browsers and people, mostly opinions." /blog/ website > blog/index.html <<EOF
<h1>Blog</h1>
<p class="lead">this is where i talk to myself. most of these are old, i just only recently felt like cleaning them up, updating them and posting them.</p>
$sections
EOF

{
    echo '<?xml version="1.0" encoding="UTF-8"?>'
    echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
    {
        links "" | sed -n 's/.*href="\([^"]*\)".*/\1/p'
        for post in blog/*.md; do echo "/${post%.md}/"; done
    } | sed 's|.*|    <url><loc>https://nainne.living-the.life&</loc></url>|'
    echo '</urlset>'
} > sitemap.xml
