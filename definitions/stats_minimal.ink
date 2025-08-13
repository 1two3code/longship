// Minimal Stats Definitions - Longship Project
// This is a very simple, working version

// Base stats (these should match characters_simple.ink)
// Note: These are declared in characters_simple.ink, so we don't redeclare them here

// Effective stats
VAR effective_strength = 10
VAR effective_agility = 10
VAR effective_intelligence = 10
VAR effective_charisma = 10
VAR effective_wisdom = 10
VAR effective_constitution = 10

// Buffs and debuffs (empty lists)
VAR player_buffs = ()
VAR player_debuffs = ()

// Experience (declared in characters_simple.ink)

// Difficulty for checks
VAR difficulty = 10

// Simple stat calculation
=== calculate_effective_strength ===
    ~ effective_strength = player_strength
    {player_buffs ? "strength_boost":
        ~ effective_strength += 2
    }
    {player_debuffs ? "strength_penalty":
        ~ effective_strength -= 2
    }
    {effective_strength < 1:
        ~ effective_strength = 1
    }

// Simple skill check
=== perform_strength_check ===
    -> calculate_effective_strength
    {effective_strength >= difficulty:
        You succeed with your strength check!
        ~ player_experience += 10
    }
    {effective_strength < difficulty:
        You fail the strength check.
        ~ player_experience += 2
    }

// Stat-based outcomes
=== get_strength_outcome ===
    {effective_strength >= 15:
        Your impressive strength allows you to overcome the obstacle easily.
    }
    {effective_strength >= 10:
        Your strength is sufficient for the task.
    }
    {effective_strength >= 5:
        You struggle but manage to complete the task.
    }
    {effective_strength < 5:
        Your lack of strength makes this task nearly impossible.
    }
