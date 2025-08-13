// Simple Effects Definitions - Longship Project
// This is a working, simplified version

// Effect types
VAR effect_type_buff = 1
VAR effect_type_debuff = 2
VAR effect_type_temporary = 3
VAR effect_type_permanent = 4

// Effect durations
VAR effect_duration_instant = 0
VAR effect_duration_short = 3
VAR effect_duration_medium = 10
VAR effect_duration_long = 30
VAR effect_duration_permanent = -1

// Effect management
=== apply_effect ===
    ~ effect_name = name
    ~ effect_type = type
    ~ effect_duration = duration
    ~ effect_strength = strength
    
    {effect_type == effect_type_buff:
        ~ player_buffs -> effect_name
    }
    {effect_type == effect_type_debuff:
        ~ player_debuffs -> effect_name
    }
    {effect_type == effect_type_temporary:
        ~ player_status_effects -> effect_name
    }
    
    The {effect_name} effect has been applied to you.

=== remove_effect ===
    ~ effect_name = name
    
    {player_buffs ? effect_name:
        ~ player_buffs -= effect_name
        The {effect_name} buff has worn off.
    }
    {player_debuffs ? effect_name:
        ~ player_debuffs -= effect_name
        The {effect_name} debuff has worn off.
    }
    {player_status_effects ? effect_name:
        ~ player_status_effects -= effect_name
        The {effect_name} effect has ended.
    }

=== update_effect_durations ===
    // Update buff durations
    {player_buffs:
        ~ effect_duration -= 1
        {effect_duration <= 0:
            ~ remove_effect(effect_name)
        }
    }
    
    // Update debuff durations
    {player_debuffs:
        ~ effect_duration -= 1
        {effect_duration <= 0:
            ~ remove_effect(effect_name)
        }
    }
    
    // Update status effect durations
    {player_status_effects:
        ~ effect_duration -= 1
        {effect_duration <= 0:
            ~ remove_effect(effect_name)
        }
    }

// Predefined effects
=== apply_strength_boost ===
    ~ apply_effect("Strength Boost", effect_type_buff, effect_duration_medium, 2)
    ~ player_strength += 2

=== apply_agility_boost ===
    ~ apply_effect("Agility Boost", effect_type_buff, effect_duration_medium, 2)
    ~ player_agility += 2

=== apply_intelligence_boost ===
    ~ apply_effect("Intelligence Boost", effect_type_buff, effect_duration_medium, 2)
    ~ player_intelligence += 2

=== apply_charisma_boost ===
    ~ apply_effect("Charisma Boost", effect_type_buff, effect_duration_medium, 2)
    ~ player_charisma += 2

=== apply_wisdom_boost ===
    ~ apply_effect("Wisdom Boost", effect_type_buff, effect_duration_medium, 2)
    ~ player_wisdom += 2

=== apply_constitution_boost ===
    ~ apply_effect("Constitution Boost", effect_type_buff, effect_duration_medium, 2)
    ~ player_constitution += 2

=== apply_strength_penalty ===
    ~ apply_effect("Strength Penalty", effect_type_debuff, effect_duration_short, -2)
    ~ player_strength -= 2

=== apply_agility_penalty ===
    ~ apply_effect("Agility Penalty", effect_type_debuff, effect_duration_short, -2)
    ~ player_agility -= 2

=== apply_intelligence_penalty ===
    ~ apply_effect("Intelligence Penalty", effect_type_debuff, effect_duration_short, -2)
    ~ player_intelligence -= 2

=== apply_charisma_penalty ===
    ~ apply_effect("Charisma Penalty", effect_type_debuff, effect_duration_short, -2)
    ~ player_charisma -= 2

=== apply_wisdom_penalty ===
    ~ apply_effect("Wisdom Penalty", effect_type_debuff, effect_duration_short, -2)
    ~ player_wisdom -= 2

=== apply_constitution_penalty ===
    ~ apply_effect("Constitution Penalty", effect_type_debuff, effect_duration_short, -2)
    ~ player_constitution -= 2

// Special effects
=== apply_poison ===
    ~ apply_effect("Poison", effect_type_debuff, effect_duration_medium, -3)
    ~ player_constitution -= 3
    You feel the poison coursing through your veins.

=== apply_healing ===
    ~ apply_effect("Healing", effect_type_buff, effect_duration_instant, 5)
    ~ player_constitution += 5
    You feel your wounds healing rapidly.

=== apply_inspiration ===
    ~ apply_effect("Inspiration", effect_type_buff, effect_duration_short, 3)
    ~ player_intelligence += 3
    ~ player_wisdom += 3
    You feel inspired and more insightful.

=== apply_fear ===
    ~ apply_effect("Fear", effect_type_debuff, effect_duration_short, -2)
    ~ player_charisma -= 2
    ~ player_wisdom -= 2
    Fear grips your heart, making you less effective.

=== apply_rage ===
    ~ apply_effect("Rage", effect_type_buff, effect_duration_short, 3)
    ~ player_strength += 3
    ~ player_constitution += 2
    ~ player_intelligence -= 1
    ~ player_charisma -= 1
    Rage fills you with strength but clouds your judgment.

// Effect-based story outcomes
=== get_effect_outcome ===
    {player_buffs ? "Strength Boost":
        Your enhanced strength makes this task easier.
    }
    {player_buffs ? "Agility Boost":
        Your improved agility helps you move more gracefully.
    }
    {player_buffs ? "Intelligence Boost":
        Your sharpened mind quickly finds solutions.
    }
    {player_buffs ? "Charisma Boost":
        Your enhanced charm makes social interactions smoother.
    }
    {player_buffs ? "Wisdom Boost":
        Your increased wisdom guides you to better decisions.
    }
    {player_buffs ? "Constitution Boost":
        Your enhanced endurance helps you persevere.
    }
    {player_debuffs ? "Strength Penalty":
        Your weakened strength makes physical tasks difficult.
    }
    {player_debuffs ? "Agility Penalty":
        Your reduced agility makes you clumsy.
    }
    {player_debuffs ? "Intelligence Penalty":
        Your dulled mind struggles with complex problems.
    }
    {player_debuffs ? "Charisma Penalty":
        Your reduced charm makes social interactions awkward.
    }
    {player_debuffs ? "Wisdom Penalty":
        Your diminished wisdom leads to poor decisions.
    }
    {player_debuffs ? "Constitution Penalty":
        Your weakened constitution makes you tire easily.
    }
    {player_status_effects ? "Poison":
        The poison continues to weaken you.
    }
    {player_status_effects ? "Healing":
        You continue to recover from your injuries.
    }
    {player_status_effects ? "Inspiration":
        Your inspiration continues to guide you.
    }
    {player_status_effects ? "Fear":
        Fear continues to cloud your judgment.
    }
    {player_status_effects ? "Rage":
        Your rage continues to fuel your strength.
    }

// Effect removal functions
=== remove_all_buffs ===
    ~ player_buffs = ()
    All your buffs have been removed.

=== remove_all_debuffs ===
    ~ player_debuffs = ()
    All your debuffs have been removed.

=== remove_all_effects ===
    ~ player_status_effects = ()
    All your status effects have been removed.

=== clear_all_effects ===
    ~ remove_all_buffs
    ~ remove_all_debuffs
    ~ remove_all_effects
