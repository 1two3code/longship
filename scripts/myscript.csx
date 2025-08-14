#r "../bin/ink-engine-runtime.dll"
using Ink.Runtime;
using System;

Console.WriteLine("Hello from C# script!");



var json = System.IO.File.ReadAllText("sandbox/addTwo.ink.json");
var story = new Story(json);

story.BindExternalFunction("addTwo", (int x) => x + 2);

while (story.canContinue)
    System.Console.WriteLine(story.Continue().Trim());
