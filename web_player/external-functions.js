// External Functions for Ink Stories
// These functions can be called from Ink using EXTERNAL declarations

// Simple math function
function addTwo(value) {
    console.log('addTwo called with:', value);
    return value + 2;
}

// More complex functions for your game
function getItemDisplayName(itemValue) {
    const itemNames = {
        'health_potion': 'Red Health Elixir',
        'strength_potion': 'Blue Strength Brew',
        'agility_potion': 'Green Agility Draught',
        'intelligence_potion': 'Purple Wisdom Tonic',
        'charisma_potion': 'Golden Charm Elixir',
        'wisdom_potion': 'Silver Insight Brew',
        'constitution_potion': 'Bronze Vitality Tonic',
        'cutlass': 'Pirate\'s Cutlass',
        'leather_jerkin': 'Sturdy Leather Jerkin',
        'compass': 'Ancient Compass',
        'ancient_map': 'Mysterious Map',
        'gold_coins': 'Gold Coins'
    };
    
    return itemNames[itemValue] || 'Unknown Item';
}

function calculateDamage(baseDamage, strength, weaponBonus = 0) {
    const totalDamage = baseDamage + Math.floor(strength / 2) + weaponBonus;
    return Math.max(1, totalDamage); // Minimum 1 damage
}

function rollDice(sides) {
    return Math.floor(Math.random() * sides) + 1;
}

function makeSkillCheck(skillValue, difficulty) {
    const roll = rollDice(20);
    const total = roll + skillValue;
    return {
        success: total >= difficulty,
        roll: roll,
        total: total,
        margin: total - difficulty
    };
}

function formatCurrency(amount) {
    if (amount >= 1000) {
        return `${Math.floor(amount / 1000)} gold, ${amount % 1000} silver`;
    } else {
        return `${amount} silver`;
    }
}

function getRandomElement(array) {
    return array[Math.floor(Math.random() * array.length)];
}

function calculateExperienceGain(level, difficulty) {
    const baseExp = 10;
    const levelMultiplier = 1 + (level - 1) * 0.5;
    const difficultyMultiplier = 1 + (difficulty - 10) * 0.1;
    return Math.floor(baseExp * levelMultiplier * difficultyMultiplier);
}

// Export functions for use in the web player
window.inkExternalFunctions = {
    addTwo,
    getItemDisplayName,
    calculateDamage,
    rollDice,
    makeSkillCheck,
    formatCurrency,
    getRandomElement,
    calculateExperienceGain
};
