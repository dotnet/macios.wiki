#CoreNFC.framework
https://github.com/dotnet/macios/pull/26118

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2026-04-18 20:49:36
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2026-05-23 15:29:14
@@ -43,6 +43,9 @@
  * @constant    NFCNdefReaderSessionErrorTagUpdateFailure                       NDEF tag write fails.
  * @constant    NFCNdefReaderSessionErrorTagSizeTooSmall                        NDEF tag memory size is too small to store the desired data.
  * @constant    NFCNdefReaderSessionErrorZeroLengthMessage                      NDEF tag does not contain any NDEF message.
+ * @constant    NFCPaymentTagReaderSessionErrorLocationAuthorizationDenied      Location service is denied by user.
+ * @constant    NFCPaymentTagReaderSessionErrorLocationServiceRestricted        Application is not authorized to use location service due to active restriction.
+ * @constant    NFCPaymentTagReaderSessionErrorOnDeviceLocationUnavailable      Location is not produced by on-device hardware (produced by accessory or simulated by software).
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
 typedef NS_ERROR_ENUM(NFCErrorDomain, NFCReaderError) {
@@ -74,6 +77,10 @@
     NFCNdefReaderSessionErrorTagUpdateFailure API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
     NFCNdefReaderSessionErrorTagSizeTooSmall API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
     NFCNdefReaderSessionErrorZeroLengthMessage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    
+    NFCPaymentTagReaderSessionErrorLocationAuthorizationDenied API_AVAILABLE(ios(26.6)) API_UNAVAILABLE(watchos, macos, tvos, visionos) = 500,
+    NFCPaymentTagReaderSessionErrorLocationServiceRestricted API_AVAILABLE(ios(26.6)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCPaymentTagReaderSessionErrorOnDeviceLocationUnavailable API_AVAILABLE(ios(26.6)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
 };
 
 #pragma mark - ISO15693 specific command response error code

```