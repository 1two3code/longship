# Longship - Interactive Narrative Project

An interactive storytelling project built with Ink, featuring branching narratives, character management, item systems, and dynamic stat tracking.

## Project Structure

```
longship/
├── stories/           # Main narrative files
│   ├── main.ink      # Primary story with branching paths
│   ├── characters/   # Character-specific story content
│   ├── locations/    # Location-based story segments
│   └── events/       # Special event sequences
├── definitions/       # Game system definitions
│   ├── characters.ink # Character stats and properties
│   ├── items.ink     # Item definitions and effects
│   ├── stats.ink     # Stat system and calculations
│   └── effects.ink   # Status effects and modifiers
├── scripts/          # Build and utility scripts
├── docs/            # Documentation and design notes
└── examples/        # Example story implementations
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
2. Compile stories: `inklecate stories/main.ink -o output/main.json`
3. Run the story in your preferred Ink runtime

## Development

- Use `inkc` to compile `.ink` files to `.json` for runtime
- Test story logic with the Ink compiler's built-in testing
- Maintain character and item definitions in separate files for modularity
- Use Ink's variable system for persistent state management

## Story Design

This project supports:
- Multiple story threads and character arcs
- Dynamic content based on player choices and character stats
- Item-based story progression and puzzle solving
- Character relationship development
- Environmental storytelling through location-based content
