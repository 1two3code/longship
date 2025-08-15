# Longship Architecture

## System Overview
Longship consists of two main components:
1. **Narrative Content** (`.ink` files + JSON entities)
2. **Test Bed Application** (`src/app/`)

## Content Structure

### Ink Stories (`.ink` files)
- **Location**: `src/ink/` directory
- **Purpose**: Define branching narratives, dialogs, and story logic
- **Integration**: Compiled and executed by the test bed
- **Features**: Support for external functions to access entity data

### Entity System (JSON + Assets)
- **Location**: `src/entities/` (to be created)
- **Structure**: JSON files defining game objects
- **Types**: Characters, Items, Locations, Effects
- **Assets**: Images, audio, etc. referenced by entities
- **Integration**: Accessible via Ink external functions

## Test Bed Application (`src/app/`)

### Core Components
- **Story Engine**: Ink story execution and state management
- **Entity Manager**: Load and manage JSON entity definitions
- **UI System**: Display story content and entity assets
- **State Management**: Track game state, player choices, variables

### Key Features
- **Story Execution**: Run compiled Ink stories
- **Entity Display**: Show character images, item descriptions, etc.
- **Choice Interface**: Present player options and handle selections
- **Random Encounters**: Support for chance-based story elements
- **Entity Browser**: List and inspect all defined entities
- **State Persistence**: Save/load story progress

## Data Flow
1. Ink story requests entity data via external functions
2. Test bed loads relevant JSON entities and assets
3. UI updates to display current story state and entities
4. Player makes choices, story progresses
5. State updates trigger new entity displays

## Technical Stack
- **Frontend**: HTML/CSS/JavaScript (current setup)
- **Story Engine**: Ink.js for story execution
- **Data**: JSON for entity definitions
- **Assets**: Images, audio files
- **Build**: Node.js toolchain (package.json present)
