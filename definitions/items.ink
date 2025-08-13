// Item Definitions - Longship Interactive Narrative
// This file contains item properties, effects, and usage mechanics

// Item categories
VAR item_categories = LIST("weapon", "armor", "tool", "consumable", "treasure", "document")

// Item properties structure
VAR item_properties = LIST()

// Weapon items
VAR weapons = LIST()
VAR weapon_damage = LIST()
VAR weapon_durability = LIST()

// Armor items
VAR armor = LIST()
VAR armor_protection = LIST()
VAR armor_weight = LIST()

// Tool items
VAR tools = LIST()
VAR tool_effectiveness = LIST()

// Consumable items
VAR consumables = LIST()
VAR consumable_effects = LIST()
VAR consumable_duration = LIST()

// Treasure items
VAR treasures = LIST()
VAR treasure_value = LIST()

// Document items
VAR documents = LIST()
VAR document_content = LIST()

// Item creation functions
=== function create_weapon(name, damage, durability, requirements) ===
    {weapons -> name}
    {weapon_damage -> name}
    {weapon_durability -> name}
    
    // Set weapon properties
    {weapon_damage -> name = damage}
    {weapon_durability -> name = durability}

=== function create_armor(name, protection, weight, requirements) ===
    {armor -> name}
    {armor_protection -> name}
    {armor_weight -> name}
    
    // Set armor properties
    {armor_protection -> name = protection}
    {armor_weight -> name = weight}

=== function create_tool(name, effectiveness, requirements) ===
    {tools -> name}
    {tool_effectiveness -> name}
    
    // Set tool properties
    {tool_effectiveness -> name = effectiveness}

=== function create_consumable(name, effects, duration) ===
    {consumables -> name}
    {consumable_effects -> name}
    {consumable_duration -> name}
    
    // Set consumable properties
    {consumable_effects -> name = effects}
    {consumable_duration -> name = duration}

=== function create_treasure(name, value, description) ===
    {treasures -> name}
    {treasure_value -> name}
    
    // Set treasure properties
    {treasure_value -> name = value}

=== function create_document(name, content, requirements) ===
    {documents -> name}
    {document_content -> name}
    
    // Set document properties
    {document_content -> name = content}

// Item usage functions
=== function use_item(item_name) ===
    {weapons ? item_name:
        -> USE_WEAPON
    }
    {armor ? item_name:
        -> USE_ARMOR
    }
    {tools ? item_name:
        -> USE_TOOL
    }
    {consumables ? item_name:
        -> USE_CONSUMABLE
    }
    {treasures ? item_name:
        -> USE_TREASURE
    }
    {documents ? item_name:
        -> USE_DOCUMENT
    }
    
    You can't figure out how to use this item.
    ~ return

=== USE_WEAPON ===
    {weapon_durability -> item_name -= 1}
    
    {weapon_durability -> item_name <= 0:
        Your {item_name} breaks from use!
        {remove_item(item_name)}
    }
    
    You wield your {item_name} effectively.
    ~ return

=== USE_ARMOR ===
    You adjust your {item_name} for better protection.
    ~ return

=== USE_TOOL ===
    You use your {item_name} with practiced skill.
    ~ return

=== USE_CONSUMABLE ===
    You consume the {item_name}.
    
    // Apply consumable effects
    {consumable_effects -> item_name -> "strength":
        {modify_stat("strength", consumable_effects -> item_name -> "strength")}
    }
    {consumable_effects -> item_name -> "agility":
        {modify_stat("agility", consumable_effects -> item_name -> "agility")}
    }
    {consumable_effects -> item_name -> "intelligence":
        {modify_stat("intelligence", consumable_effects -> item_name -> "intelligence")}
    }
    {consumable_effects -> item_name -> "charisma":
        {modify_stat("charisma", consumable_effects -> item_name -> "charisma")}
    }
    {consumable_effects -> item_name -> "wisdom":
        {modify_stat("wisdom", consumable_effects -> item_name -> "wisdom")}
    }
    {consumable_effects -> item_name -> "constitution":
        {modify_stat("constitution", consumable_effects -> item_name -> "constitution")}
    }
    
    {remove_item(item_name)}
    ~ return

=== USE_TREASURE ===
    You examine the {item_name} more closely.
    ~ return

