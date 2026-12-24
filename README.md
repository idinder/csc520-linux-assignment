# CSC520 Individual Assignment: Linux Command

Name: FATHI 'IZZUDDIN BIN MOHAMAD AZHAR
Matric no.: 2025471384

## Scripts

| Script | What it does |
| --- | --- |
| `scripts/system_info.sh` | Shows the date, disk usage, memory usage and top five processes, and saves a copy to `logs/` |
| `scripts/file_organizer.sh` | Sorts the files in `documents/` into `Documents/` and `Others/` |
| `scripts/create_student_folders.sh` | Creates group and student folders from `student_list.txt` |

## Requirements

Linux with Bash. `tree` is needed only to view the results: `sudo apt install tree`

## Setup

The scripts expect the project to be at `~/linux_assignment`.

```bash
git clone https://github.com/idinder/csc520-linux-assignment.git ~/linux_assignment
cd ~/linux_assignment
mkdir -p documents logs backup
chmod +x scripts/*.sh
```

To show your own name in the welcome message, edit `STUDENT_NAME` at the top of `scripts/system_info.sh`.

## Run

```bash
./scripts/system_info.sh
./scripts/file_organizer.sh
./scripts/create_student_folders.sh
tree student_submissions
```

`file_organizer.sh` needs some `.txt`, `.md`, `.pdf`, `.csv` or `.conf` files in `documents/` to have something to move.

## Format of student_list.txt

One student per line: matric number, comma, group name.

```
A123456,Group 1
C345678,Group 2
```

Blank and malformed lines are skipped. Spaces in group names become underscores.

## Logs

- `logs/system_log_YYYYMMDD.log`
- `logs/folder_creation.log`
