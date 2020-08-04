#iAd.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2020-07-17 06:25:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2020-07-30 08:16:20.000000000 -0400
@@ -88,7 +88,8 @@
  * attribution status has been determined. If this installation of the app is
  * attributed to an iAd impression, the completion handler will be called with
  * YES. Otherwise, or if the user has enabled Limit Ad Tracking, the completion
- * handler will be called with NO.
+ * handler will be called with NO. For iOS 14 and later, the completion
+ * handler will always be called with NO.
  *
  * The handler will be called on an arbitrary queue.
  *
@@ -145,6 +146,7 @@
  * @discussion
  * Enables apps to add users to custom segments owned and defined by the calling
  * application.  If Limit Ad Tracking is enabled on the device, this method will
+ * have no effect. For iOS 14 and later, and macOS 11 and later, this method will
  * have no effect.
  */
 - (void)addClientToSegments:(NSArray<NSString *> *)segmentIdentifiers replaceExisting:(BOOL)replaceExisting NS_DEPRECATED(10_14, 10_14, 8_0, 13_0);

```