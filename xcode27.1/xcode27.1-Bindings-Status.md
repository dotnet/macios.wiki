**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework     | iOS                                                                                            | tvOS          | macOS         | MacCatalyst   |
| ------------- | -------------                                                                                  | ------------- | ------------- | ------------- |
| AVFoundation  | [~~b1~~](AVFoundation-iOS-xcode27.1-b1) [PR26705](https://github.com/dotnet/macios/pull/26705) | -             | -             | -             |
| AVKit         | [~~b1~~](AVKit-iOS-xcode27.1-b1) [PR26705](https://github.com/dotnet/macios/pull/26705)        | -             | -             | -             |
| UIKit         | [~~b1~~](UIKit-iOS-xcode27.1-b1) [PR26705](https://github.com/dotnet/macios/pull/26705)        | -             | -             | -             |

### ❓ HOWTO

* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.
* When you create a PR for a given framework, please add the PR URL instead of your name. E.g: `https://github.com/link/to/PR`.
* Finally run `make` to regenerate the table, `git add xcode11/` and `git commit` (substitute `xcode11` with the current binding season).

### ⚠️ Warnings

* Please **never** remove content, except for noise, from the diffs files (needed by reviewers).
* Never update the `Bindings-Status.md` file directly, always update the diffs files and do `make`.
* A PR URL in the bindings file shows the work done/being-done and not what the current packages ship.

### ℹ️ Legend

* `*nothing*` **means there is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers).
* The bindings are not complete for frameworks in **bold**.
* Bindings are done (does not mean tested or final) for frameworks without text decorations.
