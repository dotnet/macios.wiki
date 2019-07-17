#CoreNFC.framework

``` diff
diff -ruN /tmp/17156-27388/CoreNFC.framework/Headers/CoreNFC.apinotes /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes
--- /tmp/17156-27388/CoreNFC.framework/Headers/CoreNFC.apinotes	2019-06-24 23:13:11.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes	2019-07-10 04:55:30.000000000 -0400
@@ -152,6 +152,9 @@
       - Selector: "wellKnowTypeTextPayloadWithString:locale:"
         MethodKind: Class
         SwiftName: "wellKnowTypeTextPayload(string:locale:)"
+      - Selector: "wellKnownTypeTextPayloadWithString:locale:"
+        MethodKind: Class
+        SwiftName: "wellKnownTypeTextPayload(string:locale:)"
   - Name: NFCTagReaderSession
     Methods:
       - Selector: "connectToTag:completionHandler:"
diff -ruN /tmp/17156-27388/CoreNFC.framework/Headers/NFCISO7816Tag.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h
--- /tmp/17156-27388/CoreNFC.framework/Headers/NFCISO7816Tag.h	2019-07-17 15:20:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h	2019-07-12 11:19:39.000000000 -0400
@@ -61,7 +61,9 @@
  * @param p2Parameter       P2 parameter byte
  * @param data              Data to transmit.  Value of Lc field is set according to the data size.
  * @param expectedResponseLength Response data length (Le) in bytes. Valid range is from 1 to 65536 inclusively;
- *                               -1 means no response data field is expected.
+ *                               -1 means no response data field is expected.  Use 256 if you want to send '00' as the short Le field
+ *                               assuming the data field is less than 256 bytes.  Use 65536 if you want to send '0000' as the extended
+ *                               Le field.
  *
  * @discussion  Generates an ISO7816 APDU object.  The Lc value is generated base on the size of the data object; possible value ranges from
  *              1 to 65535 inclusively.  Use @link -initWithData: @link/ in cases where a finer control on the APDU format is required.
@@ -96,7 +98,7 @@
  *              @link NFCReaderErrorSecurityViolation @link/ will be returned from the @link NFCTagReaderSessionDelegate @link/ invalidation
  *              method if the required entitlement is missing or "com.apple.developer.nfc.readersession.iso7816.select-identifiers" does not contain
  *              at least one valid entry.
- *              When the reader discovered a compatible ISO14443 tag it automatically performs a SELECT command (by DF name) using the values provided in
+ *              When the reader discovered a compatible ISO7816 tag it automatically performs a SELECT command (by DF name) using the values provided in
  *              "com.apple.developer.nfc.readersession.iso7816.select-identifiers" in the specified array order.  The tag is
  *              returned from the [NFCTagReaderSessionDelegate readerSession:didDetectTags:] call on the first successful SELECT command.
  *              The initialSelectedAID property returns the application identifier of the selected application.  Tag will not be returned
diff -ruN /tmp/17156-27388/CoreNFC.framework/Headers/NFCNDEFPayload.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h
--- /tmp/17156-27388/CoreNFC.framework/Headers/NFCNDEFPayload.h	2019-07-17 15:20:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h	2019-07-12 11:17:19.000000000 -0400
@@ -90,12 +90,13 @@
 + (_Nullable instancetype)wellKnownTypeURIPayloadWithURL:(NSURL *)url API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
- * @method wellKnowTypeTextPayloadWithString:locale:
+ * @method wellKnownTypeTextPayloadWithString:locale:
  *
  * @param text      Text message.
  * @param locale    NSLocale object.  IANA language code specified by the locale will be saved with the payload.
  */
-+ (_Nullable instancetype)wellKnowTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
++ (_Nullable instancetype)wellKnownTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
++ (_Nullable instancetype)wellKnowTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_UNAVAILABLE(watchos, macos, tvos) API_DEPRECATED_WITH_REPLACEMENT("-wellKnownTypeTextPayloadWithString:locale", ios(13.0, 13.0));
 
 /*!
  * @method      wellKnownTypeURIPayload

```