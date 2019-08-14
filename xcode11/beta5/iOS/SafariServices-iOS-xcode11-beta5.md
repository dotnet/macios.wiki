# SafariServices.framework
https://github.com/xamarin/xamarin-macios/pull/6767

``` diff
diff -ruN /tmp/13627-3954/SafariServices.framework/Headers/SFContentBlockerManager.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h
--- /tmp/13627-3954/SafariServices.framework/Headers/SFContentBlockerManager.h	2019-07-29 14:46:12.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h	2019-07-25 17:47:39.000000000 -0400
@@ -13,15 +13,15 @@
 
 @class SFContentBlockerState;
 
-SF_EXTERN NSString * const SFContentBlockerErrorDomain API_DEPRECATED_WITH_REPLACEMENT("SFErrorDomain", ios(9.0, 10.0)) API_UNAVAILABLE(uikitformac);
+SF_EXTERN NSString * const SFContentBlockerErrorDomain API_DEPRECATED_WITH_REPLACEMENT("SFErrorDomain", ios(9.0, 10.0)) API_UNAVAILABLE(macCatalyst);
 
 typedef NS_ENUM(NSInteger, SFContentBlockerErrorCode) {
     SFContentBlockerNoExtensionFound API_DEPRECATED_WITH_REPLACEMENT("SFErrorNoExtensionFound", ios(9.0, 10.0)) = SFErrorNoExtensionFound,
     SFContentBlockerNoAttachmentFound API_DEPRECATED_WITH_REPLACEMENT("SFErrorNoAttachmentFound", ios(9.0, 10.0)) = SFErrorNoAttachmentFound,
     SFContentBlockerLoadingInterrupted API_DEPRECATED_WITH_REPLACEMENT("SFErrorLoadingInterrupted", ios(9.0, 10.0)) = SFErrorLoadingInterrupted,
-} API_DEPRECATED_WITH_REPLACEMENT("SFErrorCode", ios(9.0, 10.0)) API_UNAVAILABLE(uikitformac);
+} API_DEPRECATED_WITH_REPLACEMENT("SFErrorCode", ios(9.0, 10.0)) API_UNAVAILABLE(macCatalyst);
 
-SF_EXTERN API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(uikitformac)
+SF_EXTERN API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macCatalyst)
 @interface SFContentBlockerManager : NSObject
 
 + (void)reloadContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(nullable void (^)(NSError *_Nullable error))completionHandler;
diff -ruN /tmp/13627-3954/SafariServices.framework/Headers/SFContentBlockerState.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h
--- /tmp/13627-3954/SafariServices.framework/Headers/SFContentBlockerState.h	2019-07-29 14:46:12.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h	2019-07-25 17:47:39.000000000 -0400
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <SafariServices/SFFoundation.h>
 
-SF_EXTERN API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(uikitformac)
+SF_EXTERN API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macCatalyst)
 @interface SFContentBlockerState : NSObject
 
 @property (nonatomic, readonly, getter=isEnabled) BOOL enabled;
diff -ruN /tmp/13627-3954/SafariServices.framework/Headers/SFError.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h
--- /tmp/13627-3954/SafariServices.framework/Headers/SFError.h	2019-07-29 14:46:12.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h	2019-07-25 17:47:39.000000000 -0400
@@ -14,4 +14,4 @@
     SFErrorNoExtensionFound = 1,
     SFErrorNoAttachmentFound = 2,
     SFErrorLoadingInterrupted = 3,
-} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(uikitformac);
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macCatalyst);
diff -ruN /tmp/13627-3954/SafariServices.framework/Headers/SSReadingList.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h
--- /tmp/13627-3954/SafariServices.framework/Headers/SSReadingList.h	2019-07-29 14:46:12.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h	2019-07-25 17:47:39.000000000 -0400
@@ -14,7 +14,7 @@
     @class SSReadingList
     Provides an interface for adding to a user's Reading List.
 */
-SF_EXTERN API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(uikitformac)
+SF_EXTERN API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macCatalyst)
 @interface SSReadingList : NSObject
 
 /*!
@@ -49,10 +49,10 @@
 @end
 
 // domain for NSError
-SF_EXTERN NSString * const SSReadingListErrorDomain API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(uikitformac);
+SF_EXTERN NSString * const SSReadingListErrorDomain API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macCatalyst);
 
 typedef NS_ENUM(NSInteger, SSReadingListErrorCode) {
     SSReadingListErrorURLSchemeNotAllowed = 1,
-} API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(uikitformac);
+} API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macCatalyst);
 
 NS_ASSUME_NONNULL_END

```