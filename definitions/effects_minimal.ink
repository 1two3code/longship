// Minimal Effects Definitions - Longship Project
// This is a working, simplified version for use as a library

// Effect management
=== add_buff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_buffs += effect_name
    
    -> main_story

=== add_debuff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_debuffs += effect_name
    
    -> main_story

=== remove_buff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_buffs -= effect_name
    
    -> main_story

=== remove_debuff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_debuffs -= effect_name
    
    -> main_story

=== clear_all_effects ===
    // This knot clears all buffs and debuffs
    
    ~ player_buffs = ()
    ~ player_debuffs = ()
    
    -> main_story

// Effect descriptions
=== describe_buffs ===
    // This knot describes current buffs
    
    {player_buffs ? ():
        You have no active buffs.
    - else:
        Active buffs: {player_buffs}
    }
    
    -> main_story

=== describe_debuffs ===
    // This knot describes current debuffs
    
    {player_debuffs ? ():
        You have no active debuffs.
    - else:
        Active debuffs: {player_debuffs}
    }
    
    -> main_story

// Common effects
=== apply_strength_boost ===
    ~ player_buffs += "Strength Boost"
    You feel stronger!
    
    -> main_story

=== apply_agility_boost ===
    ~ player_buffs += "Agility Boost"
    You feel more agile!
    
    -> main_story

=== apply_intelligence_boost ===
    ~ player_buffs += "Intelligence Boost"
    Your mind feels sharper!
    
    -> main_story

=== apply_strength_penalty ===
    ~ player_debuffs += "Strength Penalty"
    You feel weaker!
    
    -> main_story

=== apply_agility_penalty ===
    ~ player_debuffs += "Agility Penalty"
    You feel less coordinated!
    
    -> main_story

=== apply_intelligence_penalty ===
    ~ player_debuffs += "Intelligence Penalty"
    Your mind feels foggy!
    
    -> main_story
