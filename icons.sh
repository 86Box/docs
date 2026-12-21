#!/bin/sh

# Check for repository path.
if [ -z "$1" ]
then
	echo Specify 86Box repository path. ImageMagick is required.
	exit 1
fi
if [ ! -d "$1/src/qt/icons" ]
then
	echo "$1 is not an 86Box repository."
	exit 1
fi

# Must run from the root of the docs repository.
dest=usage/images
if [ ! -d "$dest" ]
then
	echo Run this script from the root of the docs repository.
	exit 1
fi

# Determine the ImageMagick executable.
if convert -version 2>&1 | grep -q ImageMagick
then
	im() { convert "$@"; }
else
	if magick -version >/dev/null 2>&1
	then
		magick=magick
	else
		magick=$(ls -d /c/Program\ Files/ImageMagick-*/magick.exe 2>/dev/null | tail -n 1)
		if ! "$magick" -version >/dev/null 2>&1
		then
			echo ImageMagick not found.
			exit 2
		fi
	fi
	im() { "$magick" convert "$@"; }
fi

# Output the file name and a hash of the decoded pixels for each image, such that
# differences in PNG encoding or in the color of transparent pixels don't matter.
hash_pixels() {
	im "$@" -background none -alpha background -colorspace sRGB -type TrueColorAlpha -format '%f %#\n' info: | tr -d '\r'
}

# Work on a temporary directory. This is a relative path on purpose, as MSYS2
# may not correctly convert an absolute one containing ImageMagick escapes.
tmp=$(mktemp -d icons.XXXXXX) || exit 3
trap 'rm -rf "$tmp"' EXIT
trap 'exit 130' HUP INT TERM

# List icons, skipping unnecessary ones. *_small and overlay_* are the parts 86Box
# composes its media menu icons from, not to be confused with our own _small icons.
set -- "$1/src/qt/icons/"*.ico
for i in "$@"
do
	shift
	case ${i##*/} in
		86Box-gra*|86Box-[ry]*|*active*|*disabled*|*mute*|*_small.ico|overlay_*) ;;
		*) set -- "$@" "$i"; echo "${i##*/}" >> "$tmp/icons.txt" ;;
	esac
done
if [ ! -s "$tmp/icons.txt" ]
then
	echo No icons found.
	exit 1
fi

# Convert all sizes of all icons to PNG. Icons which fail to convert are reported below.
im "$@" -set filename:out '%t-%wx%h' "$tmp/%[filename:out].png"

# Hash new and existing icons.
hash_pixels "$tmp"/*.png > "$tmp/new.txt"
hash_pixels "$dest"/*.png > "$tmp/old.txt"
if [ ! -s "$tmp/new.txt" ] || [ ! -s "$tmp/old.txt" ]
then
	echo Could not read the converted or existing icons.
	exit 3
fi

# Get small and big icons in order of size preference, then determine what to do with each one.
awk '
	function check(name, sizes,    i, n, size, file) {
		known[name ".png"] = 1
		n = split(sizes, size, " ")
		for (i = 1; i <= n; i++) {
			file = icon "-" size[i] "x" size[i] ".png"
			if (file in new) {
				if (!((name ".png") in old))
					print "Added", name ".png", file
				else if (old[name ".png"] != new[file])
					print "Updated", name ".png", file
				return
			}
		}
		print "Failed", name ".png", "-"
	}
	FILENAME ~ /new.txt$/ { new[$1] = $2; next }
	FILENAME ~ /old.txt$/ { old[$1] = $2; next }
	{
		icon = $1
		sub(/\.ico$/, "", icon)
		name = icon
		sub(/-green$/, "", name)
		check(name, "32 64 128 256 8")
		check(name "_small", "16 32 64 128 256 8")
	}
	END {
		for (name in old)
			if (!(name in known))
				print "Orphaned", name, "-"
	}
' "$tmp/new.txt" "$tmp/old.txt" "$tmp/icons.txt" | sort > "$tmp/actions.txt"

# Copy only the icons which are new or have different pixels.
while read -r action name file
do
	case $action in
		Added|Updated) cp "$tmp/$file" "$dest/$name" || exit 3; echo "$action: $name" ;;
		Failed) echo "Could not convert, left as is: $name" ;;
		Orphaned) echo "No longer in 86Box, left as is: $name" ;;
	esac
done < "$tmp/actions.txt"
echo "$(grep -c '^Added' "$tmp/actions.txt") added, $(grep -c '^Updated' "$tmp/actions.txt") updated."
