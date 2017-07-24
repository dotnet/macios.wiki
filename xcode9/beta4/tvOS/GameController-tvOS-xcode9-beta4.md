#GameController.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2017-06-27 20:06:45.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2017-07-14 03:30:52.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <GameController/GameController.h>
+#import <GameController/GameControllerExtern.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h	2017-06-26 22:30:27.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h	2017-07-14 03:25:14.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <GameController/GameController.h>
+#import <GameController/GameControllerExtern.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2017-06-26 22:30:28.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2017-07-14 03:25:14.000000000 -0400
@@ -12,14 +12,7 @@
 #import <AppKit/NSViewController.h>
 #endif
 
-#ifdef __cplusplus
-#define GAMECONTROLLER_EXTERN		extern "C" __attribute__((visibility ("default")))
-#else
-#define GAMECONTROLLER_EXTERN	        extern __attribute__((visibility ("default")))
-#endif
-
-#define GAMECONTROLLER_EXPORT NS_CLASS_AVAILABLE(10_9, 7_0)
-
+#import <GameController/GameControllerExtern.h>
 #import <GameController/GCControllerElement.h>
 
 #import <GameController/GCControllerAxisInput.h>
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameControllerExtern.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameControllerExtern.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameControllerExtern.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameControllerExtern.h	2017-07-14 03:25:14.000000000 -0400
@@ -0,0 +1,15 @@
+//
+//  GameControllerExtern.h
+//  GameController
+//
+//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//
+
+#ifdef __cplusplus
+#define GAMECONTROLLER_EXTERN		extern "C" __attribute__((visibility ("default")))
+#else
+#define GAMECONTROLLER_EXTERN	        extern __attribute__((visibility ("default")))
+#endif
+
+#define GAMECONTROLLER_EXPORT NS_CLASS_AVAILABLE(10_9, 7_0)
+

```