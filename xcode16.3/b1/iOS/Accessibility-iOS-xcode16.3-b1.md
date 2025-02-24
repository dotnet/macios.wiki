#Accessibility.framework

``` diff
diff -ruN /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFeatureOverrideSessionManager.h /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFeatureOverrideSessionManager.h
--- /Applications/Xcode_16.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFeatureOverrideSessionManager.h	2024-11-11 06:03:40
+++ /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXFeatureOverrideSessionManager.h	2025-02-08 04:21:29
@@ -16,6 +16,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /// Options indicating which Accessibility features will be turned on or off when an override session is held by your app.
+API_AVAILABLE(ios(18.2))
 typedef NS_OPTIONS(NSUInteger, AXFeatureOverrideSessionOptions) {
     AXFeatureOverrideSessionOptionsGrayscale = 1 << 0,
     AXFeatureOverrideSessionOptionsInvertColors = 1 << 1,
@@ -24,7 +25,9 @@
     AXFeatureOverrideSessionOptionsZoom = 1 << 4
 } NS_SWIFT_NAME(AXFeatureOverrideSession.Options);
 
-static NSErrorDomain const AXFeatureOverrideSessionErrorDomain = @"AXFeatureOverrideSessionErrorDomain";
+AX_EXTERN API_AVAILABLE(ios(18.2))
+NSErrorDomain const AXFeatureOverrideSessionErrorDomain;
+API_AVAILABLE(ios(18.2))
 typedef NS_ERROR_ENUM(AXFeatureOverrideSessionErrorDomain, AXFeatureOverrideSessionError) {
     AXFeatureOverrideSessionErrorUndefined = 0,
     AXFeatureOverrideSessionErrorAppNotEntitled,

```