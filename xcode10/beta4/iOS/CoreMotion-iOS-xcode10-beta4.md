#CoreMotion.framework
https://github.com/xamarin/xamarin-macios/pull/4478

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h	2018-06-29 16:31:15.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMMovementDisorderManager.h	2018-07-12 09:23:49.000000000 +0200
@@ -161,7 +161,14 @@
  * @discussion The last time that data has been processed; queries for periods before this point will return their final results. Data after this point may become available later if monitoring is continuing.
  * @warning Returns nil if no data has been processed or monitoring was not enabled.
  */
-- (NSDate *)lastProcessedDate;
+- (NSDate * _Nullable)lastProcessedDate;
+
+/*!
+ * @method monitorKinesiasExpirationDate
+ * @discussion The expiration date for the most recent monitoring period.
+ * @warning Returns nil if no previous monitoring period is available.
+ */
+- (NSDate * _Nullable)monitorKinesiasExpirationDate;
 
 @end
 

```