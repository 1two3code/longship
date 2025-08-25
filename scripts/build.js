#!/usr/bin/env node

const fs = require('fs-extra');
const path = require('path');
const { execSync } = require('child_process');

// Configuration
const BUILD_DIR = 'build';
const OUTPUT_DIR = path.join(BUILD_DIR, 'output');
const APP_DIR = 'src/app';
const GAME_DIR = 'src/game';
const INK_DIR = 'src/ink/stories';

async function build() {
    console.log('🏗️  Building Longship project...');

    try {
        // Create build directories
        console.log('📁 Creating build directories...');
        await fs.ensureDir(BUILD_DIR);
        await fs.ensureDir(OUTPUT_DIR);

        // Compile stories first
        console.log('📚 Compiling Ink stories...');
        await compileStories();

        // Copy app files to build directory
        console.log('📋 Copying app files...');
        await fs.copy(APP_DIR, BUILD_DIR);
        await fs.copy(GAME_DIR, BUILD_DIR);

        console.log('✅ Build complete!');
        console.log('');
        console.log(`📁 Build directory: ${BUILD_DIR}`);
        console.log(`📚 Compiled stories: ${OUTPUT_DIR}`);
        console.log(`🎮 Web player: ${BUILD_DIR}/index.html`);
        console.log('');
        console.log('🚀 To serve the build:');
        console.log('   cd build');
        console.log('   serve .');
        console.log('');

        // List compiled files
        const files = await fs.readdir(OUTPUT_DIR);
        const jsonFiles = files.filter(file => file.endsWith('.json'));
        if (jsonFiles.length > 0) {
            console.log('📋 Available files:');
            jsonFiles.forEach(file => {
                console.log(`   ${file}`);
            });
        } else {
            console.log('📋 No .json files found');
        }

    } catch (error) {
        console.error('❌ Build failed:', error.message);
        process.exit(1);
    }
}

async function compileStories() {
    const inkFiles = await findInkFiles(INK_DIR);
    
    for (const inkFile of inkFiles) {
        try {
            console.log(`   Compiling ${path.basename(inkFile)}...`);
            await compileInkFile(inkFile);
            console.log(`   ✓ Successfully compiled ${path.basename(inkFile)}`);
        } catch (error) {
            console.log(`   ✗ Failed to compile ${path.basename(inkFile)}: ${error.message}`);
        }
    }
}

async function findInkFiles(dir) {
    const files = [];
    
    async function scanDirectory(currentDir) {
        const items = await fs.readdir(currentDir);
        
        for (const item of items) {
            const fullPath = path.join(currentDir, item);
            const stat = await fs.stat(fullPath);
            
            if (stat.isDirectory()) {
                await scanDirectory(fullPath);
            } else if (item.endsWith('.ink')) {
                files.push(fullPath);
            }
        }
    }
    
    await scanDirectory(dir);
    return files;
}

async function compileInkFile(inkFilePath) {
    try {
        // Determine output filename
        const relativePath = path.relative(INK_DIR, inkFilePath);
        const outputPath = path.join(OUTPUT_DIR, relativePath.replace('.ink', '.json'));
        
        // Ensure output directory exists
        await fs.ensureDir(path.dirname(outputPath));
        
        // Use inklecate to compile the file
        const inklecatePath = path.join(__dirname, '../bin/inklecate');
        const command = `"${inklecatePath}" -o "${outputPath}" "${inkFilePath}"`;
        execSync(command, { stdio: 'inherit' });
        
    } catch (error) {
        throw new Error(`Compilation error: ${error.message}`);
    }
}

// Run the build if this script is executed directly
if (require.main === module) {
    build();
}

module.exports = { build, compileStories, compileInkFile };
