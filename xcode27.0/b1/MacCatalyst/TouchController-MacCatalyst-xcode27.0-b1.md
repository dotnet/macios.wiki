#TouchController.framework

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCButton.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCButton.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCButton.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCButton.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
@@ -82,4 +81,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCColliderShape.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCColliderShape.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCColliderShape.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCColliderShape.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -21,4 +20,3 @@
 } API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macCatalyst, visionos);
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControl.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControl.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControl.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControl.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 
 #import <TouchController/TCControlLayout.h>
@@ -58,4 +57,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlContents.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlContents.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlContents.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlContents.h	2026-05-21 14:14:54
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <Metal/Metal.h>
 
@@ -127,4 +126,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlImage.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlImage.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlImage.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlImage.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
@@ -74,4 +73,3 @@
 
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLabel.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLabel.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLabel.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLabel.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -72,4 +71,3 @@
 
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLayout.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLayout.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLayout.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCControlLayout.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -63,4 +62,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCDirectionPad.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCDirectionPad.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCDirectionPad.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCDirectionPad.h	2026-05-21 14:14:54
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
@@ -161,4 +160,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCSwitch.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCSwitch.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCSwitch.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCSwitch.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
@@ -95,4 +94,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThrottle.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThrottle.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThrottle.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThrottle.h	2026-05-21 14:14:54
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
@@ -125,4 +124,3 @@
 
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThumbstick.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThumbstick.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThumbstick.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCThumbstick.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
@@ -101,4 +100,3 @@
 
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchController.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchController.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchController.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchController.h	2026-05-21 14:14:54
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 
 #import <Metal/Metal.h>
@@ -203,4 +202,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchControllerDescriptor.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchControllerDescriptor.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchControllerDescriptor.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchControllerDescriptor.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 
 #import <Metal/Metal.h>
@@ -45,4 +44,3 @@
 
 
 NS_ASSUME_NONNULL_END
-#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchpad.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchpad.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchpad.h	2026-04-18 23:52:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/TouchController.framework/Headers/TCTouchpad.h	2026-05-21 11:45:07
@@ -3,7 +3,6 @@
 //  TouchController
 //
 
-#if !TARGET_OS_OSX
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
@@ -88,4 +87,3 @@
 
 
 NS_ASSUME_NONNULL_END
-#endif

```