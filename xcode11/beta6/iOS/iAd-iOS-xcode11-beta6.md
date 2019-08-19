#iAd.framework

``` diff
diff -ruN /tmp/91619-30413/iAd.framework/Headers/ADClient.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /tmp/91619-30413/iAd.framework/Headers/ADClient.h	2019-08-19 19:25:45.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2019-08-06 20:58:06.000000000 -0400
@@ -20,7 +20,7 @@
  *   • -[[ADClient SharedClient] requestAttributionDetailsWithBlock]
  *
  */
-extern NSString * const ADClientErrorDomain API_AVAILABLE(macos(10.14), ios(7.1));
+extern NSString * const ADClientErrorDomain NS_AVAILABLE(10_14, 7_1);
 
 /*!
  * @enum ADClientError
@@ -49,7 +49,7 @@
     ADClientErrorLimitAdTracking = 1,
     ADClientErrorMissingData = 2,
     ADClientErrorCorruptResponse = 3
-} API_AVAILABLE(macos(10.14), ios(7.1));
+} NS_ENUM_AVAILABLE(10_14, 7_1);
 
 NS_CLASS_AVAILABLE(10_14, 7_1) @interface ADClient : NSObject
 
@@ -62,7 +62,7 @@
  * @discussion
  * ADClient is a singleton object.
  */
-+ (ADClient *)sharedClient API_AVAILABLE(macos(10.14), ios(7.1));
++ (ADClient *)sharedClient NS_AVAILABLE(10_14, 7_1);
 
 /*!
  * @method determineAppInstallationAttributionWithCompletionHandler:
@@ -113,7 +113,7 @@
  * Provides a way for an app to determine when an iAd was shown to the user
  * which resulted in the user's purchase of the app.
  */
-- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary<NSString *, NSObject *> * _Nullable attributionDetails, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.14), ios(9.0));
+- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary<NSString *, NSObject *> * _Nullable attributionDetails, NSError * _Nullable error))completionHandler NS_AVAILABLE(10_14, 9_0);
 
 /*!
  * @method addClientToSegments:replaceExisting:

```