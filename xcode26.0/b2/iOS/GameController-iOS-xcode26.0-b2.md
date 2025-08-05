#GameController.framework
https://github.com/dotnet/macios/pull/23476

``` diff
diff -ruN /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCButtonElement.h /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCButtonElement.h
--- /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCButtonElement.h	2025-05-24 06:36:36
+++ /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCButtonElement.h	2025-06-15 19:36:40
@@ -40,8 +40,7 @@
  Some buttons feature load cells (also known as button force transducers)
  capable of measuring applied mechanical force.
  */
-@property (readonly, nullable) id<GCLinearInput> forceInput;
-
+@property (readonly, nullable) id<GCLinearInput> forceInput API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0));
 
 @end
 
diff -ruN /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCSpatialAccessory.h /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCSpatialAccessory.h
--- /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCSpatialAccessory.h	2025-05-24 06:36:33
+++ /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCSpatialAccessory.h	1969-12-31 19:00:00
@@ -1,13 +0,0 @@
-//  
-//  GCSpatialAccessory.h
-//  GameController
-//
-//  Copyright © 2025 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-#import <GameController/GCExtern.h>
-#import <GameController/GCDevice.h>
-
-
diff -ruN /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h
--- /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2025-05-24 06:36:34
+++ /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2025-06-15 19:36:38
@@ -69,7 +69,6 @@
 #import <GameController/GCDirectionalGamepad.h>
 
 #import <GameController/GCController.h>
-#import <GameController/GCSpatialAccessory.h>
 #import <GameController/GCStylus.h>
 
 #import <GameController/GCKeyboard.h>

```