#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/4423

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2018-03-14 03:31:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2018-05-31 01:41:15.000000000 -0700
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

```