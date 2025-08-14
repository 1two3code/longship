# Ink Narrative System Guide - Longship Project

This guide explains how to use the Ink narrative scripting language in the Longship interactive narrative project.

## Table of Contents

1. [Getting Started](#getting-started)
2. [Project Structure](#project-structure)
3. [Core Systems](#core-systems)
4. [Writing Stories](#writing-stories)
5. [Character System](#character-system)
6. [Item System](#item-system)
7. [Stats System](#stats-system)
8. [Effects System](#effects-system)
9. [Advanced Features](#advanced-features)
10. [Best Practices](#best-practices)

## Getting Started

### Prerequisites
- Install the Ink compiler: https://github.com/inkle/ink/releases
- **Note**: The npm package "ink" is NOT the inkle/ink compiler!
- Download the official inklecate compiler from the releases page

### Building the Project
```powershell
# Build the main story
.\scripts\build.ps1

# Check project status
.\scripts\build.ps1 status

# Clean output files
.\scripts\build.ps1 clean
```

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

## Core Systems

### 1. Character System
The character system manages player stats, relationships, and development.

**Key Variables:**
- `player_strength`, `player_agility`, `player_intelligence`, etc.
- `player_experience`, `player_level`
- `relationship_captain`, `relationship_crew`, `relationship_townsfolk`

**Key Functions:**
- `create_character(name, background)` - Create a new character
- `modify_stat(stat_name, amount)` - Modify character stats
- `gain_experience(amount)` - Award experience points

**Example Usage:**
```ink
~ stat_name = "strength"
~ amount = 2
-> modify_stat

~ amount = 25
-> gain_experience

~ player_name = "Adventurer"
~ player_background = "sailor"
-> create_character
```

### 2. Item System
The item system handles equipment, consumables, and interactive objects.

**Item Types:**
- Weapons: `create_weapon(name, damage, durability, requirements)`
- Armor: `create_armor(name, protection, weight, requirements)`
- Tools: `create_tool(name, effectiveness, requirements)`
- Consumables: `create_consumable(name, effects, duration)`
- Treasures: `create_treasure(name, value, description)`
- Documents: `create_document(name, content, requirements)`

**Key Functions:**
- `add_item(item_name)` - Add item to inventory
- `remove_item(item_name)` - Remove item from inventory
- `use_item(item_name)` - Use an item
- `inspect_item(item_name)` - Examine an item

**Example Usage:**
```ink
~ item_name = "Cutlass"
-> add_item

~ item_name = "Health Potion"
-> use_item

~ item_name = "Compass"
-> check_item
```

### 3. Stats System
The stats system provides stat-based story outcomes and skill checks.

**Key Functions:**
- `make_skill_check(stat_name, difficulty)` - Perform a skill check
- `get_strength_outcome()`, `get_agility_outcome()`, etc. - Get stat-based outcomes
- `calculate_effective_stat(base_stat, modifiers)` - Calculate modified stats

**Example Usage:**
```ink
~ stat_name = "strength"
~ difficulty = 12
-> make_skill_check

{strength_check_result:
    You easily lift the heavy crate.
    ~ amount = 15
    -> gain_experience
- else:
    You struggle with the heavy crate.
    ~ amount = 5
    -> gain_experience
}
```

### 4. Effects System
The effects system manages temporary stat modifications and status effects.

**Effect Types:**
- Buffs: Positive stat modifications
- Debuffs: Negative stat modifications
- Environmental: Location-based effects
- Combat: Battle-related effects

**Key Functions:**
- `apply_effect(effect_name, duration, stat_modifiers, description)`
- `remove_effect(effect_name)`
- `stack_effect(effect_name)`

**Example Usage:**
```ink
~ effect_name = "Well Rested"
~ effect_type = "buff"
~ duration = 20
-> apply_effect

~ effect_name = "storm"
~ effect_type = "environmental"
~ duration = 10
-> apply_effect
```

## Writing Stories

### Basic Story Structure
```ink
=== STORY_SECTION ===
    This is the story text.
    
    * [Choice 1]
        This happens if choice 1 is selected.
        -> NEXT_SECTION
    * [Choice 2]
        This happens if choice 2 is selected.
        -> NEXT_SECTION

=== NEXT_SECTION ===
    Continue the story here.
```

### Including Other Files
```ink
INCLUDE definitions/characters.ink
INCLUDE stories/characters/player.ink
```

### Using Variables
```ink
VAR player_name = ""
VAR story_progress = 0

{player_name == "":
    What is your name?
    * [Enter name]
        {player_name = "Adventurer"}
- else:
    Welcome back, {player_name}!
}
```

### Conditional Content
```ink
{player_level >= 3:
    You have access to advanced content.
- else:
    You need more experience for this.
}
```

## Character System

### Character Creation
```ink
=== CHARACTER_CREATION ===
    What is your background?
    
    * [Sailor]
        ~ player_background = "sailor"
        -> create_character
        You have experience with ships and the sea.
    * [Merchant]
        ~ player_background = "merchant"
        -> create_character
        You are skilled in trade and negotiation.
```

### Character Development
```ink
=== TRAINING_SCENE ===
    What would you like to practice?
    
    * [Strength training]
        ~ stat_name = "strength"
        ~ amount = 1
        -> modify_stat
        ~ amount = 10
        -> gain_experience
        You feel stronger.
    * [Social skills]
        ~ stat_name = "charisma"
        ~ amount = 1
        -> modify_stat
        ~ amount = 10
        -> gain_experience
        You feel more confident.
```

## Item System

### Creating Items
```ink
~ item_name = "Cutlass"
~ amount = 8
-> create_weapon

~ item_name = "Leather Jerkin"
~ amount = 3
-> create_armor

~ item_name = "Health Potion"
~ amount = 5
-> create_consumable
```

### Item Interactions
```ink
=== ITEM_CHOICE ===
    You see a mysterious item.
    
    * [Pick it up]
        ~ item_name = "Mysterious Artifact"
        -> add_item
        You carefully pick up the artifact.
    * [Leave it]
        You decide to leave the artifact where it is.
```

## Stats System

### Skill Checks
```ink
=== CHALLENGE_SCENE ===
    You need to climb a difficult cliff.
    
    ~ stat_name = "agility"
    ~ difficulty = 12
    -> make_skill_check
    
    {agility_check_result:
        Your agility allows you to climb easily.
        ~ amount = 20
        -> gain_experience
    - else:
        You struggle with the climb.
        ~ amount = 10
        -> gain_experience
    }
```

### Stat-Based Outcomes
```ink
=== STRENGTH_CHALLENGE ===
    -> get_strength_outcome
    
    {strength_outcome == "exceptional":
        Your exceptional strength makes this trivial.
        ~ player_reputation += 3
    }
    {strength_outcome == "good":
        Your good strength serves you well.
        ~ player_reputation += 1
    }
```

## Effects System

### Applying Effects
```ink
~ effect_name = "Confident"
~ effect_type = "buff"
~ duration = 15
-> apply_effect

~ effect_name = "storm"
~ effect_type = "environmental"
~ duration = 10
-> apply_effect

~ effect_name = "wound"
~ effect_type = "combat"
~ duration = 3
-> apply_effect
```

### Effect-Based Story
```ink
=== EFFECT_STORY ===
    {player_buffs ? "Confident":
        Your confidence makes you more persuasive.
        ~ player_reputation += 1
    }
    {player_debuffs ? "Tired":
        Your tiredness makes everything more difficult.
        ~ amount = 2
        -> gain_experience
    }
```

## Advanced Features

### Lists and Collections
```ink
VAR player_inventory = LIST()
{player_inventory -> "Sword"}
{player_inventory ? "Sword": You have a sword.}
{player_inventory: - {player_inventory}}
```

### Functions
```ink
=== function calculate_damage(base_damage, weapon_bonus) ===
    ~ return base_damage + weapon_bonus

{calculate_damage(5, 3)} // Returns 8
```

### Tags
```ink
# character: player
# location: tavern
# mood: tense
```

## Best Practices

### 1. Organization
- Keep story content in the `stories/` directory
- Keep system definitions in the `definitions/` directory
- Use descriptive names for story sections

### 2. Variables
- Initialize all variables at the top of files
- Use descriptive variable names
- Group related variables together

### 3. Functions
- Create reusable functions for common operations
- Keep functions focused on single responsibilities
- Document function parameters and return values

### 4. Story Flow
- Use clear section names
- Provide multiple choice options
- Include fallback paths for all choices

### 5. Testing
- Test story logic with the Ink compiler
- Verify all variables are properly initialized
- Check that all story paths lead somewhere

### 6. Performance
- Avoid deeply nested conditionals
- Use functions for complex calculations
- Minimize the number of active variables

## Troubleshooting

### Common Issues
1. **Variable not defined**: Make sure all variables are declared with `VAR`
2. **Story not compiling**: Check for syntax errors and missing includes
3. **Choices not working**: Ensure all choices lead to valid story sections
4. **Stats not updating**: Verify stat modification functions are called correctly

### Debugging Tips
- Use the Ink compiler's built-in testing features
- Add temporary output to verify variable values
- Test individual story sections in isolation
- Check the compiled JSON output for errors

## Next Steps

1. **Expand the story**: Add more locations, characters, and events
2. **Enhance systems**: Add more complex item interactions and effects
3. **Create side quests**: Develop optional story content
4. **Add save/load**: Implement story state persistence
5. **Create a runtime**: Build a web or desktop application to run the stories

For more information about Ink, visit: https://www.inklestudios.com/ink/
