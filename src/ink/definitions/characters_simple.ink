// Character System - Longship Project
// Comprehensive character management with stats, relationships, and development

// Character creation and management functions
=== create_character ===
    // Set character name and background
    ~ player_name = player_name
    ~ player_background = player_background
    
    // Initialize base stats based on background
    {player_background == "sailor":
        ~ player_strength = 12
        ~ player_agility = 11
        ~ player_intelligence = 9
        ~ player_charisma = 10
        ~ player_wisdom = 10
        ~ player_constitution = 12
        ~ player_experience = 0
        ~ player_level = 1
        ~ experience_to_next_level = 100
        ~ relationship_captain = 2
        ~ relationship_crew = 1
        ~ relationship_townsfolk = 0
    - else:
        {player_background == "merchant":
            ~ player_strength = 8
            ~ player_agility = 9
            ~ player_intelligence = 12
            ~ player_charisma = 13
            ~ player_wisdom = 11
            ~ player_constitution = 9
            ~ player_experience = 0
            ~ player_level = 1
            ~ experience_to_next_level = 100
            ~ relationship_captain = 0
            ~ relationship_crew = 0
            ~ relationship_townsfolk = 2
        - else:
            {player_background == "warrior":
                ~ player_strength = 14
                ~ player_agility = 12
                ~ player_intelligence = 8
                ~ player_charisma = 9
                ~ player_wisdom = 10
                ~ player_constitution = 13
                ~ player_experience = 0
                ~ player_level = 1
                ~ experience_to_next_level = 100
                ~ relationship_captain = 1
                ~ relationship_crew = 0
                ~ relationship_townsfolk = 1
            - else:
                {player_background == "scholar":
                    ~ player_strength = 7
                    ~ player_agility = 8
                    ~ player_intelligence = 14
                    ~ player_charisma = 10
                    ~ player_wisdom = 13
                    ~ player_constitution = 8
                    ~ player_experience = 0
                    ~ player_level = 1
                    ~ experience_to_next_level = 100
                    ~ relationship_captain = 0
                    ~ relationship_crew = 0
                    ~ relationship_townsfolk = 1
                }
            }
        }
    }
    
    // Initialize inventory and status
    ~ player_inventory = (Items.none)
    ~ player_buffs = (Buffs.none)
    ~ player_debuffs = (Debuffs.none)
    
    -> main_story

=== modify_stat ===
    // Modify a character stat by the specified amount
    {stat_name == "strength":
        ~ player_strength += amount
    - else:
        {stat_name == "agility":
            ~ player_agility += amount
        - else:
            {stat_name == "intelligence":
                ~ player_intelligence += amount
            - else:
                {stat_name == "charisma":
                    ~ player_charisma += amount
                - else:
                    {stat_name == "wisdom":
                        ~ player_wisdom += amount
                    - else:
                        {stat_name == "constitution":
                            ~ player_constitution += amount
                        }
                    }
                }
            }
        }
    }
    
    // Ensure stats don't go below 1 or above 20
    {player_strength < 1:
        ~ player_strength = 1
    }
    {player_agility < 1:
        ~ player_agility = 1
    }
    {player_intelligence < 1:
        ~ player_intelligence = 1
    }
    {player_charisma < 1:
        ~ player_charisma = 1
    }
    {player_wisdom < 1:
        ~ player_wisdom = 1
    }
    {player_constitution < 1:
        ~ player_constitution = 1
    }
    
    {player_strength > 20:
        ~ player_strength = 20
    }
    {player_agility > 20:
        ~ player_agility = 20
    }
    {player_intelligence > 20:
        ~ player_intelligence = 20
    }
    {player_charisma > 20:
        ~ player_charisma = 20
    }
    {player_wisdom > 20:
        ~ player_wisdom = 20
    }
    {player_constitution > 20:
        ~ player_constitution = 20
    }
    
    -> main_story

=== gain_experience ===
    // Award experience points and handle leveling
    ~ player_experience += amount
    
    // Check for level up
    {player_experience >= experience_to_next_level:
        -> level_up
    }
    
    -> main_story

