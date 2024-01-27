#CoreMotion.framework

``` diff
diff -ruN /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h
--- /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h	2023-11-13 00:07:41
+++ /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h	2024-01-19 00:12:10
@@ -46,7 +46,7 @@
  *  @discussion
  *    The delegate object to receive Fall Detection events.
  */
-@property (nonatomic, weak) id<CMFallDetectionDelegate> delegate;
+@property (weak, nonatomic, nullable) id<CMFallDetectionDelegate> delegate;
 
 
 /**

```