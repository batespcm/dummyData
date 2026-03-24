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
    dir=$(dirname "$file")
    filename=$(basename "$file")
    extension="${filename##*.}"
    name="${filename%.*}"

    # Remove everything from first " - " to last " - "
    new_name=$(echo "$name" | sed -E 's/ - .* - / /')

    # Trim any trailing/leading whitespace
    new_name=$(echo "$new_name" | sed -E 's/^ +| +$//g')

    new_file="$dir/$new_name.$extension"

    mv "$file" "$new_file"
    echo "Renamed: $file -> $new_file"
done