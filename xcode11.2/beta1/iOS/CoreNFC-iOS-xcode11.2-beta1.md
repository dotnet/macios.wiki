#CoreNFC.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h	2019-09-19 11:05:12.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h	2019-09-27 07:00:51.000000000 -0400
@@ -64,7 +64,7 @@
 /*!
  * @method sendMiFareCommand:completionHandler:
  *
- * @param command           The complete MiFare command.  The CRC bytes shall be included for MiFare UltraLight commands.
+ * @param command           The complete MiFare command.  CRC bytes are calculated and inserted automatically to the provided packet data frame.
  * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds. A @link NFCErrorDomain @link/ error
  *                          is returned when there is a communication issue with the tag. Successfully read data blocks will be returned from the NSData object.
  *
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2019-09-19 11:07:13.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2019-09-27 07:00:51.000000000 -0400
@@ -26,7 +26,7 @@
 /*!
  * @enum VASMode
  *
- * @constant VASModeURLOnly     URL VAS protocol only.
+ * @constant VASModeURLOnly     Reserved.
  * @constant VASModeNormal      Full VAS protocol.
  */
 typedef NS_ENUM(NSInteger, VASMode) {

```