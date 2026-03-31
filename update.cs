#!/usr/bin/env dotnet

// They does not change often;
// I want them always listed in the same order;
// I want them listed even if there's no change
string [] platforms = { "iOS", "tvOS", "macOS", "MacCatalyst" };

var xcode = args [0];

var betas = new SortedSet<string> ();
var frameworks = new SortedSet<string> ();

foreach (var beta_dir in Directory.GetDirectories (xcode)) {
	betas.Add (Path.GetFileName (beta_dir));

	foreach (var platform in Directory.GetDirectories (beta_dir)) {
		foreach (var framework_dir in Directory.GetFiles (platform)) {
			var file = Path.GetFileName (framework_dir);
			var n = file.IndexOf ('-');
			if (n == -1)
				continue; // e.g. .DS_Store
			var fx = file.Substring (0, n);
			frameworks.Add (fx);
		}
	}
}

var statusPath = Path.Combine (xcode, $"{xcode}-Bindings-Status.md");
var table = new StreamWriter (statusPath);

table.WriteLine ("**Do not directly modify the following table (it's generated) or the script (without discussions)**");
table.WriteLine ();

var rows = new List<List<string>> ();
var headerRow = new List<string> ();
headerRow.Add ("framework");
headerRow.AddRange (platforms);
rows.Add (headerRow);
var separatorRow = new List<string> ();
for (int i = 0; i < platforms.Length + 1; i++)
	separatorRow.Add ("-------------");
rows.Add (separatorRow);

foreach (var framework in frameworks) {
	bool complete = true;
	bool warning = false;
	var cells = new List<string> ();

	var fx_empty = true;
	foreach (var platform in platforms) {
		var cellLines = new List<string> ();
		foreach (var beta in betas) {
			var name = $"{framework}-{platform}-{xcode}-{beta}";
			var file = Path.Combine (xcode, beta, platform, name + ".md");
			// check if the file exists
			if (!File.Exists (file))
				continue;
			var empty = true;
			int n = 0;
			var beta_name = beta.Replace ("beta", "b");
			foreach (var line in File.ReadLines (file)) {
				// check for an URL
				if (line.StartsWith ("https://", StringComparison.Ordinal)) {
					fx_empty = empty = false;
					// check for a PR
					if (line.StartsWith ("https://github.com/", StringComparison.Ordinal) && line.Contains ("/pull/")) {
						var pr = line.Substring (line.LastIndexOf ('/') + 1);
						cellLines.Add ($"[~~{beta_name}~~]({name}) [PR{pr}]({line})");
						break;
					}
					complete = false;
					// check for an issue
					if (line.StartsWith ("https://github.com/", StringComparison.Ordinal) && line.Contains ("/issues/")) {
						var issue = line.Substring (line.LastIndexOf ('/') + 1);
						cellLines.Add ($"[{beta_name}]({name}) [Issue #{issue}]({line})");
						warning = true;
					}
					break;
				}
				// check if the file was claimed (and by who)
				if (line.StartsWith ("##", StringComparison.Ordinal)) {
					fx_empty = empty = false;
					complete = false;
					cellLines.Add ($"[{beta_name}]({name}) **{line.Substring (2).Trim ()}**");
					break;
				}
				// we have not found any marker so this is an unassigned binding
				if (n++ > 3) {
					fx_empty = empty = false;
					complete = false;
					cellLines.Add ($"[{beta_name}]({name}) **???**");
					break;
				}
			}
			if (empty)
				cellLines.Add ($"[~~{beta_name}~~]({name}) *nothing*");
		}

		if (cellLines.Count == 0)
			cellLines.Add ("-");

		cells.Add (string.Join ("<br />", cellLines));
	}

	string frameworkCell;
	if (fx_empty) {
		frameworkCell = $"~~{framework}~~";
	} else if (complete) {
		frameworkCell = $"{framework}";
	} else if (warning) {
		frameworkCell = $":warning: **{framework}**";
	} else {
		frameworkCell = $"**{framework}**";
	}
	cells.Insert (0, frameworkCell);
	rows.Add (cells);
}

var maxCellsInRow = rows.Max (v => v.Count);
for (var i = 0; i < maxCellsInRow; i++) {
	var maxColumnWidth = rows.Max (v => v.Count >= i ? v [i].Length : 0);
	for (var c = 0; c < rows.Count; c++) {
		var lst = rows [c];
		if (lst.Count < i)
			continue;
		var padRight = maxColumnWidth - lst [i].Length;
		lst [i] = " " + lst [i] + new string (' ', padRight) + " ";
	}
}

foreach (var row in rows)
	table.WriteLine ("|" + string.Join ("|", row) + "|");
table.WriteLine ();

table.WriteLine ("### ❓ HOWTO");
table.WriteLine ();
table.WriteLine ("* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.");
table.WriteLine ("* When you create a PR for a given framework, please add the PR URL instead of your name. E.g: `https://github.com/link/to/PR`.");
table.WriteLine ("* Finally run `make` to regenerate the table, `git add xcode11/` and `git commit` (substitute `xcode11` with the current binding season).");
table.WriteLine ();

table.WriteLine ("### ⚠️ Warnings");
table.WriteLine ();
table.WriteLine ("* Please **never** remove content, except for noise, from the diffs files (needed by reviewers).");
table.WriteLine ("* Never update the `Bindings-Status.md` file directly, always update the diffs files and do `make`.");
table.WriteLine ("* A PR URL in the bindings file shows the work done/being-done and not what the current packages ship.");
table.WriteLine ();

table.WriteLine ("### ℹ️ Legend");
table.WriteLine ();
table.WriteLine ("* `*nothing*` **means there is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers).");
table.WriteLine ("* The bindings are not complete for frameworks in **bold**.");
table.WriteLine ("* Bindings are done (does not mean tested or final) for frameworks without text decorations.");

table.Flush ();
Console.WriteLine ($"Created: {statusPath}");
Environment.Exit (0);
