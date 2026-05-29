#!/bin/bash

# cbr2cbz.sh - Converts .cbr files to .cbz files
# Usage: ./cbr2cbz.sh

if ! command -v unrar &> /dev/null || ! command -v zip &> /dev/null; then
    echo "Error: unrar and zip are required."
    exit 1
fi

for f in *.cbr; do
    [ -e "$f" ] || continue
    
    filename=$(basename "$f")
    base="${filename%.cbr}"
    
    echo "Converting: $f"
    
    # Create a unique temporary directory
    tmp_dir="tmp_$(date +%s)_$base"
    mkdir -p "$tmp_dir"
    
    # Extract RAR contents
    unrar x "$f" "$tmp_dir/" > /dev/null
    
    # Pack into ZIP
    (cd "$tmp_dir" && zip -r "../$base.cbz" .) > /dev/null
    
    # Cleanup temporary directory
    rm -rf "$tmp_dir"
    
    echo "Finished: $base.cbz"
done

echo "All conversions complete."
