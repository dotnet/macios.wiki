**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework               | iOS                                                                                            | tvOS                                                                                            | macOS                                                                                            | MacCatalyst                                            |
| -------------           | -------------                                                                                  | -------------                                                                                   | -------------                                                                                    | -------------                                          |
| AVFoundation            | [~~b1~~](AVFoundation-iOS-xcode16.4-b1) [PR22753](https://github.com/dotnet/macios/pull/22753) | [~~b1~~](AVFoundation-tvOS-xcode16.4-b1) [PR22753](https://github.com/dotnet/macios/pull/22753) | [~~b1~~](AVFoundation-macOS-xcode16.4-b1) [PR22753](https://github.com/dotnet/macios/pull/22753) | -                                                      |
| FSKit                   | -                                                                                              | -                                                                                               | [~~b1~~](FSKit-macOS-xcode16.4-b1) [PR22765](https://github.com/dotnet/macios/pull/22765)        | -                                                      |
| ~~HomeKit~~             | [~~b1~~](HomeKit-iOS-xcode16.4-b1) *nothing*                                                   | [~~b1~~](HomeKit-tvOS-xcode16.4-b1) *nothing*                                                   | -                                                                                                | [~~b1~~](HomeKit-MacCatalyst-xcode16.4-b1) *nothing*   |
| ~~LocalAuthentication~~ | [~~b1~~](LocalAuthentication-iOS-xcode16.4-b1) *nothing*                                       | -                                                                                               | [~~b1~~](LocalAuthentication-macOS-xcode16.4-b1) *nothing*                                       | -                                                      |
| :warning: **Matter**    | [b1](Matter-iOS-xcode16.4-b1) [Issue #21177](https://github.com/dotnet/macios/issues/21177)    | [b1](Matter-tvOS-xcode16.4-b1) [Issue #21177](https://github.com/dotnet/macios/issues/21177)    | [b1](Matter-macOS-xcode16.4-b1) [Issue #21177](https://github.com/dotnet/macios/issues/21177)    | -                                                      |
| ~~NetworkExtension~~    | [~~b1~~](NetworkExtension-iOS-xcode16.4-b1) *nothing*                                          | [~~b1~~](NetworkExtension-tvOS-xcode16.4-b1) *nothing*                                          | [~~b1~~](NetworkExtension-macOS-xcode16.4-b1) *nothing*                                          | -                                                      |
| ~~Photos~~              | [~~b1~~](Photos-iOS-xcode16.4-b1) *nothing*                                                    | [~~b1~~](Photos-tvOS-xcode16.4-b1) *nothing*                                                    | [~~b1~~](Photos-macOS-xcode16.4-b1) *nothing*                                                    | -                                                      |
| Security                | [~~b1~~](Security-iOS-xcode16.4-b1) [PR22754](https://github.com/dotnet/macios/pull/22754)     | [~~b1~~](Security-tvOS-xcode16.4-b1) [PR22754](https://github.com/dotnet/macios/pull/22754)     | [~~b1~~](Security-macOS-xcode16.4-b1) [PR22754](https://github.com/dotnet/macios/pull/22754)     | -                                                      |
| ~~SpriteKit~~           | [~~b1~~](SpriteKit-iOS-xcode16.4-b1) *nothing*                                                 | [~~b1~~](SpriteKit-tvOS-xcode16.4-b1) *nothing*                                                 | [~~b1~~](SpriteKit-macOS-xcode16.4-b1) *nothing*                                                 | [~~b1~~](SpriteKit-MacCatalyst-xcode16.4-b1) *nothing* |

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
