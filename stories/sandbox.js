// JavaScript External Functions for Ink Sandbox
// This demonstrates how external functions could work with Ink

// Item data mapping (simulating a database or configuration)
const itemData = {
    "health_potion": {
        name: "Health Potion",
        displayName: "Red Health Elixir",
        type: "consumable",
        value: 25,
        effect: "+5 constitution",
        description: "A crimson potion that restores vitality"
    },
    "strength_potion": {
        name: "Strength Potion", 
        displayName: "Blue Strength Brew",
        type: "consumable",
        value: 30,
        effect: "+3 strength",
        description: "A sapphire potion that enhances physical power"
    },
    "cutlass": {
        name: "Cutlass",
        displayName: "Pirate's Cutlass",
        type: "weapon",
        value: 150,
        damage: 8,
        description: "A curved blade favored by seafarers"
    }
};

// Effect data mapping
const effectData = {
    "well_rested": {
        name: "Well Rested",
        displayName: "Well Rested",
        type: "buff",
        duration: 24,
        effect: "+2 to all stats",
        description: "You feel refreshed and alert"
    },
    "tired": {
        name: "Tired",
        displayName: "Exhausted",
        type: "debuff", 
        duration: 12,
        effect: "-1 to all stats",
        description: "You feel weary and sluggish"
    }
};

// External function implementations
class InkExternalFunctions {
    
    // Get item display name from list value
    getItemDisplayName(itemValue) {
        const itemKey = this.convertListValueToString(itemValue);
        return itemData[itemKey]?.displayName || itemKey;
    }
    
    // Get item description from list value
    getItemDescription(itemValue) {
        const itemKey = this.convertListValueToString(itemValue);
        return itemData[itemKey]?.description || "A mysterious item";
    }
    
    // Get item value from list value
    getItemValue(itemValue) {
        const itemKey = this.convertListValueToString(itemValue);
        return itemData[itemKey]?.value || 0;
    }
    
    // Get effect display name from list value
    getEffectDisplayName(effectValue) {
        const effectKey = this.convertListValueToString(effectValue);
        return effectData[effectKey]?.displayName || effectKey;
    }
    
    // Parse JSON string and extract specific field
    parseJsonField(jsonString, field) {
        try {
            const data = JSON.parse(jsonString);
            return data[field] || "";
        } catch (error) {
            return "";
        }
    }
    
    // Convert list value to string (simulates what LIST_MIN() does)
    convertListValueToString(listValue) {
        // This would be handled by the Ink engine
        // For demonstration, we assume it's already a string
        return listValue;
    }
    
    // Advanced mapping with custom logic
    getCustomItemName(itemValue, context) {
        const itemKey = this.convertListValueToString(itemValue);
        const item = itemData[itemKey];
        
        if (!item) return itemKey;
        
        // Context-aware naming
        switch (context) {
            case "formal":
                return item.name;
            case "casual":
                return item.displayName;
            case "descriptive":
                return item.description;
            default:
                return item.displayName;
        }
    }
    
    // Generate dynamic descriptions
    generateItemDescription(itemValue, playerLevel) {
        const itemKey = this.convertListValueToString(itemValue);
        const item = itemData[itemKey];
        
        if (!item) return "A mysterious item of unknown origin.";
        
        let description = item.description;
        
        // Add level-appropriate details
        if (playerLevel >= 10) {
            description += ` It appears to be worth ${item.value} gold pieces.`;
        }
        
        if (item.type === "weapon" && playerLevel >= 5) {
            description += ` The weapon deals ${item.damage} damage.`;
        }
        
        return description;
    }
}

// Example usage in a web context:
/*
// In your web player setup:
const story = new Story(storyContent);
const externalFunctions = new InkExternalFunctions();

// Bind external functions to the story
story.BindExternalFunction("get_item_display_name", (itemValue) => {
    return externalFunctions.getItemDisplayName(itemValue);
});

story.BindExternalFunction("get_item_description", (itemValue) => {
    return externalFunctions.getItemDescription(itemValue);
});

story.BindExternalFunction("parse_json_field", (jsonString, field) => {
    return externalFunctions.parseJsonField(jsonString, field);
});

story.BindExternalFunction("get_custom_item_name", (itemValue, context) => {
    return externalFunctions.getCustomItemName(itemValue, context);
});

story.BindExternalFunction("generate_item_description", (itemValue, playerLevel) => {
    return externalFunctions.generateItemDescription(itemValue, playerLevel);
});
*/

// Export for use in other contexts
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { InkExternalFunctions, itemData, effectData };
}
