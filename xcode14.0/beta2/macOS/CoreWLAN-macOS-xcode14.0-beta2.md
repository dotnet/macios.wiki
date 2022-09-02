#CoreWLAN.framework
https://github.com/xamarin/xamarin-macios/pull/15856

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2022-05-31 15:02:37.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2022-06-17 11:25:06.000000000 -0400
@@ -452,6 +452,7 @@
     CWEventTypeLinkQualityDidChange     = 6,
     CWEventTypeModeDidChange            = 7,
     CWEventTypeScanCacheUpdated         = 8,
+    CWEventTypeBtCoexStats              = 9,
     CWEventTypeUnknown                  = NSIntegerMax,
 } NS_ENUM_AVAILABLE_MAC(10_10);
 

```