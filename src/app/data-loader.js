// Data Loader - Loads consolidated data from build/data.json into window.data
window.data = {};

// Load consolidated data file
async function loadConsolidatedData() {
  console.log("Loading consolidated game data...");

  try {
    const response = await fetch("data.json");
    if (response.ok) {
      window.data = await response.json();
      console.log("Game data loaded:", window.data);
    } else {
      console.warn("Could not load data.json:", response.status);
      window.data = {};
    }
  } catch (error) {
    console.warn("Error loading data.json:", error.message);
    window.data = {};
  }
}

// Create a promise that resolves when all data is loaded
window.dataLoadedPromise = loadConsolidatedData();

// Auto-load data when script is loaded
loadConsolidatedData();
