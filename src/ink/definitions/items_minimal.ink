// Item System - Longship Project
// Comprehensive item management with weapons, armor, tools, consumables, treasures, and documents

// Item type constants
VAR item_type_weapon = "weapon"
VAR item_type_armor = "armor"
VAR item_type_tool = "tool"
VAR item_type_consumable = "consumable"
VAR item_type_treasure = "treasure"
VAR item_type_document = "document"

// Helper function to get item name as string
=== function get_item_name_string ===
    // Use LIST_MIN to get the string representation of the list value
    ~ return LIST_MIN(item_name)

// Item management functions
=== function add_item ===
    // Add an item to the player's inventory
    {player_inventory ? item_name:
        ~ return "You already have " + get_item_name_string() + "."
    - else:
        ~ player_inventory += item_name
        ~ return "You acquired " + get_item_name_string() + "."
    }

=== function remove_item ===
    // Remove an item from the player's inventory
    {player_inventory ? item_name:
        ~ player_inventory -= item_name
        ~ return "You lost " + get_item_name_string() + "."
    - else:
        ~ return "You don't have " + get_item_name_string() + "."
    }

=== function check_item ===
    // Check if player has a specific item
    {player_inventory ? item_name:
        ~ return true
    - else:
        ~ return false
    }

=== function use_item ===
    // Use an item from inventory
    {player_inventory ? item_name:
        {item_name == Items.health_potion:
            ~ player_constitution += 5
            {player_constitution > 20:
                ~ player_constitution = 20
            }
            ~ player_inventory -= item_name
            ~ return "You drink the health potion and feel rejuvenated."
        - else:
            {item_name == Items.strength_potion:
                ~ player_strength += 3
                {player_strength > 20:
                    ~ player_strength = 20
                }
                ~ player_inventory -= item_name
                ~ return "You drink the strength potion and feel stronger."
            - else:
                {item_name == Items.agility_potion:
                    ~ player_agility += 3
                    {player_agility > 20:
                        ~ player_agility = 20
                    }
                    ~ player_inventory -= item_name
                    ~ return "You drink the agility potion and feel more nimble."
                - else:
                    {item_name == Items.intelligence_potion:
                        ~ player_intelligence += 3
                        {player_intelligence > 20:
                            ~ player_intelligence = 20
                        }
                        ~ player_inventory -= item_name
                        ~ return "You drink the intelligence potion and feel sharper."
                    - else:
                        {item_name == Items.charisma_potion:
                            ~ player_charisma += 3
                            {player_charisma > 20:
                                ~ player_charisma = 20
                            }
                            ~ player_inventory -= item_name
                            ~ return "You drink the charisma potion and feel more charming."
                        - else:
                            {item_name == Items.wisdom_potion:
                                ~ player_wisdom += 3
                                {player_wisdom > 20:
                                    ~ player_wisdom = 20
                                }
                                ~ player_inventory -= item_name
                                ~ return "You drink the wisdom potion and feel wiser."
                            - else:
                                {item_name == Items.constitution_potion:
                                    ~ player_constitution += 3
                                    {player_constitution > 20:
                                        ~ player_constitution = 20
                                    }
                                    ~ player_inventory -= item_name
                                    ~ return "You drink the constitution potion and feel more resilient."
                                - else:
                                    {item_name == Items.cutlass:
                                        ~ return "You draw your cutlass. It gleams in the light."
                                    - else:
                                        {item_name == Items.leather_jerkin:
                                            ~ return "You adjust your leather jerkin. It provides good protection."
                                        - else:
                                            {item_name == Items.compass:
                                                ~ return "You check your compass. It points north."
                                            - else:
                                                {item_name == Items.ancient_map:
                                                    ~ return "You study the ancient map. It shows hidden locations."
                                                - else:
                                                    {item_name == Items.gold_coins:
                                                        ~ return "You count your gold coins. They jingle pleasantly."
                                                    - else:
                                                        ~ return "You use " + get_item_name_string() + "."
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    - else:
        ~ return "You don't have " + item_name + "."
    }

=== function inspect_item ===
    // Get detailed information about an item
    {item_name == Items.health_potion:
        ~ return "A red potion that restores health and vitality. Restores 5 constitution points."
    - else:
        {item_name == Items.strength_potion:
            ~ return "A blue potion that temporarily increases strength. +3 strength for one use."
        - else:
            {item_name == Items.agility_potion:
                ~ return "A green potion that enhances agility and reflexes. +3 agility for one use."
            - else:
                {item_name == Items.intelligence_potion:
                    ~ return "A purple potion that sharpens the mind. +3 intelligence for one use."
                - else:
                    {item_name == Items.charisma_potion:
                        ~ return "A golden potion that enhances charm and persuasion. +3 charisma for one use."
                    - else:
                        {item_name == Items.wisdom_potion:
                            ~ return "A silver potion that increases wisdom and insight. +3 wisdom for one use."
                        - else:
                            {item_name == Items.constitution_potion:
                                ~ return "A brown potion that improves endurance and health. +3 constitution for one use."
                            - else:
                                {item_name == Items.cutlass:
                                    ~ return "A well-crafted naval sword. Damage: 8, Durability: 100, Requires: Strength 8"
                                - else:
                                    {item_name == Items.leather_jerkin:
                                        ~ return "Light leather armor offering decent protection. Protection: 3, Weight: 2, Requires: Constitution 8"
                                    - else:
                                        {item_name == Items.compass:
                                            ~ return "A reliable navigation tool. Helps with direction finding and navigation checks."
                                        - else:
                                            {item_name == Items.ancient_map:
                                                ~ return "An old map showing hidden locations and secret passages. May reveal special areas."
                                            - else:
                                                {item_name == Items.gold_coins:
                                                    ~ return "Valuable currency. Can be used for trading and purchasing items."
                                                - else:
                                                    ~ return "A mysterious item of unknown properties."
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

=== function list_inventory ===
    // Display the player's inventory
    {player_inventory:
        ~ return "Your inventory contains: " + player_inventory
    - else:
        ~ return "Your inventory is empty."
    }

=== function create_weapon ===
    // Create a weapon item
    ~ weapon_name = item_name
    ~ weapon_damage = amount
    ~ weapon_durability = 100
    ~ weapon_requirements = "strength:8"
            ~ return "Weapon created successfully."

=== function create_armor ===
    // Create an armor item
    ~ armor_name = item_name
    ~ armor_protection = amount
    ~ armor_weight = 2
    ~ armor_requirements = "constitution:8"
            ~ return "Armor created successfully."

=== function create_tool ===
    // Create a tool item
    ~ tool_name = item_name
    ~ tool_effectiveness = amount
    ~ tool_requirements = "intelligence:8"
            ~ return "Tool created successfully."

=== function create_consumable ===
    // Create a consumable item
    ~ consumable_name = item_name
    ~ consumable_effects = "constitution:5"
    ~ consumable_duration = 0
            ~ return "Consumable created successfully."

=== function create_treasure ===
    // Create a treasure item
    ~ treasure_name = item_name
    ~ treasure_value = amount
    ~ treasure_description = "A valuable item."
            ~ return "Treasure created successfully."

=== function create_document ===
    // Create a document item
    ~ document_name = item_name
    ~ document_content = "Important information."
    ~ document_requirements = "intelligence:10"
            ~ return "Document created successfully."

=== function get_item_value ===
    // Get the value of an item
    {item_name == "Gold Coins":
        ~ return 100
    - else:
        {item_name == "Health Potion":
            ~ return 25
        - else:
            {item_name == "Cutlass":
                ~ return 150
            - else:
                {item_name == "Leather Jerkin":
                    ~ return 80
                - else:
                    {item_name == "Compass":
                        ~ return 50
                    - else:
                        {item_name == "Ancient Map":
                            ~ return 200
                        - else:
                            ~ return 10
                        }
                    }
                }
            }
        }
    }

=== function trade_item ===
    // Trade an item for another item or currency
    {player_inventory ? item_name:
        ~ player_inventory -= item_name
        ~ player_inventory += "Gold Coins"
        ~ return "You trade " + get_item_name_string() + " for some gold coins."
    - else:
        ~ return "You don't have " + get_item_name_string() + " to trade."
    }
