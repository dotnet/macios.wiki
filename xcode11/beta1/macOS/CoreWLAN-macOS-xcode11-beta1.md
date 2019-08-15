# CoreWLAN.framework
https://github.com/xamarin/xamarin-macios/pull/6779

``` diff
diff -ruN /tmp/70810-24984/CoreWLAN.framework/Headers/CoreWLANTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h
--- /tmp/70810-24984/CoreWLAN.framework/Headers/CoreWLANTypes.h	2019-06-05 16:45:31.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2019-05-23 22:04:04.000000000 -0700
@@ -242,6 +242,15 @@
  * @constant kCWSecurityWPA2Enterprise
  * WPA2 Enterprise authentication.
  *
+ * @constant kCWSecurityWPA3Enterprise
+ * WPA3 Enterprise authentication.
+ *
+ * @constant kCWSecurityWPA3Personal
+ * WPA3 Personal authentication.
+ *
+ * @constant kCWSecurityWPA3Transition
+ * WPA3 Transition (WPA3/WPA2 Personal) authentication.
+ *
  * @constant kCWSecurityUnknown 
  * Unknown security type.
  */
@@ -258,6 +267,9 @@
     kCWSecurityWPAEnterpriseMixed   = 8,
 	kCWSecurityWPA2Enterprise       = 9,
     kCWSecurityEnterprise           = 10,
+	kCWSecurityWPA3Personal         = 11,
+	kCWSecurityWPA3Enterprise       = 12,
+	kCWSecurityWPA3Transition       = 13,
     kCWSecurityUnknown              = NSIntegerMax,
 } NS_ENUM_AVAILABLE_MAC(10_7);
 

```