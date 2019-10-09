**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| **ARKit** | [b1](ARKit-iOS-xcode11.2-beta1) **pramit** <br>  | - | - | - |
| **AuthenticationServices** | [b1](AuthenticationServices-iOS-xcode11.2-beta1) **???** <br>  | [b1](AuthenticationServices-tvOS-xcode11.2-beta1) **???** <br>  | [b1](AuthenticationServices-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **AVFoundation** | - | [b1](AVFoundation-tvOS-xcode11.2-beta1) **???** <br>  | [b1](AVFoundation-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **CoreAudioTypes** | - | - | [b1](CoreAudioTypes-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **CoreBluetooth** | [~~b1~~](CoreBluetooth-iOS-xcode11.2-beta1) *nothing* <br>  | [b1](CoreBluetooth-tvOS-xcode11.2-beta1) **???** <br>  | [b1](CoreBluetooth-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **CoreFoundation** | [b1](CoreFoundation-iOS-xcode11.2-beta1) **???** <br>  | [b1](CoreFoundation-tvOS-xcode11.2-beta1) **???** <br>  | [b1](CoreFoundation-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **CoreLocation** | [b1](CoreLocation-iOS-xcode11.2-beta1) **???** <br>  | [b1](CoreLocation-tvOS-xcode11.2-beta1) **???** <br>  | [b1](CoreLocation-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **CoreNFC** | [b1](CoreNFC-iOS-xcode11.2-beta1) **???** <br>  | - | - | - |
| **CoreTelephony** | [b1](CoreTelephony-iOS-xcode11.2-beta1) **???** <br>  | - | - | - |
| ~~CoreText~~ | [~~b1~~](CoreText-iOS-xcode11.2-beta1) **nothing** <br>  | [~~b1~~](CoreText-tvOS-xcode11.2-beta1) **nothing** <br>  | [~~b1~~](CoreText-watchOS-xcode11.2-beta1) **nothing** <br>  | - |
| **FileProvider** | [b1](FileProvider-iOS-xcode11.2-beta1) **???** <br>  | - | - | - |
| **Foundation** | [b1](Foundation-iOS-xcode11.2-beta1) **waleed** <br>  | [b1](Foundation-tvOS-xcode11.2-beta1) **???** <br>  | [b1](Foundation-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **HealthKit** | - | - | [b1](HealthKit-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **HomeKit** | [b1](HomeKit-iOS-xcode11.2-beta1) **pramit** <br>  | [b1](HomeKit-tvOS-xcode11.2-beta1) **???** <br>  | [b1](HomeKit-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **ImageIO** | [b1](ImageIO-iOS-xcode11.2-beta1) **???** <br>  | [b1](ImageIO-tvOS-xcode11.2-beta1) **???** <br>  | [b1](ImageIO-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **Intents** | [b1](Intents-iOS-xcode11.2-beta1) **???** <br>  | - | [b1](Intents-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **Metal** | [b1](Metal-iOS-xcode11.2-beta1) **???** <br>  | [b1](Metal-tvOS-xcode11.2-beta1) **???** <br>  | - | - |
| **NetworkExtension** | [b1](NetworkExtension-iOS-xcode11.2-beta1) **pramit** <br>  | - | - | - |
| **Photos** | [b1](Photos-iOS-xcode11.2-beta1) **???** <br>  | [b1](Photos-tvOS-xcode11.2-beta1) **???** <br>  | - | - |
| **PhotosUI** | [b1](PhotosUI-iOS-xcode11.2-beta1) **???** <br>  | - | - | - |
| **QuartzCore** | - | [b1](QuartzCore-tvOS-xcode11.2-beta1) **???** <br>  | - | - |
| **Security** | [b1](Security-iOS-xcode11.2-beta1) **???** <br>  | [b1](Security-tvOS-xcode11.2-beta1) **???** <br>  | [b1](Security-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **SpriteKit** | [b1](SpriteKit-iOS-xcode11.2-beta1) **???** <br>  | [b1](SpriteKit-tvOS-xcode11.2-beta1) **???** <br>  | [b1](SpriteKit-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **StoreKit** | [b1](StoreKit-iOS-xcode11.2-beta1) **???** <br>  | [b1](StoreKit-tvOS-xcode11.2-beta1) **???** <br>  | - | - |
| **UIKit** | [b1](UIKit-iOS-xcode11.2-beta1) **???** <br>  | [b1](UIKit-tvOS-xcode11.2-beta1) **???** <br>  | [b1](UIKit-watchOS-xcode11.2-beta1) **???** <br>  | - |
| **WatchKit** | - | - | [b1](WatchKit-watchOS-xcode11.2-beta1) **???** <br>  | - |
### HOWTO
* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.
* When you create a PR for a given framework please add its number after your name (e.g. `PR3000`). This makes it easier to review the PR (the diff will still be available and we can see progress more accurately.
* When the PR has been merged: empty the entire API diff file and keep the framework line and add the PR URL instead (just the link, no `##`), below the framework name. E.g: `https://github.com/link/to/PR`.
* Finally run `make` to renegerate the table and commit `xcode9/xcode9-Bindings-Status.md` along with your changes (substitute `xcode9` with the current binding season).
### Legend
* There is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers);
* The bindings are not complete for frameworks in **bold**;
* Bindings are done (does not mean tested or final) for frameworks without text decorations;
