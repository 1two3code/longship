// Effects System - Longship Project
// Comprehensive status effect management with buffs, debuffs, environmental effects, and combat effects

// Effect type constants
VAR effect_type_buff = "buff"
VAR effect_type_debuff = "debuff"
VAR effect_type_environmental = "environmental"
VAR effect_type_combat = "combat"

// Helper function to get effect name as string
=== function get_effect_name_string ===
    // Use LIST_MIN to get the string representation of the list value
    ~ return LIST_MIN(effect_name)

// Effect management functions
=== function apply_effect ===
    // Apply a status effect to the player
    {effect_type == "buff":
        {player_buffs ? effect_name:
            // Effect already active, extend duration
            ~ effect_duration += duration
            ~ return "Effect duration extended."
        - else:
            // Add new buff
            ~ player_buffs += effect_name
            ~ effect_duration = duration
            ~ return "Buff applied: " + get_effect_name_string()
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                // Effect already active, extend duration
                ~ effect_duration += duration
                ~ return "Effect duration extended."
            - else:
                // Add new debuff
                ~ player_debuffs += effect_name
                ~ effect_duration = duration
                ~ return "Debuff applied: " + get_effect_name_string()
            }
        - else:
            {effect_type == "environmental":
                ~ environmental_effect = effect_name
                ~ environmental_duration = duration
                ~ return "Environmental effect applied: " + get_effect_name_string()
            - else:
                {effect_type == "combat":
                    ~ combat_effect = effect_name
                    ~ combat_duration = duration
                    ~ return "Combat effect applied: " + get_effect_name_string()
                }
            }
        }
    }

=== function remove_effect ===
    // Remove a status effect from the player
    {effect_type == "buff":
        {player_buffs ? effect_name:
            ~ player_buffs -= effect_name
            ~ return "The " + get_effect_name_string() + " effect wears off."
        - else:
            ~ return "No buff effect to remove."
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                ~ player_debuffs -= effect_name
                ~ return "The " + get_effect_name_string() + " effect wears off."
            - else:
                ~ return "No debuff effect to remove."
            }
        - else:
            {effect_type == "environmental":
                {environmental_effect == effect_name:
                    ~ environmental_effect = ""
                    ~ environmental_duration = 0
                    ~ return "Environmental effect removed."
                - else:
                    ~ return "No environmental effect to remove."
                }
            - else:
                {effect_type == "combat":
                    {combat_effect == effect_name:
                        ~ combat_effect = ""
                        ~ combat_duration = 0
                        ~ return "Combat effect removed."
                    - else:
                        ~ return "No combat effect to remove."
                    }
                }
            }
        }
    }

=== function stack_effect ===
    // Stack an effect (increase intensity)
    {effect_type == "buff":
        {player_buffs ? effect_name:
            ~ effect_intensity += 1
            ~ return "The " + get_effect_name_string() + " effect intensifies."
        - else:
            ~ return "No buff effect to stack."
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                ~ effect_intensity += 1
                ~ return "The " + get_effect_name_string() + " effect intensifies."
            - else:
                ~ return "No debuff effect to stack."
            }
        }
    }

=== function apply_buff ===
    // Apply a positive status effect
    ~ effect_type = "buff"
    ~ return apply_effect()

=== function apply_debuff ===
    // Apply a negative status effect
    ~ effect_type = "debuff"
    ~ return apply_effect()

=== function apply_environmental_effect ===
    // Apply an environmental effect
    ~ effect_type = "environmental"
    ~ return apply_effect()

=== function apply_combat_effect ===
    // Apply a combat-related effect
    ~ effect_type = "combat"
    ~ return apply_effect()

=== function describe_buffs ===
    // Describe active buffs
    {player_buffs:
        ~ return "Active buffs: " + player_buffs
    - else:
        ~ return "No active buffs."
    }

=== function describe_debuffs ===
    // Describe active debuffs
    {player_debuffs:
        ~ return "Active debuffs: " + player_debuffs
    - else:
        ~ return "No active debuffs."
    }

=== function describe_environmental_effects ===
    // Describe environmental effects
    {environmental_effect:
        ~ return "Environmental effect: " + environmental_effect
    - else:
        ~ return "No environmental effects."
    }

=== function describe_combat_effects ===
    // Describe combat effects
    {combat_effect:
        ~ return "Combat effect: " + combat_effect
    - else:
        ~ return "No combat effects."
    }

=== function clear_all_effects ===
    // Clear all status effects
    ~ player_buffs = (Buffs.none)
    ~ player_debuffs = (Debuffs.none)
    ~ environmental_effect = ""
    ~ environmental_duration = 0
    ~ combat_effect = ""
    ~ combat_duration = 0
    ~ return "All effects have been cleared."

