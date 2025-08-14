// Stats System - Longship Project
// Comprehensive stat management with skill checks, stat-based outcomes, and effective stat calculations

// Stat calculation and management functions
=== function calculate_effective_strength ===
    // Calculate effective strength including buffs and debuffs
    ~ temp result = player_strength
    
    // Apply buffs
    {player_buffs ? Buffs.strength_potion:
        ~ result += 3
    }
    {player_buffs ? Buffs.well_rested:
        ~ result += 1
    }
    {player_buffs ? Buffs.confident:
        ~ result += 1
    }
    
    // Apply debuffs
    {player_debuffs ? Debuffs.tired:
        ~ result -= 2
    }
    {player_debuffs ? Debuffs.wounded:
        ~ result -= 3
    }
    {player_debuffs ? Debuffs.sick:
        ~ result -= 2
    }
    
    // Ensure minimum value
    {result < 1:
        ~ result = 1
    }
    
    ~ return result

=== function calculate_effective_agility ===
    // Calculate effective agility including buffs and debuffs
    ~ temp result = player_agility
    
    // Apply buffs
    {player_buffs ? Buffs.agility_potion:
        ~ result += 3
    }
    {player_buffs ? Buffs.well_rested:
        ~ result += 1
    }
    {player_buffs ? Buffs.confident:
        ~ result += 1
    }
    
    // Apply debuffs
    {player_debuffs ? Debuffs.tired:
        ~ result -= 2
    }
    {player_debuffs ? Debuffs.wounded:
        ~ result -= 3
    }
    {player_debuffs ? Debuffs.sick:
        ~ result -= 2
    }
    
    // Ensure minimum value
    {result < 1:
        ~ result = 1
    }
    
    ~ return result

=== function calculate_effective_intelligence ===
    // Calculate effective intelligence including buffs and debuffs
    ~ temp result = player_intelligence
    
    // Apply buffs
    {player_buffs ? Buffs.intelligence_potion:
        ~ result += 3
    }
    {player_buffs ? Buffs.well_rested:
        ~ result += 1
    }
    {player_buffs ? Buffs.confident:
        ~ result += 1
    }
    
    // Apply debuffs
    {player_debuffs ? Debuffs.tired:
        ~ result -= 2
    }
    {player_debuffs ? Debuffs.wounded:
        ~ result -= 1
    }
    {player_debuffs ? Debuffs.sick:
        ~ result -= 2
    }
    
    // Ensure minimum value
    {result < 1:
        ~ result = 1
    }
    
    ~ return result

=== function strength_check(check_difficulty) ===
    // Perform a strength-based skill check
    ~ temp strength_value = calculate_effective_strength()
    ~ return (strength_value >= check_difficulty)

=== function agility_check(check_difficulty) ===
    // Perform an agility-based skill check
    ~ temp agility_value = calculate_effective_agility()
    ~ return (agility_value >= check_difficulty)

=== function intelligence_check(check_difficulty) ===
    // Perform an intelligence-based skill check
    ~ temp intelligence_value = calculate_effective_intelligence()
    ~ return (intelligence_value >= check_difficulty)

=== function make_skill_check(check_stat_name, check_difficulty) ===
    // Generic skill check function
    {check_stat_name == "strength":
        ~ return strength_check(check_difficulty)
    - else:
        {check_stat_name == "agility":
            ~ return agility_check(check_difficulty)
        - else:
            {check_stat_name == "intelligence":
                ~ return intelligence_check(check_difficulty)
            - else:
                {check_stat_name == "charisma":
                    ~ return (player_charisma >= check_difficulty)
                - else:
                    {check_stat_name == "wisdom":
                        ~ return (player_wisdom >= check_difficulty)
                    - else:
                        {check_stat_name == "constitution":
                            ~ return (player_constitution >= check_difficulty)
                        }
                    }
                }
            }
        }
    }

=== function get_strength_outcome ===
    // Get a strength-based story outcome
    ~ temp strength_value = calculate_effective_strength()
    
    {strength_value >= 18:
        ~ return "exceptional"
    - else:
        {strength_value >= 15:
            ~ return "excellent"
        - else:
            {strength_value >= 12:
                ~ return "good"
            - else:
                {strength_value >= 9:
                    ~ return "average"
                - else:
                    {strength_value >= 6:
                        ~ return "poor"
                    - else:
                        ~ return "very_poor"
                    }
                }
            }
        }
    }

