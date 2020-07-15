#Intents.framework

``` diff
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	2020-02-29 03:33:49.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	2020-06-06 00:22:54.000000000 -0400
@@ -32,6 +32,7 @@
     INMediaItemTypeStation API_AVAILABLE(ios(13.0), watchos(6.0)),
     INMediaItemTypeMusic API_AVAILABLE(ios(13.0), watchos(6.0)),
     INMediaItemTypeAlgorithmicRadioStation API_AVAILABLE(ios(13.4), watchos(6.2)),
+    INMediaItemTypeNews API_AVAILABLE(ios(13.4.1), watchos(6.2.1)),
 } API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INMediaItemType_h

```