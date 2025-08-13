// Character Definitions - Longship Interactive Narrative
// This file contains character stats, relationships, and management functions

// Character stat structure
VAR player_stats = LIST()
VAR player_relationships = LIST()
VAR player_inventory = LIST()

// Base character stats
VAR player_strength = 10
VAR player_agility = 10
VAR player_intelligence = 10
VAR player_charisma = 10
VAR player_wisdom = 10
VAR player_constitution = 10

// Character experience and leveling
VAR player_experience = 0
VAR player_level = 1
VAR experience_to_next_level = 100

// Character relationships
VAR relationship_captain = 0
VAR relationship_crew = 0
VAR relationship_townsfolk = 0

// Character status effects
VAR player_status_effects = LIST()
VAR player_buffs = LIST()
VAR player_debuffs = LIST()

// Character creation and customization
=== function create_character(name, background) ===
    {player_name = name}
    
    // Apply background bonuses
    {background == "sailor":
        {player_strength += 2}
        {player_constitution += 2}
        {player_agility += 1}
        {player_experience += 50}
    }
    {background == "merchant":
        {player_charisma += 2}
        {player_intelligence += 1}
        {player_wisdom += 1}
        {player_experience += 25}
    }
    {background == "warrior":
        {player_strength += 3}
        {player_constitution += 1}
        {player_agility += 1}
        {player_experience += 75}
    }
    {background == "scholar":
        {player_intelligence += 3}
        {player_wisdom += 2}
        {player_experience += 100}
    }

// Character stat management
=== function modify_stat(stat_name, amount) ===
    {stat_name == "strength":
        {player_strength += amount}
    }
    {stat_name == "agility":
        {player_agility += amount}
    }
    {stat_name == "intelligence":
        {player_intelligence += amount}
    }
    {stat_name == "charisma":
        {player_charisma += amount}
    }
    {stat_name == "wisdom":
        {player_wisdom += amount}
    }
    {stat_name == "constitution":
        {player_constitution += amount}
    }

// Character leveling system
=== function gain_experience(amount) ===
    {player_experience += amount}
    
    // Check for level up
    {player_experience >= experience_to_next_level:
        -> LEVEL_UP
    }

=== LEVEL_UP ===
    {player_level += 1}
    {player_experience -= experience_to_next_level}
    {experience_to_next_level = player_level * 100}
    
    // Stat bonuses on level up
    {player_strength += 1}
    {player_agility += 1}
    {player_intelligence += 1}
    {player_charisma += 1}
    {player_wisdom += 1}
    {player_constitution += 1}
    
    Congratulations! You have reached level {player_level}!
    
    -> DONE

=== DONE ===
    ~ return

// Character relationship management
=== function modify_relationship(character, amount) ===
    {character == "captain":
        {relationship_captain += amount}
    }
    {character == "crew":
        {relationship_crew += amount}
    }
    {character == "townsfolk":
        {relationship_townsfolk += amount}
    }

// Character status effect management
=== function add_status_effect(effect_name, duration, stat_modifiers) ===
    // Add effect to status effects list
    {player_status_effects -> effect_name}
    
    // Apply stat modifiers
    {stat_modifiers -> "strength":
        {player_strength += stat_modifiers -> "strength"}
    }
    {stat_modifiers -> "agility":
        {player_agility += stat_modifiers -> "agility"}
    }
    {stat_modifiers -> "intelligence":
        {player_intelligence += stat_modifiers -> "intelligence"}
    }
    {stat_modifiers -> "charisma":
        {player_charisma += stat_modifiers -> "charisma"}
    }
    {stat_modifiers -> "wisdom":
        {player_wisdom += stat_modifiers -> "wisdom"}
    }
    {stat_modifiers -> "constitution":
        {player_constitution += stat_modifiers -> "constitution"}
    }

// Character inventory management
=== function add_item(item_name) ===
    {player_inventory -> item_name}

=== function remove_item(item_name) ===
    {player_inventory -> item_name}

=== function has_item(item_name) ===
    {player_inventory ? item_name}

// Character display functions
=== function display_character_sheet() ===
    === CHARACTER_SHEET ===
        === CHARACTER_SHEET_HEADER ===
            Character Sheet - {player_name}
            Level: {player_level} | Experience: {player_experience}/{experience_to_next_level}
            
        === CHARACTER_SHEET_STATS ===
            Strength: {player_strength}
            Agility: {player_agility}
            Intelligence: {player_intelligence}
            Charisma: {player_charisma}
            Wisdom: {player_wisdom}
            Constitution: {player_constitution}
            
        === CHARACTER_SHEET_RELATIONSHIPS ===
            Captain: {relationship_captain}
            Crew: {relationship_crew}
            Townsfolk: {relationship_townsfolk}
            
        === CHARACTER_SHEET_INVENTORY ===
            Inventory:
            {player_inventory:
                - {player_inventory}
            }
            
        === CHARACTER_SHEET_STATUS ===
            Status Effects:
            {player_status_effects:
                - {player_status_effects}
            }
            
        * [Return to story]
            ~ return

// Character background options
=== function get_background_options() ===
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
    
    {create_character(player_name, "sailor")}
    
    -> DONE

=== MERCHANT_BACKGROUND ===
    Your time in the markets has taught you how to read people and negotiate deals. Your knowledge of trade routes and local customs could prove valuable.
    
    {create_character(player_name, "merchant")}
    
    -> DONE

=== WARRIOR_BACKGROUND ===
    Your combat training has prepared you for the dangers of the sea. Your strength and discipline will help protect both yourself and your crewmates.
    
    {create_character(player_name, "warrior")}
    
    -> DONE

=== SCHOLAR_BACKGROUND ===
    Your studies have given you knowledge of ancient maps, forgotten languages, and the history of the seas. Your wisdom might uncover secrets others would miss.
    
    {create_character(player_name, "scholar")}
    
    -> DONE
