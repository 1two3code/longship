// Alpine.js Story App
function storyApp() {
  return {
    // Reactive state
    story: null,
    currentStoryFile: null,
    storyText: `Welcome to Longship! This is an interactive narrative player for Ink stories.

To get started:
1. Compile your Ink story using inklecate
2. Load the resulting .json file above
3. Begin your adventure!`,
    choices: [],
    statusMessage: "Load a compiled Ink story file to begin your adventure!",
    statusClass: "",
    showVariablesPanel: false,
    storyVariables: {},

    // Initialize the app
    init() {
      console.log("Story app initialized");
    },

    // Load story from file
    loadStoryFile(event) {
      const file = event.target.files[0];
      if (!file) return;

      console.log("Loading file:", file.name);
      const reader = new FileReader();

      reader.onload = (e) => {
        try {
          const storyContent = JSON.parse(e.target.result);
          console.log("Story content loaded:", storyContent);

          // Try different ways to create the story
          if (typeof Story !== "undefined") {
            console.log("Using Story");
            this.story = new Story(storyContent);
          } else if (typeof inkjs !== "undefined" && inkjs.Story) {
            console.log("Using inkjs.Story");
            this.story = new inkjs.Story(storyContent);
          } else {
            console.log("Available globals:", Object.keys(window));
            throw new Error("Ink runtime not available");
          }

          // Bind external functions
          this.bindExternalFunctions();

          this.currentStoryFile = file.name;
          this.updateStatus(`Story loaded: ${file.name}`, "success");
          this.startStory();
        } catch (error) {
          this.updateStatus(`Error loading story: ${error.message}`, "error");
          console.error("Story loading error:", error);
        }
      };

      reader.readAsText(file);
    },

    // Start the story
    startStory() {
      if (!this.story) return;

      this.story.ResetState();
      this.continueStory();
    },

    // Continue the story
    continueStory() {
      if (!this.story) return;

      // Get the next line of text
      let text = "";
      while (this.story.canContinue) {
        text += this.story.Continue() + "\n";
      }

      // Update reactive state
      this.storyText = text;
      this.displayChoices();
      this.updateStoryVariables();
    },

    // Display story choices
    displayChoices() {
      if (!this.story) return;

      if (this.story.currentChoices.length === 0) {
        if (this.story.canContinue) {
          this.continueStory();
        } else {
          this.choices = [];
          this.updateStatus("Story complete!", "success");
        }
        return;
      }

      this.choices = this.story.currentChoices.map((choice) => ({
        text: choice.text,
        index: choice.index,
      }));
    },

    // Make a choice
    makeChoice(choiceIndex) {
      if (!this.story) return;

      this.story.ChooseChoiceIndex(choiceIndex);
      this.continueStory();
    },

    // Update status message
    updateStatus(message, type = "") {
      this.statusMessage = message;
      this.statusClass = type;
    },

    // Update story variables for display
    updateStoryVariables() {
      if (!this.story) return;

      this.storyVariables = {};
      const variables = this.story.variablesState;

      for (let key in variables) {
        if (variables.hasOwnProperty(key)) {
          this.storyVariables[key] = variables[key];
        }
      }
    },

    // Toggle variables panel
    showVariables() {
      this.showVariablesPanel = !this.showVariablesPanel;
      if (this.showVariablesPanel) {
        this.updateStoryVariables();
      }
    },

    // Restart story
    restartStory() {
      if (!this.story) return;

      this.story.ResetState();
      this.continueStory();
      this.updateStatus("Story restarted", "success");
    },

    // Save game state
    saveGame() {
      if (!this.story) {
        this.updateStatus("No story loaded to save", "error");
        return;
      }

      try {
        const saveData = {
          storyState: this.story.state.ToJson(),
          variables: this.story.variablesState,
          currentChoices: this.story.currentChoices,
          timestamp: new Date().toISOString(),
        };

        const saveString = JSON.stringify(saveData, null, 2);
        const blob = new Blob([saveString], { type: "application/json" });
        const url = URL.createObjectURL(blob);

        const a = document.createElement("a");
        a.href = url;
        a.download = `longship-save-${new Date()
          .toISOString()
          .slice(0, 19)
          .replace(/:/g, "-")}.json`;
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        URL.revokeObjectURL(url);

        this.updateStatus("Game saved successfully", "success");
      } catch (error) {
        this.updateStatus(`Error saving game: ${error.message}`, "error");
        console.error("Save error:", error);
      }
    },

    // Load game state
    loadGame() {
      const input = document.createElement("input");
      input.type = "file";
      input.accept = ".json";

      input.onchange = (event) => {
        const file = event.target.files[0];
        if (!file) return;

        const reader = new FileReader();
        reader.onload = (e) => {
          try {
            const saveData = JSON.parse(e.target.result);

            if (!this.story) {
              this.updateStatus("Please load a story file first", "error");
              return;
            }

            // Load the saved state
            this.story.state.LoadJson(saveData.storyState);

            // Update the display
            this.continueStory();
            this.updateStatus("Game loaded successfully", "success");
          } catch (error) {
            this.updateStatus(`Error loading save: ${error.message}`, "error");
            console.error("Load error:", error);
          }
        };
        reader.readAsText(file);
      };

      input.click();
    },

    // Bind external functions to the story
    bindExternalFunctions() {
      if (!this.story) return;

      // Bind all functions from window.longshipFunctions
      if (window.externalFunctions) {
        Object.keys(window.externalFunctions).forEach((key) => {
          Object.keys(window.externalFunctions[key]).forEach((functionName) => {
            this.story.BindExternalFunction(
              functionName,
              window.externalFunctions[key][functionName],
              true
            );
          });
        });
      }
    },
  };
}
