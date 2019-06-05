#CoreWLAN.framework

``` diff
diff -ruN /tmp/70810-24984/CoreWLAN.framework/Headers/CWConfiguration.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h
--- /tmp/70810-24984/CoreWLAN.framework/Headers/CWConfiguration.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h	2019-05-23 22:04:04.000000000 -0700
@@ -27,8 +27,6 @@
     @private
 	
         NSDictionary    *_info;
-
-    @protected
 	
         NSOrderedSet<CWNetworkProfile *>    *_networkProfiles;
     
diff -ruN /tmp/70810-24984/CoreWLAN.framework/Headers/CWInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h
--- /tmp/70810-24984/CoreWLAN.framework/Headers/CWInterface.h	2019-06-05 16:45:31.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2019-05-23 22:04:04.000000000 -0700
@@ -8,6 +8,7 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreWLAN/CoreWLANTypes.h>
+#import <IOKit/IOKitLib.h>
 
 @class CWNetwork;
 
diff -ruN /tmp/70810-24984/CoreWLAN.framework/Headers/CWNetwork.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h
--- /tmp/70810-24984/CoreWLAN.framework/Headers/CWNetwork.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h	2019-05-23 22:04:04.000000000 -0700
@@ -66,7 +66,7 @@
  * @abstract 
  * The operating channel of the Wi-Fi device.
  */
-@property(readonly, nullable) CWChannel *wlanChannel NS_AVAILABLE_MAC(10_7);
+@property(nullable, readonly) CWChannel *wlanChannel NS_AVAILABLE_MAC(10_7);
 
 /*!
  * @property
diff -ruN /tmp/70810-24984/CoreWLAN.framework/Headers/CWNetworkProfile.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h
--- /tmp/70810-24984/CoreWLAN.framework/Headers/CWNetworkProfile.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2019-05-23 22:04:04.000000000 -0700
@@ -19,6 +19,8 @@
 NS_CLASS_AVAILABLE_MAC(10_7)
 @interface CWNetworkProfile : NSObject <NSCopying, NSMutableCopying, NSSecureCoding> {
     
+@private
+
     NSData          *_ssidData;
     
     NSString        *_ssid;
@@ -31,8 +33,10 @@
     
     BOOL            _hiddenNetwork;
     
-    NSDate          *_lastConnected;
-    
+    NSDate          *_lastAutoJoinAt;
+
+    NSDate          *_lastManualJoinAt;
+
     NSInteger       _captiveNetworkStatus;
     
     BOOL            _wasCaptiveNetwork;
@@ -41,6 +45,8 @@
     
     BOOL            _captiveBypass;
 
+    NSDate          *_captiveSheetTimestamp;
+
     BOOL            _isPasspoint;
     
     NSString        *_domainName;
@@ -72,6 +78,10 @@
     NSString        *_payloadUUID;
     
     NSUInteger      _addedBy;
+    
+    NSDate          *_addedAt;
+
+    NSDate          *_wasHiddenBefore;
 }
 
 /*!
@@ -190,7 +200,7 @@
  * @abstract
  * Set the service set identifier (SSID).
  */
-@property(copy, nullable) NSData *ssidData NS_AVAILABLE_MAC(10_7);
+@property(nullable, copy) NSData *ssidData NS_AVAILABLE_MAC(10_7);
 
 /*!
  * @property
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