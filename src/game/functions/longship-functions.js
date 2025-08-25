const mockHeirs = [{name: "First Born"}, {name: "Second Born"}];

window.gameState = {
  heir: null
};

function x_get_heir_name(heir_index) {
  return mockHeirs[heir_index].name;
}

function x_select_heir(heir_index) {
  gameState.heir = mockHeirs[heir_index];
  console.log(gameState);
}

window.longshipFunctions = {
    x_get_heir_name,
    x_select_heir
};
