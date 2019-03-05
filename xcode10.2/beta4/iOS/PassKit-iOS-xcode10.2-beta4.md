# PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/5716

``` diff
diff -ruN /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h
--- /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	2019-02-14 09:30:50.000000000 -0500
+++ /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	2019-02-28 08:35:19.000000000 -0500
@@ -18,8 +18,8 @@
 // PKDisbursementRequest defines an application's request to disburse an amount
 @interface PKDisbursementRequest : NSObject
 
-// An amount is always required unless the requestType is future
-@property (nonatomic, copy, nullable) NSDecimalNumber *amount API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
+// An amount is always required. If the disbursement amount is pending, the amount should be zero
+@property (nonatomic, copy) NSDecimalNumber *amount API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);
 
 // Currency code for this disbursement. The currency code is required unless the requestType is future
 @property (nonatomic, copy, nullable) NSString *currencyCode API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(tvos, watchos, macos);

```