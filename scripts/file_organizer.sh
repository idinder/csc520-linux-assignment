#!/bin/bash
# file_organizer.sh - sort the files in documents/ by extension
# Only documents/ is searched, so student_list.txt (needed in Part D)
# and the files in backup/ stay where they are.

BASE="$HOME/linux_assignment"
SOURCE="$BASE/documents"

if [ ! -d "$SOURCE" ]; then
    echo "Error: $SOURCE does not exist." >&2
    exit 1
fi

mkdir -p "$BASE/Images" "$BASE/Documents" "$BASE/Others"

docs_count=0
others_count=0
skipped_count=0

# move_file FILE FOLDER - move one file without overwriting an existing one
move_file() {
    local name
    name=$(basename "$1")
    if [ -e "$BASE/$2/$name" ]; then
        echo "Skipped: $name (already in $2/)"
        skipped_count=$((skipped_count + 1))
        return 1
    fi
    mv "$1" "$BASE/$2/" && echo "Moved: $name -> $2/"
}

for file in "$SOURCE"/*; do
    [ -f "$file" ] || continue              # ignore folders and empty matches
    case "$file" in
        *.txt|*.md|*.pdf) move_file "$file" Documents && docs_count=$((docs_count + 1)) ;;
        *.csv|*.conf)     move_file "$file" Others && others_count=$((others_count + 1)) ;;
    esac
done

echo
echo "--- Summary ---"
echo "Moved to Documents/: $docs_count"
echo "Moved to Others/:    $others_count"
echo "Skipped:             $skipped_count"
echo "Total files moved:   $((docs_count + others_count))"
