// Standalone Simple Story - Longship Project
// This is a completely self-contained, working example

// Story variables
VAR player_name = ""
VAR story_progress = 0
VAR player_reputation = 0

// Main story entry point
=== START ===
    -> STORY_BEGINNING

// Story beginning
=== STORY_BEGINNING ===
    Welcome to a simple adventure!
    
    You find yourself at the entrance to a tavern. The sign above the door reads "The Salty Dog."
    
    What would you like to do?
    
    * [Enter the tavern]
        ~ story_progress = 1
        -> TAVERN_ENTRANCE
    * [Look around outside]
        ~ story_progress = 1
        -> OUTSIDE_EXPLORATION

// Tavern entrance
=== TAVERN_ENTRANCE ===
    You push open the heavy wooden door and step inside. The tavern is warm and inviting.
    
    A burly man behind the bar gives you a friendly nod.
    
    * [Approach the bar]
        -> BAR_INTERACTION
    * [Find a table]
        -> TABLE_INTERACTION
    * [Return outside]
        -> STORY_BEGINNING

// Bar interaction
=== BAR_INTERACTION ===
    "Welcome, stranger!" the bartender calls out. "What'll it be?"
    
    * [Order a drink]
        ~ player_reputation += 1
        The bartender pours you a dark ale. "That'll warm your bones," he says with a smile.
        -> BAR_INTERACTION
    * [Ask about the town]
        "This is Longship Bay, a good place for those seeking adventure," he says.
        -> BAR_INTERACTION
    * [Return to tavern entrance]
        -> TAVERN_ENTRANCE

// Table interaction
=== TABLE_INTERACTION ===
    You find a quiet corner table and settle in. From here, you can observe the other patrons.
    
    You notice a group of sailors at a nearby table, their conversation animated.
    
    * [Listen to their conversation]
        You overhear them discussing a recent voyage. They mention rough weather and a mysterious island.
        -> TABLE_INTERACTION
    * [Join their conversation]
        ~ player_reputation += 1
        They welcome you warmly and share stories of their adventures at sea.
        -> TABLE_INTERACTION
    * [Return to tavern entrance]
        -> TAVERN_ENTRANCE

// Outside exploration
=== OUTSIDE_EXPLORATION ===
    You take a moment to explore the area around the tavern. The cobblestone street is quiet.
    
    You notice a notice board near the tavern entrance with several job postings.
    
    * [Check the notice board]
        -> NOTICE_BOARD
    * [Return to tavern entrance]
        -> STORY_BEGINNING

// Notice board
=== NOTICE_BOARD ===
    The notice board is covered with various job postings:
    
    - "Crew needed for merchant vessel - 50 gold per day"
    - "Escort caravan to inland city - 30 gold per day"
    - "Investigate missing fishermen - 100 gold reward"
    
    * [Apply for crew position]
        ~ story_progress = 2
        -> CREW_APPLICATION
    * [Return to outside exploration]
        -> OUTSIDE_EXPLORATION

// Crew application
=== CREW_APPLICATION ===
    A well-dressed man approaches you after you show interest in the crew position.
    
    "You look like you can handle yourself," he says. "We sail at dawn. The pay's good, but the work's hard. What do you say?"
    
    * [Accept the job]
        ~ story_progress = 3
        ~ player_reputation += 2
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
        -> STORY_END

// Story conclusion
=== STORY_END ===
    This standalone story demonstrates basic Ink narrative features:
    
    - Story branching and choices
    - Variable tracking
    - Conditional content
    - Simple story flow
    
    You can expand this story by adding more locations, characters, and complex interactions.
    
    -> DONE
