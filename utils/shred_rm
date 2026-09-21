#!/bin/bash

shred_rm() {
    for target in "$@"
    do
        if [ -d "$target" ]; then
            # Find and shred files, then delete empty directories
            find "$target" -type f -print -exec /opt/homebrew/bin/shred -fzu -n 10 {} \;
            find "$target" -depth -type d -exec rmdir {} \; 2>/dev/null
        elif [ -f "$target" ]; then
            # Shred individual files
            # echo "Shredding file: $target"
            /opt/homebrew/bin/shred -fzu -n 10 "$target"
        else
            echo "shred_rm: $target: No such file or directory"
        fi
    done
}

# Call shred_rm with all arguments passed to the script
shred_rm "$@"
