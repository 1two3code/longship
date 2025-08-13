// Minimal Stats Definitions - Longship Project
// This is a working, simplified version for use as a library

// Stat calculation functions
=== calculate_effective_strength ===
    // This knot calculates effective strength including buffs/debuffs
    // It expects player_strength, player_buffs, and player_debuffs to be set
    // Sets effective_strength_result
    
    ~ effective_strength_result = player_strength
    
    {player_buffs ? "Strength Boost":
        ~ effective_strength_result += 2
    }
    {player_debuffs ? "Strength Penalty":
        ~ effective_strength_result -= 2
    }
    
    -> main_story

=== calculate_effective_agility ===
    // This knot calculates effective agility including buffs/debuffs
    // It expects player_agility, player_buffs, and player_debuffs to be set
    // Sets effective_agility_result
    
    ~ effective_agility_result = player_agility
    
    {player_buffs ? "Agility Boost":
        ~ effective_agility_result += 2
    }
    {player_debuffs ? "Agility Penalty":
        ~ effective_agility_result -= 2
    }
    
    -> main_story

=== calculate_effective_intelligence ===
    // This knot calculates effective intelligence including buffs/debuffs
    // It expects player_intelligence, player_buffs, and player_debuffs to be set
    // Sets effective_intelligence_result
    
    ~ effective_intelligence_result = player_intelligence
    
    {player_buffs ? "Intelligence Boost":
        ~ effective_intelligence_result += 2
    }
    {player_debuffs ? "Intelligence Penalty":
        ~ effective_intelligence_result -= 2
    }
    
    -> main_story

// Skill check functions
=== strength_check ===
    // This knot performs a strength-based skill check
    // It expects difficulty to be set
    // Sets strength_check_result
    
    ~ effective_strength = player_strength
    {player_buffs ? "Strength Boost":
        ~ effective_strength += 2
    }
    {player_debuffs ? "Strength Penalty":
        ~ effective_strength -= 2
    }
    
    {effective_strength >= difficulty:
        ~ strength_check_result = true
    - else:
        ~ strength_check_result = false
    }
    
    -> main_story

=== agility_check ===
    // This knot performs an agility-based skill check
    // It expects difficulty to be set
    // Sets agility_check_result
    
    ~ effective_agility = player_agility
    {player_buffs ? "Agility Boost":
        ~ effective_agility += 2
    }
    {player_debuffs ? "Agility Penalty":
        ~ effective_agility -= 2
    }
    
    {effective_agility >= difficulty:
        ~ agility_check_result = true
    - else:
        ~ agility_check_result = false
    }
    
    -> main_story

=== intelligence_check ===
    // This knot performs an intelligence-based skill check
    // It expects difficulty to be set
    // Sets intelligence_check_result
    
    ~ effective_intelligence = player_intelligence
    {player_buffs ? "Intelligence Boost":
        ~ effective_intelligence += 2
    }
    {player_debuffs ? "Intelligence Penalty":
        ~ effective_intelligence -= 2
    }
    
    {effective_intelligence >= difficulty:
        ~ intelligence_check_result = true
    - else:
        ~ intelligence_check_result = false
    }
    
    -> main_story
