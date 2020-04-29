#Intents.framework
## Alex

``` diff
diff -ruN /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h
--- /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	2020-04-06 20:16:50.000000000 -0400
+++ /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	2020-04-25 13:50:41.000000000 -0400
@@ -32,6 +32,7 @@
     INMediaItemTypeStation API_AVAILABLE(ios(13.0), watchos(6.0)),
     INMediaItemTypeMusic API_AVAILABLE(ios(13.0), watchos(6.0)),
     INMediaItemTypeAlgorithmicRadioStation API_AVAILABLE(ios(13.4), watchos(6.2)),
+    INMediaItemTypeNews API_AVAILABLE(ios(13.4.1), watchos(6.2.1)),
 } API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INMediaItemType_h

```