# Longship - Interactive Narrative Project

An interactive storytelling project built with Ink, featuring branching narratives, character management, item systems, and dynamic stat tracking.

## Project Structure

```
longship/
├── stories/           # Main narrative files
│   └── main.ink      # Primary story with branching paths
├── definitions/       # Game system definitions
│   ├── characters_simple.ink # Character stats and properties
│   ├── items_minimal.ink     # Item definitions and effects
│   ├── stats_minimal.ink     # Stat system and calculations
│   └── effects_minimal.ink   # Status effects and modifiers
├── scripts/          # Build and utility scripts
├── docs/            # Documentation and design notes
├── output/          # Compiled story files
└── web_player/      # Web-based story player
```

## Features

- **Branching Narratives**: Complex story paths with player choices
- **Character System**: Detailed character stats, relationships, and development
- **Item Management**: Interactive items with properties and effects
- **Dynamic Stats**: Real-time stat tracking and modifications
- **Effect System**: Status effects, buffs, debuffs, and temporary modifications
- **State Persistence**: Save/load system for story progress

## Getting Started

1. Install the Ink compiler: https://github.com/inkle/ink
2. Use the build script: `.\scripts\build.ps1 build-all`
3. Open `web_player/index.html` to play the story in your browser
4. Or use the compiled JSON with any Ink runtime

## Development

- Use `.\scripts\build.ps1 build-all` to compile all stories
- Use `.\scripts\build.ps1 test-story stories/main.ink` to validate a story
- Use `.\scripts\build.ps1 status` to check project status
- Maintain character and item definitions in separate files for modularity
- Use Ink's variable system for persistent state management

## Story Design

This project supports:
- Multiple story threads and character arcs
- Dynamic content based on player choices and character stats
- Item-based story progression and puzzle solving
- Character relationship development
- Environmental storytelling through location-based content
