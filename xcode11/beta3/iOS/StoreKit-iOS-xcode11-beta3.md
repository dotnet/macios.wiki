#StoreKit.framework

``` diff
diff -ruN /tmp/92554-22398/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /tmp/92554-22398/StoreKit.framework/Headers/SKProduct.h	2019-07-02 15:15:03.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2019-06-28 09:40:56.000000000 -0400
@@ -63,7 +63,7 @@
 
 @property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier API_AVAILABLE(ios(12.0), macos(10.14));
 
-@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 

```