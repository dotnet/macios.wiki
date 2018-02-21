#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/3565

``` diff
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2018-01-27 03:20:10.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2018-02-10 22:54:42.000000000 -0500
@@ -28,6 +28,9 @@
     
     /** World tracking has encountered a fatal error. */
     ARErrorCodeWorldTrackingFailed        = 200,
+    
+    /** Invalid reference image */
+    ARErrorCodeInvalidReferenceImage        API_AVAILABLE(ios(11.3)) = 300,
 };
 
 NS_ASSUME_NONNULL_END

```