#Accessibility.framework
https://github.com/xamarin/xamarin-macios/pull/9227

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h	2020-07-01 15:09:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h	2020-07-16 19:35:11.000000000 -0400
@@ -9,6 +9,6 @@
 
 // Returns a localized description of the CGColorRef for use in accessibility attributes.
 AX_EXTERN
-NSString *AXNameFromColor(CGColorRef color) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16));
+NSString *AXNameFromColor(CGColorRef color) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(11.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h	2020-07-01 15:09:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXCustomContent.h	2020-07-16 19:35:11.000000000 -0400
@@ -20,9 +20,9 @@
 typedef NS_ENUM(NSUInteger, AXCustomContentImportance) {
     AXCustomContentImportanceDefault,   // Default. Content will be output on-demand by the user.
     AXCustomContentImportanceHigh,      // Content will be output immediately to the user.
-} NS_SWIFT_NAME(AXCustomContent.Importance) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16));
+} NS_SWIFT_NAME(AXCustomContent.Importance) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(11.0));
 
-AX_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16))
+AX_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(11.0))
 @interface AXCustomContent : NSObject <NSCopying, NSSecureCoding>
 
 + (instancetype)customContentWithLabel:(NSString *)label value:(NSString *)value;
@@ -48,7 +48,7 @@
 
 @end
 
-API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16))
+API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(11.0))
 @protocol AXCustomContentProvider <NSObject>
 @property (nonatomic, copy, null_resettable) NSArray<AXCustomContent *> *accessibilityCustomContent;
 @end

```