#!/bin/bash

# Build Ink Language Extension for Cursor from source
# This script clones the vscode-ink-language-tools repository and packages it as a VSIX file

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
REPO_URL="git@github.com:bemisguided/vscode-ink-language-tools.git"
REPO_NAME="vscode-ink-language-tools"
TEMP_DIR="/tmp/ink-extension-install"
CURSOR_EXTENSIONS_DIR="$HOME/.config/Cursor/User/extensions"

echo -e "${BLUE}=== Ink Language Extension Installer ===${NC}"
echo

# Check if git is available
if ! command -v git &> /dev/null; then
    echo -e "${RED}Error: git is not installed. Please install git first.${NC}"
    exit 1
fi

# Check if node is available
if ! command -v node &> /dev/null; then
    echo -e "${RED}Error: Node.js is not installed. Please install Node.js first.${NC}"
    exit 1
fi

# Check if npm is available
if ! command -v npm &> /dev/null; then
    echo -e "${RED}Error: npm is not installed. Please install npm first.${NC}"
    exit 1
fi

# Check if vsce is available, install if not
if ! command -v vsce &> /dev/null; then
    echo -e "${YELLOW}Installing vsce (VS Code Extension Manager)...${NC}"
    npm install -g @vscode/vsce
fi

# Store the original directory (where the script was executed from)
ORIGINAL_DIR=$(pwd)

# Create temporary directory
echo -e "${BLUE}Creating temporary directory...${NC}"
rm -rf "$TEMP_DIR"
mkdir -p "$TEMP_DIR"
pushd "$TEMP_DIR" > /dev/null

# Clone the repository
echo -e "${BLUE}Cloning repository...${NC}"
if git clone "$REPO_URL" "$REPO_NAME"; then
    echo -e "${GREEN}Repository cloned successfully!${NC}"
else
    echo -e "${RED}Failed to clone repository. Make sure you have SSH access to GitHub.${NC}"
    echo -e "${YELLOW}You can also try using HTTPS: https://github.com/bemisguided/vscode-ink-language-tools.git${NC}"
    exit 1
fi

pushd "$REPO_NAME" > /dev/null

# Check if package.json exists
if [ ! -f "package.json" ]; then
    echo -e "${RED}Error: package.json not found in repository.${NC}"
    exit 1
fi

# Install dependencies
echo -e "${BLUE}Installing dependencies...${NC}"
npm install

# Build the extension
echo -e "${BLUE}Building extension...${NC}"
npm run compile

# Package the extension
echo -e "${BLUE}Packaging extension...${NC}"
vsce package

# Find the generated VSIX file
VSIX_FILE=$(find . -name "*.vsix" | head -n 1)

if [ -z "$VSIX_FILE" ]; then
    echo -e "${RED}Error: No VSIX file was generated.${NC}"
    exit 1
fi

echo -e "${GREEN}Extension packaged as: $VSIX_FILE${NC}"

# Return to original directory (pop twice: once for repo, once for temp dir)
popd > /dev/null
popd > /dev/null

# Create build directory if it doesn't exist
BUILD_DIR="./build"
mkdir -p "$BUILD_DIR"

# Copy VSIX file to build directory
echo -e "${BLUE}Copying VSIX file to build directory...${NC}"
cp "$TEMP_DIR/$REPO_NAME/$VSIX_FILE" "$BUILD_DIR/"
BUILD_VSIX_FILE="$BUILD_DIR/$(basename "$VSIX_FILE")"
echo -e "${GREEN}Extension copied to: $BUILD_VSIX_FILE${NC}"

# Clean up temporary files
echo -e "${BLUE}Cleaning up temporary files...${NC}"
rm -rf "$TEMP_DIR"

echo
echo -e "${GREEN}=== Build Complete! ===${NC}"
echo -e "${BLUE}The Ink language extension has been built and packaged.${NC}"
echo -e "${YELLOW}To install the extension:${NC}"
echo -e "  1. Open Cursor"
echo -e "  2. Press Ctrl+Shift+X to open Extensions panel"
echo -e "  3. Click the '...' menu (three dots) in the Extensions panel"
echo -e "  4. Select 'Install from VSIX...'"
echo -e "  5. Navigate to: $BUILD_VSIX_FILE"
echo -e "  6. Select the VSIX file and install"
echo -e "  7. Restart Cursor to activate the extension"
