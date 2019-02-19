# PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/5633

``` diff
diff -ruN /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h
--- /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementVoucher.h	2019-02-14 09:30:50.000000000 -0500
@@ -0,0 +1,22 @@
+//
+//  PKDisbursementVoucher.h
+//
+//  Copyright © 2019 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// PKDisbursementVoucher defines information for disbursement
+@interface PKDisbursementVoucher : NSObject
+
+// The data containing information for the disbursement
+@property (nonatomic, copy, readonly) NSData *data API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+// The URL for redeeming the voucher
+@property (nonatomic, copy, readonly) NSURL *redemptionURL API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+
+@end
+
+NS_ASSUME_NONNULL_END

```