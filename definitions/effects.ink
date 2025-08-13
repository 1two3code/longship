// Effects System - Longship Interactive Narrative
// This file contains status effects, buffs, debuffs, and temporary character modifications

// Effect types
VAR effect_types = LIST("buff", "debuff", "status", "environmental", "temporary", "permanent")

// Active effects tracking
VAR active_effects = LIST()
VAR effect_durations = LIST()
VAR effect_stacks = LIST()

// Effect categories
VAR buff_effects = LIST()
VAR debuff_effects = LIST()
VAR status_effects = LIST()
VAR environmental_effects = LIST()

// Effect properties
VAR effect_stat_modifiers = LIST()
VAR effect_descriptions = LIST()
VAR effect_removal_conditions = LIST()

// Effect application functions
=== function apply_effect(effect_name, duration, stat_modifiers, description) ===
    // Add effect to active effects
    {active_effects -> effect_name}
    {effect_durations -> effect_name}
    {effect_stacks -> effect_name}
    {effect_stat_modifiers -> effect_name}
    {effect_descriptions -> effect_name}
    
    // Set effect properties
    {effect_durations -> effect_name = duration}
    {effect_stacks -> effect_name = 1}
    {effect_stat_modifiers -> effect_name = stat_modifiers}
    {effect_descriptions -> effect_name = description}
    
    // Apply stat modifiers
    {stat_modifiers -> "strength":
        {player_strength += stat_modifiers -> "strength"}
    }
    {stat_modifiers -> "agility":
        {player_agility += stat_modifiers -> "agility"}
    }
    {stat_modifiers -> "intelligence":
        {player_intelligence += stat_modifiers -> "intelligence"}
    }
    {stat_modifiers -> "charisma":
        {player_charisma += stat_modifiers -> "charisma"}
    }
    {stat_modifiers -> "wisdom":
        {player_wisdom += stat_modifiers -> "wisdom"}
    }
    {stat_modifiers -> "constitution":
        {player_constitution += stat_modifiers -> "constitution"}
    }

=== function remove_effect(effect_name) ===
    // Remove stat modifiers
    {effect_stat_modifiers -> effect_name -> "strength":
        {player_strength -= effect_stat_modifiers -> effect_name -> "strength"}
    }
    {effect_stat_modifiers -> effect_name -> "agility":
        {player_agility -= effect_stat_modifiers -> effect_name -> "agility"}
    }
    {effect_stat_modifiers -> effect_name -> "intelligence":
        {player_intelligence -= effect_stat_modifiers -> effect_name -> "intelligence"}
    }
    {effect_stat_modifiers -> effect_name -> "charisma":
        {player_charisma -= effect_stat_modifiers -> effect_name -> "charisma"}
    }
    {effect_stat_modifiers -> effect_name -> "wisdom":
        {player_wisdom -= effect_stat_modifiers -> effect_name -> "wisdom"}
    }
    {effect_stat_modifiers -> effect_name -> "constitution":
        {player_constitution -= effect_stat_modifiers -> effect_name -> "constitution"}
    }
    
    // Remove effect from tracking
    {active_effects - effect_name}
    {effect_durations - effect_name}
    {effect_stacks - effect_name}
    {effect_stat_modifiers - effect_name}
    {effect_descriptions - effect_name}

=== function stack_effect(effect_name) ===
    {active_effects ? effect_name:
        {effect_stacks -> effect_name += 1}
        {effect_durations -> effect_name = effect_durations -> effect_name + 5}
    }

// Effect duration management
=== function update_effect_durations() ===
    {active_effects:
        {effect_durations -> active_effects -= 1}
        
        {effect_durations -> active_effects <= 0:
            {remove_effect(active_effects)}
        }
    }

// Predefined effects
=== function initialize_effects() ===
    // Buff effects
    {apply_effect("Well Rested", 20, "constitution:2,strength:1", "You feel well-rested and energized.")}
    {apply_effect("Confident", 15, "charisma:2,wisdom:1", "You feel confident and self-assured.")}
    {apply_effect("Focused", 10, "intelligence:2,agility:1", "Your mind is sharp and focused.")}
    
    // Debuff effects
    {apply_effect("Tired", 15, "constitution:-2,agility:-1", "You feel tired and sluggish.")}
    {apply_effect("Nervous", 10, "charisma:-1,wisdom:-1", "You feel anxious and uncertain.")}
    {apply_effect("Distracted", 8, "intelligence:-1,agility:-1", "Your mind is wandering and unfocused.")}

// Environmental effects
=== function apply_environmental_effect(environment) ===
    {environment == "storm":
        {apply_effect("Storm Conditions", 0, "agility:-2,constitution:-1", "The storm makes everything more difficult.")}
    }
    {environment == "calm_sea":
        {apply_effect("Calm Waters", 0, "wisdom:1,constitution:1", "The calm sea is soothing and peaceful.")}
    }
    {environment == "rough_sea":
        {apply_effect("Rough Waters", 0, "agility:-1,constitution:-2", "The rough sea is physically demanding.")}
    }
    {environment == "port":
        {apply_effect("Port Town", 0, "charisma:1,intelligence:1", "The bustling port offers many opportunities.")}
    }

