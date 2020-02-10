#SafariServices.framework
##Alex [D]

To be commited:
https://github.com/dalexsoto/xamarin-macios/commit/f3a34c3d729c84a3eb87bd80f6cdf05f0f43b7ab

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h	2019-11-04 22:27:42.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h	2020-02-03 05:19:40.000000000 -0500
@@ -21,7 +21,7 @@
     SFContentBlockerLoadingInterrupted API_DEPRECATED_WITH_REPLACEMENT("SFErrorLoadingInterrupted", ios(9.0, 10.0)) = SFErrorLoadingInterrupted,
 } API_DEPRECATED_WITH_REPLACEMENT("SFErrorCode", ios(9.0, 10.0)) API_UNAVAILABLE(macCatalyst);
 
-SF_EXTERN API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macCatalyst)
+SF_EXTERN API_AVAILABLE(ios(9.0), macCatalyst(13.4))
 @interface SFContentBlockerManager : NSObject
 
 + (void)reloadContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(nullable void (^)(NSError *_Nullable error))completionHandler;
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h	2019-11-04 22:27:42.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h	2020-02-03 05:19:40.000000000 -0500
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <SafariServices/SFFoundation.h>
 
-SF_EXTERN API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macCatalyst)
+SF_EXTERN API_AVAILABLE(ios(10.0), macCatalyst(13.4))
 @interface SFContentBlockerState : NSObject
 
 @property (nonatomic, readonly, getter=isEnabled) BOOL enabled;
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h	2019-11-04 22:27:42.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h	2020-02-03 05:19:40.000000000 -0500
@@ -8,10 +8,10 @@
 #import <Foundation/Foundation.h>
 #import <SafariServices/SFFoundation.h>
 
-SF_EXTERN NSString * const SFErrorDomain API_AVAILABLE(ios(10.0));
+SF_EXTERN NSString * const SFErrorDomain API_AVAILABLE(ios(10.0), macCatalyst(13.4));
 
 typedef NS_ENUM(NSInteger, SFErrorCode) {
     SFErrorNoExtensionFound = 1,
     SFErrorNoAttachmentFound = 2,
     SFErrorLoadingInterrupted = 3,
-} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macCatalyst);
+} API_AVAILABLE(ios(10.0), macCatalyst(13.4));
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2019-10-17 02:03:51.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2020-02-03 05:16:56.000000000 -0500
@@ -23,7 +23,7 @@
  @class SFSafariViewController
  A view controller for displaying web content in a Safari-like interface with some of Safari’s features.
  */
-SF_EXTERN API_AVAILABLE(ios(9.0))
+SF_EXTERN API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(watchos)
 @interface SFSafariViewController : UIViewController
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -79,7 +79,7 @@
 
 @end
 
-API_AVAILABLE(ios(9.0))
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(watchos)
 @protocol SFSafariViewControllerDelegate <NSObject>
 @optional
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h	2019-11-04 22:27:42.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h	2020-02-03 05:19:40.000000000 -0500
@@ -14,7 +14,7 @@
     @class SSReadingList
     Provides an interface for adding to a user's Reading List.
 */
-SF_EXTERN API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macCatalyst)
+SF_EXTERN API_AVAILABLE(ios(7.0), macCatalyst(14.0))
 @interface SSReadingList : NSObject
 
 /*!
@@ -49,10 +49,10 @@
 @end
 
 // domain for NSError
-SF_EXTERN NSString * const SSReadingListErrorDomain API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macCatalyst);
+SF_EXTERN NSString * const SSReadingListErrorDomain API_AVAILABLE(ios(7.0), macCatalyst(14.0));
 
 typedef NS_ENUM(NSInteger, SSReadingListErrorCode) {
     SSReadingListErrorURLSchemeNotAllowed = 1,
-} API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macCatalyst);
+} API_AVAILABLE(ios(7.0), macCatalyst(14.0));
 
 NS_ASSUME_NONNULL_END

```