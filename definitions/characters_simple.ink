// Simple Character Definitions - Longship Project
// This is a working, simplified version for use as a library

// Base character stats (these will be declared in the main story)
// VAR player_strength = 10
// VAR player_agility = 10
// VAR player_intelligence = 10
// VAR player_charisma = 10
// VAR player_wisdom = 10
// VAR player_constitution = 10

// Character experience and leveling (these will be declared in the main story)
// VAR player_experience = 0
// VAR player_level = 1
// VAR experience_to_next_level = 100

// Character relationships (these will be declared in the main story)
// VAR relationship_captain = 0
// VAR relationship_crew = 0
// VAR relationship_townsfolk = 0

// Character creation and customization
=== create_character ===
    // This knot can be called from the main story
    // It expects player_name and player_background to be set
    
    // Apply background bonuses
    {player_background == "sailor":
        ~ player_strength += 2
        ~ player_constitution += 2
        ~ player_agility += 1
        ~ player_experience += 50
    }
    {player_background == "merchant":
        ~ player_charisma += 2
        ~ player_intelligence += 1
        ~ player_wisdom += 1
        ~ player_experience += 25
    }
    {player_background == "warrior":
        ~ player_strength += 3
        ~ player_constitution += 1
        ~ player_agility += 1
        ~ player_experience += 75
    }
    {player_background == "scholar":
        ~ player_intelligence += 3
        ~ player_wisdom += 2
        ~ player_experience += 100
    }
    
    -> main_story

// Character stat management
=== modify_stat ===
    // This knot can be called from the main story
    // It expects stat_name and amount to be set
    
    {stat_name == "strength":
        ~ player_strength += amount
    }
    {stat_name == "agility":
        ~ player_agility += amount
    }
    {stat_name == "intelligence":
        ~ player_intelligence += amount
    }
    {stat_name == "charisma":
        ~ player_charisma += amount
    }
    {stat_name == "wisdom":
        ~ player_wisdom += amount
    }
    {stat_name == "constitution":
        ~ player_constitution += amount
    }
    
    -> main_story

// Character leveling system
=== gain_experience ===
    // This knot can be called from the main story
    // It expects amount to be set
    
    ~ player_experience += amount
    
    // Check for level up
    {player_experience >= experience_to_next_level:
        -> LEVEL_UP
    }
    
    -> main_story

=== LEVEL_UP ===
    ~ player_level += 1
    ~ player_experience -= experience_to_next_level
    ~ experience_to_next_level = player_level * 100
    
    // Stat bonuses on level up
    ~ player_strength += 1
    ~ player_agility += 1
    ~ player_intelligence += 1
    ~ player_charisma += 1
    ~ player_wisdom += 1
    ~ player_constitution += 1
    
    Congratulations! You have reached level {player_level}!
    
    -> main_story

// Character relationship management
=== modify_relationship ===
    // This knot can be called from the main story
    // It expects character and amount to be set
    
    {character == "captain":
        ~ relationship_captain += amount
    }
    {character == "crew":
        ~ relationship_crew += amount
    }
    {character == "townsfolk":
        ~ relationship_townsfolk += amount
    }
    
    -> main_story

// Character background options
=== get_background_options ===
    * [Sailor - Experienced with ships and the sea]
        -> SAILOR_BACKGROUND
    * [Merchant - Skilled in trade and negotiation]
        -> MERCHANT_BACKGROUND
    * [Warrior - Trained in combat and survival]
        -> WARRIOR_BACKGROUND
    * [Scholar - Knowledgeable in history and lore]
        -> SCHOLAR_BACKGROUND

=== SAILOR_BACKGROUND ===
    You've spent years working on various vessels, learning the ways of the sea. Your experience with rigging, navigation, and ship maintenance will serve you well on this voyage.
    
    ~ player_background = "sailor"
    -> create_character

=== MERCHANT_BACKGROUND ===
    Your time in the markets has taught you how to read people and negotiate deals. Your knowledge of trade routes and local customs could prove valuable.
    
    ~ player_background = "merchant"
    -> create_character

=== WARRIOR_BACKGROUND ===
    Your combat training has prepared you for the dangers of the sea. Your strength and discipline will help protect both yourself and your crewmates.
    
    ~ player_background = "warrior"
    -> create_character

=== SCHOLAR_BACKGROUND ===
    Your studies have given you knowledge of ancient maps, forgotten languages, and the history of the seas. Your wisdom might uncover secrets others would miss.
    
    ~ player_background = "scholar"
    -> create_character
