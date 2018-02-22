#iAd.framework
https://github.com/xamarin/xamarin-macios/pull/3576

``` diff
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2018-01-29 02:04:45.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2018-02-11 23:56:52.000000000 -0500
@@ -46,6 +46,13 @@
  * The device has Limit Ad Tracking enabled. It will not be possible to recieve
  * attribution details for app purchases made on this device.
  *
+ * @const ADClientErrorMissingData
+ * The downloaded app received a payload lacking enough data to perform an
+ * Attribution Check.
+ *
+ * @const ADClientErrorCorruptResponse
+ * The response received from the Attribution Server was corrupt.
+ *
  * @discussion
  * Error codes for NSErrors passed to the completionHandler block
  * when calling the requestAttributionDetailsWithBlock method.
@@ -89,7 +96,7 @@
  * Provides a way for an app to determine when an iAd was shown to the user
  * which resulted in the user's purchase of the app.
  */
-- (void)lookupAdConversionDetails:(void (^)(NSDate *appPurchaseDate, NSDate * _Nullable iAdImpressionDate))completionHandler NS_DEPRECATED_IOS(8_0, 9_0, "Use requestAttributionDetailsWithBlock instead.");
+- (void)lookupAdConversionDetails:(void (^)(NSDate * _Nullable appPurchaseDate, NSDate * _Nullable iAdImpressionDate))completionHandler NS_DEPRECATED_IOS(8_0, 9_0, "Use requestAttributionDetailsWithBlock instead.");
 
 /*!
  * @method requestAttributionDetailsWithBlock:

```