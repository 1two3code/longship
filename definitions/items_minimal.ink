// Minimal Item Definitions - Longship Project
// This is a working, simplified version for use as a library

// Item types (these will be declared in the main story)
// VAR player_inventory = ()

// Item management
=== add_item ===
    // This knot can be called from the main story
    // It expects item_name to be set
    
    ~ player_inventory += item_name
    
    -> main_story

=== remove_item ===
    // This knot can be called from the main story
    // It expects item_name to be set
    
    ~ player_inventory -= item_name
    
    -> main_story

=== check_item ===
    // This knot can be called from the main story
    // It expects item_name to be set
    // Sets has_item to true/false
    
    {player_inventory ? item_name:
        ~ has_item = true
    - else:
        ~ has_item = false
    }
    
    -> main_story

=== list_inventory ===
    // This knot displays the player's inventory
    
    {player_inventory ? ():
        You don't have any items.
    - else:
        You are carrying:
        {player_inventory}
    }
    
    -> main_story
