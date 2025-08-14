// Ink Sandbox - Exploring Advanced Features
// This file demonstrates various techniques for working with LIST values and string mapping

// Include only the working definitions
INCLUDE ../definitions/items_minimal.ink
INCLUDE ../definitions/stats_minimal.ink
INCLUDE ../definitions/effects_minimal.ink

// Define our lists
LIST Items = none, health_potion, strength_potion, agility_potion, intelligence_potion, charisma_potion, wisdom_potion, constitution_potion, cutlass, leather_jerkin, compass, ancient_map, gold_coins
LIST Buffs = none, strength_potion, agility_potion, intelligence_potion, charisma_potion, wisdom_potion, constitution_potion, well_rested, confident, combat_adrenaline, calm_weather
LIST Debuffs = none, tired, wounded, sick, combat_fatigue, storm_effect

// Declare variables
VAR player_name = "Test Player"
VAR player_background = "sailor"
VAR player_strength = 10
VAR player_agility = 10
VAR player_intelligence = 10
VAR player_charisma = 10
VAR player_wisdom = 10
VAR player_constitution = 10
VAR player_experience = 0
VAR player_level = 1
VAR experience_to_next_level = 100
VAR player_reputation = 0
VAR relationship_captain = 0
VAR relationship_crew = 0
VAR relationship_townsfolk = 0
VAR player_inventory = (Items.none)
VAR player_buffs = (Buffs.none)
VAR player_debuffs = (Debuffs.none)

// Variables for testing
VAR item_name = Items.health_potion
VAR effect_name = Buffs.well_rested
VAR difficulty = 10
VAR amount = 5
VAR stat_name = "strength"
VAR stat_value = 15
VAR stat1 = 10
VAR stat2 = 15
VAR effect_type = "buff"
VAR duration = 10
VAR effect_intensity = 1
VAR environmental_effect = ""
VAR environmental_duration = 0
VAR combat_effect = ""
VAR combat_duration = 0
VAR effect_duration = 0
VAR weapon_name = ""
VAR weapon_damage = 0
VAR weapon_durability = 0
VAR weapon_requirements = ""
VAR armor_name = ""
VAR armor_protection = 0
VAR armor_weight = 0
VAR armor_requirements = ""
VAR tool_name = ""
VAR tool_effectiveness = 0
VAR tool_requirements = ""
VAR consumable_name = ""
VAR consumable_effects = ""
VAR consumable_duration = 0
VAR treasure_name = ""
VAR treasure_value = 0
VAR treasure_description = ""
VAR document_name = ""
VAR document_content = ""
VAR document_requirements = ""
VAR character = ""
VAR has_item = false
VAR effective_strength_result = 0
VAR effective_agility_result = 0
VAR effective_intelligence_result = 0
VAR strength_check_result = false
VAR agility_check_result = false
VAR intelligence_check_result = false
VAR charisma_check_result = false
VAR wisdom_check_result = false
VAR constitution_check_result = false
VAR strength_outcome = ""
VAR agility_outcome = ""
VAR intelligence_outcome = ""
VAR charisma_outcome = ""
VAR wisdom_outcome = ""
VAR constitution_outcome = ""
VAR effective_stat_result = 0
VAR stat_description = ""
VAR stat_comparison = ""
VAR item_description = ""
VAR item_value = 0
VAR effect_description = ""
VAR effect_active = false
VAR relationship_status = ""
VAR character_summary = ""
VAR item_data_health_potion = ""
VAR item_data_strength_potion = ""

// === SANDBOX START ===
Welcome to the Ink Sandbox! This demonstrates various techniques for working with LIST values and string mapping.

* [Test LIST_MIN() function]
    Let's test the LIST_MIN() function with different list values:
    
    ~ temp item_string = LIST_MIN(item_name)
    ~ temp effect_string = LIST_MIN(effect_name)
    
    The item name converts to: {item_string}
    The effect name converts to: {effect_string}
    
    This shows how LIST_MIN() converts list values to strings.
    -> sandbox_start

* [Test Item Functions]
    Testing item functions with string conversion:
    
    {add_item()}
    {check_item()}
    {inspect_item()}
    
    -> sandbox_start

* [Test Effect Functions]
    Testing effect functions with string conversion:
    
    {apply_effect()}
    {describe_buffs()}
    {describe_debuffs()}
    
    -> sandbox_start

* [Test Stat Functions]
    Testing stat functions:
    
    Effective Strength: {calculate_effective_strength()}
    Strength Check (difficulty {difficulty}): {strength_check(difficulty)}
    Strength Outcome: {get_strength_outcome()}
    
    -> sandbox_start

* [Test Advanced String Mapping]
    Let's explore more advanced string mapping techniques:
    
    // Method 1: Direct LIST_MIN() usage
    ~ temp direct_name = LIST_MIN(item_name)
    Item name via LIST_MIN: {direct_name}
    
    // Method 2: Using our helper function
    Item name via helper: {get_item_name_string()}
    
    // Method 3: Conditional mapping (if needed)
    {item_name == Items.health_potion:
        Custom name: "Red Health Elixir"
    - else:
        {item_name == Items.strength_potion:
            Custom name: "Blue Strength Brew"
        - else:
            Custom name: "Generic Item"
        }
    }
    
    -> sandbox_start

