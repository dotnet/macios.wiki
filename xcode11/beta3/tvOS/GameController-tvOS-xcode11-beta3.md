# GameController.framework
https://github.com/xamarin/xamarin-macios/pull/6589

``` diff
diff -ruN /tmp/1499-6498/GameController.framework/Headers/GCRay.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCRay.h
--- /tmp/1499-6498/GameController.framework/Headers/GCRay.h	2019-07-02 15:23:59.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCRay.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,23 +0,0 @@
-//
-//  GCRay.h
-//  CoreController
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <simd/simd.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-GAMECONTROLLER_EXPORT
-@interface GCRay : NSObject
-
-- (id)initWithOrigin:(simd_float3)origin direction:(simd_float3)direction;
-
-@property (nonatomic, assign) simd_float3 origin;
-@property (nonatomic, assign) simd_float3 direction; // normalized direction vector
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /tmp/1499-6498/GameController.framework/Headers/GameController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h
--- /tmp/1499-6498/GameController.framework/Headers/GameController.h	2019-07-02 15:23:59.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2019-06-28 06:30:35.000000000 -0400
@@ -14,7 +14,6 @@
 #endif
 
 #import <GameController/GCExtern.h>
-#import <GameController/GCRay.h>
 
 #import <GameController/GCControllerElement.h>
 #import <GameController/GCControllerAxisInput.h>

```