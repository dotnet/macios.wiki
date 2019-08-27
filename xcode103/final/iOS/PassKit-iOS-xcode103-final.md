#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/6851

``` diff
diff -ruN /tmp/26336-25243/PassKit.framework/Headers/PKAddPaymentPassViewController.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h
--- /tmp/26336-25243/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2019-07-22 14:16:33.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKAddPaymentPassViewController.h	2019-07-11 10:28:29.000000000 -0500
@@ -58,6 +58,10 @@
  */
 @property (nonatomic, copy, nullable) PKPaymentNetwork paymentNetwork;
 
+/* Filters introduction page to a specific set of images - does not function as a restriction.
+ */
+@property (nonatomic, copy) NSSet<NSString *> *productIdentifiers API_AVAILABLE(ios(12.3));
+
 @property (nonatomic, assign) BOOL requiresFelicaSecureElement API_AVAILABLE(ios(10.1));
 
 @end

```