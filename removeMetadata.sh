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
    # Remove everything up to and including the Summary line (and the blank line after it)
    awk '
        /^Summary:/ {found=1; next} 
        found && NF==0 {found=2; next} 
        found==2 {print}
    ' "$file" > "$file.tmp" && mv "$file.tmp" "$file"

    echo "Processed: $file"
done