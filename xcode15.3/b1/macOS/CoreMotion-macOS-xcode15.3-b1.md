#CoreMotion.framework

``` diff
diff -ruN /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h
--- /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h	2023-11-13 01:28:31
+++ /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMFallDetectionManager.h	2024-01-21 02:59:12
@@ -46,7 +46,7 @@
  *  @discussion
  *    The delegate object to receive Fall Detection events.
  */
-@property (nonatomic, weak) id<CMFallDetectionDelegate> delegate;
+@property (weak, nonatomic, nullable) id<CMFallDetectionDelegate> delegate;
 
 
 /**

```