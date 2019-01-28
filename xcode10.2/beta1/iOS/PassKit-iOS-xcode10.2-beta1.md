#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/5498

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2018-10-19 17:07:37.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2019-01-22 13:21:33.000000000 -0500
@@ -23,9 +23,11 @@
 extern PKPaymentNetwork const PKPaymentNetworkDiscover API_AVAILABLE(ios(9.0), watchos(3.0));
 extern PKPaymentNetwork const PKPaymentNetworkEftpos API_AVAILABLE(ios(12.0), watchos(5.0));
 extern PKPaymentNetwork const PKPaymentNetworkElectron API_AVAILABLE(ios(12.0), watchos(5.0));
+extern PKPaymentNetwork const PKPaymentNetworkElo API_AVAILABLE(macos(10.14.2), ios(12.1.1), watchos(5.1.2));
 extern PKPaymentNetwork const PKPaymentNetworkIDCredit API_AVAILABLE(ios(10.3), watchos(3.2));
 extern PKPaymentNetwork const PKPaymentNetworkInterac API_AVAILABLE(ios(9.2), watchos(3.0));
 extern PKPaymentNetwork const PKPaymentNetworkJCB API_AVAILABLE(ios(10.1), watchos(3.1));
+extern PKPaymentNetwork const PKPaymentNetworkMada API_AVAILABLE(macos(10.14.2), ios(12.1.1), watchos(5.1.2));
 extern PKPaymentNetwork const PKPaymentNetworkMaestro API_AVAILABLE(ios(12.0), watchos(5.0));
 extern PKPaymentNetwork const PKPaymentNetworkMasterCard API_AVAILABLE(ios(8.0), watchos(3.0));
 extern PKPaymentNetwork const PKPaymentNetworkPrivateLabel API_AVAILABLE(ios(9.0), watchos(3.0));
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementAuthorizationController.h	2019-01-22 12:26:38.000000000 -0500
@@ -0,0 +1,47 @@
+//
+//  PKDisbursementAuthorizationController.h
+//
+//  Copyright © 2019 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKDisbursementRequest;
+@class PKDisbursementVoucher;
+@class PKDisbursementAuthorizationController;
+
+@protocol PKDisbursementAuthorizationControllerDelegate <NSObject>
+
+@required
+
+// Sent to the delegate when disbursement controller has authorized the disbursement request.
+- (void)disbursementAuthorizationController:(PKDisbursementAuthorizationController *)controller
+        didAuthorizeWithDisbursementVoucher:(PKDisbursementVoucher *)disbursementVoucher API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+
+// Sent to the delegate when disbursement controller is finished. This may occur when
+// the user cancels the request or after the disbursement has been authorized.
+- (void)disbursementAuthorizationControllerDidFinish:(PKDisbursementAuthorizationController *)controller API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+@interface PKDisbursementAuthorizationController : NSObject
+
+// Initializes and returns a newly created controller for the supplied disbursement request.
+- (instancetype)initWithDisbursementRequest:(PKDisbursementRequest *)disbursementRequest
+                                   delegate:(id<PKDisbursementAuthorizationControllerDelegate>)delegate API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The controller's delegate.
+@property (nonatomic, assign, readonly) id<PKDisbursementAuthorizationControllerDelegate> delegate API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// This presents the Apple Pay sheet. If the sheet is presented successfully, success is YES. Otherwise, an error will be returned.
+- (void)authorizeDisbursementWithCompletion:(void(^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// Determine whether this user's account supports disbursements.
++ (BOOL)supportsDisbursements API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	2019-01-22 12:26:38.000000000 -0500
@@ -0,0 +1,38 @@
+//
+//  PKDisbursementRequest.h
+//
+//  Copyright © 2019 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKPaymentSummaryItem;
+
+typedef NS_ENUM(NSInteger, PKDisbursementRequestSchedule) {
+    PKDisbursementRequestScheduleOneTime,
+    PKDisbursementRequestScheduleFuture,
+} NS_SWIFT_NAME(PKDisbursementRequest.Schedule);
+
+// PKDisbursementRequest defines an application's request to disburse an amount
+@interface PKDisbursementRequest : NSObject
+
+// An amount is always required unless the requestType is future
+@property (nonatomic, copy, nullable) NSDecimalNumber *amount API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// Currency code for this disbursement. The currency code is required unless the requestType is future
+@property (nonatomic, copy, nullable) NSString *currencyCode API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The merchant's ISO country code.
+@property (nonatomic, copy) NSString *countryCode API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// Specifies if the disbursement is a one time request or a future request
+@property (nonatomic, assign) PKDisbursementRequestSchedule requestSchedule API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The summary items are optional. The final amount summary item will be prepopulated by the amount specified above.
+@property (nonatomic, copy, nullable) NSArray<PKPaymentSummaryItem *> *summaryItems API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2018-10-19 17:06:06.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2019-01-22 12:26:38.000000000 -0500
@@ -55,4 +55,13 @@
 #if __has_include(<PassKit/PKAddPaymentPassViewController.h>)
 #import <PassKit/PKAddPaymentPassViewController.h>
 #endif
-#endif // TARGET_OS_IPHONE
+#if __has_include(<PassKit/PKDisbursementVoucher.h>)
+#import <PassKit/PKDisbursementVoucher.h>
+#endif
+#if __has_include(<PassKit/PKDisbursementRequest.h>)
+#import <PassKit/PKDisbursementRequest.h>
+#endif
+#if __has_include(<PassKit/PKDisbursementAuthorizationController.h>)
+#import <PassKit/PKDisbursementAuthorizationController.h>
+#endif
+#endif // TARGET_OS_IPHONE || TARGET_OS_OSX

```