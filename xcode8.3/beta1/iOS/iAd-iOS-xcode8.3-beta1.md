#iAd.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h	2016-09-30 01:23:01.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h	2017-01-17 02:52:32.000000000 -0500
@@ -78,7 +78,10 @@
 #if __IPHONE_9_3 <= __IPHONE_OS_VERSION_MAX_ALLOWED
     ADErrorAssetLoadFailure = 8,
 #endif
-
+#if __IPHONE_10_3 <= __IPHONE_OS_VERSION_MAX_ALLOWED
+    ADErrorAdResponseValidateFailure = 9,
+    ADErrorAdAssetLoadPending = 10
+#endif
 } NS_ENUM_DEPRECATED_IOS(4_0, 10_0);
 
 /*!

```