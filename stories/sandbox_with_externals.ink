// Ink Sandbox with External Functions
// This file demonstrates how to use external JavaScript functions with inkjs

// Declare external functions
EXTERNAL addTwo(value)
EXTERNAL getItemDisplayName(itemValue)
EXTERNAL calculateDamage(baseDamage, strength, weaponBonus)
EXTERNAL rollDice(sides)
EXTERNAL makeSkillCheck(skillValue, difficulty)
EXTERNAL formatCurrency(amount)
EXTERNAL getRandomElement(array)
EXTERNAL calculateExperienceGain(level, difficulty)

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

// === SANDBOX WITH EXTERNALS START ===
Welcome to the Ink Sandbox with External Functions! This demonstrates how to use JavaScript functions from your Ink stories.

* [Test Basic External Function]
    Let's test the basic addTwo function:
    
    ~ temp result = addTwo(5)
    The result of addTwo(5) is: {result}
    
    ~ temp result2 = addTwo(10)
    The result of addTwo(10) is: {result2}
    
    -> sandbox_externals_start

* [Test Item Display Names]
    Testing the getItemDisplayName function:
    
    ~ temp item_string = LIST_MIN(item_name)
    ~ temp display_name = getItemDisplayName(item_string)
    
    Raw item name: {item_string}
    Display name: {display_name}
    
    Let's test with different items:
    ~ temp cutlass_name = getItemDisplayName("cutlass")
    Cutlass display name: {cutlass_name}
    
    ~ temp potion_name = getItemDisplayName("strength_potion")
    Strength potion display name: {potion_name}
    
    -> sandbox_externals_start

* [Test Combat Functions]
    Testing combat-related external functions:
    
    ~ temp damage = calculateDamage(5, player_strength, 2)
    Base damage: 5, Strength: {player_strength}, Weapon bonus: 2
    Total damage: {damage}
    
    ~ temp d20_roll = rollDice(20)
    D20 roll: {d20_roll}
    
    ~ temp d6_roll = rollDice(6)
    D6 roll: {d6_roll}
    
    -> sandbox_externals_start

* [Test Skill Checks]
    Testing the makeSkillCheck function:
    
    ~ temp check_result = makeSkillCheck(player_strength, difficulty)
    Strength check (difficulty {difficulty}):
    Roll: {check_result.roll}
    Total: {check_result.total}
    Success: {check_result.success}
    Margin: {check_result.margin}
    
    -> sandbox_externals_start

* [Test Currency Formatting]
    Testing currency formatting:
    
    ~ temp small_amount = formatCurrency(150)
    150 silver formatted: {small_amount}
    
    ~ temp large_amount = formatCurrency(2500)
    2500 silver formatted: {large_amount}
    
    -> sandbox_externals_start

* [Test Experience Calculation]
    Testing experience gain calculation:
    
    ~ temp exp_gain = calculateExperienceGain(player_level, difficulty)
    Level: {player_level}, Difficulty: {difficulty}
    Experience gained: {exp_gain}
    
    -> sandbox_externals_start

* [Test Random Element Selection]
    Testing random element selection:
    
    ~ temp random_items = "sword, shield, potion, scroll"
    ~ temp selected = getRandomElement(random_items)
    Random item from "{random_items}": {selected}
    
    -> sandbox_externals_start

* [Test Complex Integration]
    Let's combine multiple external functions:
    
    ~ temp item_string = LIST_MIN(item_name)
    ~ temp display_name = getItemDisplayName(item_string)
    ~ temp check = makeSkillCheck(player_strength, 15)
    ~ temp damage = calculateDamage(8, player_strength, 3)
    
    You find a {display_name}!
    Strength check to use it: {check.success ? "Success!" : "Failed!"}
    If you can use it, it deals {damage} damage.
    
    -> sandbox_externals_start

* [Exit Sandbox]
    -> END

=== sandbox_externals_start ===
    * [Test Basic External Function]
        Let's test the basic addTwo function:
        
        ~ temp result = addTwo(5)
        The result of addTwo(5) is: {result}
        
        ~ temp result2 = addTwo(10)
        The result of addTwo(10) is: {result2}
        
        -> sandbox_externals_start

    * [Test Item Display Names]
        Testing the getItemDisplayName function:
        
        ~ temp item_string = LIST_MIN(item_name)
        ~ temp display_name = getItemDisplayName(item_string)
        
        Raw item name: {item_string}
        Display name: {display_name}
        
        Let's test with different items:
        ~ temp cutlass_name = getItemDisplayName("cutlass")
        Cutlass display name: {cutlass_name}
        
        ~ temp potion_name = getItemDisplayName("strength_potion")
        Strength potion display name: {potion_name}
        
        -> sandbox_externals_start

    * [Test Combat Functions]
        Testing combat-related external functions:
        
        ~ temp damage = calculateDamage(5, player_strength, 2)
        Base damage: 5, Strength: {player_strength}, Weapon bonus: 2
        Total damage: {damage}
        
        ~ temp d20_roll = rollDice(20)
        D20 roll: {d20_roll}
        
        ~ temp d6_roll = rollDice(6)
        D6 roll: {d6_roll}
        
        -> sandbox_externals_start

    * [Test Skill Checks]
        Testing the makeSkillCheck function:
        
        ~ temp check_result = makeSkillCheck(player_strength, difficulty)
        Strength check (difficulty {difficulty}):
        Roll: {check_result.roll}
        Total: {check_result.total}
        Success: {check_result.success}
        Margin: {check_result.margin}
        
        -> sandbox_externals_start

    * [Test Currency Formatting]
        Testing currency formatting:
        
        ~ temp small_amount = formatCurrency(150)
        150 silver formatted: {small_amount}
        
        ~ temp large_amount = formatCurrency(2500)
        2500 silver formatted: {large_amount}
        
        -> sandbox_externals_start

    * [Test Experience Calculation]
        Testing experience gain calculation:
        
        ~ temp exp_gain = calculateExperienceGain(player_level, difficulty)
        Level: {player_level}, Difficulty: {difficulty}
        Experience gained: {exp_gain}
        
        -> sandbox_externals_start

    * [Test Random Element Selection]
        Testing random element selection:
        
        ~ temp random_items = "sword, shield, potion, scroll"
        ~ temp selected = getRandomElement(random_items)
        Random item from "{random_items}": {selected}
        
        -> sandbox_externals_start

    * [Test Complex Integration]
        Let's combine multiple external functions:
        
        ~ temp item_string = LIST_MIN(item_name)
        ~ temp display_name = getItemDisplayName(item_string)
        ~ temp check = makeSkillCheck(player_strength, 15)
        ~ temp damage = calculateDamage(8, player_strength, 3)
        
        You find a {display_name}!
        Strength check to use it: {check.success ? "Success!" : "Failed!"}
        If you can use it, it deals {damage} damage.
        
        -> sandbox_externals_start

    * [Exit Sandbox]
        -> END
