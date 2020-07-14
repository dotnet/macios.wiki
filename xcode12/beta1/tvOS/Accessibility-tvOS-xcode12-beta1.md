#Accessibility.framework
https://github.com/xamarin/xamarin-macios/pull/9086

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h	2020-06-18 10:47:31.000000000 -0400
@@ -0,0 +1,14 @@
+//
+//  AXColorUtilities.h
+//  Accessibility
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Returns a localized description of the CGColorRef for use in accessibility attributes.
+AX_EXTERN
+NSString *AXNameFromColor(CGColorRef color) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16));
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h	2020-06-18 10:47:31.000000000 -0400
@@ -0,0 +1,56 @@
+//
+//  AXCustomContent.h
+//  Accessibility
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Accessibility/AXFoundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* If an object combines a significant amount of content into one label that is not always pertinent,
+ using the accessibilityCustomContent method below provides an alternative way to deliver content to the user.
+ 
+ For example, in a photos app, you may want the user to know the date, time, orientation, and shutter speed of a photo.
+ However, that information may not always be necessary to the user. Using the AXCustomContentProvider protocol
+ allows the user to experience the content in a more appropriate manner for that assistive technology.
+ */
+
+typedef NS_ENUM(NSUInteger, AXCustomContentImportance) {
+    AXCustomContentImportanceDefault,   // Default. Content will be output on-demand by the user.
+    AXCustomContentImportanceHigh,      // Content will be output immediately to the user.
+} NS_SWIFT_NAME(AXCustomContent.Importance) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16));
+
+AX_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16))
+@interface AXCustomContent : NSObject <NSCopying, NSSecureCoding>
+
++ (instancetype)customContentWithLabel:(NSString *)label value:(NSString *)value;
++ (instancetype)customContentWithAttributedLabel:(NSAttributedString *)label attributedValue:(NSAttributedString *)value;
+
+// A localized string that describes how to name this content.
+// For example, 'Orientation' would be an appropriate name used for photo information.
+@property (nonatomic, copy, readonly) NSString *label;
+@property (nonatomic, copy, readonly) NSAttributedString *attributedLabel;
+
+// A localized string that describes the content.
+// For example, 'Portrait' or 'Landscape' would be an appropriate content value for 'Orientation.'
+@property (nonatomic, copy, readonly) NSString *value;
+@property (nonatomic, copy, readonly) NSAttributedString *attributedValue;
+
+// Changing this property allows the user to choose when they experience this content, based on preference.
+// For example, this content may be spoken all the time, or only in a "verbose" mode.
+// Default: AXCustomContentImportanceDefault
+@property (nonatomic, assign) AXCustomContentImportance importance;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16))
+@protocol AXCustomContentProvider <NSObject>
+@property (nonatomic, copy, null_resettable) NSArray<AXCustomContent *> *accessibilityCustomContent;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFoundation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFoundation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFoundation.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFoundation.h	2020-06-18 10:47:31.000000000 -0400
@@ -0,0 +1,17 @@
+//
+//  AXFoundation.h
+//  Accessibility
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+#ifndef AX_EXTERN
+    #ifdef __cplusplus
+        #define AX_EXTERN   extern "C" __attribute__((visibility("default")))
+    #else
+        #define AX_EXTERN   extern __attribute__((visibility("default")))
+    #endif
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/Accessibility.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/Accessibility.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/Accessibility.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/Accessibility.h	2020-06-18 10:47:31.000000000 -0400
@@ -0,0 +1,10 @@
+//
+//  Accessibility.h
+//  Accessibility
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Accessibility/AXFoundation.h>
+#import <Accessibility/AXColorUtilities.h>
+#import <Accessibility/AXCustomContent.h>

```