**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| **AppKit** | - | - | - | [rc](AppKit-macOS-xcode14.2-rc) **???** <br>  |
| **ATS** | - | - | - | [rc](ATS-macOS-xcode14.2-rc) **???** <br>  |
| **AVFoundation** | [rc](AVFoundation-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](AVFoundation-macOS-xcode14.2-rc) **???** <br>  |
| **BusinessChat** | [rc](BusinessChat-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](BusinessChat-macOS-xcode14.2-rc) **???** <br>  |
| **CarbonCore** | - | - | - | [rc](CarbonCore-macOS-xcode14.2-rc) **???** <br>  |
| **GameKit** | [rc](GameKit-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](GameKit-macOS-xcode14.2-rc) **???** <br>  |
| **HealthKit** | [rc](HealthKit-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](HealthKit-macOS-xcode14.2-rc) **???** <br>  |
| **IdentityLookup** | [rc](IdentityLookup-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](IdentityLookup-macOS-xcode14.2-rc) **???** <br>  |
| **Intents** | [rc](Intents-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](Intents-macOS-xcode14.2-rc) **???** <br>  |
| **Kernel** | - | - | - | [rc](Kernel-macOS-xcode14.2-rc) **???** <br>  |
| **Matter** | [rc](Matter-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](Matter-macOS-xcode14.2-rc) **???** <br>  |
| **MetalPerformanceShadersGraph** | [rc](MetalPerformanceShadersGraph-iOS-xcode14.2-rc) **???** <br>  | - | - | - |
| **MPSCore** | [rc](MPSCore-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](MPSCore-macOS-xcode14.2-rc) **???** <br>  |
| **PassKit** | [rc](PassKit-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](PassKit-macOS-xcode14.2-rc) **???** <br>  |
| **Ruby** | - | - | - | [rc](Ruby-macOS-xcode14.2-rc) **???** <br>  |
| **SceneKit** | [rc](SceneKit-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](SceneKit-macOS-xcode14.2-rc) **???** <br>  |
| **ScreenCaptureKit** | - | - | - | [rc](ScreenCaptureKit-macOS-xcode14.2-rc) **???** <br>  |
| **SensorKit** | [rc](SensorKit-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](SensorKit-macOS-xcode14.2-rc) **???** <br>  |
| **SharedWithYou** | [rc](SharedWithYou-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](SharedWithYou-macOS-xcode14.2-rc) **???** <br>  |
| **SpriteKit** | [rc](SpriteKit-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](SpriteKit-macOS-xcode14.2-rc) **???** <br>  |
| **UIKit** | [rc](UIKit-iOS-xcode14.2-rc) **???** <br>  | - | - | - |
| **vecLib** | [rc](vecLib-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](vecLib-macOS-xcode14.2-rc) **???** <br>  |
| **WidgetKit** | [rc](WidgetKit-iOS-xcode14.2-rc) **???** <br>  | - | - | [rc](WidgetKit-macOS-xcode14.2-rc) **???** <br>  |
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
