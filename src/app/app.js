let story = null;
let currentStoryFile = null;

// File input handler
document.getElementById("story-file").addEventListener("change", function (e) {
  const file = e.target.files[0];
  if (file) {
    loadStoryFile(file);
  }
});

// Load story from file
function loadStoryFile(file) {
  console.log("Loading file:", file.name);
  const reader = new FileReader();
  reader.onload = function (e) {
    try {
      const storyContent = JSON.parse(e.target.result);
      console.log("Story content loaded:", storyContent);

      // Try different ways to create the story
      if (typeof Story !== "undefined") {
        console.log("Using Story");
        story = new Story(storyContent);
      } else if (typeof inkjs !== "undefined" && inkjs.Story) {
        console.log("Using inkjs.Story");
        story = new inkjs.Story(storyContent);
      } else {
        console.log("Available globals:", Object.keys(window));
        throw new Error("Ink runtime not available");
      }

      // Bind external functions
      bindExternalFunctions();

      currentStoryFile = file.name;

      updateStatus(`Story loaded: ${file.name}`, "success");
      startStory();
    } catch (error) {
      updateStatus(`Error loading story: ${error.message}`, "error");
      console.error("Story loading error:", error);
    }
  };
  reader.readAsText(file);
}

// Start the story
function startStory() {
  if (!story) return;

  story.ResetState();
  continueStory();
}

// Continue the story
function continueStory() {
  if (!story) return;

  // Get the next line of text
  let text = "";
  while (story.canContinue) {
    text += story.Continue() + "\n";
  }

  // Display the text
  document.getElementById("story-text").innerHTML = text.replace(/\n/g, "<br>");

  // Display choices
  displayChoices();
}

// Display story choices
function displayChoices() {
  const choicesContainer = document.getElementById("choices");
  choicesContainer.innerHTML = "";

  if (story.currentChoices.length === 0) {
    if (story.canContinue) {
      continueStory();
    } else {
      choicesContainer.innerHTML = '<div class="status">Story complete!</div>';
    }
    return;
  }

  story.currentChoices.forEach((choice, index) => {
    const button = document.createElement("button");
    button.className = "choice-btn";
    button.textContent = choice.text;
    button.onclick = () => makeChoice(index);
    choicesContainer.appendChild(button);
  });
}

// Make a choice
function makeChoice(choiceIndex) {
  story.ChooseChoiceIndex(choiceIndex);
  continueStory();
}

// Restart story
function restartStory() {
  if (story) {
    startStory();
  }
}

// Show variables
function showVariables() {
  if (!story) return;

  const variables = story.variablesState;
  let varText = "Current Variables:\n";

  for (let key in variables) {
    if (variables.hasOwnProperty(key)) {
      varText += `${key}: ${variables[key]}\n`;
    }
  }

  alert(varText);
}

// Save game
function saveGame() {
  if (!story) return;

  const saveData = story.state.ToJson();
  localStorage.setItem("longship-save", saveData);
  updateStatus("Game saved!", "success");
}

// Load game
function loadGame() {
  if (!story) return;

  const saveData = localStorage.getItem("longship-save");
  if (saveData) {
    try {
      story.state.LoadJson(saveData);
      continueStory();
      updateStatus("Game loaded!", "success");
    } catch (error) {
      updateStatus("Error loading save: " + error.message, "error");
    }
  } else {
    updateStatus("No save data found", "error");
  }
}

// Bind external functions to the story
function bindExternalFunctions() {
  if (!story) return;

  console.log("Binding external functions...");

  // Bind each external function
  for (const [functionName, func] of Object.entries(window.longshipFunctions)) {
    try {
      story.BindExternalFunction(functionName, func, true);
      console.log(`Bound external function: ${functionName}`);
    } catch (error) {
      console.warn(`Failed to bind ${functionName}:`, error);
    }
  }
}

// Update status
function updateStatus(message, type = "") {
  const status = document.getElementById("status");
  status.textContent = message;
  status.className = "status " + type;
}

// Populate quick load buttons
function populateQuickLoadButtons() {
  const quickLoadContainer = document.getElementById("quick-load-buttons");

  // Try to load from output directory
  fetch("output/")
    .then((response) => response.text())
    .then((html) => {
      const parser = new DOMParser();
      const doc = parser.parseFromString(html, "text/html");
      const links = doc.querySelectorAll('a[href$=".json"]');

      if (links.length > 0) {
        links.forEach((link) => {
          const filename = link.href.split("/").pop();
          const button = document.createElement("button");
          button.className = "quick-load-btn";
          button.textContent = filename.replace(".json", "");
          button.onclick = () => loadStoryFromOutput(filename);
          quickLoadContainer.appendChild(button);
        });
      } else {
        quickLoadContainer.innerHTML =
          "<em>No compiled stories found in output directory</em>";
      }
    })
    .catch((error) => {
      quickLoadContainer.innerHTML = "<em>Output directory not accessible</em>";
    });
}

// Load story from output directory
function loadStoryFromOutput(filename) {
  fetch(`output/${filename}`)
    .then((response) => response.json())
    .then((storyContent) => {
      console.log("Story content loaded from output:", storyContent);

      if (typeof Story !== "undefined") {
        console.log("Using Story");
        story = new Story(storyContent);
      } else if (typeof inkjs !== "undefined" && inkjs.Story) {
        console.log("Using inkjs.Story");
        story = new inkjs.Story(storyContent);
      } else {
        console.log("Available globals:", Object.keys(window));
        throw new Error("Ink runtime not available");
      }

      bindExternalFunctions();
      currentStoryFile = filename;
      updateStatus(`Story loaded: ${filename}`, "success");
      startStory();
    })
    .catch((error) => {
      updateStatus(`Error loading story: ${error.message}`, "error");
      console.error("Story loading error:", error);
    });
}

// Initialize quick load buttons
populateQuickLoadButtons();

// Drag and drop support
document.addEventListener("dragover", function (e) {
  e.preventDefault();
});

document.addEventListener("drop", function (e) {
  e.preventDefault();
  const files = e.dataTransfer.files;
  if (files.length > 0) {
    loadStoryFile(files[0]);
  }
});
