// Simple Stats Definitions - Longship Project
// This is a working, simplified version

// Stat calculation functions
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

=== calculate_effective_agility ===
    ~ effective_agility = player_agility
    {player_buffs ? "agility_boost":
        ~ effective_agility += 2
    }
    {player_debuffs ? "agility_penalty":
        ~ effective_agility -= 2
    }
    {effective_agility < 1:
        ~ effective_agility = 1
    }

=== calculate_effective_intelligence ===
    ~ effective_intelligence = player_intelligence
    {player_buffs ? "intelligence_boost":
        ~ effective_intelligence += 2
    }
    {player_debuffs ? "intelligence_penalty":
        ~ effective_intelligence -= 2
    }
    {effective_intelligence < 1:
        ~ effective_intelligence = 1
    }

=== calculate_effective_charisma ===
    ~ effective_charisma = player_charisma
    {player_buffs ? "charisma_boost":
        ~ effective_charisma += 2
    }
    {player_debuffs ? "charisma_penalty":
        ~ effective_charisma -= 2
    }
    {effective_charisma < 1:
        ~ effective_charisma = 1
    }

=== calculate_effective_wisdom ===
    ~ effective_wisdom = player_wisdom
    {player_buffs ? "wisdom_boost":
        ~ effective_wisdom += 2
    }
    {player_debuffs ? "wisdom_penalty":
        ~ effective_wisdom -= 2
    }
    {effective_wisdom < 1:
        ~ effective_wisdom = 1
    }

=== calculate_effective_constitution ===
    ~ effective_constitution = player_constitution
    {player_buffs ? "constitution_boost":
        ~ effective_constitution += 2
    }
    {player_debuffs ? "constitution_penalty":
        ~ effective_constitution -= 2
    }
    {effective_constitution < 1:
        ~ effective_constitution = 1
    }

// Skill check functions
=== perform_strength_check ===
    -> calculate_effective_strength
    {effective_strength >= difficulty:
        You succeed with your strength check!
        -> SUCCESS
    }
    {effective_strength < difficulty:
        You fail the strength check.
        -> FAILURE
    }

=== perform_agility_check ===
    -> calculate_effective_agility
    {effective_agility >= difficulty:
        You succeed with your agility check!
        -> SUCCESS
    }
    {effective_agility < difficulty:
        You fail the agility check.
        -> FAILURE
    }

=== perform_intelligence_check ===
    -> calculate_effective_intelligence
    {effective_intelligence >= difficulty:
        You succeed with your intelligence check!
        -> SUCCESS
    }
    {effective_intelligence < difficulty:
        You fail the intelligence check.
        -> FAILURE
    }

=== perform_charisma_check ===
    -> calculate_effective_charisma
    {effective_charisma >= difficulty:
        You succeed with your charisma check!
        -> SUCCESS
    }
    {effective_charisma < difficulty:
        You fail the charisma check.
        -> FAILURE
    }

=== perform_wisdom_check ===
    -> calculate_effective_wisdom
    {effective_wisdom >= difficulty:
        You succeed with your wisdom check!
        -> SUCCESS
    }
    {effective_wisdom < difficulty:
        You fail the wisdom check.
        -> FAILURE
    }

=== perform_constitution_check ===
    -> calculate_effective_constitution
    {effective_constitution >= difficulty:
        You succeed with your constitution check!
        -> SUCCESS
    }
    {effective_constitution < difficulty:
        You fail the constitution check.
        -> FAILURE
    }

// Stat-based story outcomes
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

=== get_agility_outcome ===
    {effective_agility >= 15:
        Your exceptional agility makes this look effortless.
    }
    {effective_agility >= 10:
        Your agility serves you well in this situation.
    }
    {effective_agility >= 5:
        You manage to complete the task with some difficulty.
    }
    {effective_agility < 5:
        Your clumsiness makes this task very challenging.
    }

=== get_intelligence_outcome ===
    {effective_intelligence >= 15:
        Your brilliant mind quickly solves the problem.
    }
    {effective_intelligence >= 10:
        Your intelligence helps you understand the situation.
    }
    {effective_intelligence >= 5:
        You figure out a solution after some thought.
    }
    {effective_intelligence < 5:
        The complexity of the situation overwhelms you.
    }

=== get_charisma_outcome ===
    {effective_charisma >= 15:
        Your charm and charisma win everyone over instantly.
    }
    {effective_charisma >= 10:
        Your social skills help you navigate the situation.
    }
    {effective_charisma >= 5:
        You manage to communicate effectively.
    }
    {effective_charisma < 5:
        Your poor social skills make this interaction difficult.
    }

=== get_wisdom_outcome ===
    {effective_wisdom >= 15:
        Your wisdom reveals the deeper meaning of the situation.
    }
    {effective_wisdom >= 10:
        Your wisdom guides you to make good decisions.
    }
    {effective_wisdom >= 5:
        You use your experience to understand what's happening.
    }
    {effective_wisdom < 5:
        Your lack of wisdom leaves you confused about the situation.
    }

=== get_constitution_outcome ===
    {effective_constitution >= 15:
        Your incredible endurance allows you to persevere.
    }
    {effective_constitution >= 10:
        Your constitution helps you withstand the challenge.
    }
    {effective_constitution >= 5:
        You manage to endure despite the difficulty.
    }
    {effective_constitution < 5:
        Your poor constitution makes this very taxing.
    }

// Success and failure outcomes
=== SUCCESS ===
    You succeed in your endeavor!
    ~ player_experience += 10

=== FAILURE ===
    You fail to accomplish your goal.
    ~ player_experience += 2
