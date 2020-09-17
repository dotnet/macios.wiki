#WatchKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	2020-08-21 13:21:13.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	2020-09-13 18:17:45.000000000 -0400
@@ -44,6 +44,8 @@
      */
     WKExtendedRuntimeSessionInvalidationReasonResignedFrontmost,
     
+    /** Apple Watch is in a state that doesn't currently allow this session type to run. */
+    WKExtendedRuntimeSessionInvalidationReasonSuppressedBySystem,
 
     /** The session did not end normally, and there is an error returned with more information. */
     WKExtendedRuntimeSessionInvalidationReasonError = -1,

```