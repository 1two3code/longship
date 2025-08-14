// Effects System - Longship Project
// Comprehensive status effect management with buffs, debuffs, environmental effects, and combat effects

// Effect type constants
VAR effect_type_buff = "buff"
VAR effect_type_debuff = "debuff"
VAR effect_type_environmental = "environmental"
VAR effect_type_combat = "combat"

// Effect management functions
=== apply_effect ===
    // Apply a status effect to the player
    {effect_type == "buff":
        {player_buffs ? effect_name:
            // Effect already active, extend duration
            ~ effect_duration += duration
        - else:
            // Add new buff
            ~ player_buffs += effect_name
            ~ effect_duration = duration
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                // Effect already active, extend duration
                ~ effect_duration += duration
            - else:
                // Add new debuff
                ~ player_debuffs += effect_name
                ~ effect_duration = duration
            }
        - else:
            {effect_type == "environmental":
                ~ environmental_effect = effect_name
                ~ environmental_duration = duration
            - else:
                {effect_type == "combat":
                    ~ combat_effect = effect_name
                    ~ combat_duration = duration
                }
            }
        }
    }
    
    -> main_story

=== remove_effect ===
    // Remove a status effect from the player
    {effect_type == "buff":
        {player_buffs ? effect_name:
            ~ player_buffs -= effect_name
            The {effect_name} effect wears off.
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                ~ player_debuffs -= effect_name
                The {effect_name} effect wears off.
            }
        - else:
            {effect_type == "environmental":
                {environmental_effect == effect_name:
                    ~ environmental_effect = ""
                    ~ environmental_duration = 0
                }
            - else:
                {effect_type == "combat":
                    {combat_effect == effect_name:
                        ~ combat_effect = ""
                        ~ combat_duration = 0
                    }
                }
            }
        }
    }
    
    -> main_story

=== stack_effect ===
    // Stack an effect (increase intensity)
    {effect_type == "buff":
        {player_buffs ? effect_name:
            ~ effect_intensity += 1
            The {effect_name} effect intensifies.
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                ~ effect_intensity += 1
                The {effect_name} effect intensifies.
            }
        }
    }
    
    -> main_story

=== apply_buff ===
    // Apply a positive status effect
    ~ effect_type = "buff"
    -> apply_effect

=== apply_debuff ===
    // Apply a negative status effect
    ~ effect_type = "debuff"
    -> apply_effect

=== apply_environmental_effect ===
    // Apply an environmental effect
    ~ effect_type = "environmental"
    -> apply_effect

=== apply_combat_effect ===
    // Apply a combat-related effect
    ~ effect_type = "combat"
    -> apply_effect

=== describe_buffs ===
    // Describe active buffs
    {player_buffs:
        Active buffs:
        {player_buffs}
    - else:
        No active buffs.
    }
    
    -> main_story

=== describe_debuffs ===
    // Describe active debuffs
    {player_debuffs:
        Active debuffs:
        {player_debuffs}
    - else:
        No active debuffs.
    }
    
    -> main_story

=== describe_environmental_effects ===
    // Describe environmental effects
    {environmental_effect:
        Environmental effect: {environmental_effect}
    - else:
        No environmental effects.
    }
    
    -> main_story

=== describe_combat_effects ===
    // Describe combat effects
    {combat_effect:
        Combat effect: {combat_effect}
    - else:
        No combat effects.
    }
    
    -> main_story

=== clear_all_effects ===
    // Clear all status effects
    ~ player_buffs = ()
    ~ player_debuffs = ()
    ~ environmental_effect = ""
    ~ environmental_duration = 0
    ~ combat_effect = ""
    ~ combat_duration = 0
    
    All effects have been cleared.
    
    -> main_story

=== apply_well_rested ===
    // Apply well rested effect
    ~ effect_name = Buffs.well_rested
    ~ effect_type = "buff"
    ~ duration = 20
    -> apply_effect

=== apply_tired ===
    // Apply tired effect
    ~ effect_name = Debuffs.tired
    ~ effect_type = "debuff"
    ~ duration = 15
    -> apply_effect

=== apply_confident ===
    // Apply confident effect
    ~ effect_name = Buffs.confident
    ~ effect_type = "buff"
    ~ duration = 25
    -> apply_effect

