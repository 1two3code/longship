# Entity System Guide

## Overview
The entity system provides a way to define game objects (characters, items, locations, effects) in JSON format that can be referenced and displayed during Ink story execution.

## Entity Types

### Character Entities
```json
{
  "id": "merchant_aldric",
  "type": "character",
  "name": "Aldric the Merchant",
  "description": "A weathered trader with kind eyes",
  "image": "assets/characters/aldric.png",
  "traits": ["friendly", "knowledgeable"],
  "dialogue_style": "formal"
}
```

### Item Entities
```json
{
  "id": "sword_ancient",
  "type": "item",
  "name": "Ancient Sword",
  "description": "A blade of forgotten craftsmanship",
  "image": "assets/items/ancient_sword.png",
  "properties": {
    "damage": 15,
    "durability": 100
  }
}
```

### Location Entities
```json
{
  "id": "tavern_rusty_anchor",
  "type": "location",
  "name": "The Rusty Anchor",
  "description": "A cozy harbor tavern",
  "image": "assets/locations/tavern.png",
  "atmosphere": "warm",
  "available_actions": ["drink", "gossip", "sleep"]
}
```

## Ink Integration

### External Functions
Ink stories can access entity data using external functions:

```ink
~ external get_character(id)
~ external get_item(id)
~ external get_location(id)
~ external display_entity(id)
```

### Usage in Stories
```ink
* [Ask about the sword]
    ~ temp character = get_character("merchant_aldric")
    ~ display_entity("merchant_aldric")
    "Ah, the ancient sword!" {character.name} says, examining the blade.
    "This is no ordinary weapon..."
```

## Asset Management
- **Images**: Store in `src/assets/` with subdirectories by type
- **Audio**: Future support for character voices, ambient sounds
- **References**: Entity JSON files reference assets by relative path

## Test Bed Integration
- Entity loader scans `src/entities/` directory
- Assets are preloaded for smooth story execution
- UI displays entity images when story context changes
- Entity browser shows all available entities for reference
