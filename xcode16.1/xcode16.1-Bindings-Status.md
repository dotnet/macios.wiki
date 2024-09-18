**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework                        | iOS                                                         | tvOS                                                         | macOS                                                         |
| -------------                    | -------------                                               | -------------                                                | -------------                                                 |
| **AppKit**                       | -                                                           | -                                                            | [b2](AppKit-macOS-xcode16.1-b2) **???**                       |
| **AVFoundation**                 | [b2](AVFoundation-iOS-xcode16.1-b2) **???**                 | [b2](AVFoundation-tvOS-xcode16.1-b2) **???**                 | [b2](AVFoundation-macOS-xcode16.1-b2) **???**                 |
| **CoreGraphics**                 | [b2](CoreGraphics-iOS-xcode16.1-b2) **???**                 | [b2](CoreGraphics-tvOS-xcode16.1-b2) **???**                 | [b2](CoreGraphics-macOS-xcode16.1-b2) **???**                 |
| **CoreLocation**                 | [b2](CoreLocation-iOS-xcode16.1-b2) **???**                 | [b2](CoreLocation-tvOS-xcode16.1-b2) **???**                 | [b2](CoreLocation-macOS-xcode16.1-b2) **???**                 |
| **CoreText**                     | [b2](CoreText-iOS-xcode16.1-b2) **???**                     | [b2](CoreText-tvOS-xcode16.1-b2) **???**                     | -                                                             |
| **FSKit**                        | -                                                           | -                                                            | [b2](FSKit-macOS-xcode16.1-b2) **???**                        |
| **GameController**               | [b2](GameController-iOS-xcode16.1-b2) **???**               | [b2](GameController-tvOS-xcode16.1-b2) **???**               | [b2](GameController-macOS-xcode16.1-b2) **???**               |
| **GameKit**                      | [b2](GameKit-iOS-xcode16.1-b2) **???**                      | [b2](GameKit-tvOS-xcode16.1-b2) **???**                      | [b2](GameKit-macOS-xcode16.1-b2) **???**                      |
| **HealthKit**                    | [b2](HealthKit-iOS-xcode16.1-b2) **???**                    | -                                                            | [b2](HealthKit-macOS-xcode16.1-b2) **???**                    |
| **ImagePlayground**              | [b2](ImagePlayground-iOS-xcode16.1-b2) **???**              | -                                                            | [b2](ImagePlayground-macOS-xcode16.1-b2) **???**              |
| **JavaScriptCore**               | [b2](JavaScriptCore-iOS-xcode16.1-b2) **???**               | -                                                            | [b2](JavaScriptCore-macOS-xcode16.1-b2) **???**               |
| **MapKit**                       | [b2](MapKit-iOS-xcode16.1-b2) **???**                       | [b2](MapKit-tvOS-xcode16.1-b2) **???**                       | [b2](MapKit-macOS-xcode16.1-b2) **???**                       |
| **MetalPerformanceShadersGraph** | [b2](MetalPerformanceShadersGraph-iOS-xcode16.1-b2) **???** | [b2](MetalPerformanceShadersGraph-tvOS-xcode16.1-b2) **???** | [b2](MetalPerformanceShadersGraph-macOS-xcode16.1-b2) **???** |
| **SceneKit**                     | [b2](SceneKit-iOS-xcode16.1-b2) **???**                     | [b2](SceneKit-tvOS-xcode16.1-b2) **???**                     | [b2](SceneKit-macOS-xcode16.1-b2) **???**                     |
| **TVServices**                   | -                                                           | [b2](TVServices-tvOS-xcode16.1-b2) **???**                   | -                                                             |
| **UIKit**                        | [b2](UIKit-iOS-xcode16.1-b2) **???**                        | [b2](UIKit-tvOS-xcode16.1-b2) **???**                        | -                                                             |
| **WebKit**                       | [b2](WebKit-iOS-xcode16.1-b2) **???**                       | -                                                            | [b2](WebKit-macOS-xcode16.1-b2) **???**                       |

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
