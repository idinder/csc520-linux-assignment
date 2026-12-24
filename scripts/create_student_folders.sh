#!/bin/bash
# create_student_folders.sh - create one folder per group and one per student
# Input: ~/linux_assignment/student_list.txt, one student per line:
#        matric_number,group name        e.g.  A123456,Group 1

BASE="$HOME/linux_assignment"
INPUT="$BASE/student_list.txt"
OUTPUT="$BASE/student_submissions"
LOG="$BASE/logs/folder_creation.log"

# Stop with a clear message if the input cannot be read
if [ ! -f "$INPUT" ]; then
    echo "Error: input file not found: $INPUT" >&2
    exit 1
elif [ ! -r "$INPUT" ]; then
    echo "Error: no permission to read: $INPUT" >&2
    exit 1
fi

if ! mkdir -p "$OUTPUT" "$BASE/logs"; then
    echo "Error: could not create the output folders." >&2
    exit 1
fi

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$LOG"
}

# trim TEXT - remove spaces at the start and end
trim() {
    echo "$1" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//'
}

students=0
skipped=0
line_no=0
groups_created=()

log "Run started"

# "|| [ -n ... ]" also reads a last line that has no newline at the end
while IFS= read -r line || [ -n "$line" ]; do
    line_no=$((line_no + 1))
    line=${line%$'\r'}                      # remove Windows line ending

    # Skip blank lines
    if [ -z "$(trim "$line")" ]; then
        skipped=$((skipped + 1))
        continue
    fi

    # Split at the comma; anything after a second comma goes into "extra"
    IFS=',' read -r matric group extra <<< "$line"
    matric=$(trim "$matric")
    group=$(trim "$group")

    # Skip malformed lines: wrong field count or unexpected characters
    if [ -n "$extra" ] || [[ ! $matric =~ ^[A-Za-z]*[0-9]+$ ]] \
        || [[ ! $group =~ ^[A-Za-z0-9][A-Za-z0-9\ _-]*$ ]]; then
        echo "Skipped malformed line $line_no: $line"
        log "Skipped malformed line $line_no"
        skipped=$((skipped + 1))
        continue
    fi

    group=${group// /_}                     # Group 1 -> Group_1

    if [ ! -d "$OUTPUT/$group" ]; then
        if ! mkdir "$OUTPUT/$group"; then
            echo "Error: could not create group folder $group" >&2
            log "ERROR creating group folder $group"
            continue
        fi
        groups_created+=("$group")
        log "Created group folder: $group"
    fi

    if [ -d "$OUTPUT/$group/$matric" ]; then
        log "Already exists: $group/$matric"
    elif mkdir "$OUTPUT/$group/$matric"; then
        log "Created student folder: $group/$matric"
    else
        echo "Error: could not create $group/$matric" >&2
        log "ERROR creating student folder $group/$matric"
        continue
    fi
    students=$((students + 1))
done < "$INPUT"

log "Run finished: $students students, ${#groups_created[@]} new groups"

echo
echo "--- Summary ---"
echo "Total students processed: $students"
echo "Groups created:           ${#groups_created[@]}"
echo "Group names:              ${groups_created[*]:-none (they already existed)}"
echo "Lines skipped:            $skipped"
echo "Log file:                 $LOG"
