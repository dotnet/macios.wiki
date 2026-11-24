#Accessibility.framework

``` diff
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXAudiograph.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXAudiograph.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXAudiograph.h	2026-11-04 03:32:01
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXAudiograph.h	2026-11-23 18:18:28
@@ -1,8 +1,8 @@
 //
 //  AXAudiograph.h
-//  AccessibilitySharedSupport
+//  Accessibility
 //
-//  Copyright © 2020 Apple. All rights reserved.
+//  Copyright © 2020-2026 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -27,7 +27,7 @@
 
 /// Describes a data axis for the chart (e.g. X, Y, etc.)
 /// Each AXChart requires at least two AXDataAxis objects
-/// to describe, at minimum, and X and a Y axis.
+/// to describe, at minimum, an X and a Y axis.
 API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0), watchos(8.0))
 @protocol AXDataAxisDescriptor <NSCopying>
 
@@ -120,7 +120,7 @@
 @interface AXDataPoint : NSObject <NSCopying>
 
 /// The x-axis value for this data point.
-/// Should be a Double for a numeric x-axis or a String for a categorical x-axis.
+/// Should be a number for a numeric x-axis or a category for a categorical x-axis.
 @property (nonatomic, copy) AXDataPointValue *xValue;
 
 /// The y-axis value for this data point.
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXBrailleMap.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXBrailleMap.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXBrailleMap.h	2026-11-04 03:32:01
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXBrailleMap.h	2026-11-23 18:18:28
@@ -33,7 +33,6 @@
 
 @end
 
-AX_EXTERN
 // Implement one of the following methods in order to provide data for a braille map to be rendered.
 @protocol AXBrailleMapRenderer <NSObject>
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h	2026-11-04 03:32:01
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h	2026-11-23 18:18:28
@@ -53,7 +53,7 @@
 @property (nonatomic, copy, null_resettable) NSArray<AXCustomContent *> *accessibilityCustomContent;
 
 // The block based setter takes precedence over the single line setter and property override.
-// The return type for the block must be a pointer to an AXCustomContent instance.
+// The return type for the block must be an array of AXCustomContent instances.
 typedef NSArray<AXCustomContent *> *_Nullable(^AXCustomContentReturnBlock)(void);
 @optional
 @property (nonatomic, copy, nullable) AXCustomContentReturnBlock accessibilityCustomContentBlock API_AVAILABLE(ios(17.0), tvos(17.0), watchos(10.0), macos(14.0));
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXRequest.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXRequest.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXRequest.h	2026-11-04 03:32:01
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXRequest.h	2026-11-23 18:18:28
@@ -1,6 +1,6 @@
 //
 //  AXRequest.h
-//  AccessibilitySharedSupport
+//  Accessibility
 //
 //  Copyright © 2024-2026 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h	2026-11-04 03:32:01
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h	2026-11-23 18:18:28
@@ -41,7 +41,7 @@
 AX_EXTERN BOOL AXShowBordersEnabled(void) API_AVAILABLE(ios(26.1), macos(26.1), tvos(26.1), watchos(26.1), visionos(26.1)) NS_REFINED_FOR_SWIFT;
 AX_EXTERN NSNotificationName const AXShowBordersEnabledStatusDidChangeNotification API_AVAILABLE(ios(26.1), macos(26.1), tvos(26.1), watchos(26.1), visionos(26.1)) NS_SWIFT_NAME(AccessibilitySettings.showBordersEnabledStatusDidChangeNotification);
 
-// Returns whether the system preference for reduce bright effects is enabled
+// Returns whether the system preference for reduce highlighting effects is enabled
 AX_EXTERN BOOL AXReduceHighlightingEffectsEnabled(void) API_AVAILABLE(ios(26.4), macos(26.4), tvos(26.4), watchos(26.4), visionos(26.4)) NS_SWIFT_NAME(getter:AccessibilitySettings.isReduceHighlightingEffectsEnabled());
 AX_EXTERN NSNotificationName const AXReduceHighlightingEffectsEnabledDidChangeNotification API_AVAILABLE(ios(26.4), macos(26.4), tvos(26.4), watchos(26.4), visionos(26.4)) NS_SWIFT_NAME(AccessibilitySettings.reduceHighlightingEffectsEnabledDidChangeNotification);
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXTechnology.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXTechnology.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXTechnology.h	2026-11-04 03:32:01
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXTechnology.h	2026-11-23 18:18:28
@@ -1,6 +1,6 @@
 //
 //  AXTechnology.h
-//  AccessibilitySharedSupport
+//  Accessibility
 //
 //  Copyright © 2024-2026 Apple Inc. All rights reserved.
 //

```