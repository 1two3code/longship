// Main Story - Longship Project
// This file demonstrates comprehensive Ink narrative features with character system

INCLUDE ../definitions/characters_simple.ink
INCLUDE ../definitions/items_minimal.ink
INCLUDE ../definitions/stats_minimal.ink
INCLUDE ../definitions/effects_minimal.ink

// Character system variables (declared in main story for definition files to use)
VAR player_name = ""
VAR player_background = ""
VAR player_strength = 10
VAR player_agility = 10
VAR player_intelligence = 10
VAR player_charisma = 10
VAR player_wisdom = 10
VAR player_constitution = 10
VAR player_experience = 0
VAR player_level = 1
VAR experience_to_next_level = 100

// Character relationships
VAR relationship_captain = 0
VAR relationship_crew = 0
VAR relationship_townsfolk = 0

// Define all possible items
LIST Items = none, health_potion, strength_potion, agility_potion, intelligence_potion, charisma_potion, wisdom_potion, constitution_potion, cutlass, leather_jerkin, compass, ancient_map, gold_coins

// Define all possible buffs and debuffs
LIST Buffs = none, strength_potion, agility_potion, intelligence_potion, charisma_potion, wisdom_potion, constitution_potion, well_rested, confident, combat_adrenaline, calm_weather
LIST Debuffs = none, tired, wounded, sick, combat_fatigue, storm_effect

// Buffs and debuffs
VAR player_buffs = (Buffs.none)
VAR player_debuffs = (Debuffs.none)

// Story variables
VAR player_choice = ""
VAR story_phase = 0
VAR player_reputation = 0
VAR player_inventory = (Items.none)

// Variables for definition file calls
VAR item_name = ""
VAR stat_name = ""
VAR amount = 0
VAR character = ""
VAR difficulty = 10
VAR effect_name = ""
VAR effect_type = ""
VAR duration = 0
VAR effect_duration = 0
VAR effect_intensity = 1

// Result variables for definition file calls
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
VAR effective_strength = 0
VAR effective_agility = 0
VAR effective_intelligence = 0

// Additional result variables
VAR relationship_status = ""
VAR character_summary = ""
VAR item_description = ""
VAR item_value = 0
VAR effective_stat_result = 0
VAR stat_description = ""
VAR stat_comparison = ""
VAR effect_active = false
VAR effect_description = ""
VAR total_effects = 0
VAR effect_summary = ""

// Item creation variables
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

// Stat comparison variables
VAR stat_value = 0
VAR stat1 = 0
VAR stat2 = 0

// Stat outcome variables
VAR strength_outcome = ""
VAR agility_outcome = ""
VAR intelligence_outcome = ""
VAR charisma_outcome = ""
VAR wisdom_outcome = ""
VAR constitution_outcome = ""

// Environmental and combat effects
VAR environmental_effect = ""
VAR environmental_duration = 0
VAR combat_effect = ""
VAR combat_duration = 0

// Main story entry point
-> story_start

// Story start
=== story_start ===
    Welcome to Longship Bay!
    
    You find yourself at the bustling port city of Longship Bay, a place where fortunes are made and lost on the tides of adventure.
    
    Before you begin your adventure, let's create your character.
    
    * [Create a new character]
        -> character_creation
    * [Start with default character]
        ~ player_name = "Adventurer"
        ~ player_background = "traveler"
        -> main_story

// Character creation
=== character_creation ===
    What is your name, traveler?
    
    * [I am an adventurer]
        ~ player_name = "Adventurer"
        -> choose_background
    * [I prefer to remain anonymous]
        ~ player_name = "The Mysterious One"
        -> choose_background

