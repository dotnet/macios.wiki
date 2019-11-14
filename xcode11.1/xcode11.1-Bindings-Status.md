**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| ~~ARDisplayDevice~~ | [~~GM~~](ARDisplayDevice-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~ARKit~~ | [~~GM~~](ARKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~AudioToolbox~~ | [~~GM~~](AudioToolbox-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~AVFoundation~~ | [~~GM~~](AVFoundation-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~AVKit~~ | [~~GM~~](AVKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| CoreAudioTypes | [~~GM~~](CoreAudioTypes-iOS-xcode11.1-GM) [PR7185](https://github.com/xamarin/xamarin-macios/pull/7185) <br>  | - | - | - |
| ~~CoreBluetooth~~ | [~~GM~~](CoreBluetooth-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~CoreText~~ | [~~GM~~](CoreText-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~FileProvider~~ | [~~GM~~](FileProvider-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~Foundation~~ | [~~GM~~](Foundation-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~HealthKit~~ | [~~GM~~](HealthKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| HomeKit | [~~GM~~](HomeKit-iOS-xcode11.1-GM) [PR6979](https://github.com/xamarin/xamarin-macios/pull/6979) <br>  | - | - | - |
| **Intents** | [GM](Intents-iOS-xcode11.1-GM) **alex** <br>  | - | - | - |
| ~~LinkPresentation~~ | [~~GM~~](LinkPresentation-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| **Metal** | [GM](Metal-iOS-xcode11.1-GM) **alex** <br>  | - | - | - |
| MPSCore | [~~GM~~](MPSCore-iOS-xcode11.1-GM) [PR7330](https://github.com/xamarin/xamarin-macios/pull/7330) <br>  | - | - | - |
| ~~MPSMatrix~~ | [~~GM~~](MPSMatrix-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~NetworkExtension~~ | [~~GM~~](NetworkExtension-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~PDFKit~~ | [~~GM~~](PDFKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~PencilKit~~ | [~~GM~~](PencilKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~Photos~~ | [~~GM~~](Photos-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~QuartzCore~~ | [~~GM~~](QuartzCore-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ReplayKit | [~~GM~~](ReplayKit-iOS-xcode11.1-GM) [PR6803](https://github.com/xamarin/xamarin-macios/pull/6803) <br>  | - | - | - |
| ~~UIKit~~ | [~~GM~~](UIKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~VideoSubscriberAccount~~ | [~~GM~~](VideoSubscriberAccount-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~WebKit~~ | [~~GM~~](WebKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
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
