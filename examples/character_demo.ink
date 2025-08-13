// Character Demo Story - Longship Project
// A comprehensive example demonstrating character creation and story progression

// Story variables
VAR player_name = ""
VAR player_background = ""
VAR player_reputation = 0
VAR story_phase = 0
VAR player_strength = 10
VAR player_buffs = ()
VAR player_debuffs = ()

// Main story entry point
-> character_creation

// Character creation section
=== character_creation ===
    Welcome to Longship Bay!
    
    You find yourself at the bustling port city of Longship Bay, a place where fortunes are made and lost on the tides of adventure.
    
    What is your name, traveler?
    
    * [Enter your name]
        ~ player_name = "Adventurer"
        -> background_selection
    * [I prefer to remain anonymous]
        ~ player_name = "The Mysterious One"
        -> background_selection

// Background selection
=== background_selection ===
    Very well, {player_name}. Now tell me, what brings you to Longship Bay?
    
    * [I'm a merchant seeking fortune]
        ~ player_background = "merchant"
        ~ player_reputation = 5
        ~ player_strength = 8
        -> story_beginning
    * [I'm a warrior looking for glory]
        ~ player_background = "warrior"
        ~ player_reputation = 10
        ~ player_strength = 15
        -> story_beginning
    * [I'm a scholar pursuing knowledge]
        ~ player_background = "scholar"
        ~ player_reputation = 3
        ~ player_strength = 6
        -> story_beginning
    * [I'm a rogue seeking opportunity]
        ~ player_background = "rogue"
        ~ player_reputation = 2
        ~ player_strength = 12
        -> story_beginning

// Story beginning
=== story_beginning ===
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
        ~ story_phase = 1
        -> market_district
    * [Explore the Docks]
        ~ story_phase = 1
        -> docks_exploration
    * [Check the Tavern]
        ~ story_phase = 1
        -> tavern_scene

// Market District
=== market_district ===
    The Market District is a vibrant maze of stalls and shops. Merchants call out their wares, and the air is filled with the scent of spices and fresh bread.
    
    {player_background == "merchant":
        Your merchant's eye spots several opportunities for profitable trades.
    - else:
        {player_background == "warrior":
            You notice several guards patrolling the area, keeping the peace.
        - else:
            {player_background == "scholar":
                You see ancient artifacts and rare books that could hold valuable knowledge.
            - else:
                You notice several pickpockets working the crowd, and a few valuable items left unattended.
            }
        }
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
        -> story_beginning

// Market encounter
=== market_encounter ===
    While exploring the market, you encounter a local merchant who seems troubled.
    
    "Ah, {player_name}! I could use some help. My shipment was delayed, and I need someone to investigate the docks."
    
    * [Accept the job]
        ~ player_reputation += 3
        ~ story_phase = 2
        "I'll help you investigate. What can you tell me about the shipment?"
        -> docks_investigation
    * [Decline politely]
        ~ player_reputation += 1
        "I'm sorry, but I have other matters to attend to."
        -> story_beginning
    * [Ask for payment first]
        ~ player_reputation += 2
        "What's in it for me?"
        -> docks_investigation

// Docks exploration
=== docks_exploration ===
    The docks stretch along the bay, with ships of all sizes moored at the piers. Sailors and dockworkers bustle about their business.
    
    {player_background == "merchant":
        You recognize several trading vessels and can estimate their cargo values.
    - else:
        {player_background == "warrior":
            You notice the dock guards and assess the security measures in place.
        - else:
            {player_background == "scholar":
                You observe the different ship designs and construction techniques from various cultures.
            - else:
                You spot several unguarded cargo areas and potential escape routes.
            }
        }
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
        -> story_beginning

// Docks encounter
=== docks_encounter ===
    A weathered sailor approaches you with a concerned expression.
    
    "You look like someone who can handle themselves. There's been some strange activity around the old warehouse. Care to investigate?"
    
    * [Investigate the warehouse]
        ~ player_reputation += 3
        ~ story_phase = 2
        "I'll check it out. What have you seen?"
        -> warehouse_investigation
    * [Ask for more details]
        ~ player_reputation += 1
        "What kind of strange activity?"
        -> warehouse_investigation
    * [Decline]
        ~ player_reputation += 1
        "Not my problem, friend."
        -> story_beginning

// Tavern scene
=== tavern_scene ===
    The Drunken Sailor tavern is warm and welcoming, filled with the sound of conversation and laughter. The air is thick with the smell of ale and hearty food.
    
    {player_background == "merchant":
        You notice several potential business contacts among the patrons.
    - else:
        {player_background == "warrior":
            You see a few other armed individuals, and the tavern's security measures.
        - else:
            {player_background == "scholar":
                You overhear interesting conversations about local history and legends.
            - else:
                You spot several people with valuable items and potential marks.
            }
        }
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
        -> story_beginning

// Tavern encounter
=== tavern_encounter ===
    A local patron recognizes you and strikes up a conversation.
    
    "Hey there! You're new in town, aren't you? I heard there's been some trouble at the old lighthouse. Someone should check it out."
    
    * [Investigate the lighthouse]
        ~ player_reputation += 3
        ~ story_phase = 2
        "I'll look into it. What kind of trouble?"
        -> lighthouse_investigation
    * [Buy them a drink for more info]
        ~ player_reputation += 2
        "Tell me more about this trouble."
        -> lighthouse_investigation
    * [Ignore the rumor]
        ~ player_reputation += 1
        "Probably just local superstition."
        -> story_beginning

// Investigation scenes
=== docks_investigation ===
    You make your way to the docks and begin investigating the delayed shipment.
    
    After some questioning, you discover that the shipment was diverted to a different warehouse. The merchant is relieved to hear the news.
    
    ~ player_reputation += 5
    ~ story_phase = 3
    
    "Thank you, {player_name}! You've been a great help. Here's a small reward for your trouble."
    
    * [Continue your adventure]
        -> story_beginning

=== warehouse_investigation ===
    The old warehouse is dark and foreboding. You carefully explore the area.
    
    You find evidence of smuggling activity, but no immediate threat. You report your findings to the local authorities.
    
    ~ player_reputation += 5
    ~ story_phase = 3
    
    "Good work, {player_name}. The city owes you a debt of gratitude."
    
    * [Continue your adventure]
        -> story_beginning

=== lighthouse_investigation ===
    The lighthouse stands tall on the rocky coast. You climb the spiral staircase to investigate.
    
    You discover that the lighthouse keeper has been ill, and the light hasn't been maintained properly. You help fix the mechanism.
    
    ~ player_reputation += 5
    ~ story_phase = 3
    
    "You've saved many ships tonight, {player_name}. The sailors will sing your praises."
    
    * [Continue your adventure]
        -> story_beginning

// Story conclusion
=== story_conclusion ===
    Your time in Longship Bay has been eventful. You've made connections, solved problems, and built a reputation for yourself.
    
    Final Summary:
    - Name: {player_name}
    - Background: {player_background}
    - Reputation: {player_reputation} points
    - Story Phase: {story_phase}
    - Strength: {player_strength}
    
    {player_reputation >= 10:
        Your reputation in Longship Bay is excellent. People speak highly of you wherever you go.
    - player_reputation >= 5:
        You've made a good impression on the locals. Many know your name and respect you.
    - else:
        You're still relatively unknown in Longship Bay, but you're making progress.
    }
    
    * [Start a new adventure]
        -> character_creation
    * [End your story]
        Thank you for playing the Character Demo!
        
        This demonstrates how Ink stories can track character progression, 
        provide branching narratives based on choices, and create immersive 
        interactive experiences.
        
        -> END
