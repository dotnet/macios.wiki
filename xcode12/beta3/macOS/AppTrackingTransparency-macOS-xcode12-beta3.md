#AppTrackingTransparency.framework
https://github.com/xamarin/xamarin-macios/pull/9385

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h	2020-06-06 06:44:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h	2020-07-17 06:24:23.000000000 -0400
@@ -15,9 +15,9 @@
     ATTrackingManagerAuthorizationStatusRestricted,
     ATTrackingManagerAuthorizationStatusDenied,
     ATTrackingManagerAuthorizationStatusAuthorized
-} NS_SWIFT_NAME(ATTrackingManager.AuthorizationStatus) API_AVAILABLE(ios(14), macosx(10.16), tvos(14));
+} NS_SWIFT_NAME(ATTrackingManager.AuthorizationStatus) API_AVAILABLE(ios(14), macosx(11.0), tvos(14));
 
-API_AVAILABLE(ios(14), macosx(10.16), tvos(14))
+API_AVAILABLE(ios(14), macosx(11.0), tvos(14))
 @interface ATTrackingManager : NSObject
 
 /*!

```