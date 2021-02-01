#CoreNFC.framework

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2021-01-08 12:24:47.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2021-01-28 15:13:08.000000000 -0500
@@ -27,7 +27,7 @@
  * @constant    NFCReaderErrorRadioDisabled                                     NFC Radio is disabled.
  * @constant    NFCReaderTransceiveErrorTagConnectionLost                       Connection to the tag is lost.
  * @constant    NFCReaderTransceiveErrorRetryExceeded                           Maximum data transmission retry has reached.
- * @constant    NFCReaderTransceiveErrorTagResponseError                        Tag response is invalid.  Additional error information may be contain in the underlying user info dictionary.
+ * @constant    NFCReaderTransceiveErrorTagResponseError                        Tag response is invalid or tag does not provide a response.  Additional error information may be contain in the underlying user info dictionary.
  * @constant    NFCReaderTransceiveErrorSessionInvalidated                      Session has been previously invalidated.
  * @constant    NFCReaderTransceiveErrorPacketTooLong                           Packet length has exceeded the limit.
  * @constant    NFCReaderTransceiveErrorTagNotConnected                         Tag is not in the connected state.

```