#Accessibility.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h
--- /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h	2023-05-19 20:29:28
+++ /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXSettings.h	2023-06-10 01:40:33
@@ -15,10 +15,10 @@
 AX_EXTERN NSNotificationName const AXAnimatedImagesEnabledDidChangeNotification API_AVAILABLE(ios(17.0), macos(14.0), tvos(17.0), watchos(10.0));
 
 #if TARGET_OS_XR
-// When true, indicates that the user prefers alternatives to camera anchored content
-// Alternate anchors should be used for most camera anchored UI, such as world anchors
-AX_EXTERN BOOL AXPrefersCameraAnchorAlternative(void) API_AVAILABLE(xros(1.0));
-AX_EXTERN NSNotificationName const AXPrefersCameraAnchorAlternativeDidChangeNotification API_AVAILABLE(xros(1.0));
+// When true, indicates that the user prefers alternatives to head anchored content
+// Alternate anchors should be used for most head anchored UI, such as world anchors
+AX_EXTERN BOOL AXPrefersHeadAnchorAlternative(void) API_AVAILABLE(xros(1.0));
+AX_EXTERN NSNotificationName const AXPrefersHeadAnchorAlternativeDidChangeNotification API_AVAILABLE(xros(1.0));
 #endif
 
 NS_ASSUME_NONNULL_END

```