**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework                  | iOS                                                   | tvOS                                                   | macOS                                                   | MacCatalyst                                                   |
| -------------              | -------------                                         | -------------                                          | -------------                                           | -------------                                                 |
| **ARKit**                  | -                                                     | -                                                      | [b1](ARKit-macOS-xcode26.2-b1) **???**                  | -                                                             |
| **AuthenticationServices** | [b1](AuthenticationServices-iOS-xcode26.2-b1) **???** | [b1](AuthenticationServices-tvOS-xcode26.2-b1) **???** | [b1](AuthenticationServices-macOS-xcode26.2-b1) **???** | [b1](AuthenticationServices-MacCatalyst-xcode26.2-b1) **???** |
| **AVFAudio**               | [b1](AVFAudio-iOS-xcode26.2-b1) **???**               | [b1](AVFAudio-tvOS-xcode26.2-b1) **???**               | [b1](AVFAudio-macOS-xcode26.2-b1) **???**               | -                                                             |
| **BrowserEngineKit**       | [b1](BrowserEngineKit-iOS-xcode26.2-b1) **???**       | [b1](BrowserEngineKit-tvOS-xcode26.2-b1) **???**       | [b1](BrowserEngineKit-macOS-xcode26.2-b1) **???**       | -                                                             |
| **BrowserKit**             | [b1](BrowserKit-iOS-xcode26.2-b1) **???**             | -                                                      | -                                                       | [b1](BrowserKit-MacCatalyst-xcode26.2-b1) **???**             |
| **CarPlay**                | [b1](CarPlay-iOS-xcode26.2-b1) **???**                | -                                                      | -                                                       | [b1](CarPlay-MacCatalyst-xcode26.2-b1) **???**                |
| **FSKit**                  | -                                                     | -                                                      | [b1](FSKit-macOS-xcode26.2-b1) **???**                  | -                                                             |
| **GameController**         | [b1](GameController-iOS-xcode26.2-b1) **???**         | [b1](GameController-tvOS-xcode26.2-b1) **???**         | [b1](GameController-macOS-xcode26.2-b1) **???**         | [b1](GameController-MacCatalyst-xcode26.2-b1) **???**         |
| **GameKit**                | [b1](GameKit-iOS-xcode26.2-b1) **???**                | [b1](GameKit-tvOS-xcode26.2-b1) **???**                | [b1](GameKit-macOS-xcode26.2-b1) **???**                | [b1](GameKit-MacCatalyst-xcode26.2-b1) **???**                |
| **HomeKit**                | [b1](HomeKit-iOS-xcode26.2-b1) **???**                | [b1](HomeKit-tvOS-xcode26.2-b1) **???**                | -                                                       | [b1](HomeKit-MacCatalyst-xcode26.2-b1) **???**                |
| **Matter**                 | [b1](Matter-iOS-xcode26.2-b1) **???**                 | [b1](Matter-tvOS-xcode26.2-b1) **???**                 | [b1](Matter-macOS-xcode26.2-b1) **???**                 | -                                                             |
| **PassKit**                | [b1](PassKit-iOS-xcode26.2-b1) **???**                | -                                                      | [b1](PassKit-macOS-xcode26.2-b1) **???**                | [b1](PassKit-MacCatalyst-xcode26.2-b1) **???**                |
| **Photos**                 | [b1](Photos-iOS-xcode26.2-b1) **???**                 | [b1](Photos-tvOS-xcode26.2-b1) **???**                 | [b1](Photos-macOS-xcode26.2-b1) **???**                 | -                                                             |
| **SafariServices**         | [b1](SafariServices-iOS-xcode26.2-b1) **???**         | -                                                      | -                                                       | [b1](SafariServices-MacCatalyst-xcode26.2-b1) **???**         |
| **Security**               | [b1](Security-iOS-xcode26.2-b1) **???**               | [b1](Security-tvOS-xcode26.2-b1) **???**               | [b1](Security-macOS-xcode26.2-b1) **???**               | -                                                             |
| **ServicesAccountLinking** | [b1](ServicesAccountLinking-iOS-xcode26.2-b1) **???** | -                                                      | -                                                       | -                                                             |
| **StoreKit**               | [b1](StoreKit-iOS-xcode26.2-b1) **???**               | [b1](StoreKit-tvOS-xcode26.2-b1) **???**               | [b1](StoreKit-macOS-xcode26.2-b1) **???**               | [b1](StoreKit-MacCatalyst-xcode26.2-b1) **???**               |
| **UIKit**                  | [b1](UIKit-iOS-xcode26.2-b1) **???**                  | [b1](UIKit-tvOS-xcode26.2-b1) **???**                  | -                                                       | [b1](UIKit-MacCatalyst-xcode26.2-b1) **???**                  |
| **VideoToolbox**           | [b1](VideoToolbox-iOS-xcode26.2-b1) **???**           | [b1](VideoToolbox-tvOS-xcode26.2-b1) **???**           | [b1](VideoToolbox-macOS-xcode26.2-b1) **???**           | -                                                             |
| **WebKit**                 | [b1](WebKit-iOS-xcode26.2-b1) **???**                 | -                                                      | [b1](WebKit-macOS-xcode26.2-b1) **???**                 | [b1](WebKit-MacCatalyst-xcode26.2-b1) **???**                 |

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