=== USE_DOCUMENT ===
    You read the {item_name}:
    
    {document_content -> item_name}
    ~ return

// Item inspection functions
=== function inspect_item(item_name) ===
    === INSPECT_ITEM ===
        === INSPECT_WEAPON ===
            {weapons ? item_name:
                {item_name}
                Damage: {weapon_damage -> item_name}
                Durability: {weapon_durability -> item_name}
                
                * [Use item]
                    {use_item(item_name)}
                * [Return to inventory]
                    ~ return
            }
        === INSPECT_ARMOR ===
            {armor ? item_name:
                {item_name}
                Protection: {armor_protection -> item_name}
                Weight: {armor_weight -> item_name}
                
                * [Use item]
                    {use_item(item_name)}
                * [Return to inventory]
                    ~ return
            }
        === INSPECT_TOOL ===
            {tools ? item_name:
                {item_name}
                Effectiveness: {tool_effectiveness -> item_name}
                
                * [Use item]
                    {use_item(item_name)}
                * [Return to inventory]
                    ~ return
            }
        === INSPECT_CONSUMABLE ===
            {consumables ? item_name:
                {item_name}
                Effects: {consumable_effects -> item_name}
                Duration: {consumable_duration -> item_name}
                
                * [Use item]
                    {use_item(item_name)}
                * [Return to inventory]
                    ~ return
            }
        === INSPECT_TREASURE ===
            {treasures ? item_name:
                {item_name}
                Value: {treasure_value -> item_name} gold
                
                * [Use item]
                    {use_item(item_name)}
                * [Return to inventory]
                    ~ return
            }
        === INSPECT_DOCUMENT ===
            {documents ? item_name:
                {item_name}
                
                * [Use item]
                    {use_item(item_name)}
                * [Return to inventory]
                    ~ return
            }

// Predefined items
=== function initialize_items() ===
    // Create weapons
    {create_weapon("Cutlass", 8, 100, "strength:8")}
    {create_weapon("Dagger", 4, 50, "agility:6")}
    {create_weapon("Harpoon", 12, 80, "strength:10")}
    
    // Create armor
    {create_armor("Leather Jerkin", 3, 2, "constitution:8")}
    {create_armor("Chain Shirt", 6, 8, "strength:12")}
    {create_armor("Cloak", 1, 1, "none")}
    
    // Create tools
    {create_tool("Compass", 15, "intelligence:8")}
    {create_tool("Rope", 10, "strength:6")}
    {create_tool("Fishing Net", 12, "agility:8")}
    
    // Create consumables
    {create_consumable("Healing Potion", "constitution:5", 0)}
    {create_consumable("Strength Elixir", "strength:3", 10)}
    {create_consumable("Wisdom Tonic", "wisdom:2", 15)}
    
    // Create treasures
    {create_treasure("Gold Coin", 1, "A single gold coin, well-worn from many hands.")}
    {create_treasure("Silver Ring", 25, "An ornate silver ring with mysterious engravings.")}
    {create_treasure("Pearl", 50, "A perfectly round pearl with an iridescent sheen.")}
    
    // Create documents
    {create_document("Old Map", "This weathered map shows the coastline and several marked locations. Some of the markings are faded and difficult to read.", "intelligence:10")}
    {create_document("Ship's Log", "The captain's log from a previous voyage. It mentions strange weather patterns and an island that shouldn't be there.", "intelligence:8")}

// Item crafting system
=== function craft_item(recipe_name, materials) ===
    // Check if player has required materials
    {materials:
        {!has_item(materials):
            You don't have the required materials to craft {recipe_name}.
            ~ return
        }
    }
    
    // Remove materials and create item
    {materials:
        {remove_item(materials)}
    }
    
    // Add crafted item to inventory
    {add_item(recipe_name)}
    
    You successfully craft {recipe_name}!
    ~ return

// Item trading system
=== function trade_item(item_name, npc_name, trade_value) ===
    {!has_item(item_name):
        You don't have {item_name} to trade.
        ~ return
    }
    
    // Remove item and gain value
    {remove_item(item_name)}
    {player_gold += trade_value}
    
    You trade {item_name} to {npc_name} for {trade_value} gold.
    ~ return
