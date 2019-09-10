#StoreKit.framework

``` diff
diff -ruN /tmp/9692-22193/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /tmp/9692-22193/StoreKit.framework/Headers/SKProduct.h	2019-09-10 16:33:41.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2019-08-13 03:24:06.000000000 -0400
@@ -63,7 +63,7 @@
 
 @property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier API_AVAILABLE(ios(12.0), macos(10.14));
 
-@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 

```