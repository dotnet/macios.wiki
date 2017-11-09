| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| ~~AppKit~~ | - | - | - | [~~b2~~](AppKit-macOS-xcode9.1-beta2) *nothing* <br>  |
| AVFoundation | [~~b1~~](AVFoundation-iOS-xcode9.1-beta1) [PR2919](https://github.com/xamarin/xamarin-macios/pull/2919) <br>  [~~b2~~](AVFoundation-iOS-xcode9.1-beta2) [PR2919](https://github.com/xamarin/xamarin-macios/pull/2919) <br>  | - | - | - |
| CoreBluetooth | - | - | [~~Final~~](CoreBluetooth-watchOS-xcode9.1-Final) [PR2990](https://github.com/xamarin/xamarin-macios/pull/2990) <br>  | - |
| Intents | [~~b1~~](Intents-iOS-xcode9.1-beta1) [PR2813](https://github.com/xamarin/xamarin-macios/pull/2813) <br>  | - | [~~b1~~](Intents-watchOS-xcode9.1-beta1) [PR2813](https://github.com/xamarin/xamarin-macios/pull/2813) <br>  | - |
| MediaPlayer | [~~b2~~](MediaPlayer-iOS-xcode9.1-beta2) [PR2869](https://github.com/xamarin/xamarin-macios/pull/2869) <br>  | [~~b2~~](MediaPlayer-tvOS-xcode9.1-beta2) [PR2869](https://github.com/xamarin/xamarin-macios/pull/2869) <br>  | - | [~~b2~~](MediaPlayer-macOS-xcode9.1-beta2) [PR2869](https://github.com/xamarin/xamarin-macios/pull/2869) <br>  |
| ReplayKit | [~~b1~~](ReplayKit-iOS-xcode9.1-beta1) [PR2837](https://github.com/xamarin/xamarin-macios/pull/2837) <br>  [~~b2~~](ReplayKit-iOS-xcode9.1-beta2) [PR2868](https://github.com/xamarin/xamarin-macios/pull/2868) <br>  | [~~b1~~](ReplayKit-tvOS-xcode9.1-beta1) [PR2837](https://github.com/xamarin/xamarin-macios/pull/2837) <br>  [~~b2~~](ReplayKit-tvOS-xcode9.1-beta2) [PR2868](https://github.com/xamarin/xamarin-macios/pull/2868) <br>  | - | - |
| ~~SpriteKit~~ | - | [~~b1~~](SpriteKit-tvOS-xcode9.1-beta1) *nothing* <br>  | [~~b1~~](SpriteKit-watchOS-xcode9.1-beta1) *nothing* <br>  | - |
| UIKit | [~~b1~~](UIKit-iOS-xcode9.1-beta1) [PR2814](https://github.com/xamarin/xamarin-macios/pull/2814) <br>  | [~~b1~~](UIKit-tvOS-xcode9.1-beta1) [PR2814](https://github.com/xamarin/xamarin-macios/pull/2814) <br>  | - | - |
### HOWTO
* **Do not directly modify the table (it's generated) or the script**;
* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.
* When you created a PR for a given framework: remove your name and add the PR URL instead (just the link, no `##`), below the framework name. E.g: `https://github.com/link/to/PR`.
* When the PR has been merged: empty the entire API diff file and keep the framework line and the PR URL only.
* Finally run `./update.csharp xcode9` to renegerate the table and commit `xcode9/xcode9-Bindings-Status.md` with your changes (substitute `xcode9` with the current binding season).
### Legend
* There is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers);
* The bindings are not complete for frameworks in **bold**;
* Bindings are done (does not mean tested or final) for frameworks without text decorations;
