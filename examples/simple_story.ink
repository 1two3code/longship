// Simple Story Example - Longship Project
// This file demonstrates basic Ink narrative features with character system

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

// Buffs and debuffs
VAR player_buffs = ()
VAR player_debuffs = ()

// Story variables
VAR player_choice = ""
VAR story_phase = 0
VAR player_reputation = 0
VAR player_inventory = ()

// Variables for definition file calls
VAR item_name = ""
VAR stat_name = ""
VAR amount = 0
VAR character = ""
VAR difficulty = 10
VAR effect_name = ""

// Result variables for definition file calls
VAR has_item = false
VAR effective_strength_result = 0
VAR effective_agility_result = 0
VAR effective_intelligence_result = 0
VAR strength_check_result = false
VAR agility_check_result = false
VAR intelligence_check_result = false
VAR effective_strength = 0
VAR effective_agility = 0
VAR effective_intelligence = 0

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
        ~ player_charisma += 1
        ~ player_reputation += 1
        They welcome you warmly and share stories of their adventures at sea.
        -> table_interaction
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
        ~ item_name = "Health Potion"
        -> add_item
        You purchase a health potion for 5 gold.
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
    * [Return to story]
        -> main_story

// Inventory check
=== inventory_check ===
    -> list_inventory
    
    * [Return to story]
        -> main_story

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
        Thank you for playing the Simple Story Demo!
        
        This shows how to integrate character systems, stats, 
        experience, and branching narratives in Ink stories.
        
        -> END
