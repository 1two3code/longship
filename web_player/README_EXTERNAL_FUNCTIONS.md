# External JavaScript Functions with inkjs Web Player

This setup allows you to use external JavaScript functions in your Ink stories with the inkjs web player.

## How It Works

1. **External Functions**: JavaScript functions are defined in `external-functions.js`
2. **Function Binding**: The web player automatically binds these functions to the Ink story
3. **Ink Declaration**: Your Ink stories declare external functions using `EXTERNAL functionName(parameters)`
4. **Usage**: Call the functions directly in your Ink code

## Setup

### 1. Compile Your Stories

Use the compilation script to convert your `.ink` files to `.json`:

```bash
cd scripts
./compile_stories.sh
```

This will compile all `.ink` files in the `stories/` directory to `.json` files in the `web_player/` directory.

### 2. Load in Web Player

1. Open `web_player/index.html` in your browser
2. Click "Load Story File" and select a compiled `.json` file
3. The external functions will be automatically available

## Available External Functions

### Basic Functions
- `addTwo(value)` - Adds 2 to a number
- `rollDice(sides)` - Rolls a die with specified sides

### Game Functions
- `getItemDisplayName(itemValue)` - Returns display name for items
- `calculateDamage(baseDamage, strength, weaponBonus)` - Calculates combat damage
- `makeSkillCheck(skillValue, difficulty)` - Performs a skill check with D20
- `formatCurrency(amount)` - Formats currency display
- `getRandomElement(array)` - Selects random element from array
- `calculateExperienceGain(level, difficulty)` - Calculates experience gained

## Adding Your Own Functions

### 1. Add to external-functions.js

```javascript
function myCustomFunction(param1, param2) {
    // Your function logic here
    return result;
}

// Add to the export object
window.inkExternalFunctions = {
    // ... existing functions
    myCustomFunction
};
```

### 2. Declare in Your Ink Story

```ink
EXTERNAL myCustomFunction(param1, param2)

// Use in your story
~ temp result = myCustomFunction(5, "test")
The result is: {result}
```

## Example Usage

### Simple Test
```ink
EXTERNAL addTwo(value)

Hello! The result of addTwo(5) is: { addTwo(5) }
```

### Complex Integration
```ink
EXTERNAL getItemDisplayName(itemValue)
EXTERNAL makeSkillCheck(skillValue, difficulty)
EXTERNAL calculateDamage(baseDamage, strength, weaponBonus)

~ temp item_name = "cutlass"
~ temp display_name = getItemDisplayName(item_name)
~ temp check = makeSkillCheck(player_strength, 15)
~ temp damage = calculateDamage(8, player_strength, 3)

You find a {display_name}!
{check.success ? "You can wield it!" : "It's too heavy for you."}
If you can use it, it deals {damage} damage.
```

## Troubleshooting

### Functions Not Working
1. Check browser console for errors
2. Verify function names match between JS and Ink
3. Ensure `external-functions.js` is loaded before the story

### Compilation Errors
1. Check that inklecate is installed and accessible
2. Verify Ink syntax is correct
3. Check that all INCLUDE files exist

### Runtime Errors
1. Check browser console for JavaScript errors
2. Verify function parameters match between declaration and usage
3. Ensure all required variables are defined

## File Structure

```
web_player/
├── index.html              # Main web player
├── external-functions.js   # External JavaScript functions
├── README_EXTERNAL_FUNCTIONS.md  # This file
└── *.json                 # Compiled story files

stories/
├── *.ink                  # Source Ink files
└── ...

scripts/
└── compile_stories.sh     # Compilation script
```

## Notes

- External functions are bound automatically when a story is loaded
- Functions can return any JavaScript type (string, number, boolean, object)
- Complex objects returned from functions can be accessed using dot notation in Ink
- All external functions are available globally to any loaded story
