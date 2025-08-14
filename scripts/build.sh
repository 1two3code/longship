#!/bin/bash

# Build Script for Longship Project
# This script compiles Ink stories and prepares the build directory

set -e  # Exit on any error

# Configuration
BUILD_DIR="build"
OUTPUT_DIR="$BUILD_DIR/output"
WEB_PLAYER_DIR="web_player"
STORY_DIR="stories"

echo "🏗️  Building Longship project..."

# Create build directories
echo "📁 Creating build directories..."
mkdir -p "$BUILD_DIR"
mkdir -p "$OUTPUT_DIR"

# Copy web player files to build directory
echo "📋 Copying web player files..."
cp -r "$WEB_PLAYER_DIR"/* "$BUILD_DIR/"

# Compile stories
echo "📚 Compiling Ink stories..."
./scripts/compile_stories.sh

# Create a simple index.html in the build root for easy access
echo "🔗 Creating build index..."
cat > "$BUILD_DIR/index.html" << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Longship - Build Directory</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background: #f5f5f5;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #2c3e50;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
        }
        .section {
            margin: 20px 0;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 5px;
        }
        .file-list {
            background: #e9ecef;
            padding: 10px;
            border-radius: 5px;
            font-family: monospace;
        }
        .link {
            color: #3498db;
            text-decoration: none;
        }
        .link:hover {
            text-decoration: underline;
        }
        .success {
            color: #27ae60;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚢 Longship Build Directory</h1>
        
        <div class="section">
            <h2>🎮 Web Player</h2>
            <p>Click here to open the interactive story player:</p>
            <a href="index.html" class="link">📖 Open Story Player</a>
        </div>
        
        <div class="section">
            <h2>📚 Compiled Stories</h2>
            <p>Available story files in the output directory:</p>
            <div class="file-list" id="story-files">
                Loading...
            </div>
        </div>
        
        <div class="section">
            <h2>🔧 Development</h2>
            <p>To recompile stories, run:</p>
            <div class="file-list">cd scripts && ./build.sh</div>
        </div>
    </div>
    
    <script>
        // List compiled story files
        fetch('output/')
            .then(response => response.text())
            .then(html => {
                const parser = new DOMParser();
                const doc = parser.parseFromString(html, 'text/html');
                const links = doc.querySelectorAll('a[href$=".json"]');
                const fileList = document.getElementById('story-files');
                
                if (links.length > 0) {
                    const files = Array.from(links).map(link => link.href.split('/').pop());
                    fileList.innerHTML = files.map(file => 
                        `<div>📄 <a href="output/${file}" class="link">${file}</a></div>`
                    ).join('');
                } else {
                    fileList.innerHTML = '<div class="success">No compiled stories found. Run the build script first.</div>';
                }
            })
            .catch(error => {
                document.getElementById('story-files').innerHTML = 
                    '<div>Error loading file list. Make sure you\'re serving this directory with a web server.</div>';
            });
    </script>
</body>
</html>
EOF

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
ls -la "$OUTPUT_DIR"/*.json 2>/dev/null || echo "No .json files found"
