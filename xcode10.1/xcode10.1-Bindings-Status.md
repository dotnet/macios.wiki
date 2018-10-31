**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| ~~AppKit~~ | - | - | - | [~~b2~~](AppKit-macOS-xcode10.1-beta2) *nothing* <br>  |
| ~~ClockKit~~ | - | - | [~~b2~~](ClockKit-watchOS-xcode10.1-beta2) *nothing* <br>  | - |
| CoreTelephony | [~~b1~~](CoreTelephony-iOS-xcode10.1-beta1) *nothing* <br>  [~~b2~~](CoreTelephony-iOS-xcode10.1-beta2) [PR4993](https://github.com/xamarin/xamarin-macios/pull/4993) <br>  [~~b3~~](CoreTelephony-iOS-xcode10.1-beta3) *nothing* <br>  | - | - | [~~b2~~](CoreTelephony-macOS-xcode10.1-beta2) [PR4993](https://github.com/xamarin/xamarin-macios/pull/4993) <br>  |
| GameController | [~~b1~~](GameController-iOS-xcode10.1-beta1) [PR4996](https://github.com/xamarin/xamarin-macios/pull/4996) <br>  [~~final~~](GameController-iOS-xcode10.1-final) *nothing* <br>  | [~~b1~~](GameController-tvOS-xcode10.1-beta1) [PR4996](https://github.com/xamarin/xamarin-macios/pull/4996) <br>  [~~final~~](GameController-tvOS-xcode10.1-final) *nothing* <br>  | - | [~~b2~~](GameController-macOS-xcode10.1-beta2) [PR4996](https://github.com/xamarin/xamarin-macios/pull/4996) <br>  [~~final~~](GameController-macOS-xcode10.1-final) *nothing* <br>  |
| IdentityLookup | [~~b3~~](IdentityLookup-iOS-xcode10.1-beta3) [PR4998](https://github.com/xamarin/xamarin-macios/pull/4998) <br>  | - | - | - |
| Intents | [~~b3~~](Intents-iOS-xcode10.1-beta3) [PR4999](https://github.com/xamarin/xamarin-macios/pull/4999) <br>  | - | [~~b3~~](Intents-watchOS-xcode10.1-beta3) [PR4999](https://github.com/xamarin/xamarin-macios/pull/4999) <br>  | [~~b3~~](Intents-macOS-xcode10.1-beta3) [PR4999](https://github.com/xamarin/xamarin-macios/pull/4999) <br>  |
| **MPSCore** | [b2](MPSCore-iOS-xcode10.1-beta2) **???** <br>  | [b2](MPSCore-tvOS-xcode10.1-beta2) **???** <br>  | - | [b2](MPSCore-macOS-xcode10.1-beta2) **???** <br>  |
| ~~MPSImage~~ | [~~b2~~](MPSImage-iOS-xcode10.1-beta2) *nothing* <br>  | [~~b2~~](MPSImage-tvOS-xcode10.1-beta2) *nothing* <br>  | - | [~~b2~~](MPSImage-macOS-xcode10.1-beta2) *nothing* <br>  |
| **MPSNeuralNetwork** | [b2](MPSNeuralNetwork-iOS-xcode10.1-beta2) **???** <br>  | [b2](MPSNeuralNetwork-tvOS-xcode10.1-beta2) **???** <br>  | - | [b2](MPSNeuralNetwork-macOS-xcode10.1-beta2) **???** <br>  |
| Security | [~~b2~~](Security-iOS-xcode10.1-beta2) [PR5000](https://github.com/xamarin/xamarin-macios/pull/5000) <br>  | [~~b2~~](Security-tvOS-xcode10.1-beta2) [PR5000](https://github.com/xamarin/xamarin-macios/pull/5000) <br>  | [~~b2~~](Security-watchOS-xcode10.1-beta2) [PR5000](https://github.com/xamarin/xamarin-macios/pull/5000) <br>  | [~~b2~~](Security-macOS-xcode10.1-beta2) [PR5000](https://github.com/xamarin/xamarin-macios/pull/5000) <br>  |
| UIKit | [~~b3~~](UIKit-iOS-xcode10.1-beta3) *nothing* <br>  [~~final~~](UIKit-iOS-xcode10.1-final) [PR5055](https://github.com/xamarin/xamarin-macios/pull/5055) <br>  | [~~b3~~](UIKit-tvOS-xcode10.1-beta3) *nothing* <br>  [~~final~~](UIKit-tvOS-xcode10.1-final) *nothing* <br>  | [~~b3~~](UIKit-watchOS-xcode10.1-beta3) *nothing* <br>  [~~final~~](UIKit-watchOS-xcode10.1-final) *nothing* <br>  | - |
### HOWTO
* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.
* When you create a PR for a given framework please add its number after your name (e.g. `PR3000`). This makes it easier to review the PR (the diff will still be available and we can see progress more accurately.
* When the PR has been merged: empty the entire API diff file and keep the framework line and add the PR URL instead (just the link, no `##`), below the framework name. E.g: `https://github.com/link/to/PR`.
* Finally run `make` to renegerate the table and commit `xcode9/xcode9-Bindings-Status.md` along with your changes (substitute `xcode9` with the current binding season).
### Legend
* There is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers);
* The bindings are not complete for frameworks in **bold**;
* Bindings are done (does not mean tested or final) for frameworks without text decorations;
