// Main Story File - Longship Interactive Narrative
// This file contains the primary story structure and branching paths

// Include all definition files
INCLUDE definitions/characters.ink
INCLUDE definitions/items.ink
INCLUDE definitions/stats.ink
INCLUDE definitions/effects.ink

// Include story segments
INCLUDE characters/player.ink
INCLUDE characters/npcs.ink
INCLUDE locations/tavern.ink
INCLUDE locations/ship.ink
INCLUDE events/encounters.ink

// Global story variables
VAR player_name = ""
VAR current_location = "tavern"
VAR story_progress = 0
VAR player_reputation = 0
VAR days_passed = 0

// Main story entry point
=== function main_story() ===
    {story_progress == 0:
        -> START_OF_STORY
    }
    {story_progress == 1:
        -> TAVERN_SCENE
    }
    {story_progress == 2:
        -> SHIP_SCENE
    }
    {story_progress == 3:
        -> ENCOUNTER_SCENE
    }
    -> END_OF_STORY

// Story beginning
=== START_OF_STORY ===
    The salty breeze carries the promise of adventure as you step into the bustling port town of Longship Bay. Your boots crunch on the weathered cobblestones, and the distant sound of waves crashing against the harbor walls fills the air.
    
    Around you, merchants hawk their wares, sailors swap tales of distant lands, and the ever-present gulls circle overhead, their cries echoing off the stone buildings.
    
    What brings you to Longship Bay?
    
    * [I seek fortune and glory on the high seas]
        {player_reputation += 2}
        -> TAVERN_SCENE
    * [I'm running from something in my past]
        {player_reputation -= 1}
        -> TAVERN_SCENE
    * [I'm here to find someone]
        -> TAVERN_SCENE
    * [I don't know yet - let me explore]
        -> TAVERN_SCENE

// Tavern scene
=== TAVERN_SCENE ===
    {story_progress = 1}
    
    The familiar warmth of the tavern envelops you as you push through the heavy oak door. The air is thick with the smell of ale, wood smoke, and the promise of stories yet untold.
    
    {current_location = "tavern"}
    
    -> TAVERN_INTERACTIONS

=== TAVERN_INTERACTIONS ===
    Where would you like to go in the tavern?
    
    * [Approach the bar]
        -> BAR_INTERACTION
    * [Find a table and listen to conversations]
        -> TABLE_INTERACTION
    * [Check the notice board for jobs]
        -> NOTICE_BOARD
    * [Leave the tavern]
        -> LEAVE_TAVERN

=== BAR_INTERACTION ===
    The bartender, a grizzled man with salt-and-pepper hair and a scar across his cheek, looks up from polishing a tankard.
    
    "What'll it be, stranger?" he asks, his voice rough but not unfriendly.
    
    * [Order a drink]
        {player_reputation += 1}
        "Aye, that'll warm your bones," he says, pouring you a dark ale.
        -> TAVERN_INTERACTIONS
    * [Ask about the town]
        "Longship Bay's seen better days, but there's still gold to be found if you know where to look," he says cryptically.
        -> TAVERN_INTERACTIONS
    * [Inquire about work]
        "Work? Aye, there's always work for those willing to get their hands dirty. Check the board over there."
        -> TAVERN_INTERACTIONS

=== TABLE_INTERACTION ===
    You find a corner table and settle in, nursing your drink while listening to the conversations around you.
    
    {player_reputation += 1}
    
    The table next to you is occupied by a group of sailors discussing their recent voyage. You catch snippets about rough seas, a mysterious island, and something about "the old gods."
    
    * [Join their conversation]
        -> SAILOR_CONVERSATION
    * [Keep listening quietly]
        -> TAVERN_INTERACTIONS
    * [Move to another area]
        -> TAVERN_INTERACTIONS

=== NOTICE_BOARD ===
    The notice board is covered with various job postings, some more legitimate than others.
    
    * [Crew needed for merchant vessel - 50 gold per day]
        -> MERCHANT_CREW_JOB
    * [Escort caravan to inland city - 30 gold per day]
        -> CARAVAN_JOB
    * [Investigate missing fishermen - 100 gold reward]
        -> INVESTIGATION_JOB
    * [Return to tavern interactions]
        -> TAVERN_INTERACTIONS

=== MERCHANT_CREW_JOB ===
    The merchant captain, a well-dressed man with calculating eyes, approaches you after you show interest in the crew position.
    
    "You look like you can handle yourself," he says. "We sail at dawn. The pay's good, but the work's hard. What do you say?"
    
    * [Accept the job]
        {story_progress = 2}
        {current_location = "ship"}
        "Welcome aboard, sailor. Meet me at the docks at first light."
        -> SHIP_SCENE
    * [Decline politely]
        "Your loss. The offer stands if you change your mind."
        -> TAVERN_INTERACTIONS

=== LEAVE_TAVERN ===
    You step back out into the cool evening air. The town is quieter now, with most people having retreated indoors.
    
    * [Return to the tavern]
        -> TAVERN_INTERACTIONS
    * [Explore the town]
        -> TOWN_EXPLORATION
    * [Find an inn for the night]
        -> INN_SCENE

// Ship scene
=== SHIP_SCENE ===
    {story_progress = 2}
    
    Dawn breaks over Longship Bay as you step onto the deck of the merchant vessel. The ship is larger than you expected, with three masts and a crew of about twenty.
    
    The captain approaches you. "We're heading to the Free Cities. Should be a three-week voyage, weather permitting."
    
    * [Ask about your duties]
        -> SHIP_DUTIES
    * [Explore the ship]
        -> SHIP_EXPLORATION
    * [Get to know the crew]
        -> CREW_INTERACTION

=== SHIP_DUTIES ===
    "You'll be working the rigging, helping with navigation, and standing watch," the captain explains. "We'll teach you what you need to know."
    
    * [Accept the duties]
        -> SHIP_EXPLORATION
    * [Ask for more details]
        -> SHIP_DUTIES_DETAILED

=== SHIP_EXPLORATION ===
    The ship is well-maintained, with polished brass fittings and sturdy construction. You can see why the captain is confident about the voyage.
    
    * [Check the cargo hold]
        -> CARGO_HOLD
    * [Visit the galley]
        -> GALLEY
    * [Return to deck]
        -> SHIP_SCENE

// Encounter system
=== ENCOUNTER_SCENE ===
    {story_progress = 3}
    
    The voyage has been smooth so far, but as you approach the halfway point, dark clouds gather on the horizon.
    
    "Storm coming," the first mate calls out. "All hands on deck!"
    
    * [Help secure the rigging]
        -> STORM_ENCOUNTER
    * [Assist with navigation]
        -> NAVIGATION_ENCOUNTER
    * [Check on the cargo]
        -> CARGO_ENCOUNTER

=== STORM_ENCOUNTER ===
    The storm hits with ferocious intensity. Rain lashes the deck, and the ship pitches violently in the rough seas.
    
    {player_reputation += 3}
    
    You work alongside the crew, your muscles aching as you help secure lines and batten down hatches. The storm rages for hours, but eventually, the skies begin to clear.
    
    "Good work, sailor," the captain says. "You've earned your keep today."
    
    -> END_OF_STORY

// Story conclusion
=== END_OF_STORY ===
    The voyage continues, and you find yourself settling into the rhythm of life at sea. The crew has accepted you as one of their own, and you've learned more about yourself than you ever expected.
    
    As Longship Bay fades into the distance behind you, you realize that your journey has only just begun.
    
    ~ END
