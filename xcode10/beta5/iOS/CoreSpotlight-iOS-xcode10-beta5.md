#CoreSpotlight.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h	2018-07-28 01:15:40.000000000 -0400
@@ -9,18 +9,18 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CORESPOTLIGHT_EXPORT NSString * const CSSearchQueryErrorDomain API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(tvos);
+CORESPOTLIGHT_EXPORT NSString * const CSSearchQueryErrorDomain API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(tvos);
 
 typedef NS_ENUM(NSInteger, CSSearchQueryErrorCode) {
     CSSearchQueryErrorCodeUnknown = -2000,
     CSSearchQueryErrorCodeIndexUnreachable = -2001,
     CSSearchQueryErrorCodeInvalidQuery = -2002,
     CSSearchQueryErrorCodeCancelled = -2003,
-} API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(tvos);
+} API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(tvos);
 
 @class CSSearchableItem;
 
-API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(tvos)
+API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(tvos)
 @interface CSSearchQuery : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;

```