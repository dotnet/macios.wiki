#PassKit.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h
--- /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	2024-05-31 07:19:44
+++ /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementRequest.h	2024-06-21 06:41:58
@@ -12,7 +12,7 @@
 
 @class PKPaymentSummaryItem;
 
-API_AVAILABLE(macos(15.0), ios(17.0)) API_UNAVAILABLE(tvos, watchos)
+API_AVAILABLE(macos(15.0), ios(17.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos)
 @interface PKDisbursementRequest : NSObject
 
 // Identifies the merchant, as previously agreed with Apple. Must match one of the merchant
diff -ruN /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementSummaryItem.h /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementSummaryItem.h
--- /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementSummaryItem.h	2024-05-31 07:19:45
+++ /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKDisbursementSummaryItem.h	2024-06-21 06:41:58
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(15.0), ios(17.0)) API_UNAVAILABLE(tvos, watchos)
+API_AVAILABLE(macos(15.0), ios(17.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos)
 @interface PKDisbursementSummaryItem : PKPaymentSummaryItem
 
 @end
diff -ruN /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKInstantFundsOutFeeSummaryItem.h /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKInstantFundsOutFeeSummaryItem.h
--- /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKInstantFundsOutFeeSummaryItem.h	2024-05-31 07:19:43
+++ /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKInstantFundsOutFeeSummaryItem.h	2024-06-21 06:41:56
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // A summary item representing a fee for an Instant Funds Out transfer.
-API_AVAILABLE(macos(15.0), ios(17.0)) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(macos(15.0), ios(17.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(tvos)
 @interface PKInstantFundsOutFeeSummaryItem : PKPaymentSummaryItem
 
 @end

```