// Background selection
=== choose_background ===
    Very well, {player_name}. What brings you to Longship Bay?
    
    * [I'm a sailor - experienced with ships and the sea]
        ~ player_background = "sailor"
        ~ player_reputation = 2
        -> create_character
    * [I'm a merchant - skilled in trade and negotiation]
        ~ player_background = "merchant"
        ~ player_reputation = 1
        -> create_character
    * [I'm a warrior - trained in combat and survival]
        ~ player_background = "warrior"
        ~ player_reputation = 3
        -> create_character
    * [I'm a scholar - knowledgeable in history and lore]
        ~ player_background = "scholar"
        ~ player_reputation = 1
        -> create_character

// Main story
=== main_story ===
    {player_background == "sailor":
        Your experience with ships and the sea serves you well here. The salty breeze feels familiar and comforting.
    - else:
        {player_background == "merchant":
            Your merchant's eye spots several opportunities for profitable trades in this bustling port.
        - else:
            {player_background == "warrior":
                Your martial training is evident. The city guard gives you respectful nods as you pass.
            - else:
                The ancient library of Longship Bay calls to you. Knowledge is power, and you seek both.
            }
        }
    }
    
    You've arrived at a crossroads in the city. Which path will you take?
    
    * [Enter the tavern]
        -> tavern_scene
    * [Visit the market]
        -> market_scene
    * [Explore the docks]
        -> docks_scene
    * [Check your status]
        -> status_check
    * [Check your inventory]
        -> inventory_check
    * [Visit the training grounds]
        -> training_scene
    * [Explore the library]
        -> library_scene

// Tavern scene
=== tavern_scene ===
    You push open the heavy wooden door and step inside "The Salty Dog" tavern. The tavern is warm and inviting, with a crackling fire in the hearth and the smell of hearty food in the air.
    
    Several patrons look up from their drinks as you enter. A burly man behind the bar gives you a friendly nod.
    
    {player_background == "sailor":
        You recognize several fellow sailors among the patrons.
    - else:
        {player_background == "merchant":
            You notice several potential business contacts among the patrons.
        - else:
            {player_background == "warrior":
                You see a few other armed individuals, and the tavern's security measures.
            - else:
                You overhear interesting conversations about local history and legends.
            }
        }
    }
    
    * [Approach the bar]
        -> bar_interaction
    * [Find a table]
        -> table_interaction
    * [Check the notice board]
        -> notice_board
    * [Return to crossroads]
        -> main_story

// Bar interaction
=== bar_interaction ===
    "Welcome, {player_name}!" the bartender calls out. "What'll it be?"
    
    * [Order a drink]
        ~ player_reputation += 1
        The bartender pours you a dark ale. "That'll warm your bones," he says with a smile.
        -> bar_interaction
    * [Ask about the town]
        "Longship Bay's a good place for those seeking adventure," he says. "Plenty of ships coming and going, always looking for crew."
        -> bar_interaction
    * [Ask about work]
        ~ player_reputation += 1
        "Check the notice board outside. Always something available for someone with your skills."
        -> bar_interaction
    * [Ask about local rumors]
        -> get_charisma_outcome
        {charisma_outcome == "excellent":
            The bartender leans in close. "There's talk of a hidden treasure map in the old library. But you didn't hear it from me."
            ~ player_reputation += 2
        - else:
            {charisma_outcome == "good":
                "Well, there's always talk of treasure and adventure around here. Nothing specific though."
                ~ player_reputation += 1
            - else:
                "I don't gossip with strangers," the bartender says gruffly.
            }
        }
        -> bar_interaction
    * [Return to tavern entrance]
        -> tavern_scene

// Table interaction
=== table_interaction ===
    You find a quiet corner table and settle in. From here, you can observe the other patrons without drawing attention to yourself.
    
    You notice a group of sailors at a nearby table, their conversation animated and filled with laughter.
    
    * [Listen to their conversation]
        ~ player_intelligence += 1
        You overhear them discussing a recent voyage to the Free Cities. They mention rough weather and a mysterious island they passed.
        -> table_interaction
    * [Join their conversation]
        -> get_charisma_outcome
        {charisma_outcome == "excellent":
            ~ player_charisma += 1
            ~ player_reputation += 2
            They welcome you warmly and share stories of their adventures at sea. You learn about hidden coves and secret trade routes.
        - else:
            {charisma_outcome == "good":
                ~ player_charisma += 1
                ~ player_reputation += 1
                They welcome you warmly and share stories of their adventures at sea.
            - else:
                They give you polite nods but seem uninterested in conversation.
            }
        }
        -> table_interaction
    * [Return to tavern entrance]
        -> tavern_scene

// Notice board
=== notice_board ===
    The notice board is covered with various job postings and announcements.
    
    * [Crew needed for merchant vessel - 50 gold per day]
        -> get_strength_outcome
        {strength_outcome == "excellent":
            The captain looks impressed by your physique. "You look like you can handle the rigging. Welcome aboard!"
            ~ player_reputation += 3
            ~ amount = 25
            -> gain_experience
        - else:
            {strength_outcome == "good":
                "You'll do. Meet me at the docks at dawn."
                ~ player_reputation += 1
                ~ amount = 15
                -> gain_experience
            - else:
                "Sorry, we need someone stronger for this voyage."
            }
        }
        -> notice_board
    * [Escort caravan to inland city - 30 gold per day]
        -> get_agility_outcome
        {agility_outcome == "excellent":
            "Your reflexes will serve us well on the road. You're hired!"
            ~ player_reputation += 2
            ~ amount = 20
            -> gain_experience
        - else:
            "We need someone more agile for this job."
        }
        -> notice_board
    * [Investigate missing fishermen - 100 gold reward]
        -> get_intelligence_outcome
        {intelligence_outcome == "excellent":
            "A sharp mind is what we need for this mystery. Take the job."
            ~ player_reputation += 3
            ~ amount = 30
            -> gain_experience
        - else:
            {intelligence_outcome == "good":
                "You might be able to help. Here's what we know..."
                ~ player_reputation += 1
                ~ amount = 15
                -> gain_experience
            - else:
                "This requires someone with more experience in investigation."
            }
        }
        -> notice_board
    * [Return to tavern entrance]
        -> tavern_scene

// Market scene
=== market_scene ===
    The Market District is a vibrant maze of stalls and shops. Merchants call out their wares, and the air is filled with the scent of spices and fresh bread.
    
    {player_background == "merchant":
        Your merchant's eye spots several opportunities for profitable trades.
    - else:
        You notice the variety of goods and the busy atmosphere.
    }
    
    * [Browse the stalls]
        ~ player_reputation += 1
        You spend time browsing the various stalls, learning about the local goods.
        -> market_encounter
    * [Look for work]
        ~ player_reputation += 1
        You ask around for employment opportunities.
        -> market_encounter
    * [Buy a potion]
        ~ item_name = Items.health_potion
        -> add_item
        You purchase a health potion for 5 gold.
        -> market_encounter
    * [Haggle with merchants]
        -> get_charisma_outcome
        {charisma_outcome == "excellent":
            Your natural charm helps you get excellent deals. The merchants are impressed.
            ~ player_reputation += 2
            ~ amount = 10
            -> gain_experience
        - else:
            {charisma_outcome == "good":
                You manage to get a few good deals.
                ~ player_reputation += 1
                ~ amount = 5
                -> gain_experience
            - else:
                The merchants are unimpressed with your haggling skills.
            }
        }
        -> market_encounter
    * [Return to crossroads]
        -> main_story

// Market encounter
=== market_encounter ===
    While exploring the market, you encounter a local merchant who seems troubled.
    
    "Ah, {player_name}! I could use some help. My shipment was delayed, and I need someone to investigate the docks."
    
    * [Accept the job]
        ~ player_reputation += 3
        ~ amount = 20
        -> gain_experience
    * [Decline politely]
        ~ player_reputation += 1
        "I'm sorry, but I have other matters to attend to."
        -> main_story

// Docks scene
=== docks_scene ===
    The docks stretch along the bay, with ships of all sizes moored at the piers. Sailors and dockworkers bustle about their business.
    
    {player_background == "sailor":
        You recognize several vessels and can estimate their cargo values and destinations.
    - else:
        {player_background == "warrior":
            You notice the dock guards and assess the security measures in place.
        - else:
            You observe the various vessels and the busy activity.
        }
    }
    
    * [Talk to the sailors]
        ~ player_reputation += 1
        You learn about recent voyages and local gossip.
        -> docks_encounter
    * [Inspect the ships]
        ~ player_reputation += 1
        You examine the various vessels and their cargo.
        -> docks_encounter
    * [Try to lift a heavy crate]
        ~ difficulty = 12
        -> strength_check
        {strength_check_result:
            You successfully lift the crate and impress the dock workers!
            ~ player_reputation += 2
        - else:
            The crate is too heavy for you to lift.
        }
        -> docks_encounter
    * [Help with rigging]
        -> get_agility_outcome
        {agility_outcome == "excellent":
            Your agility makes the rigging work easy. The sailors are impressed.
            ~ player_reputation += 2
            ~ amount = 15
            -> gain_experience
        - else:
            {agility_outcome == "good":
                You manage to help with the rigging, though it's challenging.
                ~ player_reputation += 1
                ~ amount = 8
                -> gain_experience
            - else:
                The rigging work is too difficult for you.
            }
        }
        -> docks_encounter
    * [Return to crossroads]
        -> main_story

// Docks encounter
=== docks_encounter ===
    A weathered sailor approaches you with a concerned expression.
    
    "You look like someone who can handle themselves. There's been some strange activity around the old warehouse. Care to investigate?"
    
    * [Investigate the warehouse]
        ~ player_reputation += 3
        ~ amount = 20
        -> gain_experience
    * [Ask for more details]
        ~ player_reputation += 1
        "What kind of strange activity?"
        ~ amount = 10
        -> gain_experience
    * [Decline]
        ~ player_reputation += 1
        "Not my problem, friend."
        -> main_story

// Training scene
=== training_scene ===
    The training grounds are busy with warriors practicing their skills. The sound of clashing steel and grunts of effort fill the air.
    
    * [Practice strength training]
        ~ stat_name = "strength"
        ~ amount = 1
        -> modify_stat
        ~ amount = 10
        -> gain_experience
        You spend time lifting weights and building muscle. You feel stronger!
        -> training_scene
    * [Practice agility training]
        ~ stat_name = "agility"
        ~ amount = 1
        -> modify_stat
        ~ amount = 10
        -> gain_experience
        You practice dodging and acrobatics. You feel more nimble!
        -> training_scene
    * [Practice combat techniques]
        -> get_strength_outcome
        {strength_outcome == "excellent":
            Your strength makes you a formidable opponent in training. The other warriors are impressed.
            ~ player_reputation += 2
            ~ amount = 15
            -> gain_experience
        - else:
            {strength_outcome == "good":
                You hold your own in training. You learn some new techniques.
                ~ player_reputation += 1
                ~ amount = 10
                -> gain_experience
            - else:
                Training is challenging, but you're learning.
                ~ amount = 5
                -> gain_experience
            }
        }
        -> training_scene
    * [Return to crossroads]
        -> main_story

// Library scene
=== library_scene ===
    The ancient library of Longship Bay is a vast repository of knowledge. Shelves upon shelves of books and scrolls line the walls.
    
    {player_background == "scholar":
        The librarian recognizes you and greets you warmly. "Ah, a fellow scholar! We have some new acquisitions you might find interesting."
    - else:
        The librarian looks up from her desk and nods politely.
    }
    
    * [Research local history]
        -> get_intelligence_outcome
        {intelligence_outcome == "excellent":
            Your sharp mind allows you to uncover fascinating details about Longship Bay's past.
            ~ player_reputation += 2
            ~ amount = 15
            -> gain_experience
        - else:
            {intelligence_outcome == "good":
                You find some interesting information about the city's history.
                ~ player_reputation += 1
                ~ amount = 10
                -> gain_experience
            - else:
                The research is challenging, but you learn a few things.
                ~ amount = 5
                -> gain_experience
            }
        }
        -> library_scene
    * [Study navigation charts]
        {player_background == "sailor":
            Your sailing experience helps you understand the charts quickly.
            ~ player_intelligence += 1
            ~ amount = 10
            -> gain_experience
        - else:
            The charts are complex, but you manage to learn something.
            ~ amount = 5
            -> gain_experience
        }
        -> library_scene
    * [Look for treasure maps]
        -> get_wisdom_outcome
        {wisdom_outcome == "excellent":
            Your wisdom helps you spot a hidden compartment in an old book. Inside, you find a mysterious map!
            ~ item_name = Items.ancient_map
            -> add_item
            ~ player_reputation += 3
            ~ amount = 20
            -> gain_experience
        - else:
            {wisdom_outcome == "good":
                You find some interesting references to hidden locations.
                ~ player_reputation += 1
                ~ amount = 10
                -> gain_experience
            - else:
                You search through many books but find nothing of interest.
            }
        }
        -> library_scene
    * [Return to crossroads]
        -> main_story

// Status check
=== status_check ===
    Current Status:
    - Name: {player_name}
    - Background: {player_background}
    - Level: {player_level}
    - Experience: {player_experience} / {experience_to_next_level} points
    - Reputation: {player_reputation} points
    - Strength: {player_strength}
    - Agility: {player_agility}
    - Intelligence: {player_intelligence}
    - Charisma: {player_charisma}
    - Wisdom: {player_wisdom}
    - Constitution: {player_constitution}
    
    {player_background == "sailor":
        Your sailing experience gives you an advantage in maritime activities.
    - else:
        {player_background == "merchant":
            Your trading skills help you negotiate better deals.
        - else:
            {player_background == "warrior":
                Your combat training makes you formidable in dangerous situations.
            - else:
                Your scholarly knowledge helps you understand ancient texts and lore.
            }
        }
    }
    
    * [Check buffs and debuffs]
        -> describe_buffs
        -> describe_debuffs
        -> status_check
    * [Check relationships]
        -> relationship_check
    * [Return to story]
        -> main_story

// Relationship check
=== relationship_check ===
    Relationship Status:
    
    * [Check Captain relationship]
        ~ character = "captain"
        -> get_relationship_status
        Captain: {relationship_status}
        -> relationship_check
    * [Check Crew relationship]
        ~ character = "crew"
        -> get_relationship_status
        Crew: {relationship_status}
        -> relationship_check
    * [Check Townsfolk relationship]
        ~ character = "townsfolk"
        -> get_relationship_status
        Townsfolk: {relationship_status}
        -> relationship_check
    * [Return to status]
        -> status_check

// Inventory check
=== inventory_check ===
    -> list_inventory
    
    * [Use an item]
        -> item_use_menu
    * [Inspect an item]
        -> item_inspect_menu
    * [Return to story]
        -> main_story

// Item use menu
=== item_use_menu ===
    What would you like to use?
    
    * [Health Potion]
        ~ item_name = Items.health_potion
        -> use_item
        -> inventory_check
    * [Strength Potion]
        ~ item_name = Items.strength_potion
        -> use_item
        -> inventory_check
    * [Agility Potion]
        ~ item_name = Items.agility_potion
        -> use_item
        -> inventory_check
    * [Intelligence Potion]
        ~ item_name = Items.intelligence_potion
        -> use_item
        -> inventory_check
    * [Charisma Potion]
        ~ item_name = Items.charisma_potion
        -> use_item
        -> inventory_check
    * [Wisdom Potion]
        ~ item_name = Items.wisdom_potion
        -> use_item
        -> inventory_check
    * [Constitution Potion]
        ~ item_name = Items.constitution_potion
        -> use_item
        -> inventory_check
    * [Cutlass]
        ~ item_name = Items.cutlass
        -> use_item
        -> inventory_check
    * [Compass]
        ~ item_name = Items.compass
        -> use_item
        -> inventory_check
    * [Return to inventory]
        -> inventory_check

// Item inspect menu
=== item_inspect_menu ===
    What would you like to inspect?
    
    * [Health Potion]
        ~ item_name = Items.health_potion
        -> inspect_item
        {item_description}
        -> item_inspect_menu
    * [Cutlass]
        ~ item_name = Items.cutlass
        -> inspect_item
        {item_description}
        -> item_inspect_menu
    * [Compass]
        ~ item_name = Items.compass
        -> inspect_item
        {item_description}
        -> item_inspect_menu
    * [Ancient Map]
        ~ item_name = Items.ancient_map
        -> inspect_item
        {item_description}
        -> item_inspect_menu
    * [Return to inventory]
        -> inventory_check

// Story end
=== story_end ===
    Your time in Longship Bay has been eventful. You've made connections and built a reputation for yourself.
    
    Final Summary:
    - Name: {player_name}
    - Background: {player_background}
    - Level: {player_level}
    - Experience: {player_experience} / {experience_to_next_level} points
    - Reputation: {player_reputation} points
    - Strength: {player_strength}
    - Agility: {player_agility}
    - Intelligence: {player_intelligence}
    - Charisma: {player_charisma}
    - Wisdom: {player_wisdom}
    - Constitution: {player_constitution}
    
    {player_reputation >= 10:
        Your reputation in Longship Bay is excellent. People speak highly of you wherever you go.
    - else:
        {player_reputation >= 5:
            You've made a good impression on the locals. Many know your name and respect you.
        - else:
            You're still relatively unknown in Longship Bay, but you're making progress.
        }
    }
    
    This demonstrates how Ink stories can track character progression, 
    provide branching narratives based on choices, and create immersive 
    interactive experiences with character stats and development.
    
    * [Start a new adventure]
        -> story_start
    * [End your story]
        Thank you for playing the Longship Bay Adventure!
        
        This shows how to integrate character systems, stats, 
        experience, and branching narratives in Ink stories.
        
        -> END
