#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/4423

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2018-04-30 20:09:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2018-05-31 01:40:39.000000000 -0700
@@ -19,6 +19,11 @@
     PKAddPaymentPassErrorSystemCancelled
 } API_AVAILABLE(ios(9.0));
 
+typedef NS_ENUM(NSInteger, PKAddPaymentPassStyle) {
+    PKAddPaymentPassStylePayment,
+    PKAddPaymentPassStyleAccess
+} API_AVAILABLE(ios(12.0));
+
 API_AVAILABLE(ios(9.0))
 @interface PKAddPaymentPassRequestConfiguration : NSObject
 
@@ -36,6 +41,7 @@
 /* Display Properties:
  *  At least one of cardholder name or primary account suffix must be supplied.
  */
+@property (nonatomic, assign) PKAddPaymentPassStyle style API_AVAILABLE(ios(12.0));
 @property (nonatomic, copy, nullable) NSString *cardholderName;
 @property (nonatomic, copy, nullable) NSString *primaryAccountSuffix;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2018-03-14 03:31:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2018-05-31 01:41:15.000000000 -0700
@@ -62,7 +62,10 @@
     PKPaymentButtonTypeBuy,
     PKPaymentButtonTypeSetUp API_AVAILABLE(ios(9.0), watchos(3.0)),
     PKPaymentButtonTypeInStore API_AVAILABLE(ios(10.0), watchos(3.0)),
-    PKPaymentButtonTypeDonate  API_AVAILABLE(ios(10.2), watchos(3.2))
+    PKPaymentButtonTypeDonate  API_AVAILABLE(ios(10.2), watchos(3.2)),
+    PKPaymentButtonTypeCheckout  API_AVAILABLE(ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeBook  API_AVAILABLE(ios(12.0), watchos(5.0)),
+    PKPaymentButtonTypeSubscribe  API_AVAILABLE(ios(12.0), watchos(5.0))
 } API_AVAILABLE(ios(8.3), watchos(3.0));
 
 #endif // PKCONSTANTS_H
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2018-04-27 20:53:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentAuthorizationViewController.h	2018-05-31 01:41:15.000000000 -0700
@@ -148,7 +148,7 @@
 + (BOOL)canMakePaymentsUsingNetworks:(NSArray<PKPaymentNetwork> *)supportedNetworks capabilities:(PKMerchantCapability)capabilties API_AVAILABLE(ios(9.0));
 
 // The view controller's delegate.
-@property (nonatomic, assign, nullable) id<PKPaymentAuthorizationViewControllerDelegate> delegate;
+@property (nonatomic, weak, nullable) id<PKPaymentAuthorizationViewControllerDelegate> delegate;
 
 // Initializes and returns a newly created view controller for the supplied payment.
 // It is your responsibility to present and dismiss the view controller using the
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	2018-04-30 20:09:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPaymentButton.h	2018-05-31 01:40:39.000000000 -0700
@@ -20,6 +20,8 @@
 
 - (instancetype)initWithPaymentButtonType:(PKPaymentButtonType)type paymentButtonStyle:(PKPaymentButtonStyle)style API_AVAILABLE(ios(9.0)) NS_DESIGNATED_INITIALIZER;
 
+@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(ios(12.0));
+
 @end
 
 NS_ASSUME_NONNULL_END

```