// Minimal Effects Definitions - Longship Project
// This is a working, simplified version for use as a library

// Effect management
=== add_buff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_buffs += effect_name

=== add_debuff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_debuffs += effect_name

=== remove_buff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_buffs -= effect_name

=== remove_debuff ===
    // This knot can be called from the main story
    // It expects effect_name to be set
    
    ~ player_debuffs -= effect_name

=== clear_all_effects ===
    // This knot clears all buffs and debuffs
    
    ~ player_buffs = ()
    ~ player_debuffs = ()

// Effect descriptions
=== describe_buffs ===
    // This knot describes current buffs
    
    {player_buffs ? ():
        You have no active buffs.
    - else:
        Active buffs: {player_buffs}
    }

=== describe_debuffs ===
    // This knot describes current debuffs
    
    {player_debuffs ? ():
        You have no active debuffs.
    - else:
        Active debuffs: {player_debuffs}
    }

// Common effects
=== apply_strength_boost ===
    ~ player_buffs += "Strength Boost"
    You feel stronger!

=== apply_agility_boost ===
    ~ player_buffs += "Agility Boost"
    You feel more agile!

=== apply_intelligence_boost ===
    ~ player_buffs += "Intelligence Boost"
    Your mind feels sharper!

=== apply_strength_penalty ===
    ~ player_debuffs += "Strength Penalty"
    You feel weaker!

=== apply_agility_penalty ===
    ~ player_debuffs += "Agility Penalty"
    You feel less coordinated!

=== apply_intelligence_penalty ===
    ~ player_debuffs += "Intelligence Penalty"
    Your mind feels foggy!
