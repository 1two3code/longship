// Simple Character Demo - Longship Project
// A working example based on the crime_scene.ink pattern

// Story variables
VAR player_name = ""
VAR player_background = ""
VAR player_reputation = 0

// Main story entry point
-> story_start

// Story start
=== story_start ===
    Welcome to Longship Bay!
    
    You find yourself at the bustling port city of Longship Bay, a place where fortunes are made and lost on the tides of adventure.
    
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
    
    * [I'm a merchant seeking fortune]
        ~ player_background = "merchant"
        ~ player_reputation = 5
        -> main_story
    * [I'm a warrior looking for glory]
        ~ player_background = "warrior"
        ~ player_reputation = 10
        -> main_story
    * [I'm a scholar pursuing knowledge]
        ~ player_background = "scholar"
        ~ player_reputation = 3
        -> main_story
    * [I'm a rogue seeking opportunity]
        ~ player_background = "rogue"
        ~ player_reputation = 2
        -> main_story

// Main story
=== main_story ===
    {player_background == "merchant":
        As a merchant, you know the value of connections. The docks are alive with traders from distant lands.
    - else:
        {player_background == "warrior":
            Your martial training serves you well here. The city guard gives you respectful nods as you pass.
        - else:
            {player_background == "scholar":
                The ancient library of Longship Bay calls to you. Knowledge is power, and you seek both.
            - else:
                The shadows of Longship Bay hold many secrets. You know how to move unseen and find what others miss.
            }
        }
    }
    
    You've arrived at a crossroads in the city. Which path will you take?
    
    * [Visit the Market District]
        -> market_scene
    * [Explore the Docks]
        -> docks_scene
    * [Check the Tavern]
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
        ~ player_reputation += 2
        You spend time browsing the various stalls, learning about the local goods and making small talk with merchants.
        -> market_encounter
    * [Look for work]
        ~ player_reputation += 1
        You ask around for employment opportunities.
        -> market_encounter
    * [Return to crossroads]
        -> main_story

// Market encounter
=== market_encounter ===
    While exploring the market, you encounter a local merchant who seems troubled.
    
    "Ah, {player_name}! I could use some help. My shipment was delayed, and I need someone to investigate the docks."
    
    * [Accept the job]
        ~ player_reputation += 3
        "I'll help you investigate. What can you tell me about the shipment?"
        -> job_complete
    * [Decline politely]
        ~ player_reputation += 1
        "I'm sorry, but I have other matters to attend to."
        -> main_story

// Docks scene
=== docks_scene ===
    The docks stretch along the bay, with ships of all sizes moored at the piers. Sailors and dockworkers bustle about their business.
    
    {player_background == "warrior":
        You notice the dock guards and assess the security measures in place.
    - else:
        You observe the various vessels and the busy activity.
    }
    
    * [Talk to the sailors]
        ~ player_reputation += 2
        You learn about recent voyages and local gossip.
        -> docks_encounter
    * [Inspect the ships]
        ~ player_reputation += 1
        You examine the various vessels and their cargo.
        -> docks_encounter
    * [Return to crossroads]
        -> main_story

// Docks encounter
=== docks_encounter ===
    A weathered sailor approaches you with a concerned expression.
    
    "You look like someone who can handle themselves. There's been some strange activity around the old warehouse. Care to investigate?"
    
    * [Investigate the warehouse]
        ~ player_reputation += 3
        "I'll check it out. What have you seen?"
        -> job_complete
    * [Ask for more details]
        ~ player_reputation += 1
        "What kind of strange activity?"
        -> job_complete
    * [Decline]
        ~ player_reputation += 1
        "Not my problem, friend."
        -> main_story

// Tavern scene
=== tavern_scene ===
    The Drunken Sailor tavern is warm and welcoming, filled with the sound of conversation and laughter. The air is thick with the smell of ale and hearty food.
    
    {player_background == "rogue":
        You spot several people with valuable items and potential marks.
    - else:
        You notice the friendly atmosphere and the various patrons.
    }
    
    * [Order a drink and listen]
        ~ player_reputation += 2
        You settle in and overhear some interesting local gossip.
        -> tavern_encounter
    * [Join a card game]
        ~ player_reputation += 1
        You find a friendly game of cards and join in.
        -> tavern_encounter
    * [Return to crossroads]
        -> main_story

// Tavern encounter
=== tavern_encounter ===
    A local patron recognizes you and strikes up a conversation.
    
    "Hey there! You're new in town, aren't you? I heard there's been some trouble at the old lighthouse. Someone should check it out."
    
    * [Investigate the lighthouse]
        ~ player_reputation += 3
        "I'll look into it. What kind of trouble?"
        -> job_complete
    * [Buy them a drink for more info]
        ~ player_reputation += 2
        "Tell me more about this trouble."
        -> job_complete
    * [Ignore the rumor]
        ~ player_reputation += 1
        "Probably just local superstition."
        -> main_story

// Job complete
=== job_complete ===
    You successfully complete your task and earn the gratitude of the locals.
    
    Your reputation in Longship Bay has grown to {player_reputation} points!
    
    * [Continue exploring]
        -> main_story
    * [End your adventure]
        -> story_end

// Story end
=== story_end ===
    Your time in Longship Bay has been eventful. You've made connections and built a reputation for yourself.
    
    Final Summary:
    - Name: {player_name}
    - Background: {player_background}
    - Reputation: {player_reputation} points
    
    {player_reputation >= 10:
        Your reputation in Longship Bay is excellent. People speak highly of you wherever you go.
    - else:
        {player_reputation >= 5:
            You've made a good impression on the locals. Many know your name and respect you.
        - else:
            You're still relatively unknown in Longship Bay, but you're making progress.
        }
    }
    
    * [Start a new adventure]
        -> story_start
    * [End your story]
        Thank you for playing the Character Demo!
        
        This demonstrates how Ink stories can track character progression, 
        provide branching narratives based on choices, and create immersive 
        interactive experiences.
        
        -> END
