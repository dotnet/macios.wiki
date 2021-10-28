#iAd.framework

``` diff
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2021-09-09 16:49:13.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2021-10-22 20:15:18.000000000 -0400
@@ -18,7 +18,7 @@
  *   • -[[ADClient SharedClient] requestAttributionDetailsWithBlock]
  *
  */
-extern NSString * const ADClientErrorDomain NS_DEPRECATED(10_14, 7_1, 12_0, 15_0);
+extern NSString * const ADClientErrorDomain NS_DEPRECATED(10_14, 12_0, 7_1, 15_0);
 
 /*!
  * @enum ADClientError
@@ -63,7 +63,7 @@
     ADClientErrorRequestServerError = 5,
     ADClientErrorRequestNetworkError = 6,
     ADClientErrorUnsupportedPlatform = 7
-} NS_ENUM_DEPRECATED(10_14, 7_1, 12_0, 15_0);
+} NS_ENUM_DEPRECATED(10_14, 12_0, 7_1, 15_0);
 
 NS_DEPRECATED(10_14, 11_3, 7_1, 14_5, "This has been replaced by functionality in AdServices.framework's AAAttribution class.")
 @interface ADClient : NSObject

```