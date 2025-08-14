// Stats System - Longship Project
// Comprehensive stat management with skill checks, stat-based outcomes, and effective stat calculations

// Stat calculation and management functions
=== calculate_effective_strength ===
    // Calculate effective strength including buffs and debuffs
    ~ effective_strength_result = player_strength
    
    // Apply buffs
    {player_buffs ? Buffs.strength_potion:
        ~ effective_strength_result += 3
    }
    {player_buffs ? Buffs.well_rested:
        ~ effective_strength_result += 1
    }
    {player_buffs ? Buffs.confident:
        ~ effective_strength_result += 1
    }
    
    // Apply debuffs
    {player_debuffs ? Debuffs.tired:
        ~ effective_strength_result -= 2
    }
    {player_debuffs ? Debuffs.wounded:
        ~ effective_strength_result -= 3
    }
    {player_debuffs ? Debuffs.sick:
        ~ effective_strength_result -= 2
    }
    
    // Ensure minimum value
    {effective_strength_result < 1:
        ~ effective_strength_result = 1
    }
    
    -> main_story

=== calculate_effective_agility ===
    // Calculate effective agility including buffs and debuffs
    ~ effective_agility_result = player_agility
    
    // Apply buffs
    {player_buffs ? Buffs.agility_potion:
        ~ effective_agility_result += 3
    }
    {player_buffs ? Buffs.well_rested:
        ~ effective_agility_result += 1
    }
    {player_buffs ? Buffs.confident:
        ~ effective_agility_result += 1
    }
    
    // Apply debuffs
    {player_debuffs ? Debuffs.tired:
        ~ effective_agility_result -= 2
    }
    {player_debuffs ? Debuffs.wounded:
        ~ effective_agility_result -= 3
    }
    {player_debuffs ? Debuffs.sick:
        ~ effective_agility_result -= 2
    }
    
    // Ensure minimum value
    {effective_agility_result < 1:
        ~ effective_agility_result = 1
    }
    
    -> main_story

=== calculate_effective_intelligence ===
    // Calculate effective intelligence including buffs and debuffs
    ~ effective_intelligence_result = player_intelligence
    
    // Apply buffs
    {player_buffs ? Buffs.intelligence_potion:
        ~ effective_intelligence_result += 3
    }
    {player_buffs ? Buffs.well_rested:
        ~ effective_intelligence_result += 1
    }
    {player_buffs ? Buffs.confident:
        ~ effective_intelligence_result += 1
    }
    
    // Apply debuffs
    {player_debuffs ? Debuffs.tired:
        ~ effective_intelligence_result -= 2
    }
    {player_debuffs ? Debuffs.wounded:
        ~ effective_intelligence_result -= 1
    }
    {player_debuffs ? Debuffs.sick:
        ~ effective_intelligence_result -= 2
    }
    
    // Ensure minimum value
    {effective_intelligence_result < 1:
        ~ effective_intelligence_result = 1
    }
    
    -> main_story

=== strength_check ===
    // Perform a strength-based skill check
    ~ difficulty = difficulty
    -> calculate_effective_strength
    
    {effective_strength_result >= difficulty:
        ~ strength_check_result = true
    - else:
        ~ strength_check_result = false
    }
    
    -> main_story

=== agility_check ===
    // Perform an agility-based skill check
    ~ difficulty = difficulty
    -> calculate_effective_agility
    
    {effective_agility_result >= difficulty:
        ~ agility_check_result = true
    - else:
        ~ agility_check_result = false
    }
    
    -> main_story

=== intelligence_check ===
    // Perform an intelligence-based skill check
    ~ difficulty = difficulty
    -> calculate_effective_intelligence
    
    {effective_intelligence_result >= difficulty:
        ~ intelligence_check_result = true
    - else:
        ~ intelligence_check_result = false
    }
    
    -> main_story

