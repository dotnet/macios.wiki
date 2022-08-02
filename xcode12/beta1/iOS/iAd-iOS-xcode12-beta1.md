#iAd.framework
https://github.com/xamarin/xamarin-macios/pull/9049

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADActionViewControllerInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADActionViewControllerInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADActionViewControllerInterface.h	2020-05-02 22:40:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADActionViewControllerInterface.h	2020-06-18 10:43:19.000000000 -0400
@@ -2,9 +2,6 @@
 //  ADActionViewControllerInterface.h
 //  iAd
 //
-//  Created by David Wilson on 3/28/14.
-//
-//
 
 #import <Foundation/Foundation.h>
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2020-05-02 22:40:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2020-06-18 10:42:02.000000000 -0400
@@ -26,29 +26,45 @@
  * @enum ADClientError
  *
  * @const ADClientErrorUnknown
- * General errors that aren't covered by one of the more specific error reasons.
- * This is generally related to connectivity issues.
+ * This is not used and should never be returned.
+ *
+ * @const ADClientErrorTrackingRestrictedOrDenied
+ * The user is restricted or has denied tracking for the calling application.
  *
  * @const ADClientErrorLimitAdTracking
- * The device has Limit Ad Tracking enabled. It will not be possible to recieve
- * attribution details for app purchases made on this device.
+ * This is deprecated, please use ADClientErrorTrackingRestrictedOrDenied.
  *
  * @const ADClientErrorMissingData
- * The downloaded app received a payload lacking enough data to perform an
- * Attribution Check.
+ * The downloaded app received a payload lacking enough data to perform an attribution check.
  *
  * @const ADClientErrorCorruptResponse
  * The response received from the Attribution Server was corrupt.
  *
+ * @const ADClientErrorRequestClientError
+ * The response received from the Attribution Server had an HTTP 4xx status code.
+ *
+ * @const ADClientErrorRequestServerError
+ * The response received from the Attribution Server had an HTTP 5xx status code.
+ *
+ * @const ADClientErrorRequestNetworkError
+ * The communication with the  Attribution Server had a network error. The underlying error will be provided in the user info dictionary if available.
+ *
+ * @const ADClientErrorUnsupportedPlatform
+ * The attribution API was called on an unsupported platform. Only iOS and iPadOS are supported.
+ *
  * @discussion
- * Error codes for NSErrors passed to the completionHandler block
- * when calling the requestAttributionDetailsWithBlock method.
+ * Error codes for NSErrors passed to the completionHandler block when calling the requestAttributionDetailsWithBlock: method.
  */
 typedef NS_ENUM(NSInteger, ADClientError) {
-    ADClientErrorUnknown = 0,
-    ADClientErrorLimitAdTracking = 1,
+    ADClientErrorUnknown __deprecated_enum_msg("ADClientErrorUnknown is not used and never returned.") = 0,
+    ADClientErrorTrackingRestrictedOrDenied = 1,
+    ADClientErrorLimitAdTracking __deprecated_enum_msg("ADClientErrorLimitAdTracking has been deprecated use ADClientErrorTrackingRestrictedOrDenied.") = ADClientErrorTrackingRestrictedOrDenied,
     ADClientErrorMissingData = 2,
-    ADClientErrorCorruptResponse = 3
+    ADClientErrorCorruptResponse = 3,
+    ADClientErrorRequestClientError = 4,
+    ADClientErrorRequestServerError = 5,
+    ADClientErrorRequestNetworkError = 6,
+    ADClientErrorUnsupportedPlatform = 7
 } NS_ENUM_AVAILABLE(10_14, 7_1);
 
 NS_CLASS_AVAILABLE(10_14, 7_1) @interface ADClient : NSObject
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h	2020-05-02 22:41:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h	2020-06-18 10:43:19.000000000 -0400
@@ -2,8 +2,6 @@
 //  ADCommonDefinitions.h
 //  iAd
 //
-//  Created by Dheeraj Goswami on 9/19/17.
-//
 
 #ifndef ADCommonDefinitions_h
 #define ADCommonDefinitions_h

```