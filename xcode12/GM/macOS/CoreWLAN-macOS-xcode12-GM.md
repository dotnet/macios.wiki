#CoreWLAN.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h	2020-08-13 13:17:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWConfiguration.h	2020-08-10 13:40:08.000000000 -0400
@@ -218,8 +218,7 @@
  * @abstract
  * Set the preference to require an administrator password to change networks.
  */
-@property BOOL requireAdministratorForIBSSMode NS_DEPRECATED_MAC(10_7, 11_0);
-
+@property BOOL requireAdministratorForIBSSMode NS_AVAILABLE_MAC(10_7);
 
 /*!
  * @property
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2020-08-13 13:17:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2020-08-10 13:40:08.000000000 -0400
@@ -657,8 +657,7 @@
  * @abstract
  * Creates a computer-to-computer (IBSS) network.
  */
-- (BOOL)startIBSSModeWithSSID:(NSData *)ssidData security:(CWIBSSModeSecurity)security channel:(NSUInteger)channel password:(nullable NSString *)password error:(out NSError **)error NS_DEPRECATED_MAC(10_7, 11_0);
-
+- (BOOL)startIBSSModeWithSSID:(NSData *)ssidData security:(CWIBSSModeSecurity)security channel:(NSUInteger)channel password:(nullable NSString *)password error:(out NSError **)error NS_AVAILABLE_MAC(10_7);
 
 /*! @functiongroup Committing a Wi-Fi Configuration */
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2020-08-13 13:17:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2020-08-10 13:40:08.000000000 -0400
@@ -82,10 +82,6 @@
     NSDate          *_addedAt;
 
     NSDate          *_wasHiddenBefore;
-    
-    NSDate          *_userPreferredOrderTimestamp;
-    
-    NSDate          *_updatedAt;
 }
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2020-08-13 13:17:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANTypes.h	2020-08-10 13:40:08.000000000 -0400
@@ -292,7 +292,7 @@
 	kCWIBSSModeSecurityNone         = 0,
 	kCWIBSSModeSecurityWEP40		= 1,
 	kCWIBSSModeSecurityWEP104       = 2,
-} NS_ENUM_DEPRECATED_MAC(10_7, 11_0);
+} NS_ENUM_AVAILABLE_MAC(10_7);
 
 /*!
  * @typedef CWChannelWidth
@@ -414,6 +414,9 @@
  * @constant CWEventTypeCountryCodeDidChange
  * Posted when the adopted country code of any Wi-Fi interface changes.
  *
+ * @constant CWEventTypeVirtualInterfaceStateChanged
+ * Posted when any state of any Wi-Fi virtual interface changes.
+ *
  * @constant CWEventTypeLinkDidChange 
  * Posted when the link state for any Wi-Fi interface changes.
  *
@@ -426,6 +429,9 @@
  * @constant CWEventTypeScanCacheUpdated
  * Posted when the scan cache of any Wi-Fi interface is updated with new scan results.
  *
+ * @constant CWEventTypeRangingEvent
+ * Posted when WiFi ranging measurement completed.
+ *
  * @constant CWEventTypeUnknown
  * Unknown event type.
  */
@@ -440,6 +446,8 @@
     CWEventTypeLinkQualityDidChange     = 6,
     CWEventTypeModeDidChange            = 7,
     CWEventTypeScanCacheUpdated         = 8,
+    CWEventTypeVirtualInterfaceStateChanged = 9,
+    CWEventTypeRangingReportEvent       = 10,
     CWEventTypeUnknown                  = NSIntegerMax,
 } NS_ENUM_AVAILABLE_MAC(10_10);
 

```