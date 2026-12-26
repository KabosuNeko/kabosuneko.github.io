#!/bin/sh
# Add a photo to the gallery: ./photo.sh photo.jpg "what the photo shows"
set -eu
root=$(dirname "$0")
page=$root/gallery/index.html
mark='<!-- photo.sh adds here -->'

fail() { echo "photo.sh: $1" >&2; exit 1; }

[ $# = 2 ] || fail 'usage: ./photo.sh photo.jpg "what the photo shows"'
[ -f "$1" ] || fail "no such photo: $1"
alt=$(printf %s "$2" | tr '\n' ' ' | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g; s/"/\&quot;/g')
[ -n "$(printf %s "$alt" | tr -d '[:space:]')" ] || fail 'the description is empty'
name=$(basename "$1")
name=${name%.*}
case $name in
    ''|*[!A-Za-z0-9_-]*) fail "rename the photo, only letters, digits, - and _ work: $name" ;;
esac
for file in "$name" "$name-368" "$name-480" "$name-700"; do
    [ ! -e "$root/assets/gallery/$file.webp" ] || fail "assets/gallery/$file.webp already exists"
done
[ "$(grep -cF "$mark" "$page")" = 1 ] || fail "gallery/index.html needs one line with $mark"

# Everything is made in here first, so a failure leaves the site as it was.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/photos"
photo=$tmp/photos/$name

# 900px is the long side of every photo in the gallery.
magick '-[0]' -auto-orient -resize '900x900>' -strip -quality 80 -define webp:method=6 "$photo.webp" < "$1"
width=$(magick identify -format %w "$photo.webp")
height=$(magick identify -format %h "$photo.webp")

url=/assets/gallery/$name
srcset=
for copy in 368:75 480:75 700:80; do
    w=${copy%:*}
    [ "$w" -lt "$width" ] || continue
    magick "$photo.webp" -resize "${w}x>" -strip -quality "${copy#*:}" -define webp:method=6 "$photo-$w.webp"
    srcset="$srcset$url-$w.webp ${w}w,
                    "
done

{
    sed "/$mark/,\$d" "$page"
    cat <<END
            <button class="gallery-item" type="button">
                <img src="$url.webp"
                    srcset="$srcset$url.webp ${width}w"
                    sizes="(min-width: 640px) 292px, calc(50vw - 24px)"
                    alt="$alt" width="$width" height="$height" loading="lazy" decoding="async">
            </button>
END
    sed -n "/$mark/,\$p" "$page"
} > "$tmp/index.html"

cp "$tmp/photos/"* "$root/assets/gallery/"
cat "$tmp/index.html" > "$page"
echo "added $name, ${width}x$height"
