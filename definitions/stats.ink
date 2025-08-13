// Stats System - Longship Interactive Narrative
// This file contains stat calculations, modifiers, and stat-based story outcomes

// Stat calculation functions
=== function calculate_effective_stat(base_stat, modifiers) ===
    ~ return base_stat + modifiers

=== function calculate_skill_check(stat_name, difficulty) ===
    {stat_name == "strength":
        ~ return player_strength
    }
    {stat_name == "agility":
        ~ return player_agility
    }
    {stat_name == "intelligence":
        ~ return player_intelligence
    }
    {stat_name == "charisma":
        ~ return player_charisma
    }
    {stat_name == "wisdom":
        ~ return player_wisdom
    }
    {stat_name == "constitution":
        ~ return player_constitution
    }
    ~ return 0

=== function make_skill_check(stat_name, difficulty) ===
    {calculate_skill_check(stat_name, difficulty) >= difficulty:
        ~ return true
    }
    ~ return false

// Stat-based story outcomes
=== function get_strength_outcome() ===
    {player_strength >= 15:
        ~ return "exceptional"
    }
    {player_strength >= 12:
        ~ return "good"
    }
    {player_strength >= 8:
        ~ return "average"
    }
    ~ return "poor"

=== function get_agility_outcome() ===
    {player_agility >= 15:
        ~ return "exceptional"
    }
    {player_agility >= 12:
        ~ return "good"
    }
    {player_agility >= 8:
        ~ return "average"
    }
    ~ return "poor"

=== function get_intelligence_outcome() ===
    {player_intelligence >= 15:
        ~ return "exceptional"
    }
    {player_intelligence >= 12:
        ~ return "good"
    }
    {player_intelligence >= 8:
        ~ return "average"
    }
    ~ return "poor"

=== function get_charisma_outcome() ===
    {player_charisma >= 15:
        ~ return "exceptional"
    }
    {player_charisma >= 12:
        ~ return "good"
    }
    {player_charisma >= 8:
        ~ return "average"
    }
    ~ return "poor"

=== function get_wisdom_outcome() ===
    {player_wisdom >= 15:
        ~ return "exceptional"
    }
    {player_wisdom >= 12:
        ~ return "good"
    }
    {player_wisdom >= 8:
        ~ return "average"
    }
    ~ return "poor"

=== function get_constitution_outcome() ===
    {player_constitution >= 15:
        ~ return "exceptional"
    }
    {player_constitution >= 12:
        ~ return "good"
    }
    {player_constitution >= 8:
        ~ return "average"
    }
    ~ return "poor"

// Stat-based story branches
=== function strength_based_story() ===
    {get_strength_outcome() == "exceptional":
        Your exceptional strength allows you to easily handle the heavy lifting. The crew is impressed by your capabilities.
        {player_reputation += 2}
        {gain_experience(25)}
    }
    {get_strength_outcome() == "good":
        Your good strength serves you well. You complete the task with relative ease.
        {player_reputation += 1}
        {gain_experience(15)}
    }
    {get_strength_outcome() == "average":
        Your average strength is sufficient for the task, though it takes some effort.
        {gain_experience(10)}
    }
    {get_strength_outcome() == "poor":
        Your poor strength makes this task quite challenging. You struggle but eventually succeed.
        {gain_experience(5)}
    }

=== function agility_based_story() ===
    {get_agility_outcome() == "exceptional":
        Your exceptional agility makes this task look effortless. You move with grace and precision.
        {player_reputation += 2}
        {gain_experience(25)}
    }
    {get_agility_outcome() == "good":
        Your good agility allows you to complete the task smoothly and efficiently.
        {player_reputation += 1}
        {gain_experience(15)}
    }
    {get_agility_outcome() == "average":
        Your average agility is adequate for the task, though you're not particularly graceful.
        {gain_experience(10)}
    }
    {get_agility_outcome() == "poor":
        Your poor agility makes this task awkward and difficult. You manage, but it's not pretty.
        {gain_experience(5)}
    }

=== function intelligence_based_story() ===
    {get_intelligence_outcome() == "exceptional":
        Your exceptional intelligence allows you to quickly understand and solve the problem. You impress everyone with your insight.
        {player_reputation += 2}
        {gain_experience(25)}
    }
    {get_intelligence_outcome() == "good":
        Your good intelligence helps you figure out the solution with some thought.
        {player_reputation += 1}
        {gain_experience(15)}
    }
    {get_intelligence_outcome() == "average":
        Your average intelligence is sufficient to work through the problem, though it takes time.
        {gain_experience(10)}
    }
    {get_intelligence_outcome() == "poor":
        Your poor intelligence makes this problem quite challenging. You eventually figure it out through trial and error.
        {gain_experience(5)}
    }

