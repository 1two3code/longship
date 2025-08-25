const { entities, items } = window.data;

function x_get_heir_name(heir_index) {
  return entities.heirs[heir_index].name;
}

function x_select_heir(heir_index) {
  gameState.heir = entities.heirs[heir_index];
  console.log(gameState);
}

// Example function using weapons data
function x_get_weapon_name(weapon_id) {
  const weapon = items.weapons.find((w) => w.id === weapon_id);
  return weapon ? weapon.name : "Unknown Weapon";
}

function x_get_weapon_damage(weapon_id) {
  const weapon = items.weapons.find((w) => w.id === weapon_id);
  return weapon ? weapon.damage : 0;
}

window.externalFunctions.longship = {
  x_get_heir_name,
  x_select_heir,
  x_get_weapon_name,
  x_get_weapon_damage,
};
