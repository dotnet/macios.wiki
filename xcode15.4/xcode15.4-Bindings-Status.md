**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| **Accelerate** | [b1](Accelerate-iOS-xcode15.4-b1) **???** <br>  | [b1](Accelerate-tvOS-xcode15.4-b1) **???** <br>  | [b1](Accelerate-watchOS-xcode15.4-b1) **???** <br>  | [b1](Accelerate-macOS-xcode15.4-b1) **???** <br>  |
| **AuthenticationServices** | [b1](AuthenticationServices-iOS-xcode15.4-b1) **???** <br>  | [b1](AuthenticationServices-tvOS-xcode15.4-b1) **???** <br>  | [b1](AuthenticationServices-watchOS-xcode15.4-b1) **???** <br>  | [b1](AuthenticationServices-macOS-xcode15.4-b1) **???** <br>  |
| **AutomaticAssessmentConfiguration** | [b1](AutomaticAssessmentConfiguration-iOS-xcode15.4-b1) **???** <br>  | - | - | [b1](AutomaticAssessmentConfiguration-macOS-xcode15.4-b1) **???** <br>  |
| **AVFoundation** | [b1](AVFoundation-iOS-xcode15.4-b1) **???** <br>  | [b1](AVFoundation-tvOS-xcode15.4-b1) **???** <br>  | [b1](AVFoundation-watchOS-xcode15.4-b1) **???** <br>  | - |
| **BrowserEngineCore** | - | [b1](BrowserEngineCore-tvOS-xcode15.4-b1) **???** <br>  | - | - |
| **BrowserEngineKit** | [b1](BrowserEngineKit-iOS-xcode15.4-b1) **???** <br>  | [b1](BrowserEngineKit-tvOS-xcode15.4-b1) **???** <br>  | [b1](BrowserEngineKit-watchOS-xcode15.4-b1) **???** <br>  | [b1](BrowserEngineKit-macOS-xcode15.4-b1) **???** <br>  |
| **ClassKit** | [b1](ClassKit-iOS-xcode15.4-b1) **???** <br>  | - | - | [b1](ClassKit-macOS-xcode15.4-b1) **???** <br>  |
| **CoreAudio** | - | - | - | [b1](CoreAudio-macOS-xcode15.4-b1) **???** <br>  |
| **DriverKit** | - | - | - | [b1](DriverKit-macOS-xcode15.4-b1) **???** <br>  |
| **GLKit** | [b1](GLKit-iOS-xcode15.4-b1) **???** <br>  | [b1](GLKit-tvOS-xcode15.4-b1) **???** <br>  | - | - |
| **IOKit** | - | - | - | [b1](IOKit-macOS-xcode15.4-b1) **???** <br>  |
| **Kernel** | - | - | - | [b1](Kernel-macOS-xcode15.4-b1) **???** <br>  |
| **Matter** | [b1](Matter-iOS-xcode15.4-b1) **???** <br>  | [b1](Matter-tvOS-xcode15.4-b1) **???** <br>  | [b1](Matter-watchOS-xcode15.4-b1) **???** <br>  | [b1](Matter-macOS-xcode15.4-b1) **???** <br>  |
| **PassKit** | [b1](PassKit-iOS-xcode15.4-b1) **???** <br>  | - | [b1](PassKit-watchOS-xcode15.4-b1) **???** <br>  | [b1](PassKit-macOS-xcode15.4-b1) **???** <br>  |
| **PencilKit** | [b1](PencilKit-iOS-xcode15.4-b1) **???** <br>  | - | - | [b1](PencilKit-macOS-xcode15.4-b1) **???** <br>  |
| **Ruby** | - | - | - | [b1](Ruby-macOS-xcode15.4-b1) **???** <br>  |
| **SafariServices** | [b1](SafariServices-iOS-xcode15.4-b1) **???** <br>  | - | - | - |
| **UIKit** | [b1](UIKit-iOS-xcode15.4-b1) **???** <br>  | [b1](UIKit-tvOS-xcode15.4-b1) **???** <br>  | [b1](UIKit-watchOS-xcode15.4-b1) **???** <br>  | - |
| **vecLib** | [b1](vecLib-iOS-xcode15.4-b1) **???** <br>  | [b1](vecLib-tvOS-xcode15.4-b1) **???** <br>  | [b1](vecLib-watchOS-xcode15.4-b1) **???** <br>  | [b1](vecLib-macOS-xcode15.4-b1) **???** <br>  |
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
