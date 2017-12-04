#StoreKit.framework

``` diff
diff -ruN /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h
--- /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2017-10-29 23:58:42.000000000 -0400
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProduct.h	2017-10-30 18:21:37.000000000 -0400
@@ -8,8 +8,30 @@
 #import <Foundation/Foundation.h>
 #import <StoreKit/StoreKitDefines.h>
 
+@class SKProductDiscount;
+
+typedef NS_ENUM(NSUInteger, SKProductPeriodUnit) {
+    SKProductPeriodUnitDay,
+    SKProductPeriodUnitWeek,
+    SKProductPeriodUnitMonth,
+    SKProductPeriodUnitYear
+} NS_SWIFT_NAME(SKProduct.PeriodUnit);
+
 NS_ASSUME_NONNULL_BEGIN
 
+SK_EXTERN_CLASS_AVAILABLE(10_13_2)
+@interface SKProductSubscriptionPeriod : NSObject
+{
+@private
+    id _internal;
+}
+
+@property(nonatomic, readonly) NSUInteger numberOfUnits;
+
+@property(nonatomic, readonly) SKProductPeriodUnit unit;
+
+@end
+
 SK_EXTERN_CLASS_AVAILABLE(10_7)
 @interface SKProduct : NSObject
 {
@@ -36,6 +58,10 @@
 // An array of filesizes of the assets associated with the product
 @property(nonatomic, readonly) NSArray<NSNumber *> *contentLengths NS_AVAILABLE_MAC(10_8);
 
+@property(nonatomic, readonly, nullable) SKProductSubscriptionPeriod *subscriptionPeriod NS_AVAILABLE_MAC(10_13_2);
+
+@property(nonatomic, readonly, nullable) SKProductDiscount *introductoryPrice NS_AVAILABLE_MAC(10_13_2);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h
--- /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKProductDiscount.h	2017-10-30 18:21:37.000000000 -0400
@@ -0,0 +1,39 @@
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
+} NS_SWIFT_NAME(SKProductDiscount.PaymentMode);
+
+NS_ASSUME_NONNULL_BEGIN
+
+SK_EXTERN_CLASS_AVAILABLE(10_13_2) @interface SKProductDiscount : NSObject
+{
+@private
+    id _internal;
+}
+
+@property(nonatomic, readonly) NSDecimalNumber *price;
+
+@property(nonatomic, readonly) NSLocale *priceLocale;
+
+@property(nonatomic, readonly) SKProductSubscriptionPeriod *subscriptionPeriod;
+
+@property(nonatomic, readonly) NSUInteger numberOfPeriods;
+
+@property(nonatomic, readonly) SKProductDiscountPaymentMode paymentMode;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h
--- /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2017-10-29 23:58:42.000000000 -0400
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/StoreKit.framework/Headers/StoreKit.h	2017-10-30 18:21:37.000000000 -0400
@@ -10,6 +10,7 @@
 #import <StoreKit/SKPaymentQueue.h>
 #import <StoreKit/SKPaymentTransaction.h>
 #import <StoreKit/SKProduct.h>
+#import <StoreKit/SKProductDiscount.h>
 #import <StoreKit/SKProductsRequest.h>
 #import <StoreKit/SKReceiptRefreshRequest.h>
 #import <StoreKit/SKRequest.h>

```