=== function apply_well_rested ===
    // Apply well rested effect
    ~ effect_name = Buffs.well_rested
    ~ effect_type = "buff"
    ~ duration = 20
    ~ return apply_effect()

=== function apply_tired ===
    // Apply tired effect
    ~ effect_name = Debuffs.tired
    ~ effect_type = "debuff"
    ~ duration = 15
    ~ return apply_effect()

=== function apply_confident ===
    // Apply confident effect
    ~ effect_name = Buffs.confident
    ~ effect_type = "buff"
    ~ duration = 25
    ~ return apply_effect()

=== function apply_wounded ===
    // Apply wounded effect
    ~ effect_name = Debuffs.wounded
    ~ effect_type = "debuff"
    ~ duration = 30
    ~ return apply_effect()

=== function apply_sick ===
    // Apply sick effect
    ~ effect_name = Debuffs.sick
    ~ effect_type = "debuff"
    ~ duration = 40
    ~ return apply_effect()

=== function apply_storm_effect ===
    // Apply storm environmental effect
    ~ effect_name = "storm"
    ~ effect_type = "environmental"
    ~ duration = 10
    ~ return apply_effect()

=== function apply_calm_weather ===
    // Apply calm weather environmental effect
    ~ effect_name = "calm"
    ~ effect_type = "environmental"
    ~ duration = 15
    ~ return apply_effect()

=== function apply_combat_adrenaline ===
    // Apply combat adrenaline effect
    ~ effect_name = "Adrenaline"
    ~ effect_type = "combat"
    ~ duration = 5
    ~ return apply_effect()

=== function apply_combat_fatigue ===
    // Apply combat fatigue effect
    ~ effect_name = "Combat Fatigue"
    ~ effect_type = "combat"
    ~ duration = 8
    ~ return apply_effect()

=== function check_effect_active ===
    // Check if a specific effect is active
    {effect_type == "buff":
        {player_buffs ? effect_name:
            ~ return true
        - else:
            ~ return false
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                ~ return true
            - else:
                ~ return false
            }
        - else:
            {effect_type == "environmental":
                {environmental_effect == effect_name:
                    ~ return true
                - else:
                    ~ return false
                }
            - else:
                {effect_type == "combat":
                    {combat_effect == effect_name:
                        ~ return true
                    - else:
                        ~ return false
                    }
                }
            }
        }
    }

=== function get_effect_description ===
    // Get description of an effect
    {effect_name == Buffs.well_rested:
        ~ return "You feel well-rested and energized. +1 to all stats."
    - else:
        {effect_name == Debuffs.tired:
            ~ return "You feel tired and sluggish. -2 to physical stats."
        - else:
            {effect_name == Buffs.confident:
                ~ return "You feel confident and self-assured. +1 to all stats."
            - else:
                {effect_name == Debuffs.wounded:
                    ~ return "You are wounded and in pain. -3 to physical stats."
                - else:
                    {effect_name == Debuffs.sick:
                        ~ return "You are sick and weak. -2 to all stats."
                    - else:
                        {effect_name == Debuffs.storm_effect:
                            ~ return "A fierce storm rages around you. Navigation and sailing are more difficult."
                        - else:
                            {effect_name == Buffs.calm_weather:
                                ~ return "The weather is calm and peaceful. Sailing is easier."
                            - else:
                                {effect_name == Buffs.combat_adrenaline:
                                    ~ return "Combat adrenaline courses through you. +2 to physical stats."
                                - else:
                                    {effect_name == Debuffs.combat_fatigue:
                                        ~ return "You are exhausted from combat. -2 to all stats."
                                    - else:
                                        ~ return "A mysterious effect."
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

=== function count_active_effects ===
    // Count total active effects
    ~ temp effect_count = 0
    
    {player_buffs:
        ~ effect_count += 1
    }
    {player_debuffs:
        ~ effect_count += 1
    }
    {environmental_effect:
        ~ effect_count += 1
    }
    {combat_effect:
        ~ effect_count += 1
    }
    
    ~ return effect_count

=== function get_effect_summary ===
    // Get a summary of all active effects
    ~ temp summary_text = ""
    
    {player_buffs:
        ~ summary_text += "Buffs: " + player_buffs + "\n"
    }
    {player_debuffs:
        ~ summary_text += "Debuffs: " + player_debuffs + "\n"
    }
    {environmental_effect:
        ~ summary_text += "Environmental: " + environmental_effect + "\n"
    }
    {combat_effect:
        ~ summary_text += "Combat: " + combat_effect + "\n"
    }
    
    {summary_text == "":
        ~ summary_text = "No active effects."
    }
    
    ~ return summary_text
