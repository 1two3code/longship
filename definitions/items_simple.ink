// Simple Item Definitions - Longship Project
// This is a working, simplified version

// Item types and categories
VAR item_type_weapon = 1
VAR item_type_armor = 2
VAR item_type_tool = 3
VAR item_type_consumable = 4
VAR item_type_treasure = 5
VAR item_type_document = 6

// Item properties
VAR item_rarity_common = 1
VAR item_rarity_uncommon = 2
VAR item_rarity_rare = 3
VAR item_rarity_legendary = 4

// Item values
VAR item_value_copper = 1
VAR item_value_silver = 10
VAR item_value_gold = 100
VAR item_value_platinum = 1000

// Item creation functions
=== create_weapon ===
    ~ item_name = name
    ~ item_type = item_type_weapon
    ~ item_damage = damage
    ~ item_durability = durability
    ~ item_value = value
    ~ item_rarity = rarity

=== create_armor ===
    ~ item_name = name
    ~ item_type = item_type_armor
    ~ item_defense = defense
    ~ item_durability = durability
    ~ item_value = value
    ~ item_rarity = rarity

=== create_tool ===
    ~ item_name = name
    ~ item_type = item_type_tool
    ~ item_skill_bonus = skill_bonus
    ~ item_durability = durability
    ~ item_value = value
    ~ item_rarity = rarity

=== create_consumable ===
    ~ item_name = name
    ~ item_type = item_type_consumable
    ~ item_effect = effect
    ~ item_quantity = quantity
    ~ item_value = value
    ~ item_rarity = rarity

=== create_treasure ===
    ~ item_name = name
    ~ item_type = item_type_treasure
    ~ item_value = value
    ~ item_rarity = rarity

=== create_document ===
    ~ item_name = name
    ~ item_type = item_type_document
    ~ item_content = content
    ~ item_value = value
    ~ item_rarity = rarity

// Item usage functions
=== use_item ===
    {item_type == item_type_weapon:
        You wield the {item_name} in combat.
        ~ item_durability -= 1
    }
    {item_type == item_type_armor:
        You equip the {item_name} for protection.
        ~ item_durability -= 1
    }
    {item_type == item_type_tool:
        You use the {item_name} for your task.
        ~ item_durability -= 1
    }
    {item_type == item_type_consumable:
        You consume the {item_name}.
        ~ item_quantity -= 1
        {item_quantity <= 0:
            The item is now empty.
        }
    }
    {item_type == item_type_treasure:
        You examine the {item_name} - it's worth {item_value} coins.
    }
    {item_type == item_type_document:
        You read the {item_name}: {item_content}
    }

// Item inspection
=== inspect_item ===
    Item: {item_name}
    Type: {item_type}
    Value: {item_value} coins
    Rarity: {item_rarity}
    
    {item_type == item_type_weapon:
        Damage: {item_damage}
        Durability: {item_durability}
    }
    {item_type == item_type_armor:
        Defense: {item_defense}
        Durability: {item_durability}
    }
    {item_type == item_type_tool:
        Skill Bonus: {item_skill_bonus}
        Durability: {item_durability}
    }
    {item_type == item_type_consumable:
        Effect: {item_effect}
        Quantity: {item_quantity}
    }
    {item_type == item_type_document:
        Content: {item_content}
    }

// Item crafting
=== craft_item ===
    {crafting_materials >= required_materials:
        You successfully craft the {item_name}!
        ~ crafting_materials -= required_materials
        ~ crafted_item = item_name
    }
    {crafting_materials < required_materials:
        You don't have enough materials to craft this item.
    }

// Item trading
=== trade_item ===
    {has_item(item_name):
        You trade the {item_name} for {trade_value} coins.
        ~ remove_item(item_name)
        ~ player_coins += trade_value
    }
    {!has_item(item_name):
        You don't have that item to trade.
    }

// Predefined items
=== get_common_weapons ===
    * [Rusty Dagger - Basic weapon, low damage]
        -> create_weapon
    * [Wooden Club - Simple but effective]
        -> create_weapon
    * [Short Sword - Reliable weapon]
        -> create_weapon

=== get_common_armor ===
    * [Leather Vest - Light protection]
        -> create_armor
    * [Cloth Robes - Minimal armor]
        -> create_armor
    * [Chain Shirt - Medium protection]
        -> create_armor

=== get_common_tools ===
    * [Lockpick Set - For opening locks]
        -> create_tool
    * [Healing Kit - Basic medical supplies]
        -> create_tool
    * [Compass - Navigation aid]
        -> create_tool

=== get_common_consumables ===
    * [Health Potion - Restores vitality]
        -> create_consumable
    * [Bread - Basic sustenance]
        -> create_consumable
    * [Torch - Provides light]
        -> create_consumable

=== create_weapon ===
    ~ item_name = "Weapon"
    ~ item_type = item_type_weapon
    ~ item_damage = 10
    ~ item_durability = 20
    ~ item_value = 15
    ~ item_rarity = item_rarity_common

=== create_armor ===
    ~ item_name = "Armor"
    ~ item_type = item_type_armor
    ~ item_defense = 5
    ~ item_durability = 15
    ~ item_value = 12
    ~ item_rarity = item_rarity_common

=== create_tool ===
    ~ item_name = "Tool"
    ~ item_type = item_type_tool
    ~ item_skill_bonus = 2
    ~ item_durability = 10
    ~ item_value = 8
    ~ item_rarity = item_rarity_common

=== create_consumable ===
    ~ item_name = "Consumable"
    ~ item_type = item_type_consumable
    ~ item_effect = "effect"
    ~ item_quantity = 3
    ~ item_value = 5
    ~ item_rarity = item_rarity_common
