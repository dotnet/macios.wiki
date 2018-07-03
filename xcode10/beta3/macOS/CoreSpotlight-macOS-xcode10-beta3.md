#CoreSpotlight.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h	2018-06-12 02:39:52.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchQuery.h	2018-06-24 22:34:29.000000000 -0400
@@ -9,18 +9,18 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CORESPOTLIGHT_EXPORT NSString * const CSSearchQueryErrorDomain API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(tvos);
+CORESPOTLIGHT_EXPORT NSString * const CSSearchQueryErrorDomain API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(tvos);
 
 typedef NS_ENUM(NSInteger, CSSearchQueryErrorCode) {
     CSSearchQueryErrorCodeUnknown = -2000,
     CSSearchQueryErrorCodeIndexUnreachable = -2001,
     CSSearchQueryErrorCodeInvalidQuery = -2002,
     CSSearchQueryErrorCodeCancelled = -2003,
-} API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(tvos);
+} API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(tvos);
 
 @class CSSearchableItem;
 
-API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(tvos)
+API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(tvos)
 @interface CSSearchQuery : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;

```