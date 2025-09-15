#!/bin/bash
# DotKeeper : so i can copy ME-dotfiles 

BACKUP_DIR="$HOME/dotkeeper_backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
DEST_DIR="$BACKUP_DIR/$TIMESTAMP"

mkdir -p "$DEST_DIR"

echo "Listing all dotfiles in home directory..."
FILES=()
COUNTER=1

while IFS= read -r file; do
    FILES+=("$file")
    echo "$COUNTER) $file"
    ((COUNTER++))
done < <(find "$HOME" -maxdepth 1 -name ".*" ! -name "." ! -name "..")

echo
echo "Enter numbers separated by space (e.g., 1 3 5):"
read -r SELECTION

for num in $SELECTION; do
    index=$((num-1))
    if [[ $index -ge 0 && $index -lt ${#FILES[@]} ]]; then
        SRC="${FILES[$index]}"
        BASENAME=$(basename "$SRC")
        DEST="$DEST_DIR/$BASENAME"

        # chk-dir
        if [ -d "$SRC" ]; then
            mkdir -p "$DEST"
            cp -r "$SRC"/. "$DEST"/
        else
            cp "$SRC" "$DEST"
        fi

        if [ -e "$DEST" ]; then
            echo "Backed up: $SRC -> $DEST"
        else
            echo "Failed to backup: $SRC"
        fi
    else
        echo "Invalid selection: $num"
    fi
done

echo
echo "Backup completed!"
echo "Selected dotfiles saved in: $DEST_DIR"
