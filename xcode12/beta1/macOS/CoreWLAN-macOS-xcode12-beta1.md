# CoreWLAN.framework
https://github.com/xamarin/xamarin-macios/pull/9156

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h	2020-02-29 02:14:06.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h	2020-06-06 06:11:19.000000000 -0400
@@ -218,7 +218,8 @@
  * @abstract
  * Set the preference to require an administrator password to change networks.
  */
-@property BOOL requireAdministratorForIBSSMode NS_AVAILABLE_MAC(10_7);
+@property BOOL requireAdministratorForIBSSMode NS_DEPRECATED_MAC(10_7, 10_16);
+
 
 /*!
  * @property
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2020-02-29 02:14:05.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2020-06-06 06:11:18.000000000 -0400
@@ -657,7 +657,8 @@
  * @abstract
  * Creates a computer-to-computer (IBSS) network.
  */
-- (BOOL)startIBSSModeWithSSID:(NSData *)ssidData security:(CWIBSSModeSecurity)security channel:(NSUInteger)channel password:(nullable NSString *)password error:(out NSError **)error NS_AVAILABLE_MAC(10_7);
+- (BOOL)startIBSSModeWithSSID:(NSData *)ssidData security:(CWIBSSModeSecurity)security channel:(NSUInteger)channel password:(nullable NSString *)password error:(out NSError **)error NS_DEPRECATED_MAC(10_7, 10_16);
+
 
 /*! @functiongroup Committing a Wi-Fi Configuration */
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2020-02-29 02:14:06.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2020-06-06 06:11:18.000000000 -0400
@@ -82,6 +82,10 @@
     NSDate          *_addedAt;
 
     NSDate          *_wasHiddenBefore;
+    
+    NSDate          *_userPreferredOrderTimestamp;
+    
+    NSDate          *_updatedAt;
 }
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2020-02-29 02:14:06.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2020-06-06 06:11:19.000000000 -0400
@@ -292,7 +292,7 @@
 	kCWIBSSModeSecurityNone         = 0,
 	kCWIBSSModeSecurityWEP40		= 1,
 	kCWIBSSModeSecurityWEP104       = 2,
-} NS_ENUM_AVAILABLE_MAC(10_7);
+} NS_ENUM_DEPRECATED_MAC(10_7, 10_16);
 
 /*!
  * @typedef CWChannelWidth
@@ -414,9 +414,6 @@
  * @constant CWEventTypeCountryCodeDidChange
  * Posted when the adopted country code of any Wi-Fi interface changes.
  *
- * @constant CWEventTypeVirtualInterfaceStateChanged
- * Posted when any state of any Wi-Fi virtual interface changes.
- *
  * @constant CWEventTypeLinkDidChange 
  * Posted when the link state for any Wi-Fi interface changes.
  *
@@ -429,9 +426,6 @@
  * @constant CWEventTypeScanCacheUpdated
  * Posted when the scan cache of any Wi-Fi interface is updated with new scan results.
  *
- * @constant CWEventTypeRangingEvent
- * Posted when WiFi ranging measurement completed.
- *
  * @constant CWEventTypeUnknown
  * Unknown event type.
  */
@@ -446,8 +440,6 @@
     CWEventTypeLinkQualityDidChange     = 6,
     CWEventTypeModeDidChange            = 7,
     CWEventTypeScanCacheUpdated         = 8,
-    CWEventTypeVirtualInterfaceStateChanged = 9,
-    CWEventTypeRangingReportEvent       = 10,
     CWEventTypeUnknown                  = NSIntegerMax,
 } NS_ENUM_AVAILABLE_MAC(10_10);
 

```