// Combat effects
=== function apply_combat_effect(effect_type, intensity) ===
    {effect_type == "wound":
        {apply_effect("Wounded", 30, "constitution:-intensity,agility:-intensity/2", "You are wounded and in pain.")}
    }
    {effect_type == "adrenaline":
        {apply_effect("Adrenaline Rush", 10, "strength:intensity,agility:intensity", "Your body surges with adrenaline.")}
    }
    {effect_type == "fear":
        {apply_effect("Fear", 20, "charisma:-intensity,wisdom:-intensity", "Fear clouds your judgment.")}
    }

// Healing and recovery effects
=== function apply_healing_effect(healing_power) ===
    {apply_effect("Healing", 5, "constitution:healing_power", "You feel your wounds healing.")}
    
    // Remove negative effects if healing is strong enough
    {healing_power >= 5:
        {active_effects:
            {effect_stat_modifiers -> active_effects -> "constitution" < 0:
                {remove_effect(active_effects)}
            }
        }
    }
}

// Effect-based story outcomes
=== function get_effect_story_outcome() ===
    VAR story_outcome = ""
    
    {active_effects:
        {effect_descriptions -> active_effects:
            {story_outcome += effect_descriptions -> active_effects + " "}
        }
    }
    
    {story_outcome == "":
        ~ return "You feel normal."
    }
    
    ~ return story_outcome

// Effect-based choice modifications
=== function modify_choice_with_effects(choice_text, effect_name) ===
    {active_effects ? effect_name:
        {effect_name == "Confident":
            ~ return choice_text + " (You feel confident about this choice)"
        }
        {effect_name == "Tired":
            ~ return choice_text + " (You're too tired to think clearly)"
        }
        {effect_name == "Focused":
            ~ return choice_text + " (Your focus helps you see the best option)"
        }
        {effect_name == "Nervous":
            ~ return choice_text + " (Your nervousness makes you hesitate)"
        }
    }
    
    ~ return choice_text

// Effect-based dialogue options
=== function get_effect_dialogue_options() ===
    VAR options = LIST()
    
    {active_effects ? "Confident":
        {options -> "confident_response"}
    }
    {active_effects ? "Tired":
        {options -> "tired_response"}
    }
    {active_effects ? "Focused":
        {options -> "focused_response"}
    }
    {active_effects ? "Nervous":
        {options -> "nervous_response"}
    }
    
    ~ return options

// Effect removal conditions
=== function check_effect_removal_conditions() ===
    {active_effects ? "Fear":
        {player_wisdom >= 15:
            {remove_effect("Fear")}
            Your wisdom helps you overcome your fear.
        }
    }
    
    {active_effects ? "Tired":
        {player_constitution >= 15:
            {remove_effect("Tired")}
            Your constitution helps you shake off your tiredness.
        }
    }
    
    {active_effects ? "Distracted":
        {player_intelligence >= 15:
            {remove_effect("Distracted")}
            Your intelligence helps you focus your mind.
        }
    }

// Effect-based story branches
=== function effect_based_story_branch() ===
    {active_effects ? "Well Rested":
        Your well-rested state gives you extra energy for the task ahead.
        {gain_experience(5)}
    }
    
    {active_effects ? "Confident":
        Your confidence makes you more persuasive and approachable.
        {player_reputation += 1}
    }
    
    {active_effects ? "Focused":
        Your focused mind helps you notice important details others might miss.
        {gain_experience(5)}
    }
    
    {active_effects ? "Tired":
        Your tiredness makes everything more difficult, but you persevere.
        {gain_experience(2)}
    }
    
    {active_effects ? "Nervous":
        Your nervousness makes you more cautious, which might be helpful.
        {gain_experience(3)}
    }
    
    {active_effects ? "Distracted":
        Your distracted state causes you to miss some opportunities.
        {gain_experience(1)}
    }

// Effect duration warnings
=== function get_effect_warnings() ===
    VAR warnings = LIST()
    
    {active_effects:
        {effect_durations -> active_effects <= 5:
            {warnings -> "The " + active_effects + " effect is wearing off soon."}
        }
    }
    
    ~ return warnings

// Effect stacking limits
=== function check_effect_stacking(effect_name, max_stacks) ===
    {effect_stacks -> effect_name >= max_stacks:
        ~ return false
    }
    ~ return true

// Effect interaction system
=== function interact_effects(effect1, effect2) ===
    {effect1 == "Well Rested" && effect2 == "Tired":
        {remove_effect("Tired")}
        Your well-rested state overcomes your tiredness.
    }
    
    {effect1 == "Confident" && effect2 == "Nervous":
        {remove_effect("Nervous")}
        Your confidence dispels your nervousness.
    }
    
    {effect1 == "Focused" && effect2 == "Distracted":
        {remove_effect("Distracted")}
        Your focus clears your distracted mind.
    }
