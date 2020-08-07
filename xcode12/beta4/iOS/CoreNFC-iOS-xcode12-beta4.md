#CoreNFC.framework
https://github.com/xamarin/xamarin-macios/pull/9317

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes	2020-07-17 19:07:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes	2020-07-31 03:23:38.000000000 -0400
@@ -205,9 +205,9 @@
     SwiftPrivate: true
 
 Tags:
-  - Name: VASMode
+  - Name: NFCVASMode
     SwiftName: NFCVASCommandConfiguration.Mode
-  - Name: VASErrorCode
+  - Name: NFCVASErrorCode
     SwiftName: NFCVASResponse.ErrorCode
   - Name: NFCPollingOption
     SwiftName: NFCTagReaderSession.PollingOption
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2020-07-17 21:40:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2020-07-31 13:10:28.000000000 -0400
@@ -22,7 +22,7 @@
     NFCISO15693RequestFlagSelect API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)              = (1 << 4),
     NFCISO15693RequestFlagAddress API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)             = (1 << 5),
     NFCISO15693RequestFlagOption API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)              = (1 << 6),
-    NFCISO15693RequestFlagCommandSpecificBit8 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos) = (1 << 7),
+    NFCISO15693RequestFlagCommandSpecificBit8 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos) = (1 << 7),
     
     RequestFlagDualSubCarriers API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagDualSubCarriers", ios(11.0, 14.0))    = NFCISO15693RequestFlagDualSubCarriers,
     RequestFlagHighDataRate API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagHighDataRate", ios(11.0,14.0))           = NFCISO15693RequestFlagHighDataRate,
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2020-07-17 21:42:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2020-07-31 13:12:26.000000000 -0400
@@ -27,7 +27,7 @@
     
     VASModeURLOnly API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeURLOnly", ios(13.0, 14.0))    = NFCVASModeURLOnly,
     VASModeNormal API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeNormal", ios(13.0, 14.0))      = NFCVASModeNormal,
-} API_AVAILABLE(ios(14.0));
+} API_AVAILABLE(ios(13.0));
 
 typedef NFCVASMode VASMode API_DEPRECATED_WITH_REPLACEMENT("NFCVASMode", ios(13.0, 14.0));
 
@@ -92,7 +92,7 @@
     VASErrorCodeUserIntervention API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUserIntervention", ios(13.0, 14.0))                            = NFCVASErrorCodeUserIntervention,
     VASErrorCodeIncorrectData API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeIncorrectData", ios(13.0, 14.0))                                  = NFCVASErrorCodeIncorrectData,
     VASErrorCodeUnsupportedApplicationVersion API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUnsupportedApplicationVersion", ios(13.0, 14.0))  = NFCVASErrorCodeUnsupportedApplicationVersion,
-} API_AVAILABLE(ios(14.0));
+} API_AVAILABLE(ios(13.0));
 
 typedef NFCVASErrorCode VASErrorCode API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCode", ios(13.0, 14.0));
 

```