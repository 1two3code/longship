// Data Loader - Loads all JSON files from data/**/* into window.data
window.data = {};

// Define the data structure we want to load
const dataStructure = {
  entities: {
    heirs: "data/entities/heirs.json",
  },
  // Add more categories as needed:
  // items: 'data/items/',
  // locations: 'data/locations/',
  // etc.
};

// Alternative: Define a flat structure for easier management
const dataFiles = [
  {
    category: "entities",
    subcategory: "heirs",
    path: "data/entities/heirs.json",
  },
  {
    category: "items",
    subcategory: "weapons",
    path: "data/items/weapons.json",
  },
  // Add more files as needed:
  // { category: 'locations', subcategory: 'towns', path: 'data/locations/towns.json' }
];

// Load a single JSON file
async function loadJsonFile(path) {
  try {
    const response = await fetch(path);
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    return await response.json();
  } catch (error) {
    console.warn(`Failed to load ${path}:`, error.message);
    return null;
  }
}

// Load all data files
async function loadAllData() {
  console.log("Loading game data...");

  // Initialize nested structure
  window.data = {};

  // Load using the flat structure for better organization
  for (const file of dataFiles) {
    const data = await loadJsonFile(file.path);
    if (data !== null) {
      // Create nested structure if it doesn't exist
      if (!window.data[file.category]) {
        window.data[file.category] = {};
      }
      window.data[file.category][file.subcategory] = data;
      console.log(
        `Loaded ${file.category}.${file.subcategory} from ${file.path}`
      );
    }
  }

  console.log("Game data loaded:", window.data);
}

// Create a promise that resolves when all data is loaded
window.dataLoadedPromise = loadAllData();

// Auto-load data when script is loaded
loadAllData();