=== function charisma_based_story() ===
    {get_charisma_outcome() == "exceptional":
        Your exceptional charisma makes the conversation flow naturally. You easily win them over.
        {player_reputation += 2}
        {gain_experience(25)}
    }
    {get_charisma_outcome() == "good":
        Your good charisma helps you make a positive impression and build rapport.
        {player_reputation += 1}
        {gain_experience(15)}
    }
    {get_charisma_outcome() == "average":
        Your average charisma allows you to communicate effectively, though you're not particularly persuasive.
        {gain_experience(10)}
    }
    {get_charisma_outcome() == "poor":
        Your poor charisma makes the conversation awkward, but you manage to get your point across.
        {gain_experience(5)}
    }

=== function wisdom_based_story() ===
    {get_wisdom_outcome() == "exceptional":
        Your exceptional wisdom allows you to see through deception and understand the deeper meaning. You make excellent decisions.
        {player_reputation += 2}
        {gain_experience(25)}
    }
    {get_wisdom_outcome() == "good":
        Your good wisdom helps you make sound judgments and avoid obvious pitfalls.
        {player_reputation += 1}
        {gain_experience(15)}
    }
    {get_wisdom_outcome() == "average":
        Your average wisdom is sufficient for most situations, though you might miss subtle clues.
        {gain_experience(10)}
    }
    {get_wisdom_outcome() == "poor":
        Your poor wisdom makes it difficult to read situations accurately. You often second-guess yourself.
        {gain_experience(5)}
    }

=== function constitution_based_story() ===
    {get_constitution_outcome() == "exceptional":
        Your exceptional constitution allows you to endure hardship without complaint. You inspire others with your resilience.
        {player_reputation += 2}
        {gain_experience(25)}
    }
    {get_constitution_outcome() == "good":
        Your good constitution helps you handle the physical demands with relative ease.
        {player_reputation += 1}
        {gain_experience(15)}
    }
    {get_constitution_outcome() == "average":
        Your average constitution is adequate for the task, though you feel the strain.
        {gain_experience(10)}
    }
    {get_constitution_outcome() == "poor":
        Your poor constitution makes this physically demanding task quite challenging. You struggle but persevere.
        {gain_experience(5)}
    }

// Stat-based choice outcomes
=== function get_choice_outcome(primary_stat, secondary_stat, difficulty) ===
    {make_skill_check(primary_stat, difficulty):
        ~ return "success"
    }
    {make_skill_check(secondary_stat, difficulty - 2):
        ~ return "partial_success"
    }
    ~ return "failure"

// Stat-based relationship modifiers
=== function calculate_relationship_bonus(stat_name) ===
    {stat_name == "charisma":
        ~ return player_charisma / 5
    }
    {stat_name == "intelligence":
        ~ return player_intelligence / 10
    }
    {stat_name == "wisdom":
        ~ return player_wisdom / 10
    }
    ~ return 0

// Stat-based item requirements
=== function can_use_item(item_name, requirement_stat, requirement_value) ===
    {requirement_stat == "strength":
        ~ return player_strength >= requirement_value
    }
    {requirement_stat == "agility":
        ~ return player_agility >= requirement_value
    }
    {requirement_stat == "intelligence":
        ~ return player_intelligence >= requirement_value
    }
    {requirement_stat == "charisma":
        ~ return player_charisma >= requirement_value
    }
    {requirement_stat == "wisdom":
        ~ return player_wisdom >= requirement_value
    }
    {requirement_stat == "constitution":
        ~ return player_constitution >= requirement_value
    }
    ~ return false

// Stat-based story progression
=== function check_story_requirements() ===
    {player_level >= 3 && player_reputation >= 5:
        ~ return "ready_for_advanced_content"
    }
    {player_level >= 2 && player_reputation >= 3:
        ~ return "ready_for_intermediate_content"
    }
    ~ return "basic_content_only"

// Stat-based random events
=== function get_random_event_chance() ===
    {player_wisdom >= 12:
        ~ return 0.8
    }
    {player_wisdom >= 8:
        ~ return 0.6
    }
    ~ return 0.4

// Stat-based dialogue options
=== function get_available_dialogue_options() ===
    VAR options = LIST()
    
    {player_intelligence >= 12:
        {options -> "intellectual"}
    }
    {player_charisma >= 12:
        {options -> "persuasive"}
    }
    {player_wisdom >= 12:
        {options -> "wise"}
    }
    {player_strength >= 12:
        {options -> "intimidating"}
    }
    
    ~ return options
