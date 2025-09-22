**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework                            | iOS                                                             | tvOS                                                       | macOS                                                             | MacCatalyst                                                   |
| -------------                        | -------------                                                   | -------------                                              | -------------                                                     | -------------                                                 |
| **AccessorySetupKit**                | [b1](AccessorySetupKit-iOS-xcode26.1-b1) **???**                | -                                                          | [b1](AccessorySetupKit-macOS-xcode26.1-b1) **???**                | -                                                             |
| **AppKit**                           | -                                                               | -                                                          | [b1](AppKit-macOS-xcode26.1-b1) **???**                           | -                                                             |
| **AppMigrationKit**                  | [b1](AppMigrationKit-iOS-xcode26.1-b1) **???**                  | -                                                          | -                                                                 | -                                                             |
| **AuthenticationServices**           | [b1](AuthenticationServices-iOS-xcode26.1-b1) **???**           | [b1](AuthenticationServices-tvOS-xcode26.1-b1) **???**     | [b1](AuthenticationServices-macOS-xcode26.1-b1) **???**           | [b1](AuthenticationServices-MacCatalyst-xcode26.1-b1) **???** |
| **AutomaticAssessmentConfiguration** | [b1](AutomaticAssessmentConfiguration-iOS-xcode26.1-b1) **???** | -                                                          | [b1](AutomaticAssessmentConfiguration-macOS-xcode26.1-b1) **???** | -                                                             |
| **AVFoundation**                     | [b1](AVFoundation-iOS-xcode26.1-b1) **???**                     | [b1](AVFoundation-tvOS-xcode26.1-b1) **???**               | [b1](AVFoundation-macOS-xcode26.1-b1) **???**                     | -                                                             |
| **CallKit**                          | [b1](CallKit-iOS-xcode26.1-b1) **???**                          | -                                                          | [b1](CallKit-macOS-xcode26.1-b1) **???**                          | -                                                             |
| **CarPlay**                          | [b1](CarPlay-iOS-xcode26.1-b1) **???**                          | -                                                          | -                                                                 | [b1](CarPlay-MacCatalyst-xcode26.1-b1) **???**                |
| **Contacts**                         | [b1](Contacts-iOS-xcode26.1-b1) **???**                         | -                                                          | [b1](Contacts-macOS-xcode26.1-b1) **???**                         | -                                                             |
| **ExtensionKit**                     | [b1](ExtensionKit-iOS-xcode26.1-b1) **???**                     | [b1](ExtensionKit-tvOS-xcode26.1-b1) **???**               | [b1](ExtensionKit-macOS-xcode26.1-b1) **???**                     | [b1](ExtensionKit-MacCatalyst-xcode26.1-b1) **???**           |
| **GameController**                   | [b1](GameController-iOS-xcode26.1-b1) **???**                   | [b1](GameController-tvOS-xcode26.1-b1) **???**             | [b1](GameController-macOS-xcode26.1-b1) **???**                   | [b1](GameController-MacCatalyst-xcode26.1-b1) **???**         |
| **GameplayKit**                      | -                                                               | [b1](GameplayKit-tvOS-xcode26.1-b1) **???**                | [b1](GameplayKit-macOS-xcode26.1-b1) **???**                      | [b1](GameplayKit-MacCatalyst-xcode26.1-b1) **???**            |
| **HealthKit**                        | [b1](HealthKit-iOS-xcode26.1-b1) **???**                        | -                                                          | [b1](HealthKit-macOS-xcode26.1-b1) **???**                        | -                                                             |
| **HomeKit**                          | [b1](HomeKit-iOS-xcode26.1-b1) **???**                          | [b1](HomeKit-tvOS-xcode26.1-b1) **???**                    | -                                                                 | [b1](HomeKit-MacCatalyst-xcode26.1-b1) **???**                |
| **Matter**                           | [b1](Matter-iOS-xcode26.1-b1) **???**                           | [b1](Matter-tvOS-xcode26.1-b1) **???**                     | [b1](Matter-macOS-xcode26.1-b1) **???**                           | -                                                             |
| **Metal**                            | [b1](Metal-iOS-xcode26.1-b1) **???**                            | [b1](Metal-tvOS-xcode26.1-b1) **???**                      | [b1](Metal-macOS-xcode26.1-b1) **???**                            | -                                                             |
| **MetalPerformancePrimitives**       | [b1](MetalPerformancePrimitives-iOS-xcode26.1-b1) **???**       | [b1](MetalPerformancePrimitives-tvOS-xcode26.1-b1) **???** | -                                                                 | -                                                             |
| **Photos**                           | [b1](Photos-iOS-xcode26.1-b1) **???**                           | [b1](Photos-tvOS-xcode26.1-b1) **???**                     | [b1](Photos-macOS-xcode26.1-b1) **???**                           | -                                                             |
| **UIKit**                            | [b1](UIKit-iOS-xcode26.1-b1) **???**                            | [b1](UIKit-tvOS-xcode26.1-b1) **???**                      | -                                                                 | [b1](UIKit-MacCatalyst-xcode26.1-b1) **???**                  |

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
