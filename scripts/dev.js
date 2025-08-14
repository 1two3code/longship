#!/usr/bin/env node

const { spawn } = require('child_process');
const { build } = require('./build.js');

async function startDevServer() {
    console.log('🚀 Starting Longship development server...');

    try {
        // Build the project first
        console.log('🏗️  Building project...');
        await build();

        // Check for available HTTP servers
        const servers = [
            { name: 'serve', command: 'serve', args: ['.'], port: 3000 },
            { name: 'python3', command: 'python3', args: ['-m', 'http.server', '8080'], port: 8080 },
            { name: 'php', command: 'php', args: ['-S', 'localhost:8080'], port: 8080 }
        ];

        let serverFound = false;

        for (const server of servers) {
            try {
                // Check if command exists
                await new Promise((resolve, reject) => {
                    const check = spawn('which', [server.command], { stdio: 'ignore' });
                    check.on('close', (code) => {
                        if (code === 0) {
                            resolve();
                        } else {
                            reject();
                        }
                    });
                });

                // Start the server
                console.log(`🌐 Starting development server with '${server.name}'...`);
                console.log(`📖 Open http://localhost:${server.port} in your browser`);
                console.log('🛑 Press Ctrl+C to stop the server');
                console.log('');

                const child = spawn(server.command, server.args, {
                    cwd: 'build',
                    stdio: 'inherit'
                });

                child.on('error', (error) => {
                    console.error(`❌ Failed to start ${server.name}:`, error.message);
                });

                child.on('close', (code) => {
                    console.log(`\n🛑 ${server.name} server stopped (code: ${code})`);
                });

                serverFound = true;
                break;

            } catch (error) {
                // Continue to next server
                continue;
            }
        }

        if (!serverFound) {
            console.log('❌ No suitable HTTP server found.');
            console.log('Please install one of:');
            console.log('  - serve: npm install -g serve');
            console.log('  - Python 3: python3 -m http.server 8080');
            console.log('  - PHP: php -S localhost:8080');
            console.log('');
            console.log('Or manually serve the build directory:');
            console.log('  cd build && serve .');
        }

    } catch (error) {
        console.error('❌ Development server failed:', error.message);
        process.exit(1);
    }
}

// Run the dev server if this script is executed directly
if (require.main === module) {
    startDevServer();
}

module.exports = { startDevServer };
