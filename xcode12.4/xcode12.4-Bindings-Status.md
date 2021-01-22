**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| ~~Accessibility~~ | [~~RC~~](Accessibility-iOS-xcode12.4-RC) *nothing* <br>  | - | - | - |
| ~~CoreGraphics~~ | [~~RC~~](CoreGraphics-iOS-xcode12.4-RC) *nothing* <br>  | - | - | - |
| **ExposureNotification** | [RC](ExposureNotification-iOS-xcode12.4-RC) **???** <br>  | - | - | - |
| ~~GameKit~~ | [~~RC~~](GameKit-iOS-xcode12.4-RC) *nothing* <br>  | - | - | - |
| ~~LocalAuthentication~~ | [~~RC~~](LocalAuthentication-iOS-xcode12.4-RC) *nothing* <br>  | - | - | - |
| ~~MLCompute~~ | [~~RC~~](MLCompute-iOS-xcode12.4-RC) *nothing* <br>  | - | - | - |
| ~~RealityKit~~ | [~~RC~~](RealityKit-iOS-xcode12.4-RC) *nothing* <br>  | - | - | - |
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
