#PassKit.framework
https://github.com/dotnet/macios/pull/26438

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2026-07-11 06:35:48
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2026-08-04 06:50:13
@@ -59,6 +59,9 @@
 extern PKPaymentNetwork const PKPaymentNetworkVerve API_AVAILABLE(macos(27.0), ios(27.0), watchos(27.0));
 extern PKPaymentNetwork const PKPaymentNetworkHumo API_AVAILABLE(macos(27.0), ios(27.0), watchos(27.0));
 extern PKPaymentNetwork const PKPaymentNetworkUzCard API_AVAILABLE(macos(27.0), ios(27.0), watchos(27.0));
+extern PKPaymentNetwork const PKPaymentNetworkPayPak API_AVAILABLE(macos(27.0), ios(27.0), watchos(27.0));
+extern PKPaymentNetwork const PKPaymentNetworkMaal API_AVAILABLE(macos(27.0), ios(27.0), watchos(27.0));
+extern PKPaymentNetwork const PKPaymentNetworkElcard API_AVAILABLE(macos(27.0), ios(27.0), watchos(27.0));
 
 typedef NSString * PKContactField NS_STRING_ENUM;
 extern PKContactField const PKContactFieldPostalAddress API_AVAILABLE(macos(11.0), ios(11.0), watchos(4.0));

```