// Player Character Story Content - Longship Interactive Narrative
// This file contains player character creation and development story content

// Character creation story
=== CHARACTER_CREATION ===
    The salty breeze carries the promise of adventure as you step into the bustling port town of Longship Bay. Your boots crunch on the weathered cobblestones, and the distant sound of waves crashing against the harbor walls fills the air.
    
    Before you begin your journey, tell me about yourself.
    
    What is your name?
    
    * [Enter your name]
        -> SET_PLAYER_NAME

=== SET_PLAYER_NAME ===
    {player_name = "Adventurer"}
    
    {player_name}, a fine name for someone seeking their fortune on the high seas.
    
    Now, tell me about your background. What skills and experiences do you bring to this adventure?
    
    {get_background_options()}

// Character development story branches
=== CHARACTER_DEVELOPMENT ===
    As you continue your journey, you find opportunities to develop your skills and character.
    
    What would you like to focus on?
    
    * [Improve your physical abilities]
        -> PHYSICAL_TRAINING
    * [Develop your social skills]
        -> SOCIAL_TRAINING
    * [Enhance your knowledge]
        -> KNOWLEDGE_TRAINING
    * [Work on your mental discipline]
        -> MENTAL_TRAINING
    * [Return to main story]
        -> main_story()

=== PHYSICAL_TRAINING ===
    You find a quiet spot on the ship to practice your physical skills.
    
    * [Practice strength training]
        {modify_stat("strength", 1)}
        {gain_experience(10)}
        You feel stronger after your training session.
        -> CHARACTER_DEVELOPMENT
    * [Practice agility exercises]
        {modify_stat("agility", 1)}
        {gain_experience(10)}
        You feel more nimble and coordinated.
        -> CHARACTER_DEVELOPMENT
    * [Build endurance]
        {modify_stat("constitution", 1)}
        {gain_experience(10)}
        You feel more resilient and hardy.
        -> CHARACTER_DEVELOPMENT
    * [Return to character development]
        -> CHARACTER_DEVELOPMENT

=== SOCIAL_TRAINING ===
    You seek out opportunities to improve your social skills.
    
    * [Practice conversation with crew members]
        {modify_stat("charisma", 1)}
        {gain_experience(10)}
        You feel more comfortable in social situations.
        -> CHARACTER_DEVELOPMENT
    * [Learn to read people better]
        {modify_stat("wisdom", 1)}
        {gain_experience(10)}
        You feel more perceptive about others.
        -> CHARACTER_DEVELOPMENT
    * [Study local customs and languages]
        {modify_stat("intelligence", 1)}
        {gain_experience(10)}
        You feel more knowledgeable about different cultures.
        -> CHARACTER_DEVELOPMENT
    * [Return to character development]
        -> CHARACTER_DEVELOPMENT

=== KNOWLEDGE_TRAINING ===
    You dedicate time to expanding your knowledge and understanding.
    
    * [Study navigation and seamanship]
        {modify_stat("intelligence", 1)}
        {gain_experience(10)}
        You learn more about the art of sailing.
        -> CHARACTER_DEVELOPMENT
    * [Research local history and legends]
        {modify_stat("wisdom", 1)}
        {gain_experience(10)}
        You discover fascinating stories about the region.
        -> CHARACTER_DEVELOPMENT
    * [Learn about trade and commerce]
        {modify_stat("intelligence", 1)}
        {gain_experience(10)}
        You gain insights into the world of trade.
        -> CHARACTER_DEVELOPMENT
    * [Return to character development]
        -> CHARACTER_DEVELOPMENT

=== MENTAL_TRAINING ===
    You work on developing your mental discipline and focus.
    
    * [Practice meditation and mindfulness]
        {modify_stat("wisdom", 1)}
        {gain_experience(10)}
        You feel more centered and focused.
        -> CHARACTER_DEVELOPMENT
    * [Work on problem-solving skills]
        {modify_stat("intelligence", 1)}
        {gain_experience(10)}
        You feel more capable of handling complex situations.
        -> CHARACTER_DEVELOPMENT
    * [Develop your intuition]
        {modify_stat("wisdom", 1)}
        {gain_experience(10)}
        You feel more in tune with your instincts.
        -> CHARACTER_DEVELOPMENT
    * [Return to character development]
        -> CHARACTER_DEVELOPMENT

// Character reflection moments
=== CHARACTER_REFLECTION ===
    As you take a moment to reflect on your journey so far, you consider how you've grown and changed.
    
    {player_level > 1:
        You've come a long way since you first arrived in Longship Bay. Your experiences have shaped you into a more capable and worldly person.
    }
    
    {player_reputation > 0:
        You've built a reputation for yourself in this town. People know your name and respect your abilities.
    }
    
    What aspect of your journey has been most meaningful to you?
    
    * [The friendships you've made]
        The bonds you've formed with the crew and townspeople have given you a sense of belonging you never expected to find.
        -> CHARACTER_REFLECTION_CONTINUE
    * [The skills you've developed]
        You've grown stronger, wiser, and more capable. Every challenge has made you better.
        -> CHARACTER_REFLECTION_CONTINUE
    * [The adventures you've had]
        The excitement and danger of life at sea has awakened something in you that you never knew existed.
        -> CHARACTER_REFLECTION_CONTINUE
    * [The knowledge you've gained]
        You've learned so much about the world, about people, and about yourself.
        -> CHARACTER_REFLECTION_CONTINUE

=== CHARACTER_REFLECTION_CONTINUE ===
    As you continue to reflect, you realize that this journey is far from over. There are still many seas to sail, many people to meet, and many stories to discover.
    
    What do you hope to achieve next?
    
    * [Become a master sailor]
        The sea calls to you, and you want to master all its secrets and challenges.
        -> CHARACTER_REFLECTION_END
    * [Build a trading empire]
        You see opportunities for wealth and influence in the world of commerce.
        -> CHARACTER_REFLECTION_END
    * [Explore uncharted territories]
        The unknown beckons, and you want to be the first to discover its wonders.
        -> CHARACTER_REFLECTION_END
    * [Help others find their way]
        Your experiences have taught you the value of guidance and mentorship.
        -> CHARACTER_REFLECTION_END

=== CHARACTER_REFLECTION_END ===
    Whatever path you choose, you know that your journey in Longship Bay has prepared you well for the adventures that lie ahead.
    
    You're ready for whatever comes next.
    
    -> main_story()

// Character status display
=== DISPLAY_CHARACTER_STATUS ===
    === CHARACTER_STATUS_HEADER ===
        Character Status - {player_name}
        
    === CHARACTER_STATUS_STATS ===
        Level: {player_level}
        Experience: {player_experience}/{experience_to_next_level}
        
        Strength: {player_strength}
        Agility: {player_agility}
        Intelligence: {player_intelligence}
        Charisma: {player_charisma}
        Wisdom: {player_wisdom}
        Constitution: {player_constitution}
        
    === CHARACTER_STATUS_RELATIONSHIPS ===
        Captain: {relationship_captain}
        Crew: {relationship_crew}
        Townsfolk: {relationship_townsfolk}
        
    === CHARACTER_STATUS_EFFECTS ===
        Active Effects:
        {active_effects:
            - {active_effects} ({effect_durations -> active_effects} turns remaining)
        }
        
    === CHARACTER_STATUS_INVENTORY ===
        Inventory:
        {player_inventory:
            - {player_inventory}
        }
        
    * [Return to story]
        ~ return
