#!/usr/bin/env dotnet

// dotnet run support/claim.cs -- OWNER CLEAR FILE

var owner = args [0];
var clear = bool.Parse (args[1]);
var file = args [2];

var lines = File.ReadAllLines (file);
if (clear) {
    lines = lines.Take (1).ToArray();
}
if (lines.Length > 2 && !clear) {
    lines[1] = owner.Contains ("http") ? owner : "## " + owner;
}
File.WriteAllLines (file, lines);


Environment.Exit (0);