=== apply_wounded ===
    // Apply wounded effect
    ~ effect_name = Debuffs.wounded
    ~ effect_type = "debuff"
    ~ duration = 30
    -> apply_effect

=== apply_sick ===
    // Apply sick effect
    ~ effect_name = Debuffs.sick
    ~ effect_type = "debuff"
    ~ duration = 40
    -> apply_effect

=== apply_storm_effect ===
    // Apply storm environmental effect
    ~ effect_name = "storm"
    ~ effect_type = "environmental"
    ~ duration = 10
    -> apply_effect

=== apply_calm_weather ===
    // Apply calm weather environmental effect
    ~ effect_name = "calm"
    ~ effect_type = "environmental"
    ~ duration = 15
    -> apply_effect

=== apply_combat_adrenaline ===
    // Apply combat adrenaline effect
    ~ effect_name = "Adrenaline"
    ~ effect_type = "combat"
    ~ duration = 5
    -> apply_effect

=== apply_combat_fatigue ===
    // Apply combat fatigue effect
    ~ effect_name = "Combat Fatigue"
    ~ effect_type = "combat"
    ~ duration = 8
    -> apply_effect

=== check_effect_active ===
    // Check if a specific effect is active
    {effect_type == "buff":
        {player_buffs ? effect_name:
            ~ effect_active = true
        - else:
            ~ effect_active = false
        }
    - else:
        {effect_type == "debuff":
            {player_debuffs ? effect_name:
                ~ effect_active = true
            - else:
                ~ effect_active = false
            }
        - else:
            {effect_type == "environmental":
                {environmental_effect == effect_name:
                    ~ effect_active = true
                - else:
                    ~ effect_active = false
                }
            - else:
                {effect_type == "combat":
                    {combat_effect == effect_name:
                        ~ effect_active = true
                    - else:
                        ~ effect_active = false
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_effect_description ===
    // Get description of an effect
    {effect_name == Buffs.well_rested:
        ~ effect_description = "You feel well-rested and energized. +1 to all stats."
    - else:
        {effect_name == Debuffs.tired:
            ~ effect_description = "You feel tired and sluggish. -2 to physical stats."
        - else:
            {effect_name == Buffs.confident:
                ~ effect_description = "You feel confident and self-assured. +1 to all stats."
            - else:
                {effect_name == Debuffs.wounded:
                    ~ effect_description = "You are wounded and in pain. -3 to physical stats."
                - else:
                    {effect_name == Debuffs.sick:
                        ~ effect_description = "You are sick and weak. -2 to all stats."
                    - else:
                        {effect_name == Debuffs.storm_effect:
                            ~ effect_description = "A fierce storm rages around you. Navigation and sailing are more difficult."
                        - else:
                            {effect_name == Buffs.calm_weather:
                                ~ effect_description = "The weather is calm and peaceful. Sailing is easier."
                            - else:
                                {effect_name == Buffs.combat_adrenaline:
                                    ~ effect_description = "Combat adrenaline courses through you. +2 to physical stats."
                                - else:
                                    {effect_name == Debuffs.combat_fatigue:
                                        ~ effect_description = "You are exhausted from combat. -2 to all stats."
                                    - else:
                                        ~ effect_description = "A mysterious effect."
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    -> main_story

=== count_active_effects ===
    // Count total active effects
    ~ total_effects = 0
    
    {player_buffs:
        ~ total_effects += 1
    }
    {player_debuffs:
        ~ total_effects += 1
    }
    {environmental_effect:
        ~ total_effects += 1
    }
    {combat_effect:
        ~ total_effects += 1
    }
    
    -> main_story

=== get_effect_summary ===
    // Get a summary of all active effects
    ~ effect_summary = ""
    
    {player_buffs:
        ~ effect_summary += "Buffs: " + player_buffs + "\n"
    }
    {player_debuffs:
        ~ effect_summary += "Debuffs: " + player_debuffs + "\n"
    }
    {environmental_effect:
        ~ effect_summary += "Environmental: " + environmental_effect + "\n"
    }
    {combat_effect:
        ~ effect_summary += "Combat: " + combat_effect + "\n"
    }
    
    {effect_summary == "":
        ~ effect_summary = "No active effects."
    }
    
    -> main_story
