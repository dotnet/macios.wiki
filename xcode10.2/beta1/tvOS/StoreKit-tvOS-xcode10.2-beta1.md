#StoreKit.framework
https://github.com/xamarin/xamarin-macios/pull/5478

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKDownload.h	2019-01-22 13:13:40.000000000 -0500
@@ -12,7 +12,7 @@
 
 @class SKPaymentTransaction;
 
-typedef NS_ENUM(NSInteger, SKDownloadState) {
+typedef NS_CLOSED_ENUM(NSInteger, SKDownloadState) {
     SKDownloadStateWaiting,     // Download is inactive, waiting to be downloaded
     SKDownloadStateActive,      // Download is actively downloading
     SKDownloadStatePaused,      // Download was paused by the user
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKError.h	2019-01-22 13:13:40.000000000 -0500
@@ -23,6 +23,11 @@
     SKErrorCloudServicePermissionDenied NS_ENUM_AVAILABLE(NA, 9_3),           // user has not allowed access to cloud service information
     SKErrorCloudServiceNetworkConnectionFailed NS_ENUM_AVAILABLE(NA, 9_3),    // the device could not connect to the nework
     SKErrorCloudServiceRevoked NS_ENUM_AVAILABLE(NA, 10_3),                   // user has revoked permission to use this cloud service
+    SKErrorInvalidOfferIdentifier NS_ENUM_AVAILABLE(10_14_4, 12_2),           // The specified subscription offer identifier is not valid
+    SKErrorInvalidSignature NS_ENUM_AVAILABLE(10_14_4, 12_2),                 // The cryptographic signature provided is not valid
+    SKErrorMissingOfferParams NS_ENUM_AVAILABLE(10_14_4, 12_2),               // One or more parameters from SKPaymentDiscount is missing
+    SKErrorInvalidOfferPrice NS_ENUM_AVAILABLE(10_14_4, 12_2),                // The price of the selected offer is not valid (e.g. lower than the current base subscription price)
+    SKErrorPrivacyAcknowledgementRequired NS_ENUM_AVAILABLE(10_14_4, 12_2),   // The user needs to acknowledge Apple's privacy policy
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductStorePromotionController.h	2019-01-22 13:13:40.000000000 -0500
@@ -12,7 +12,7 @@
 
 @class SKProduct;
 
-typedef NS_ENUM(NSInteger, SKProductStorePromotionVisibility) {
+typedef NS_CLOSED_ENUM(NSInteger, SKProductStorePromotionVisibility) {
     SKProductStorePromotionVisibilityDefault,
     SKProductStorePromotionVisibilityShow,
     SKProductStorePromotionVisibilityHide,

```