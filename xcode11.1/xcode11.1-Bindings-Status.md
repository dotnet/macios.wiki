**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| ~~ARDisplayDevice~~ | [~~GM~~](ARDisplayDevice-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~ARKit~~ | [~~GM~~](ARKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| **AudioToolbox** | [GM](AudioToolbox-iOS-xcode11.1-GM) **???** <br>  | - | - | - |
| ~~AVFoundation~~ | [~~GM~~](AVFoundation-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~AVKit~~ | [~~GM~~](AVKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| CoreAudioTypes | [~~GM~~](CoreAudioTypes-iOS-xcode11.1-GM) [PR7185](https://github.com/xamarin/xamarin-macios/pull/7185) <br>  | - | - | - |
| ~~CoreBluetooth~~ | [~~GM~~](CoreBluetooth-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~CoreText~~ | [~~GM~~](CoreText-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| **FileProvider** | [GM](FileProvider-iOS-xcode11.1-GM) **???** <br>  | - | - | - |
| **Foundation** | [GM](Foundation-iOS-xcode11.1-GM) **???** <br>  | - | - | - |
| ~~HealthKit~~ | [~~GM~~](HealthKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| HomeKit | [~~GM~~](HomeKit-iOS-xcode11.1-GM) [PR6979](https://github.com/xamarin/xamarin-macios/pull/6979) <br>  | - | - | - |
| **Intents** | [GM](Intents-iOS-xcode11.1-GM) **???** <br>  | - | - | - |
| ~~LinkPresentation~~ | [~~GM~~](LinkPresentation-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| **Metal** | [GM](Metal-iOS-xcode11.1-GM) **???** <br>  | - | - | - |
| **MPSCore** | [GM](MPSCore-iOS-xcode11.1-GM) **pramit PR7330** <br>  | - | - | - |
| ~~MPSMatrix~~ | [~~GM~~](MPSMatrix-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~NetworkExtension~~ | [~~GM~~](NetworkExtension-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~PDFKit~~ | [~~GM~~](PDFKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~PencilKit~~ | [~~GM~~](PencilKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~Photos~~ | [~~GM~~](Photos-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ~~QuartzCore~~ | [~~GM~~](QuartzCore-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
| ReplayKit | [~~GM~~](ReplayKit-iOS-xcode11.1-GM) [PR6803](https://github.com/xamarin/xamarin-macios/pull/6803) <br>  | - | - | - |
| **UIKit** | [GM](UIKit-iOS-xcode11.1-GM) **???** <br>  | - | - | - |
| **VideoSubscriberAccount** | [GM](VideoSubscriberAccount-iOS-xcode11.1-GM) **???** <br>  | - | - | - |
| ~~WebKit~~ | [~~GM~~](WebKit-iOS-xcode11.1-GM) *nothing* <br>  | - | - | - |
### HOWTO
* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.
* When you create a PR for a given framework please add its number after your name (e.g. `PR3000`). This makes it easier to review the PR (the diff will still be available and we can see progress more accurately.
* When the PR has been merged: empty the entire API diff file and keep the framework line and add the PR URL instead (just the link, no `##`), below the framework name. E.g: `https://github.com/link/to/PR`.
* Finally run `make` to renegerate the table and commit `xcode9/xcode9-Bindings-Status.md` along with your changes (substitute `xcode9` with the current binding season).
### Legend
* There is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers);
* The bindings are not complete for frameworks in **bold**;
* Bindings are done (does not mean tested or final) for frameworks without text decorations;
