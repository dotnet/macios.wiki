#StoreKit.framework
https://github.com/xamarin/xamarin-macios/pull/14325

``` diff
diff -ruN /Applications/Xcode_13.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKANError.h /Applications/Xcode_13.3.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKANError.h
--- /Applications/Xcode_13.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKANError.h	2022-02-04 13:46:10.000000000 -0500
+++ /Applications/Xcode_13.3.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKANError.h	2022-02-17 16:56:58.000000000 -0500
@@ -21,7 +21,10 @@
     SKANErrorImpressionNotFound             = 4,
     SKANErrorInvalidCampaignId              = 5,
     SKANErrorInvalidConversionValue         = 6,
-    SKANErrorUnknown                        = 7,
+    SKANErrorInvalidSourceAppId             = 7,
+    SKANErrorInvalidAdvertisedAppId         = 8,
+    SKANErrorInvalidVersion                 = 9,
+    SKANErrorUnknown                        = 10,
 } API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(macos,watchos) __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END

```