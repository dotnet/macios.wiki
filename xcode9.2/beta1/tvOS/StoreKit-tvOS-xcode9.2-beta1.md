#StoreKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2017-08-05 02:31:08.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2017-10-25 23:42:06.000000000 -0400
@@ -8,8 +8,25 @@
 #import <Foundation/Foundation.h>
 #import <StoreKit/StoreKitDefines.h>
 
+@class SKProductDiscount;
+
+typedef NS_ENUM(NSUInteger, SKProductPeriodUnit) {
+    SKProductPeriodUnitDay,
+    SKProductPeriodUnitWeek,
+    SKProductPeriodUnitMonth,
+    SKProductPeriodUnitYear
+};
+
 NS_ASSUME_NONNULL_BEGIN
 
+SK_EXTERN_CLASS_AVAILABLE(11_2) @interface SKProductSubscriptionPeriod : NSObject
+
+@property(nonatomic, readonly) NSUInteger numberOfUnits;
+
+@property(nonatomic, readonly) SKProductPeriodUnit unit;
+
+@end
+
 SK_EXTERN_CLASS_AVAILABLE(3_0) @interface SKProduct : NSObject {
 @private
     id _internal;
@@ -34,6 +51,10 @@
 // Version of the downloadable content
 @property(nonatomic, readonly) NSString *downloadContentVersion NS_AVAILABLE_IOS(6_0);
 
+@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE_IOS(11_2);
+
+@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice NS_AVAILABLE_IOS(11_2);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	2017-10-25 23:42:06.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  SKProductDiscount.h
+//  StoreKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <StoreKit/StoreKitDefines.h>
+
+@class SKProductSubscriptionPeriod;
+
+typedef NS_ENUM(NSUInteger, SKProductDiscountPaymentMode) {
+    SKProductDiscountPaymentModePayAsYouGo,
+    SKProductDiscountPaymentModePayUpFront,
+    SKProductDiscountPaymentModeFreeTrial
+};
+
+NS_ASSUME_NONNULL_BEGIN
+
+SK_EXTERN_CLASS_AVAILABLE(11_2) @interface SKProductDiscount : NSObject
+
+@property(nonatomic, readonly) NSDecimalNumber *price NS_AVAILABLE_IOS(11_2);
+
+@property(nonatomic, readonly) NSLocale *priceLocale NS_AVAILABLE_IOS(11_2);
+
+@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE_IOS(11_2);
+
+@property(nonatomic, readonly) NSUInteger numberOfPeriods NS_AVAILABLE_IOS(11_2);
+
+@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode NS_AVAILABLE_IOS(11_2);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2017-08-05 02:31:08.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2017-10-25 23:42:06.000000000 -0400
@@ -13,6 +13,7 @@
 #import <StoreKit/SKPaymentQueue.h>
 #import <StoreKit/SKPaymentTransaction.h>
 #import <StoreKit/SKProduct.h>
+#import <StoreKit/SKProductDiscount.h>
 #import <StoreKit/SKProductsRequest.h>
 #import <StoreKit/SKProductStorePromotionController.h>
 #import <StoreKit/SKReceiptRefreshRequest.h>

```