=== make_skill_check ===
    // Generic skill check function
    {stat_name == "strength":
        -> strength_check
    - else:
        {stat_name == "agility":
            -> agility_check
        - else:
            {stat_name == "intelligence":
                -> intelligence_check
            - else:
                {stat_name == "charisma":
                    ~ charisma_check_result = (player_charisma >= difficulty)
                - else:
                    {stat_name == "wisdom":
                        ~ wisdom_check_result = (player_wisdom >= difficulty)
                    - else:
                        {stat_name == "constitution":
                            ~ constitution_check_result = (player_constitution >= difficulty)
                        }
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_strength_outcome ===
    // Get a strength-based story outcome
    -> calculate_effective_strength
    
    {effective_strength_result >= 18:
        ~ strength_outcome = "exceptional"
    - else:
        {effective_strength_result >= 15:
            ~ strength_outcome = "excellent"
        - else:
            {effective_strength_result >= 12:
                ~ strength_outcome = "good"
            - else:
                {effective_strength_result >= 9:
                    ~ strength_outcome = "average"
                - else:
                    {effective_strength_result >= 6:
                        ~ strength_outcome = "poor"
                    - else:
                        ~ strength_outcome = "very_poor"
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_agility_outcome ===
    // Get an agility-based story outcome
    -> calculate_effective_agility
    
    {effective_agility_result >= 18:
        ~ agility_outcome = "exceptional"
    - else:
        {effective_agility_result >= 15:
            ~ agility_outcome = "excellent"
        - else:
            {effective_agility_result >= 12:
                ~ agility_outcome = "good"
            - else:
                {effective_agility_result >= 9:
                    ~ agility_outcome = "average"
                - else:
                    {effective_agility_result >= 6:
                        ~ agility_outcome = "poor"
                    - else:
                        ~ agility_outcome = "very_poor"
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_intelligence_outcome ===
    // Get an intelligence-based story outcome
    -> calculate_effective_intelligence
    
    {effective_intelligence_result >= 18:
        ~ intelligence_outcome = "exceptional"
    - else:
        {effective_intelligence_result >= 15:
            ~ intelligence_outcome = "excellent"
        - else:
            {effective_intelligence_result >= 12:
                ~ intelligence_outcome = "good"
            - else:
                {effective_intelligence_result >= 9:
                    ~ intelligence_outcome = "average"
                - else:
                    {effective_intelligence_result >= 6:
                        ~ intelligence_outcome = "poor"
                    - else:
                        ~ intelligence_outcome = "very_poor"
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_charisma_outcome ===
    // Get a charisma-based story outcome
    {player_charisma >= 18:
        ~ charisma_outcome = "exceptional"
    - else:
        {player_charisma >= 15:
            ~ charisma_outcome = "excellent"
        - else:
            {player_charisma >= 12:
                ~ charisma_outcome = "good"
            - else:
                {player_charisma >= 9:
                    ~ charisma_outcome = "average"
                - else:
                    {player_charisma >= 6:
                        ~ charisma_outcome = "poor"
                    - else:
                        ~ charisma_outcome = "very_poor"
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_wisdom_outcome ===
    // Get a wisdom-based story outcome
    {player_wisdom >= 18:
        ~ wisdom_outcome = "exceptional"
    - else:
        {player_wisdom >= 15:
            ~ wisdom_outcome = "excellent"
        - else:
            {player_wisdom >= 12:
                ~ wisdom_outcome = "good"
            - else:
                {player_wisdom >= 9:
                    ~ wisdom_outcome = "average"
                - else:
                    {player_wisdom >= 6:
                        ~ wisdom_outcome = "poor"
                    - else:
                        ~ wisdom_outcome = "very_poor"
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_constitution_outcome ===
    // Get a constitution-based story outcome
    {player_constitution >= 18:
        ~ constitution_outcome = "exceptional"
    - else:
        {player_constitution >= 15:
            ~ constitution_outcome = "excellent"
        - else:
            {player_constitution >= 12:
                ~ constitution_outcome = "good"
            - else:
                {player_constitution >= 9:
                    ~ constitution_outcome = "average"
                - else:
                    {player_constitution >= 6:
                        ~ constitution_outcome = "poor"
                    - else:
                        ~ constitution_outcome = "very_poor"
                    }
                }
            }
        }
    }
    
    -> main_story

=== calculate_effective_stat ===
    // Calculate effective stat with modifiers
    {stat_name == "strength":
        -> calculate_effective_strength
        ~ effective_stat_result = effective_strength_result
    - else:
        {stat_name == "agility":
            -> calculate_effective_agility
            ~ effective_stat_result = effective_agility_result
        - else:
            {stat_name == "intelligence":
                -> calculate_effective_intelligence
                ~ effective_stat_result = effective_intelligence_result
            - else:
                {stat_name == "charisma":
                    ~ effective_stat_result = player_charisma
                - else:
                    {stat_name == "wisdom":
                        ~ effective_stat_result = player_wisdom
                    - else:
                        {stat_name == "constitution":
                            ~ effective_stat_result = player_constitution
                        }
                    }
                }
            }
        }
    }
    
    -> main_story

=== get_stat_description ===
    // Get a description of a stat value
    {stat_value >= 18:
        ~ stat_description = "exceptional"
    - else:
        {stat_value >= 15:
            ~ stat_description = "excellent"
        - else:
            {stat_value >= 12:
                ~ stat_description = "good"
            - else:
                {stat_value >= 9:
                    ~ stat_description = "average"
                - else:
                    {stat_value >= 6:
                        ~ stat_description = "poor"
                    - else:
                        ~ stat_description = "very_poor"
                    }
                }
            }
        }
    }
    
    -> main_story

=== compare_stats ===
    // Compare two stat values
    {stat1 > stat2:
        ~ stat_comparison = "higher"
    - else:
        {stat1 == stat2:
            ~ stat_comparison = "equal"
        - else:
            ~ stat_comparison = "lower"
        }
    }
    
    -> main_story
