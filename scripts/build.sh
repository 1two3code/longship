#!/bin/bash

# Build Script for Longship Project
# This script compiles Ink stories and prepares the build directory

set -e  # Exit on any error

# Configuration
BUILD_DIR="build"
OUTPUT_DIR="$BUILD_DIR/output"
APP_DIR="src/app"
JS_DIR="src/js"
INK_DIR="src/ink"

echo "🏗️  Building Longship project..."

# Create build directories
echo "📁 Creating build directories..."
mkdir -p "$BUILD_DIR"
mkdir -p "$OUTPUT_DIR"

# Compile stories first
echo "📚 Compiling Ink stories..."
./scripts/compile_stories.sh

# Copy web player files to build directory
echo "📋 Copying web player files..."
cp -r "$APP_DIR"/* "$BUILD_DIR/"
cp -r "$JS_DIR"/* "$BUILD_DIR/"

echo "✅ Build complete!"
echo ""
echo "📁 Build directory: $BUILD_DIR"
echo "📚 Compiled stories: $OUTPUT_DIR"
echo "🎮 Web player: $BUILD_DIR/index.html"
echo ""
echo "🚀 To serve the build:"
echo "   cd $BUILD_DIR"
echo "   serve ."
echo ""
echo "📋 Available files:"
ls "$OUTPUT_DIR"/*.json 2>/dev/null || echo "No .json files found"
