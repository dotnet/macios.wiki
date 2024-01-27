#CoreNFC.framework

``` diff
diff -ruN /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h
--- /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h	2023-11-12 02:50:39
+++ /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h	2024-01-13 01:54:05
@@ -23,9 +23,12 @@
     NFCFeliCaPollingRequestCodeSystemCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                 = 1,
     NFCFeliCaPollingRequestCodeCommunicationPerformance API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)   = 2,
     
-    PollingRequestCodeNoRequest API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeNoRequest", ios(13.0, 14.0))                                = NFCFeliCaPollingRequestCodeNoRequest,
-    PollingRequestCodeSystemCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeSystemCode", ios(13.0, 14.0))                              = NFCFeliCaPollingRequestCodeSystemCode,
-    PollingRequestCodeCommunicationPerformance API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeCommunicationPerformance", ios(13.0, 14.0))  = NFCFeliCaPollingRequestCodeCommunicationPerformance,
+    PollingRequestCodeNoRequest API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeNoRequest", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingRequestCodeNoRequest,
+    PollingRequestCodeSystemCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeSystemCode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingRequestCodeSystemCode,
+    PollingRequestCodeCommunicationPerformance API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeCommunicationPerformance", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingRequestCodeCommunicationPerformance,
 } API_AVAILABLE(ios(14.0));
 
 typedef NFCFeliCaPollingRequestCode PollingRequestCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCode", ios(13.0, 14.0));
@@ -39,11 +42,16 @@
     NFCFeliCaPollingTimeSlotMax8 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 7,
     NFCFeliCaPollingTimeSlotMax16 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) = 15,
     
-    PollingTimeSlotMax1 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax1", ios(13.0, 14.0))    = NFCFeliCaPollingTimeSlotMax1,
-    PollingTimeSlotMax2 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax2", ios(13.0, 14.0))    = NFCFeliCaPollingTimeSlotMax2,
-    PollingTimeSlotMax4 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax4", ios(13.0, 14.0))    = NFCFeliCaPollingTimeSlotMax4,
-    PollingTimeSlotMax8 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax18", ios(13.0, 14.0))   = NFCFeliCaPollingTimeSlotMax8,
-    PollingTimeSlotMax16 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax16", ios(13.0, 14.0))  = NFCFeliCaPollingTimeSlotMax16,
+    PollingTimeSlotMax1 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax1", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingTimeSlotMax1,
+    PollingTimeSlotMax2 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax2", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingTimeSlotMax2,
+    PollingTimeSlotMax4 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax4", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingTimeSlotMax4,
+    PollingTimeSlotMax8 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax18", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingTimeSlotMax8,
+    PollingTimeSlotMax16 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax16", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaPollingTimeSlotMax16,
 } API_AVAILABLE(ios(14.0));
 
 typedef NFCFeliCaPollingTimeSlot PollingTimeSlot API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlot", ios(13.0, 14.0));
@@ -55,11 +63,13 @@
     NFCFeliCaEncryptionIdAES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)       = 0x4F,
     NFCFeliCaEncryptionIdAES_DES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)   = 0x41,
     
-    EncryptionIdAES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES", ios(13.0, 14.0))            = NFCFeliCaEncryptionIdAES,
-    EncryptionIdAES_DES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES_DES", ios(13.0, 14.0))    = NFCFeliCaEncryptionIdAES_DES,
+    EncryptionIdAES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaEncryptionIdAES,
+    EncryptionIdAES_DES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES_DES", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCFeliCaEncryptionIdAES_DES,
 };
 
-typedef NFCFeliCaEncryptionId EncryptionId API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionId", ios(13.0, 14.0));
+typedef NFCFeliCaEncryptionId EncryptionId API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionId", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @protocol NFCFeliCaTag
diff -ruN /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h
--- /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2023-11-12 10:39:47
+++ /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2024-01-13 01:40:37
@@ -24,12 +24,18 @@
     NFCISO15693RequestFlagOption API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)              = (1 << 6),
     NFCISO15693RequestFlagCommandSpecificBit8 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos) = (1 << 7),
     
-    RequestFlagDualSubCarriers API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagDualSubCarriers", ios(11.0, 14.0))    = NFCISO15693RequestFlagDualSubCarriers,
-    RequestFlagHighDataRate API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagHighDataRate", ios(11.0,14.0))           = NFCISO15693RequestFlagHighDataRate,
-    RequestFlagProtocolExtension API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagProtocolExtension", ios(11.0,14.0)) = NFCISO15693RequestFlagProtocolExtension,
-    RequestFlagSelect API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagSelect", ios(11.0,14.0))                       = NFCISO15693RequestFlagSelect,
-    RequestFlagAddress API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagAddress", ios(11.0,14.0))                     = NFCISO15693RequestFlagAddress,
-    RequestFlagOption API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagOption", ios(11.0,14.0))                       = NFCISO15693RequestFlagOption
+    RequestFlagDualSubCarriers API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagDualSubCarriers", ios(11.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos) 
+        = NFCISO15693RequestFlagDualSubCarriers,
+    RequestFlagHighDataRate API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagHighDataRate", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCISO15693RequestFlagHighDataRate,
+    RequestFlagProtocolExtension API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagProtocolExtension", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos) 
+        = NFCISO15693RequestFlagProtocolExtension,
+    RequestFlagSelect API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagSelect", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCISO15693RequestFlagSelect,
+    RequestFlagAddress API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagAddress", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCISO15693RequestFlagAddress,
+    RequestFlagOption API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagOption", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCISO15693RequestFlagOption
 
 } API_AVAILABLE(ios(14.0));
 
diff -ruN /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h
--- /Applications/Xcode_15.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2023-11-12 10:36:47
+++ /Applications/Xcode_15.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2024-01-13 01:54:05
@@ -25,11 +25,13 @@
     NFCVASModeURLOnly API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)    = 0,
     NFCVASModeNormal API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 1,
     
-    VASModeURLOnly API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeURLOnly", ios(13.0, 14.0))    = NFCVASModeURLOnly,
-    VASModeNormal API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeNormal", ios(13.0, 14.0))      = NFCVASModeNormal,
+    VASModeURLOnly API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeURLOnly", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASModeURLOnly,
+    VASModeNormal API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeNormal", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASModeNormal,
 } API_AVAILABLE(ios(13.0));
 
-typedef NFCVASMode VASMode API_DEPRECATED_WITH_REPLACEMENT("NFCVASMode", ios(13.0, 14.0));
+typedef NFCVASMode VASMode API_DEPRECATED_WITH_REPLACEMENT("NFCVASMode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @class NFCVASCommandConfiguration
@@ -84,17 +86,25 @@
     NFCVASErrorCodeIncorrectData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                  = 0x6A80,
     NFCVASErrorCodeUnsupportedApplicationVersion API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 0x6340,
     
-    VASErrorCodeSuccess API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeSuccess", ios(13.0, 14.0))                                              = NFCVASErrorCodeSuccess,
-    VASErrorCodeDataNotFound API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotFound", ios(13.0, 14.0))                                    = NFCVASErrorCodeDataNotFound,
-    VASErrorCodeDataNotActivated API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotActivated", ios(13.0, 14.0))                            = NFCVASErrorCodeDataNotActivated,
-    VASErrorCodeWrongParameters API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongParameters", ios(13.0, 14.0))                              = NFCVASErrorCodeWrongParameters,
-    VASErrorCodeWrongLCField API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongLCField", ios(13.0, 14.0))                                    = NFCVASErrorCodeWrongLCField,
-    VASErrorCodeUserIntervention API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUserIntervention", ios(13.0, 14.0))                            = NFCVASErrorCodeUserIntervention,
-    VASErrorCodeIncorrectData API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeIncorrectData", ios(13.0, 14.0))                                  = NFCVASErrorCodeIncorrectData,
-    VASErrorCodeUnsupportedApplicationVersion API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUnsupportedApplicationVersion", ios(13.0, 14.0))  = NFCVASErrorCodeUnsupportedApplicationVersion,
+    VASErrorCodeSuccess API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeSuccess", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeSuccess,
+    VASErrorCodeDataNotFound API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotFound", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeDataNotFound,
+    VASErrorCodeDataNotActivated API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotActivated", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeDataNotActivated,
+    VASErrorCodeWrongParameters API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongParameters", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeWrongParameters,
+    VASErrorCodeWrongLCField API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongLCField", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeWrongLCField,
+    VASErrorCodeUserIntervention API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUserIntervention", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeUserIntervention,
+    VASErrorCodeIncorrectData API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeIncorrectData", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeIncorrectData,
+    VASErrorCodeUnsupportedApplicationVersion API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUnsupportedApplicationVersion", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+        = NFCVASErrorCodeUnsupportedApplicationVersion,
 } API_AVAILABLE(ios(13.0));
 
-typedef NFCVASErrorCode VASErrorCode API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCode", ios(13.0, 14.0));
+typedef NFCVASErrorCode VASErrorCode API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @class NFCVASResponse

```