#StoreKit.framework

``` diff
diff -ruN /tmp/4000-14591/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /tmp/4000-14591/StoreKit.framework/Headers/SKProduct.h	2019-09-10 16:31:39.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2019-08-19 21:29:30.000000000 -0400
@@ -63,7 +63,7 @@
 
 @property(nonatomic, readonly, nullable) NSString *subscriptionGroupIdentifier API_AVAILABLE(ios(12.0), macos(10.14));
 
-@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts API_AVAILABLE(macos(10.14_4), ios(12.2));
+@property(nonatomic, readonly) NSArray<SKProductDiscount *> *discounts NS_AVAILABLE(10_14_4, 12_2);
 
 @end
 
diff -ruN /tmp/4000-14591/StoreKit.framework/Headers/StoreKit.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h
--- /tmp/4000-14591/StoreKit.framework/Headers/StoreKit.h	2019-09-10 16:31:39.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2019-08-19 21:29:30.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <StoreKit/SKAdNetwork.h>
+#import <StoreKit/SKArcadeService.h>
 #import <StoreKit/SKCloudServiceController.h>
 #import <StoreKit/SKCloudServiceSetupViewController.h>
 #import <StoreKit/SKDownload.h>

```