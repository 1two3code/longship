# Ink Capabilities: JSON Support, External Functions, and Advanced Features

## Overview

This document explores Ink's capabilities regarding JSON support, external functions, and advanced features for mapping LIST values to strings. It includes practical examples and workarounds for limitations.

## JSON Support in Ink

### ❌ **No Native JSON Support**

Ink does **not** have native JSON support. The language is designed for narrative scripting, not data processing.

### ✅ **JSON Simulation Techniques**

While Ink can't parse JSON directly, you can simulate JSON-like structures:

#### 1. **String-based JSON Simulation**
```ink
// Simulating JSON data as strings
~ item_data_health_potion = "Health Potion data: consumable, 25 gold, +5 constitution"
~ item_data_strength_potion = "Strength Potion data: consumable, 30 gold, +3 strength"

{item_name == Items.health_potion:
    Item data: {item_data_health_potion}
- else:
    Item data: No data available
}
```

#### 2. **Structured Variable Approach**
```ink
// Using separate variables for each property
~ health_potion_name = "Health Potion"
~ health_potion_type = "consumable"
~ health_potion_value = 25
~ health_potion_effect = "+5 constitution"
```

## External Functions in Ink

### ✅ **External Function Support**

Ink **does** support external functions, but with important limitations:

#### **Supported Platforms:**
- **C#/Unity**: Full external function support
- **JavaScript/Web**: Limited support via `inkjs`
- **Other platforms**: Varies by implementation

#### **Syntax:**
```ink
// Declaration in Ink
EXTERNAL function get_item_display_name(item_value) -> string

// Usage
~ display_name = get_item_display_name(item_name)
```

### ❌ **JavaScript External Functions Limitation**

**Important**: The `inkjs` library (used in web browsers) has **limited external function support**. The `EXTERNAL` keyword is primarily designed for C#/Unity integration.

### ✅ **JavaScript Workaround**

For web-based Ink stories, you can use JavaScript to extend functionality:

```javascript
// JavaScript external functions example
class InkExternalFunctions {
    getItemDisplayName(itemValue) {
        const itemKey = this.convertListValueToString(itemValue);
        return itemData[itemKey]?.displayName || itemKey;
    }
    
    parseJsonField(jsonString, field) {
        try {
            const data = JSON.parse(jsonString);
            return data[field] || "";
        } catch (error) {
            return "";
        }
    }
}

// Usage in web player
const story = new Story(storyContent);
story.BindExternalFunction("get_item_display_name", (itemValue) => {
    return externalFunctions.getItemDisplayName(itemValue);
});
```

## LIST to String Mapping Solutions

### ✅ **Current Solution: LIST_MIN()**

We're currently using `LIST_MIN()` to convert list values to strings:

```ink
=== function get_item_name_string ===
    // Use LIST_MIN to get the string representation of the list value
    ~ return LIST_MIN(item_name)
```

**Pros:**
- ✅ Simple and clean
- ✅ No if/else chains
- ✅ Single source of truth
- ✅ Maintainable

**Cons:**
- ❌ Limited to list value names
- ❌ No custom formatting
- ❌ No context-aware naming

### 🔄 **Alternative Approaches**

#### 1. **Mapping Lists (Theoretical)**
```ink
// This would work if Ink supported mapping lists
LIST ItemNames = health_potion = "Health Potion", strength_potion = "Strength Potion"
~ display_name = ItemNames(LIST_VALUE(item_name))
```

#### 2. **Conditional Mapping**
```ink
{item_name == Items.health_potion:
    ~ return "Red Health Elixir"
- else:
    {item_name == Items.strength_potion:
        ~ return "Blue Strength Brew"
    - else:
        ~ return "Generic Item"
    }
}
```

#### 3. **External Function Mapping**
```ink
// With external function support
EXTERNAL function get_custom_item_name(item_value, context) -> string
~ display_name = get_custom_item_name(item_name, "casual")
```

## Sandbox Examples

### **Working Sandbox: `stories/sandbox.ink`**

The sandbox demonstrates:

1. **LIST_MIN() Function Testing**
   - Converting list values to strings
   - Comparing different approaches

2. **Item Function Testing**
   - `add_item()` with string conversion
   - `check_item()` and `inspect_item()`

3. **Effect Function Testing**
   - `apply_effect()` with string conversion
   - `describe_buffs()` and `describe_debuffs()`

4. **Stat Function Testing**
   - `calculate_effective_strength()`
   - `strength_check()` and `get_strength_outcome()`

5. **Advanced String Mapping**
   - Direct `LIST_MIN()` usage
   - Helper function usage
   - Conditional mapping

6. **External Function Concepts**
   - Simulated external function calls
   - JavaScript integration examples

7. **JSON-like Data Structures**
   - String-based JSON simulation
   - Conditional data access

8. **List Value Mapping Techniques**
   - Multiple approaches comparison
   - Best practices demonstration

### **JavaScript External Functions: `stories/sandbox.js`**

The JavaScript file demonstrates:

1. **Item Data Mapping**
   - Structured item data objects
   - Display name mapping
   - Value and effect tracking

2. **Effect Data Mapping**
   - Buff/debuff data structures
   - Duration and effect tracking

3. **External Function Implementation**
   - `getItemDisplayName()`
   - `getItemDescription()`
   - `parseJsonField()`
   - `getCustomItemName()`
   - `generateItemDescription()`

4. **Web Integration Examples**
   - `inkjs` binding examples
   - Function registration patterns

## Best Practices

### **For LIST to String Mapping:**

1. **Use LIST_MIN() for Simple Cases**
   ```ink
   ~ item_string = LIST_MIN(item_name)
   ```

2. **Create Helper Functions for Reusability**
   ```ink
   === function get_item_name_string ===
       ~ return LIST_MIN(item_name)
   ```

3. **Use External Functions for Complex Cases**
   ```javascript
   // JavaScript implementation for complex mapping
   getCustomItemName(itemValue, context) {
       // Context-aware naming logic
   }
   ```

### **For JSON-like Data:**

1. **Use String Simulation for Simple Cases**
   ```ink
   ~ item_data = "name: Health Potion, type: consumable, value: 25"
   ```

2. **Use External Functions for Real JSON**
   ```javascript
   parseJsonField(jsonString, field) {
       const data = JSON.parse(jsonString);
       return data[field] || "";
   }
   ```

### **For External Functions:**

1. **C#/Unity: Use EXTERNAL keyword**
   ```ink
   EXTERNAL function get_item_data(item_value) -> string
   ```

2. **JavaScript/Web: Use inkjs binding**
   ```javascript
   story.BindExternalFunction("get_item_data", (itemValue) => {
       return externalFunctions.getItemData(itemValue);
   });
   ```

## Limitations and Workarounds

### **Ink Limitations:**
- ❌ No native JSON parsing
- ❌ Limited external function support in web
- ❌ No built-in mapping structures
- ❌ No associative arrays/dictionaries

### **Workarounds:**
- ✅ String-based JSON simulation
- ✅ JavaScript external functions
- ✅ LIST_MIN() for simple mapping
- ✅ Conditional logic for complex mapping
- ✅ Helper functions for reusability

## Conclusion

While Ink has limitations regarding JSON and external functions, there are effective workarounds:

1. **LIST to String Mapping**: Use `LIST_MIN()` with helper functions
2. **JSON-like Data**: Use string simulation or external functions
3. **External Functions**: Use C#/Unity for full support, JavaScript for web
4. **Advanced Features**: Combine Ink's strengths with external processing

The sandbox examples demonstrate practical implementations of these techniques, providing a foundation for building complex narrative systems with Ink.
