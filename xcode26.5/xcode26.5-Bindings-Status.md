**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework                   | iOS                                                                                        | tvOS                                                                                        | macOS                                                                                        | MacCatalyst                                                                                        |
| -------------               | -------------                                                                              | -------------                                                                               | -------------                                                                                | -------------                                                                                      |
| ~~Accessibility~~           | [~~b1~~](Accessibility-iOS-xcode26.5-b1) *nothing*                                         | [~~b1~~](Accessibility-tvOS-xcode26.5-b1) *nothing*                                         | [~~b1~~](Accessibility-macOS-xcode26.5-b1) *nothing*                                         | -                                                                                                  |
| ~~AccessoryLiveActivities~~ | [~~b1~~](AccessoryLiveActivities-iOS-xcode26.5-b1) *nothing*                               | -                                                                                           | -                                                                                            | -                                                                                                  |
| ~~CarPlay~~                 | [~~b1~~](CarPlay-iOS-xcode26.5-b1) *nothing*                                               | -                                                                                           | -                                                                                            | [~~b1~~](CarPlay-MacCatalyst-xcode26.5-b1) *nothing*                                               |
| ~~LinkPresentation~~        | [~~b1~~](LinkPresentation-iOS-xcode26.5-b1) *nothing*                                      | [~~b1~~](LinkPresentation-tvOS-xcode26.5-b1) *nothing*                                      | [~~b1~~](LinkPresentation-macOS-xcode26.5-b1) *nothing*                                      | [~~b1~~](LinkPresentation-MacCatalyst-xcode26.5-b1) *nothing*                                      |
| Photos                      | [~~b1~~](Photos-iOS-xcode26.5-b1) [PR25101](https://github.com/dotnet/macios/pull/25101)   | [~~b1~~](Photos-tvOS-xcode26.5-b1) [PR25101](https://github.com/dotnet/macios/pull/25101)   | [~~b1~~](Photos-macOS-xcode26.5-b1) [PR25101](https://github.com/dotnet/macios/pull/25101)   | -                                                                                                  |
| StoreKit                    | [~~b1~~](StoreKit-iOS-xcode26.5-b1) [PR25102](https://github.com/dotnet/macios/pull/25102) | [~~b1~~](StoreKit-tvOS-xcode26.5-b1) [PR25102](https://github.com/dotnet/macios/pull/25102) | [~~b1~~](StoreKit-macOS-xcode26.5-b1) [PR25102](https://github.com/dotnet/macios/pull/25102) | [~~b1~~](StoreKit-MacCatalyst-xcode26.5-b1) [PR25102](https://github.com/dotnet/macios/pull/25102) |
| ~~WebKit~~                  | [~~b1~~](WebKit-iOS-xcode26.5-b1) *nothing*                                                | -                                                                                           | [~~b1~~](WebKit-macOS-xcode26.5-b1) *nothing*                                                | [~~b1~~](WebKit-MacCatalyst-xcode26.5-b1) *nothing*                                                |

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