=== level_up ===
    ~ player_level += 1
    ~ player_experience -= experience_to_next_level
    ~ experience_to_next_level = player_level * 100
    
    // Award stat points based on background
    {player_background == "sailor":
        ~ player_strength += 1
        ~ player_constitution += 1
    - else:
        {player_background == "merchant":
            ~ player_charisma += 1
            ~ player_intelligence += 1
        - else:
            {player_background == "warrior":
                ~ player_strength += 1
                ~ player_agility += 1
            - else:
                {player_background == "scholar":
                    ~ player_intelligence += 1
                    ~ player_wisdom += 1
                }
            }
        }
    }
    
    -> main_story

=== modify_relationship ===
    // Modify relationship with a specific character
    {character == "captain":
        ~ relationship_captain += amount
        {relationship_captain < -5:
            ~ relationship_captain = -5
        }
        {relationship_captain > 10:
            ~ relationship_captain = 10
        }
    - else:
        {character == "crew":
            ~ relationship_crew += amount
            {relationship_crew < -5:
                ~ relationship_crew = -5
            }
            {relationship_crew > 10:
                ~ relationship_crew = 10
            }
        - else:
            {character == "townsfolk":
                ~ relationship_townsfolk += amount
                {relationship_townsfolk < -5:
                    ~ relationship_townsfolk = -5
                }
                {relationship_townsfolk > 10:
                    ~ relationship_townsfolk = 10
                }
            }
        }
    }
    
    -> main_story

=== get_relationship_status ===
    // Get the status of a relationship (returns a string)
    {character == "captain":
        {relationship_captain >= 8:
            ~ relationship_status = "excellent"
        }
        {relationship_captain >= 5:
            ~ relationship_status = "good"
        }
        {relationship_captain >= 2:
            ~ relationship_status = "friendly"
        }
        {relationship_captain >= -1:
            ~ relationship_status = "neutral"
        }
        {relationship_captain >= -4:
            ~ relationship_status = "unfriendly"
        }
        {relationship_captain < -4:
            ~ relationship_status = "hostile"
        }
    - else:
        {character == "crew":
            {relationship_crew >= 8:
                ~ relationship_status = "excellent"
            }
            {relationship_crew >= 5:
                ~ relationship_status = "good"
            }
            {relationship_crew >= 2:
                ~ relationship_status = "friendly"
            }
            {relationship_crew >= -1:
                ~ relationship_status = "neutral"
            }
            {relationship_crew >= -4:
                ~ relationship_status = "unfriendly"
            }
            {relationship_crew < -4:
                ~ relationship_status = "hostile"
            }
        - else:
            {character == "townsfolk":
                {relationship_townsfolk >= 8:
                    ~ relationship_status = "excellent"
                }
                {relationship_townsfolk >= 5:
                    ~ relationship_status = "good"
                }
                {relationship_townsfolk >= 2:
                    ~ relationship_status = "friendly"
                }
                {relationship_townsfolk >= -1:
                    ~ relationship_status = "neutral"
                }
                {relationship_townsfolk >= -4:
                    ~ relationship_status = "unfriendly"
                }
                {relationship_townsfolk < -4:
                    ~ relationship_status = "hostile"
                }
            }
        }
    }
    
    -> main_story

=== get_character_summary ===
    // Generate a character summary for display
    ~ character_summary = "Name: " + player_name + "\n"
    ~ character_summary += "Background: " + player_background + "\n"
    ~ character_summary += "Level: " + player_level + "\n"
    ~ character_summary += "Experience: " + player_experience + "/" + experience_to_next_level + "\n"
    ~ character_summary += "Strength: " + player_strength + "\n"
    ~ character_summary += "Agility: " + player_agility + "\n"
    ~ character_summary += "Intelligence: " + player_intelligence + "\n"
    ~ character_summary += "Charisma: " + player_charisma + "\n"
    ~ character_summary += "Wisdom: " + player_wisdom + "\n"
    ~ character_summary += "Constitution: " + player_constitution + "\n"
    
    -> main_story

// Background-specific character creation flows
=== SAILOR_BACKGROUND ===
    ~ player_background = "sailor"
    ~ player_reputation = 2
    -> create_character

=== MERCHANT_BACKGROUND ===
    ~ player_background = "merchant"
    ~ player_reputation = 1
    -> create_character

=== WARRIOR_BACKGROUND ===
    ~ player_background = "warrior"
    ~ player_reputation = 3
    -> create_character

=== SCHOLAR_BACKGROUND ===
    ~ player_background = "scholar"
    ~ player_reputation = 1
    -> create_character
