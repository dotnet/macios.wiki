**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework                            | iOS                                                             | tvOS                                                   | macOS                                                             |
| -------------                        | -------------                                                   | -------------                                          | -------------                                                     |
| ~~Accelerate~~                       | [~~b1~~](Accelerate-iOS-xcode15.4-b1) *nothing*                 | [~~b1~~](Accelerate-tvOS-xcode15.4-b1) *nothing*       | [~~b1~~](Accelerate-macOS-xcode15.4-b1) *nothing*                 |
| **AuthenticationServices**           | [b1](AuthenticationServices-iOS-xcode15.4-b1) **???**           | [b1](AuthenticationServices-tvOS-xcode15.4-b1) **???** | [b1](AuthenticationServices-macOS-xcode15.4-b1) **???**           |
| **AutomaticAssessmentConfiguration** | [b1](AutomaticAssessmentConfiguration-iOS-xcode15.4-b1) **???** | -                                                      | [b1](AutomaticAssessmentConfiguration-macOS-xcode15.4-b1) **???** |
| **AVFoundation**                     | [b1](AVFoundation-iOS-xcode15.4-b1) **???**                     | [b1](AVFoundation-tvOS-xcode15.4-b1) **???**           | -                                                                 |
| **BrowserEngineCore**                | -                                                               | [b1](BrowserEngineCore-tvOS-xcode15.4-b1) **???**      | -                                                                 |
| **BrowserEngineKit**                 | [b1](BrowserEngineKit-iOS-xcode15.4-b1) **???**                 | [b1](BrowserEngineKit-tvOS-xcode15.4-b1) **???**       | [b1](BrowserEngineKit-macOS-xcode15.4-b1) **???**                 |
| **ClassKit**                         | [b1](ClassKit-iOS-xcode15.4-b1) **???**                         | -                                                      | [b1](ClassKit-macOS-xcode15.4-b1) **???**                         |
| **CoreAudio**                        | -                                                               | -                                                      | [b1](CoreAudio-macOS-xcode15.4-b1) **???**                        |
| **GLKit**                            | [b1](GLKit-iOS-xcode15.4-b1) **???**                            | [b1](GLKit-tvOS-xcode15.4-b1) **???**                  | -                                                                 |
| **Matter**                           | [b1](Matter-iOS-xcode15.4-b1) **???**                           | [b1](Matter-tvOS-xcode15.4-b1) **???**                 | [b1](Matter-macOS-xcode15.4-b1) **???**                           |
| **PassKit**                          | [b1](PassKit-iOS-xcode15.4-b1) **???**                          | -                                                      | [b1](PassKit-macOS-xcode15.4-b1) **???**                          |
| **PencilKit**                        | [b1](PencilKit-iOS-xcode15.4-b1) **???**                        | -                                                      | [b1](PencilKit-macOS-xcode15.4-b1) **???**                        |
| **SafariServices**                   | [b1](SafariServices-iOS-xcode15.4-b1) **???**                   | -                                                      | -                                                                 |
| **UIKit**                            | [b1](UIKit-iOS-xcode15.4-b1) **???**                            | [b1](UIKit-tvOS-xcode15.4-b1) **???**                  | -                                                                 |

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
