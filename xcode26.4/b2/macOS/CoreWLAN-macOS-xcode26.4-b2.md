#CoreWlan.framework
https://github.com/dotnet/macios/pull/24995

``` diff
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2025-11-15 03:24:24
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2026-02-16 06:17:45
@@ -191,6 +191,7 @@
 	kCWPHYMode11n		= 4,
     kCWPHYMode11ac      = 5,
     kCWPHYMode11ax      = 6,
+	kCWPHYMode11be		= 7,
 } NS_ENUM_AVAILABLE_MAC(10_7);
 
 /*!

```