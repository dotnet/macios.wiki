#StoreKit.framework

``` diff
diff -ruN /tmp/82911-25323/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /tmp/82911-25323/StoreKit.framework/Headers/SKProduct.h	2019-08-27 14:45:42.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2019-08-06 21:03:39.000000000 -0400
@@ -63,7 +63,7 @@
 
 @property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier API_AVAILABLE(ios(12.0), macos(10.14));
 
-@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 

```