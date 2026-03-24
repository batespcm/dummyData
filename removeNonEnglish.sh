#!/usr/bin/env bash

# Check argument
if [ -z "$1" ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

DIR="$1"

# Validate directory
if [ ! -d "$DIR" ]; then
    echo "Error: '$DIR' is not a valid directory"
    exit 1
fi

# Process files
find "$DIR" -type f -name "*.txt" | while read -r file; do
    if ! grep -q "Language: English" "$file"; then
        rm "$file"
        echo "Deleted: $file"
    fi
done