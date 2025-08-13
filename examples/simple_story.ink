// Simple Story Example - Longship Project
// This file demonstrates basic Ink narrative features

INCLUDE ../definitions/characters.ink
INCLUDE ../definitions/items.ink
INCLUDE ../definitions/stats.ink
INCLUDE ../definitions/effects.ink

// Story variables
VAR player_choice = ""
VAR story_phase = 0

// Main story entry point
=== function start_simple_story() ===
    -> SIMPLE_STORY_BEGINNING

// Story beginning
=== SIMPLE_STORY_BEGINNING ===
    Welcome to a simple adventure in Longship Bay!
    
    You find yourself standing at the entrance to a small tavern. The sign above the door reads "The Salty Dog" and swings gently in the evening breeze.
    
    What would you like to do?
    
    * [Enter the tavern]
        {story_phase = 1}
        -> TAVERN_ENTRANCE
    * [Look around outside]
        {story_phase = 1}
        -> OUTSIDE_EXPLORATION
    * [Check your belongings]
        {story_phase = 1}
        -> CHECK_INVENTORY

// Tavern entrance
=== TAVERN_ENTRANCE ===
    You push open the heavy wooden door and step inside. The tavern is warm and inviting, with a crackling fire in the hearth and the smell of hearty food in the air.
    
    Several patrons look up from their drinks as you enter. A burly man behind the bar gives you a friendly nod.
    
    * [Approach the bar]
        -> BAR_INTERACTION
    * [Find a table]
        -> TABLE_INTERACTION
    * [Return outside]
        -> SIMPLE_STORY_BEGINNING

// Bar interaction
=== BAR_INTERACTION ===
    "Welcome, stranger!" the bartender calls out. "What'll it be?"
    
    * [Order a drink]
        {player_reputation += 1}
        The bartender pours you a dark ale. "That'll warm your bones," he says with a smile.
        -> BAR_INTERACTION
    * [Ask about the town]
        "Longship Bay's a good place for those seeking adventure," he says. "Plenty of ships coming and going, always looking for crew."
        -> BAR_INTERACTION
    * [Return to tavern entrance]
        -> TAVERN_ENTRANCE

// Table interaction
=== TABLE_INTERACTION ===
    You find a quiet corner table and settle in. From here, you can observe the other patrons without drawing attention to yourself.
    
    You notice a group of sailors at a nearby table, their conversation animated and filled with laughter.
    
    * [Listen to their conversation]
        {player_intelligence += 1}
        You overhear them discussing a recent voyage to the Free Cities. They mention rough weather and a mysterious island they passed.
        -> TABLE_INTERACTION
    * [Join their conversation]
        {player_charisma += 1}
        {player_reputation += 1}
        They welcome you warmly and share stories of their adventures at sea.
        -> TABLE_INTERACTION
    * [Return to tavern entrance]
        -> TAVERN_ENTRANCE

// Outside exploration
=== OUTSIDE_EXPLORATION ===
    You take a moment to explore the area around the tavern. The cobblestone street is quiet, with only the distant sound of waves breaking against the harbor walls.
    
    You notice a notice board near the tavern entrance with several job postings.
    
    * [Check the notice board]
        -> NOTICE_BOARD
    * [Explore the harbor]
        -> HARBOR_EXPLORATION
    * [Return to tavern entrance]
        -> SIMPLE_STORY_BEGINNING

// Notice board
=== NOTICE_BOARD ===
    The notice board is covered with various job postings:
    
    - "Crew needed for merchant vessel - 50 gold per day"
    - "Escort caravan to inland city - 30 gold per day"
    - "Investigate missing fishermen - 100 gold reward"
    
    * [Apply for crew position]
        {story_phase = 2}
        -> CREW_APPLICATION
    * [Apply for caravan escort]
        {story_phase = 2}
        -> CARAVAN_APPLICATION
    * [Investigate missing fishermen]
        {story_phase = 2}
        -> INVESTIGATION_APPLICATION
    * [Return to outside exploration]
        -> OUTSIDE_EXPLORATION

// Harbor exploration
=== HARBOR_EXPLORATION ===
    You walk down to the harbor, where several ships are moored. The salty breeze is stronger here, and you can see sailors working on the decks of various vessels.
    
    One ship in particular catches your eye - a sleek merchant vessel with three masts.
    
    * [Approach the merchant ship]
        -> MERCHANT_SHIP
    * [Talk to the dock workers]
        -> DOCK_WORKERS
    * [Return to outside exploration]
        -> OUTSIDE_EXPLORATION

// Crew application
=== CREW_APPLICATION ===
    A well-dressed man approaches you after you show interest in the crew position.
    
    "You look like you can handle yourself," he says. "We sail at dawn. The pay's good, but the work's hard. What do you say?"
    
    * [Accept the job]
        {story_phase = 3}
        {player_reputation += 2}
        "Welcome aboard, sailor. Meet me at the docks at first light."
        -> JOB_ACCEPTED
    * [Decline politely]
        "Your loss. The offer stands if you change your mind."
        -> NOTICE_BOARD

// Job accepted
=== JOB_ACCEPTED ===
    Congratulations! You've secured a position as a crew member on the merchant vessel.
    
    Your adventure is just beginning!
    
    * [Continue your story]
        -> SIMPLE_STORY_END

// Check inventory
=== CHECK_INVENTORY ===
    You take a moment to check your belongings:
    
    {player_inventory:
        - {player_inventory}
    }
    
    {player_inventory.Count == 0:
        You don't have any items yet.
    }
    
    * [Return to story beginning]
        -> SIMPLE_STORY_BEGINNING

// Story conclusion
=== SIMPLE_STORY_END ===
    This simple story has demonstrated some basic Ink narrative features:
    
    - Character stats and development
    - Item management
    - Story branching and choices
    - Variable tracking
    - Conditional content
    
    You can expand this story by adding more locations, characters, and complex interactions.
    
    ~ END
