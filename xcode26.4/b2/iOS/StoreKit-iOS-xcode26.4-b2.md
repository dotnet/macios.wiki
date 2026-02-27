#StoreKit.framework

``` diff
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h	2025-11-09 07:35:03
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h	2026-02-16 13:07:44
@@ -30,7 +30,7 @@
  *  available to the App Store by appending the query params "action=write-review" to a product URL.
  */
 + (void)requestReview
-API_DEPRECATED("Use -[SKStoreReviewController requestReviewInScene:].", ios(10.3, 14.0))
+API_DEPRECATED("Use +[SKStoreReviewController requestReviewInScene:].", ios(10.3, 14.0))
 API_DEPRECATED("Use AppStore.requestReview(in:).", macos(10.14, 15.0))
 API_UNAVAILABLE(visionos)
 API_UNAVAILABLE(watchos)

```