#!/usr/bin/env bash
# ===========================================================================
# rename_wallpapers.sh — renumber every wallpaper after its folder name
#
# Run from inside Wallpapers/ (it works on the subfolders of the current
# directory): ./rename_wallpapers.sh
# Each .jpg/.jpeg/.png in a subfolder becomes "<folder> - NN.<ext>"
# (e.g. "4k - 01.jpg"), numbered from 01 in glob order, with the extension
# lowercased. Every file is renumbered, so check `git status` afterwards.
#   mv -i   asks before overwriting a file that already has the new name
#   set -e  stops at the first failed command
# ===========================================================================

set -e

# One pass per subfolder; the count restarts at 1 in each
for dir in */; do
    [ -d "$dir" ] || continue  # skip if not a directory
    folder_name=$(basename "$dir")
    count=1

    # nullglob: a pattern with no matches expands to nothing
    shopt -s nullglob
    for file in "$dir"*.[jJ][pP][gG] "$dir"*.[jJ][pP][eE][gG] "$dir"*.[pP][nN][gG]; do
        [ -f "$file" ] || continue
        ext="${file##*.}"
        new_name="${dir}${folder_name} - $(printf "%02d" $count).${ext,,}"  # lowercase extension
        mv -i "$file" "$new_name"
        count=$((count + 1))
    done
done
