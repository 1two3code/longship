#!/bin/bash

# Compile Ink Stories to JSON
# This script compiles .ink files to .json files for use with the web player

INKLECATE_PATH=""
STORY_DIR="stories"
OUTPUT_DIR="build/output"

# Try to find inklecate
if command -v inklecate &> /dev/null; then
    INKLECATE_PATH="inklecate"
elif [ -f "../bin/inklecate" ]; then
    INKLECATE_PATH="../bin/inklecate"
elif [ -f "./bin/inklecate" ]; then
    INKLECATE_PATH="./bin/inklecate"
else
    echo "Error: inklecate not found. Please install it or place it in the bin/ directory."
    echo "You can download it from: https://github.com/inkle/ink/releases"
    exit 1
fi

echo "Using inklecate: $INKLECATE_PATH"
echo "Compiling stories from: $STORY_DIR"
echo "Output directory: $OUTPUT_DIR"

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Compile all .ink files
for ink_file in "$STORY_DIR"/*.ink; do
    if [ -f "$ink_file" ]; then
        filename=$(basename "$ink_file" .ink)
        output_file="$OUTPUT_DIR/${filename}.json"
        
        echo "Compiling $filename.ink..."
        
        if "$INKLECATE_PATH" -o "$output_file" "$ink_file"; then
            echo "✓ Successfully compiled $filename.ink to $output_file"
        else
            echo "✗ Failed to compile $filename.ink"
        fi
    fi
done

echo ""
echo "Compilation complete! You can now load the .json files in the web player."
echo "Available files:"
ls -la "$OUTPUT_DIR"/*.json 2>/dev/null || echo "No .json files found"
