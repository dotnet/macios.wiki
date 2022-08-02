**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| AVFoundation | [~~GM~~](AVFoundation-iOS-xcode12.1-GM) [PR9887](https://github.com/xamarin/xamarin-macios/pull/9887) <br>  | - | - | - |
| CoreGraphics | [~~GM~~](CoreGraphics-iOS-xcode12.1-GM) [PR9880](https://github.com/xamarin/xamarin-macios/pull/9880) <br>  | - | - | - |
| CoreImage | [~~GM~~](CoreImage-iOS-xcode12.1-GM) [PR9886](https://github.com/xamarin/xamarin-macios/pull/9886) <br>  | - | - | - |
| CoreTelephony | [~~GM~~](CoreTelephony-iOS-xcode12.1-GM) [PR9878](https://github.com/xamarin/xamarin-macios/pull/9878) <br>  | - | - | - |
| ImageIO | [~~GM~~](ImageIO-iOS-xcode12.1-GM) [PR9891](https://github.com/xamarin/xamarin-macios/pull/9891) <br>  | - | - | - |
| ~~Metal~~ | [~~GM~~](Metal-iOS-xcode12.1-GM) *nothing* <br>  | - | - | - |
| :warning: **MetalPerformanceShadersGraph** | [GM](MetalPerformanceShadersGraph-iOS-xcode12.1-GM) [Issue #8931](https://github.com/xamarin/xamarin-macios/issues/8931) <br>  | - | - | - |
| MPSCore | [~~GM~~](MPSCore-iOS-xcode12.1-GM) [PR9890](https://github.com/xamarin/xamarin-macios/pull/9890) <br>  | - | - | - |
| VideoToolbox | [~~GM~~](VideoToolbox-iOS-xcode12.1-GM) [PR9884](https://github.com/xamarin/xamarin-macios/pull/9884) <br>  | - | - | - |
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
