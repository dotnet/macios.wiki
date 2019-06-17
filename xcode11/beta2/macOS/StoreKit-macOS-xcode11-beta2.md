#StoreKit.framework

``` diff
diff -ruN /tmp/62023-8627/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /tmp/62023-8627/StoreKit.framework/Headers/SKProduct.h	2019-06-17 14:07:13.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2019-06-08 18:37:07.000000000 -0400
@@ -63,7 +63,7 @@
 
 @property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier API_AVAILABLE(ios(12.0), macos(10.14));
 
-@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 
diff -ruN /tmp/62023-8627/StoreKit.framework/Headers/SKStoreReviewController.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h
--- /tmp/62023-8627/StoreKit.framework/Headers/SKStoreReviewController.h	2019-06-17 14:07:13.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKStoreReviewController.h	2019-06-08 18:37:07.000000000 -0400
@@ -15,7 +15,7 @@
 
 /** Request StoreKit to ask the user for an app review. This may or may not show any UI.
  *
- *  Given this may not succussfully present an alert to the user, it is not appropriate for use
+ *  Given this may not successfully present an alert to the user, it is not appropriate for use
  *  from a button or any other user action. For presenting a write review form, a deep link is 
  *  available to the App Store by appending the query params "action=write-review" to a product URL.
  */

```