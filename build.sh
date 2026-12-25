#!/bin/sh
# Turn each blog/<name>.md into blog/<name>/index.html and list them in blog/index.html.
# Needs cmark. The first three lines of a post are "# Title", YYYY-MM-DD and a one-sentence summary.
# The date may be followed by ", updated YYYY".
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
    <link rel="stylesheet" href="/assets/css/styles.css">
</head>
<body>
    <header class="bar">
        <a class="meta" href="/">
            <img src="/assets/img/logo-40.webp" alt="" width="20" height="20">
            Nainne
        </a>
        <a class="meta" href="/blog/">Blog</a>
    </header>

    <main class="wrap">
$(cat)
    </main>
</body>
</html>
EOF
}

rows=$(
    for post in blog/*.md; do
        name=$(basename "$post" .md)
        title=$(sed -n '1s/^# //p' "$post" | escape)
        dates=$(sed -n '2{/^[0-9]\{4\}-[0-9][0-9]-[0-9][0-9]\(, updated [0-9]\{4\}\)\{0,1\}$/p;}' "$post")
        date=${dates%%,*}
        summary=$(sed -n 3p "$post" | escape)
        if [ -z "$title" ] || [ -z "$date" ] || [ -z "$summary" ]; then
            echo "$post: the first three lines must be '# Title', YYYY-MM-DD and a summary" >&2
            exit 1
        fi
        body=$(tail -n +4 "$post" | cmark --unsafe)
        mkdir -p "blog/$name"
        page "$title" "$summary" "/blog/$name/" article > "blog/$name/index.html" <<EOF
<h1>$title</h1>
<p class="lead">$summary</p>
<p class="meta"><time datetime="$date">$date</time>${dates#"$date"}</p>
<article class="post">
$body
</article>
EOF
        # One line per post, so the list can be sorted by the date in front.
        echo "$date<li><a class=\"row\" href=\"/blog/$name/\"><span class=\"row-name\">$title</span><span class=\"meta\">$date</span><span class=\"row-desc\">$summary</span></a></li>"
    done
)
# Sorted outside the loop: in a pipe, a bad post would not stop the script.
rows=$(echo "$rows" | sort -r | cut -c11-)

page Blog "Notes on the things Nainne builds." /blog/ website > blog/index.html <<EOF
<h1>Blog</h1>
<p class="lead">this is where i talk to myself. most of these are old, i just only recently felt like cleaning them up, updating them and posting them.</p>
<ul class="rows posts">
$rows
</ul>
EOF
