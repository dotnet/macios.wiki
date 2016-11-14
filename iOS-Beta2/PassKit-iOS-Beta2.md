#PassKit.framework

``` diff
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2016-10-24 06:10:30.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKConstants.h	2016-11-08 09:33:27.000000000 +0100
@@ -50,7 +50,8 @@
     PKPaymentButtonTypePlain = 0,
     PKPaymentButtonTypeBuy,
     PKPaymentButtonTypeSetUp NS_ENUM_AVAILABLE_IOS(9_0),
-    PKPaymentButtonTypeInStore NS_ENUM_AVAILABLE_IOS(10_0)
+    PKPaymentButtonTypeInStore NS_ENUM_AVAILABLE_IOS(10_0),
+    PKPaymentButtonTypeDonate NS_ENUM_AVAILABLE_IOS(10_2)
 } NS_ENUM_AVAILABLE_IOS(8_3);
 
 #endif // PKCONSTANTS_H

```