* [Test External Function Concept]
    This demonstrates the concept of external functions (not actually functional in this context):
    
    // EXTERNAL function concept - this would be defined in the game engine
    // EXTERNAL function get_item_display_name(item_value) -> string
    
    // Usage would be:
    // Display name: {get_item_display_name(item_name)}
    
    For now, we can simulate this with our helper functions:
    Simulated external call: {get_item_name_string()}
    
    -> sandbox_start

* [Test JSON-like Data Structure]
    Let's simulate JSON-like data structures using Ink variables:
    
    // Simulating a JSON object for item data
    ~ item_data_health_potion = "Health Potion data: consumable, 25 gold, +5 constitution"
    ~ item_data_strength_potion = "Strength Potion data: consumable, 30 gold, +3 strength"
    
    {item_name == Items.health_potion:
        Item data for health potion: {item_data_health_potion}
    - else:
        {item_name == Items.strength_potion:
            Item data for strength potion: {item_data_strength_potion}
        - else:
            Item data: No data available
        }
    }
    
    Note: This is just a string simulation. Real JSON parsing would require external functions.
    
    -> sandbox_start

* [Test List Value Mapping Techniques]
    Exploring different ways to map list values:
    
    // Technique 1: LIST_MIN() (what we're using)
    ~ temp technique1 = LIST_MIN(item_name)
    Technique 1: {technique1}
    
    // Technique 2: Using list as function (from docs)
    // This would work if we had a mapping list
    // Technique 2: {ItemNames(LIST_VALUE(item_name))}
    
    // Technique 3: Direct comparison with string return
    {item_name == Items.health_potion:
        Technique 3: "Health Potion"
    - else:
        Technique 3: "Unknown Item"
    }
    
    -> sandbox_start

* [Exit Sandbox]
    -> END

=== sandbox_start ===
    * [Test LIST_MIN() function]
        Let's test the LIST_MIN() function with different list values:
        
        ~ temp item_string = LIST_MIN(item_name)
        ~ temp effect_string = LIST_MIN(effect_name)
        
        The item name converts to: {item_string}
        The effect name converts to: {effect_string}
        
        This shows how LIST_MIN() converts list values to strings.
        -> sandbox_start

    * [Test Item Functions]
        Testing item functions with string conversion:
        
        {add_item()}
        {check_item()}
        {inspect_item()}
        
        -> sandbox_start

    * [Test Effect Functions]
        Testing effect functions with string conversion:
        
        {apply_effect()}
        {describe_buffs()}
        {describe_debuffs()}
        
        -> sandbox_start

    * [Test Stat Functions]
        Testing stat functions:
        
        Effective Strength: {calculate_effective_strength()}
        Strength Check (difficulty {difficulty}): {strength_check(difficulty)}
        Strength Outcome: {get_strength_outcome()}
        
        -> sandbox_start

    * [Test Advanced String Mapping]
        Let's explore more advanced string mapping techniques:
        
        // Method 1: Direct LIST_MIN() usage
        ~ temp direct_name = LIST_MIN(item_name)
        Item name via LIST_MIN: {direct_name}
        
        // Method 2: Using our helper function
        Item name via helper: {get_item_name_string()}
        
        // Method 3: Conditional mapping (if needed)
        {item_name == Items.health_potion:
            Custom name: "Red Health Elixir"
        - else:
            {item_name == Items.strength_potion:
                Custom name: "Blue Strength Brew"
            - else:
                Custom name: "Generic Item"
            }
        }
        
        -> sandbox_start

    * [Test External Function Concept]
        This demonstrates the concept of external functions (not actually functional in this context):
        
        // EXTERNAL function concept - this would be defined in the game engine
        // EXTERNAL function get_item_display_name(item_value) -> string
        
        // Usage would be:
        // Display name: {get_item_display_name(item_name)}
        
        For now, we can simulate this with our helper functions:
        Simulated external call: {get_item_name_string()}
        
        -> sandbox_start

    * [Test JSON-like Data Structure]
        Let's simulate JSON-like data structures using Ink variables:
        
        // Simulating a JSON object for item data
        ~ item_data_health_potion = "Health Potion data: consumable, 25 gold, +5 constitution"
        ~ item_data_strength_potion = "Strength Potion data: consumable, 30 gold, +3 strength"
        
        {item_name == Items.health_potion:
            Item data for health potion: {item_data_health_potion}
        - else:
            {item_name == Items.strength_potion:
                Item data for strength potion: {item_data_strength_potion}
            - else:
                Item data: No data available
            }
        }
        
        Note: This is just a string simulation. Real JSON parsing would require external functions.
        
        -> sandbox_start

    * [Test List Value Mapping Techniques]
        Exploring different ways to map list values:
        
        // Technique 1: LIST_MIN() (what we're using)
        ~ temp technique1 = LIST_MIN(item_name)
        Technique 1: {technique1}
        
        // Technique 2: Using list as function (from docs)
        // This would work if we had a mapping list
        // Technique 2: {ItemNames(LIST_VALUE(item_name))}
        
        // Technique 3: Direct comparison with string return
        {item_name == Items.health_potion:
            Technique 3: "Health Potion"
        - else:
            Technique 3: "Unknown Item"
        }
        
        -> sandbox_start

    * [Exit Sandbox]
        -> END