=== function get_agility_outcome ===
    // Get an agility-based story outcome
    ~ temp agility_value = calculate_effective_agility()
    
    {agility_value >= 18:
        ~ return "exceptional"
    - else:
        {agility_value >= 15:
            ~ return "excellent"
        - else:
            {agility_value >= 12:
                ~ return "good"
            - else:
                {agility_value >= 9:
                    ~ return "average"
                - else:
                    {agility_value >= 6:
                        ~ return "poor"
                    - else:
                        ~ return "very_poor"
                    }
                }
            }
        }
    }

=== function get_intelligence_outcome ===
    // Get an intelligence-based story outcome
    ~ temp intelligence_value = calculate_effective_intelligence()
    
    {intelligence_value >= 18:
        ~ return "exceptional"
    - else:
        {intelligence_value >= 15:
            ~ return "excellent"
        - else:
            {intelligence_value >= 12:
                ~ return "good"
            - else:
                {intelligence_value >= 9:
                    ~ return "average"
                - else:
                    {intelligence_value >= 6:
                        ~ return "poor"
                    - else:
                        ~ return "very_poor"
                    }
                }
            }
        }
    }

=== function get_charisma_outcome ===
    // Get a charisma-based story outcome
    {player_charisma >= 18:
        ~ return "exceptional"
    - else:
        {player_charisma >= 15:
            ~ return "excellent"
        - else:
            {player_charisma >= 12:
                ~ return "good"
            - else:
                {player_charisma >= 9:
                    ~ return "average"
                - else:
                    {player_charisma >= 6:
                        ~ return "poor"
                    - else:
                        ~ return "very_poor"
                    }
                }
            }
        }
    }

=== function get_wisdom_outcome ===
    // Get a wisdom-based story outcome
    {player_wisdom >= 18:
        ~ return "exceptional"
    - else:
        {player_wisdom >= 15:
            ~ return "excellent"
        - else:
            {player_wisdom >= 12:
                ~ return "good"
            - else:
                {player_wisdom >= 9:
                    ~ return "average"
                - else:
                    {player_wisdom >= 6:
                        ~ return "poor"
                    - else:
                        ~ return "very_poor"
                    }
                }
            }
        }
    }

=== function get_constitution_outcome ===
    // Get a constitution-based story outcome
    {player_constitution >= 18:
        ~ return "exceptional"
    - else:
        {player_constitution >= 15:
            ~ return "excellent"
        - else:
            {player_constitution >= 12:
                ~ return "good"
            - else:
                {player_constitution >= 9:
                    ~ return "average"
                - else:
                    {player_constitution >= 6:
                        ~ return "poor"
                    - else:
                        ~ return "very_poor"
                    }
                }
            }
        }
    }

=== function calculate_effective_stat ===
    // Calculate effective stat with modifiers
    {stat_name == "strength":
        ~ return calculate_effective_strength()
    - else:
        {stat_name == "agility":
            ~ return calculate_effective_agility()
        - else:
            {stat_name == "intelligence":
                ~ return calculate_effective_intelligence()
            - else:
                {stat_name == "charisma":
                    ~ return player_charisma
                - else:
                    {stat_name == "wisdom":
                        ~ return player_wisdom
                    - else:
                        {stat_name == "constitution":
                            ~ return player_constitution
                        }
                    }
                }
            }
        }
    }

=== function get_stat_description ===
    // Get a description of a stat value
    {stat_value >= 18:
        ~ return "exceptional"
    - else:
        {stat_value >= 15:
            ~ return "excellent"
        - else:
            {stat_value >= 12:
                ~ return "good"
            - else:
                {stat_value >= 9:
                    ~ return "average"
                - else:
                    {stat_value >= 6:
                        ~ return "poor"
                    - else:
                        ~ return "very_poor"
                    }
                }
            }
        }
    }

=== function compare_stats ===
    // Compare two stat values
    {stat1 > stat2:
        ~ return "higher"
    - else:
        {stat1 == stat2:
            ~ return "equal"
        - else:
            ~ return "lower"
        }
    }
