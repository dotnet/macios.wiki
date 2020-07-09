#SpriteKit.framework
https://github.com/xamarin/xamarin-macios/pull/9047

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKKeyframeSequence.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKKeyframeSequence.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKKeyframeSequence.h	2020-03-09 19:12:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKKeyframeSequence.h	2020-06-18 10:56:19.000000000 -0400
@@ -2,8 +2,7 @@
 //  SKKeyframeSequence.h
 //  SpriteKit
 //
-//  Created by Tim Oriol on 2/25/13.
-//
+//  Copyright © 2020 Apple. All rights reserved.
 //
 
 #import <SpriteKit/SpriteKitBase.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h	2020-03-09 19:12:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h	2020-06-18 10:56:19.000000000 -0400
@@ -1,6 +1,5 @@
 //
 //  SKTransition.h
-//  SpriteKitMac
 //
 //  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2020-03-09 19:12:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2020-06-18 10:56:18.000000000 -0400
@@ -1 +1 @@
-#define SK_VERSION 25036000
+#define SK_VERSION 39000000
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKView.h	2020-03-09 19:10:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKView.h	2020-06-18 10:56:18.000000000 -0400
@@ -83,6 +83,8 @@
  Actual rate maybe be limited by hardware or other software. */
 @property (nonatomic) NSInteger preferredFramesPerSecond API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0), macos(10.12));
 
+/* If true SKView will not allocate a depth/stencil buffer */
+@property (nonatomic) BOOL disableDepthStencilBuffer;
 
 /**
  Optional view delegate, see SKViewDelegate.

```