// Minimal Test Story - Longship Project
// This is a simple test to verify story flow works

// Story variables
VAR player_name = "Test Player"
VAR story_progress = 0

// Main story entry point
=== START ===
    -> STORY_BEGINNING

// Story beginning
=== STORY_BEGINNING ===
    Welcome to the minimal test story!
    
    This is a simple test to verify that story flow works properly.
    
    Your name is {player_name}.
    
    * [Continue the story]
        ~ story_progress = 1
        -> STORY_CONTINUATION
    * [Check your status]
        -> STATUS_CHECK

// Story continuation
=== STORY_CONTINUATION ===
    Great! You've progressed to phase {story_progress}.
    
    This demonstrates that the story flow is working correctly.
    
    * [Continue to the end]
        ~ story_progress = 2
        -> STORY_END
    * [Go back to beginning]
        -> STORY_BEGINNING

// Status check
=== STATUS_CHECK ===
    Current Status:
    - Name: {player_name}
    - Progress: {story_progress}
    
    * [Return to story]
        -> STORY_BEGINNING

// Story end
=== STORY_END ===
    Congratulations! You've completed the minimal test story.
    
    Final Status:
    - Name: {player_name}
    - Progress: {story_progress}
    
    This confirms that the story flow is working properly.
    
    * [Play again]
        -> START
    * [End story]
        Thank you for testing!
