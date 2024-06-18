#CoreNFC.framework

``` diff
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2024-04-13 20:17:22
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2024-05-30 02:27:54
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 extern NSErrorDomain const NFCErrorDomain;
 
 /*!
@@ -33,7 +33,7 @@
  * @constant    NFCReaderTransceiveErrorTagNotConnected                         Tag is not in the connected state.
  * @constant    NFCReaderSessionInvalidationErrorUserCanceled                   Session is invalidated by the user.
  * @constant    NFCReaderSessionInvalidationErrorSessionTimeout                 Session is timed out.
- * @constant    NFCReaderSessionInvalidationErrorSessionTerminatedUnexpectedly  Session is terminated unexpectly.
+ * @constant    NFCReaderSessionInvalidationErrorSessionTerminatedUnexpectedly  Session is terminated unexpectedly.
  * @constant    NFCReaderSessionInvalidationErrorSystemIsBusy                   Core NFC is temporary unavailable due to system resource constraints.
  * @constant    NFCReaderSessionInvalidationErrorFirstNDEFTagRead               Session is terminated after the 1st NDEF tag is read.
  * @constant    NFCTagCommandConfigurationErrorInvalidParameters
@@ -44,32 +44,32 @@
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
 typedef NS_ERROR_ENUM(NFCErrorDomain, NFCReaderError) {
-    NFCReaderErrorUnsupportedFeature API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)                             = 1,
-    NFCReaderErrorSecurityViolation API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderErrorInvalidParameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderErrorInvalidParameterLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderErrorParameterOutOfBound API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderErrorRadioDisabled API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderErrorUnsupportedFeature API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                             = 1,
+    NFCReaderErrorSecurityViolation API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderErrorInvalidParameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderErrorInvalidParameterLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderErrorParameterOutOfBound API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderErrorRadioDisabled API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
 
-    NFCReaderTransceiveErrorTagConnectionLost API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)                    = 100,
-    NFCReaderTransceiveErrorRetryExceeded API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderTransceiveErrorTagResponseError API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderTransceiveErrorSessionInvalidated API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderTransceiveErrorTagNotConnected API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderTransceiveErrorPacketTooLong API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderTransceiveErrorTagConnectionLost API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                    = 100,
+    NFCReaderTransceiveErrorRetryExceeded API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderTransceiveErrorTagResponseError API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderTransceiveErrorSessionInvalidated API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderTransceiveErrorTagNotConnected API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderTransceiveErrorPacketTooLong API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
 
-    NFCReaderSessionInvalidationErrorUserCanceled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)                = 200,
-    NFCReaderSessionInvalidationErrorSessionTimeout API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderSessionInvalidationErrorSessionTerminatedUnexpectedly API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderSessionInvalidationErrorSystemIsBusy API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCReaderSessionInvalidationErrorFirstNDEFTagRead API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderSessionInvalidationErrorUserCanceled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                = 200,
+    NFCReaderSessionInvalidationErrorSessionTimeout API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderSessionInvalidationErrorSessionTerminatedUnexpectedly API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderSessionInvalidationErrorSystemIsBusy API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCReaderSessionInvalidationErrorFirstNDEFTagRead API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
 
-    NFCTagCommandConfigurationErrorInvalidParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)             = 300,
+    NFCTagCommandConfigurationErrorInvalidParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)             = 300,
 
-    NFCNdefReaderSessionErrorTagNotWritable API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                      = 400 ,
-    NFCNdefReaderSessionErrorTagUpdateFailure API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCNdefReaderSessionErrorTagSizeTooSmall API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
-    NFCNdefReaderSessionErrorZeroLengthMessage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCNdefReaderSessionErrorTagNotWritable API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                      = 400 ,
+    NFCNdefReaderSessionErrorTagUpdateFailure API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCNdefReaderSessionErrorTagSizeTooSmall API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
+    NFCNdefReaderSessionErrorZeroLengthMessage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos),
 };
 
 #pragma mark - ISO15693 specific command response error code
@@ -78,13 +78,13 @@
  *  Key in NSError userInfo dictionary.  The corresponding value is the NSUInteger error code from tag's response.
  *  Refer to ISO15693 specification for the error code values.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 extern NSString * const NFCISO15693TagResponseErrorKey;
 
 /*!
  *  Key in NSError userInfo dictionary.  Presence of this key indicates the received response packet length is invalid.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 extern NSString * const NFCTagResponseUnexpectedLengthErrorKey;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h	2024-04-13 20:17:22
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h	2024-05-30 10:09:21
@@ -19,57 +19,57 @@
  * @discussion Request code parameter for the polling command
  */
 typedef NS_ENUM(NSInteger, NFCFeliCaPollingRequestCode) {
-    NFCFeliCaPollingRequestCodeNoRequest API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                  = 0,
-    NFCFeliCaPollingRequestCodeSystemCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                 = 1,
-    NFCFeliCaPollingRequestCodeCommunicationPerformance API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)   = 2,
+    NFCFeliCaPollingRequestCodeNoRequest API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                  = 0,
+    NFCFeliCaPollingRequestCodeSystemCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                 = 1,
+    NFCFeliCaPollingRequestCodeCommunicationPerformance API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)   = 2,
     
-    PollingRequestCodeNoRequest API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeNoRequest", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingRequestCodeNoRequest API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeNoRequest", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingRequestCodeNoRequest,
-    PollingRequestCodeSystemCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeSystemCode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingRequestCodeSystemCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeSystemCode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingRequestCodeSystemCode,
-    PollingRequestCodeCommunicationPerformance API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeCommunicationPerformance", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingRequestCodeCommunicationPerformance API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeCommunicationPerformance", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingRequestCodeCommunicationPerformance,
-} API_AVAILABLE(ios(14.0));
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
-typedef NFCFeliCaPollingRequestCode PollingRequestCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCode", ios(13.0, 14.0));
+typedef NFCFeliCaPollingRequestCode PollingRequestCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 /*!
  * @discussion Time slot parameter for the polling command
  */
 typedef NS_ENUM(NSInteger, NFCFeliCaPollingTimeSlot) {
-    NFCFeliCaPollingTimeSlotMax1 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 0,
-    NFCFeliCaPollingTimeSlotMax2 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 1,
-    NFCFeliCaPollingTimeSlotMax4 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 3,
-    NFCFeliCaPollingTimeSlotMax8 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 7,
-    NFCFeliCaPollingTimeSlotMax16 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) = 15,
+    NFCFeliCaPollingTimeSlotMax1 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)  = 0,
+    NFCFeliCaPollingTimeSlotMax2 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)  = 1,
+    NFCFeliCaPollingTimeSlotMax4 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)  = 3,
+    NFCFeliCaPollingTimeSlotMax8 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)  = 7,
+    NFCFeliCaPollingTimeSlotMax16 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) = 15,
     
-    PollingTimeSlotMax1 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax1", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingTimeSlotMax1 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax1", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingTimeSlotMax1,
-    PollingTimeSlotMax2 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax2", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingTimeSlotMax2 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax2", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingTimeSlotMax2,
-    PollingTimeSlotMax4 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax4", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingTimeSlotMax4 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax4", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingTimeSlotMax4,
-    PollingTimeSlotMax8 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax18", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingTimeSlotMax8 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax18", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingTimeSlotMax8,
-    PollingTimeSlotMax16 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax16", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    PollingTimeSlotMax16 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax16", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaPollingTimeSlotMax16,
-} API_AVAILABLE(ios(14.0));
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
-typedef NFCFeliCaPollingTimeSlot PollingTimeSlot API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlot", ios(13.0, 14.0));
+typedef NFCFeliCaPollingTimeSlot PollingTimeSlot API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlot", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion Encryption Identifier parameter in response of Request Service V2
  */
 typedef NS_ENUM(NSInteger, NFCFeliCaEncryptionId) {
-    NFCFeliCaEncryptionIdAES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)       = 0x4F,
-    NFCFeliCaEncryptionIdAES_DES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)   = 0x41,
+    NFCFeliCaEncryptionIdAES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)       = 0x4F,
+    NFCFeliCaEncryptionIdAES_DES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)   = 0x41,
     
-    EncryptionIdAES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    EncryptionIdAES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaEncryptionIdAES,
-    EncryptionIdAES_DES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES_DES", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    EncryptionIdAES_DES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES_DES", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCFeliCaEncryptionIdAES_DES,
-};
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
-typedef NFCFeliCaEncryptionId EncryptionId API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionId", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+typedef NFCFeliCaEncryptionId EncryptionId API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionId", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @protocol NFCFeliCaTag
@@ -90,7 +90,7 @@
  *              to the NFCTagReaderSessionDelegate if no matching system is found based on entries listed in the Info.plist.
  *              Tag must be in the connected state for NFCNDEFTag protocol properties and methods to work correctly.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCFeliCaTag <NFCTag, NFCNDEFTag>
 
 @required
@@ -100,13 +100,13 @@
  *                              This will match one of the entries in the "com.apple.developer.nfc.readersession.felica.systemcodes"
  *                              in the Info.plist.
  */
-@property (nonatomic, retain, readonly) NSData *currentSystemCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, retain, readonly) NSData *currentSystemCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property currentIDm         Manufacturer ID of the currently selected system.  Value is updated on each Polling command execution.
  *                              It will be empty if system selection fails.
  */
-@property (nonatomic, retain, readonly) NSData *currentIDm API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, retain, readonly) NSData *currentIDm API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 #pragma mark - Helper functions
 
@@ -119,7 +119,7 @@
  * @method pollingWithSystemCode:requestCode:timeSlot:completionHandler:
  *
  * @param systemCode        Designation of System Code.  Wildcard value (0xFF) in the upper or the lower byte is not supported.
- * @param requestCode       Designation of Requset Data output.
+ * @param requestCode       Designation of Request Data output.
  * @param timeSlot          Maximum number of slots possible to respond.
  * @param completionHandler Completion handler called when the operation is completed.  error is nil if the contactless transceive operation
  *                          succeeds, else all other return values shall be ignored.  Non-zero length requestData is return when
@@ -134,7 +134,7 @@
 - (void)pollingWithSystemCode:(NSData *)systemCode
                   requestCode:(NFCFeliCaPollingRequestCode)requestCode
                      timeSlot:(NFCFeliCaPollingTimeSlot)timeSlot
-            completionHandler:(void(^)(NSData *pmm, NSData *requestData, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+            completionHandler:(void(^)(NSData *pmm, NSData *requestData, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method requestServiceWithNodeCodeList:completionHandler:
@@ -148,7 +148,7 @@
  * @discussion              Request Service command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
 - (void)requestServiceWithNodeCodeList:(NSArray<NSData *> *)nodeCodeList
-                     completionHandler:(void(^)(NSArray<NSData *> *nodeKeyVersionList, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                     completionHandler:(void(^)(NSArray<NSData *> *nodeKeyVersionList, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method requestResponseWithCompletionHandler:
@@ -158,7 +158,7 @@
  *
  * @discussion              Request Response command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
-- (void)requestResponseWithCompletionHandler:(void(^)(NSInteger mode, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)requestResponseWithCompletionHandler:(void(^)(NSInteger mode, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 
 /*!
@@ -171,11 +171,11 @@
  *                          else all other return values shall be ignored.  Valid read data blocks (block length of 16 bytes)
  *                          are returned in NSArray of NSData objects when Status Flag 1 equals zero.
  *
- * @discussion              Read Without Encrypton command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
+ * @discussion              Read Without Encryption command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
 - (void)readWithoutEncryptionWithServiceCodeList:(NSArray<NSData *> *)serviceCodeList
                                        blockList:(NSArray<NSData *> *)blockList
-                               completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSArray<NSData*> *blockData, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                               completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSArray<NSData*> *blockData, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method writeWithoutEncryptionWithServiceCodeList:blockList:blockData:completionHandler:
@@ -189,12 +189,12 @@
  * @param completionHandler Completion handler called when the operation is completed.  error is nil if the contactless transceive operation succeeds,
  *                          else all other return values shall be ignored.
  *
- * @discussion              Write Without Encrypton command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
+ * @discussion              Write Without Encryption command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
 - (void)writeWithoutEncryptionWithServiceCodeList:(NSArray<NSData *> *)serviceCodeList
                                         blockList:(NSArray<NSData *> *)blockList
                                         blockData:(NSArray<NSData *> *)blockData
-                                completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                                completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method requestSystemCodeWithCompletionHandler:
@@ -204,7 +204,7 @@
  *
  * @discussion              Request System Code command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
-- (void)requestSystemCodeWithCompletionHandler:(void(^)(NSArray<NSData *> *systemCodeList, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)requestSystemCodeWithCompletionHandler:(void(^)(NSArray<NSData *> *systemCodeList, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method requestServiceV2WithNodeCodeList:completionHandler:
@@ -213,13 +213,13 @@
  *                          Each node code should be 2 bytes stored in Little Endian format.
  * @param completionHandler Completion handler called when the operation is completed.  error is nil if the contactless transceive operation succeeds,
  *                          else all other return values shall be ignored.  encryptionIdentifier value shall be ignored if Status Flag 1 value indicates an error.
- *                          nodeKeyVerionListAES and nodeKeyVersionListDES may be empty depending on the Status Flag 1 value and the Encryption Identifier value.
+ *                          nodeKeyVersionListAES and nodeKeyVersionListDES may be empty depending on the Status Flag 1 value and the Encryption Identifier value.
  *                          The 2 bytes node key version (AES and DES) is in Little Endian format.
  *
  * @discussion              Request Service V2 command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
 - (void)requestServiceV2WithNodeCodeList:(NSArray<NSData *> *)nodeCodeList
-                       completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NFCFeliCaEncryptionId encryptionIdentifier, NSArray<NSData *> *nodeKeyVersionListAES, NSArray<NSData *> *nodeKeyVersionListDES, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                       completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NFCFeliCaEncryptionId encryptionIdentifier, NSArray<NSData *> *nodeKeyVersionListAES, NSArray<NSData *> *nodeKeyVersionListDES, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method requestSpecificationVersionWithCompletionHandler:
@@ -228,10 +228,10 @@
  *                          else all other return values shall be ignored.  basicVersion and optionVersion may be empty depending on the Status Flag 1 value
  *                          and if the tag supports AES/DES.
  *
- * @discussion              Request Specification Verison command defined by FeliCa card specification.  This command supports response format version `00`h.
+ * @discussion              Request Specification Version command defined by FeliCa card specification.  This command supports response format version `00`h.
  *                          Refer to the FeliCa specification for details.
  */
-- (void)requestSpecificationVersionWithCompletionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSData *basicVersion, NSData *optionVersion, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)requestSpecificationVersionWithCompletionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSData *basicVersion, NSData *optionVersion, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method resetModeWithCompletionHandler:
@@ -241,7 +241,7 @@
  *
  * @discussion              Reset Mode command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
-- (void)resetModeWithCompletionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)resetModeWithCompletionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 
 #pragma mark - Sending additional FeliCa commands
@@ -254,11 +254,11 @@
  * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
  *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
  *
- * @discussion              Transmission of FeliCa Command Packet Data at the applicaiton layer.  Refer to the FeliCa specification for details.
+ * @discussion              Transmission of FeliCa Command Packet Data at the application layer.  Refer to the FeliCa specification for details.
  *                          Manufacturer ID (IDm) of the currently selected system can be read from the currentIDm property.
  */
 - (void)sendFeliCaCommandPacket:(NSData *)commandPacket
-              completionHandler:(void(^)(NSData *responsePacket, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+              completionHandler:(void(^)(NSData *responsePacket, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693ReaderSession.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693ReaderSession.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693ReaderSession.h	2024-04-13 15:04:25
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693ReaderSession.h	2024-05-30 10:09:21
@@ -23,9 +23,9 @@
  *
  * NOTE:
  * Only one NFCReaderSession can be active at any time in the system. Subsequent opened sessions will get queued up and processed by the system in FIFO order.
- * The NFCISO15693 tag object returned by this session will only respond to the legacy APIs that are introducted in iOS11.  
+ * The NFCISO15693 tag object returned by this session will only respond to the legacy APIs that are introduced in iOS11.
  */
-API_UNAVAILABLE(watchos, macos, tvos)
+API_UNAVAILABLE(watchos, macos, tvos, visionos)
 API_DEPRECATED_WITH_REPLACEMENT("NFCTagReaderSession", ios(11.0, 17.0))
 @interface NFCISO15693ReaderSession : NFCReaderSession
 
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2024-04-13 15:04:25
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2024-05-30 02:27:54
@@ -16,40 +16,40 @@
 @protocol NFCTag, NFCNDEFTag;
 
 typedef NS_OPTIONS(uint8_t, NFCISO15693RequestFlag) {
-    NFCISO15693RequestFlagDualSubCarriers API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)     = (1 << 0),
-    NFCISO15693RequestFlagHighDataRate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)        = (1 << 1),
-    NFCISO15693RequestFlagProtocolExtension API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)   = (1 << 3),
-    NFCISO15693RequestFlagSelect API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)              = (1 << 4),
-    NFCISO15693RequestFlagAddress API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)             = (1 << 5),
-    NFCISO15693RequestFlagOption API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)              = (1 << 6),
-    NFCISO15693RequestFlagCommandSpecificBit8 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos) = (1 << 7),
+    NFCISO15693RequestFlagDualSubCarriers API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)     = (1 << 0),
+    NFCISO15693RequestFlagHighDataRate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)        = (1 << 1),
+    NFCISO15693RequestFlagProtocolExtension API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)   = (1 << 3),
+    NFCISO15693RequestFlagSelect API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)              = (1 << 4),
+    NFCISO15693RequestFlagAddress API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)             = (1 << 5),
+    NFCISO15693RequestFlagOption API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)              = (1 << 6),
+    NFCISO15693RequestFlagCommandSpecificBit8 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) = (1 << 7),
     
-    RequestFlagDualSubCarriers API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagDualSubCarriers", ios(11.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos) 
+    RequestFlagDualSubCarriers API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagDualSubCarriers", ios(11.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCISO15693RequestFlagDualSubCarriers,
-    RequestFlagHighDataRate API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagHighDataRate", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    RequestFlagHighDataRate API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagHighDataRate", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCISO15693RequestFlagHighDataRate,
-    RequestFlagProtocolExtension API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagProtocolExtension", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos) 
+    RequestFlagProtocolExtension API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagProtocolExtension", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCISO15693RequestFlagProtocolExtension,
-    RequestFlagSelect API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagSelect", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    RequestFlagSelect API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagSelect", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCISO15693RequestFlagSelect,
-    RequestFlagAddress API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagAddress", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    RequestFlagAddress API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagAddress", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCISO15693RequestFlagAddress,
-    RequestFlagOption API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagOption", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    RequestFlagOption API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagOption", ios(11.0,14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCISO15693RequestFlagOption
 
-} API_AVAILABLE(ios(14.0));
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
-typedef NFCISO15693RequestFlag RequestFlag API_AVAILABLE(ios(11.0)) API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlag", ios(11.0, 14.0));
+typedef NFCISO15693RequestFlag RequestFlag API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlag", ios(11.0, 14.0));
 
 typedef NS_OPTIONS(uint8_t, NFCISO15693ResponseFlag) {
-    NFCISO15693ResponseFlagError API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)                     = (1 << 0),
-    NFCISO15693ResponseFlagResponseBufferValid API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)       = (1 << 1),
-    NFCISO15693ResponseFlagFinalResponse API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)             = (1 << 2),
-    NFCISO15693ResponseFlagProtocolExtension API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)         = (1 << 3),
-    NFCISO15693ResponseFlagBlockSecurityStatusBit5 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)   = (1 << 4),
-    NFCISO15693ResponseFlagBlockSecurityStatusBit6 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)   = (1 << 5),
-    NFCISO15693ResponseFlagWaitTimeExtension API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)         = (1 << 6),
-} API_AVAILABLE(ios(14.0));
+    NFCISO15693ResponseFlagError API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                     = (1 << 0),
+    NFCISO15693ResponseFlagResponseBufferValid API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)       = (1 << 1),
+    NFCISO15693ResponseFlagFinalResponse API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)             = (1 << 2),
+    NFCISO15693ResponseFlagProtocolExtension API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)         = (1 << 3),
+    NFCISO15693ResponseFlagBlockSecurityStatusBit5 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)   = (1 << 4),
+    NFCISO15693ResponseFlagBlockSecurityStatusBit6 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)   = (1 << 5),
+    NFCISO15693ResponseFlagWaitTimeExtension API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)         = (1 << 6),
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @class       NFCISO15693CustomCommandConfiguration
@@ -57,23 +57,23 @@
  * @discussion  Configuration options for the Manufacturer Custom command.
  */
 
-NS_EXTENSION_UNAVAILABLE("Not available to extensions") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+NS_EXTENSION_UNAVAILABLE("Not available to extensions") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCISO15693CustomCommandConfiguration : NFCTagCommandConfiguration
 
 /*!
  * @discussion  Manufacturer code. Valid range is 0x00 to 0xFF.
  */
-@property (nonatomic, assign) NSUInteger manufacturerCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NSUInteger manufacturerCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion  Manufacturer Custom Command Index.  Valid range is 0xA0 to 0xDF.
  */
-@property (nonatomic, assign) NSUInteger customCommandCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NSUInteger customCommandCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion  Custom request data.
  */
-@property (nonatomic, copy) NSData *requestParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, copy) NSData *requestParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method initWithManufacturerCode:customCommandCode:requestParameters:
@@ -86,7 +86,7 @@
  */
 - (instancetype)initWithManufacturerCode:(NSUInteger)manufacturerCode
                        customCommandCode:(NSUInteger)customCommandCode
-                       requestParameters:(nullable NSData *)requestParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                       requestParameters:(nullable NSData *)requestParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method initWithManufacturerCode:customCommandCode:requestParameters:maximumRetries:retryInterval:
@@ -94,14 +94,14 @@
  * @param manufacturerCode      8 bits manufacturer code.
  * @param customCommandCode     8 bits custom command code.  Valid range is 0xA0 to 0xDF.
  * @param requestParameters     Optional custom request parameters.
- * @param maximumRetries        Maximum number of retry attempt when tag response is not recevied.
+ * @param maximumRetries        Maximum number of retry attempt when tag response is not received.
  * @param retryInterval         Time interval wait between each retry attempt.
  */
 - (instancetype)initWithManufacturerCode:(NSUInteger)manufacturerCode
                        customCommandCode:(NSUInteger)customCommandCode
                        requestParameters:(nullable NSData *)requestParameters
                           maximumRetries:(NSUInteger)maximumRetries
-                           retryInterval:(NSTimeInterval)retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                           retryInterval:(NSTimeInterval)retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @end
 
 /*!
@@ -109,36 +109,36 @@
  *
  * @discussion  Configuration options for the Read Multiple Blocks command.
  */
-NS_EXTENSION_UNAVAILABLE("Not available to extensions")  API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+NS_EXTENSION_UNAVAILABLE("Not available to extensions")  API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCISO15693ReadMultipleBlocksConfiguration : NFCTagCommandConfiguration
 
 /*!
  * @discussion  Range to read in blocks.  Valid start index range is 0x00 to 0xFF.  Length shall not be 0.
  */
-@property (nonatomic, assign) NSRange range API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NSRange range API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion  Number of blocks to read per Read Multiple Blocks command. This may be limited by the tag hardware.
  */
-@property (nonatomic, assign) NSUInteger chunkSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NSUInteger chunkSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion  Initialize with default zero maximum retry and zero retry interval.
  */
 - (instancetype)initWithRange:(NSRange)range
-                    chunkSize:(NSUInteger)chunkSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                    chunkSize:(NSUInteger)chunkSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 /*!
  * @method initWithRange:chunkSize:maximumRetries:retryInterval:
  *
  * @param range             Read range specify by the starting block index and the total number of blocks.
  * @param chunkSize         Specify number of blocks parameter for the Read multiple blocks command.
- * @param maximumRetries    Maximum number of retry attempt when tag response is not recevied.
+ * @param maximumRetries    Maximum number of retry attempt when tag response is not received.
  * @param retryInterval     Time interval wait between each retry attempt.
  */
 - (instancetype)initWithRange:(NSRange)range
                     chunkSize:(NSUInteger)chunkSize
                maximumRetries:(NSUInteger)maximumRetries
-                retryInterval:(NSTimeInterval)retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                retryInterval:(NSTimeInterval)retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -154,7 +154,7 @@
  *              Tag must be in the connected state for NFCNDEFTag protocol properties and methods to work correctly.  Each data frame send out by the reader may not
  *              exceed 256 bytes total.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCISO15693Tag <NFCTag, NFCNDEFTag>
 
 @required
@@ -162,17 +162,17 @@
 /*!
  * @discussion The 64 bit hardware UID of the tag. Data is in Big Endian byte order.
  */
-@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion  The IC manufacturer code (bits 56 – 49) in UID according to ISO/IEC 7816-6:2004.
  */
-@property (nonatomic, readonly) NSUInteger icManufacturerCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly) NSUInteger icManufacturerCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion  The IC serial number (bits 48 – 1) in UID assigned by the manufacturer.  Data is in Big Endian byte order.
  */
-@property (nonatomic, readonly, copy) NSData *icSerialNumber API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy) NSData *icSerialNumber API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 
 #pragma mark - Legacy APIs
@@ -195,7 +195,7 @@
  *             specification for details.
  */
 - (void)sendCustomCommandWithConfiguration:(NFCISO15693CustomCommandConfiguration *)commandConfiguration
-                         completionHandler:(void(^)(NSData *customResponseParameters, NSError * _Nullable error))completionHandler NS_SWIFT_DISABLE_ASYNC API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
+                         completionHandler:(void(^)(NSData *customResponseParameters, NSError * _Nullable error))completionHandler NS_SWIFT_DISABLE_ASYNC API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
 
 /*!
  * @method readMultipleBlocksWithConfiguration:completionHandler:
@@ -210,7 +210,7 @@
  *              Multiple Read Multiple Blocks commands will be sent if necessary to complete the operation.
  */
 - (void)readMultipleBlocksWithConfiguration:(NFCISO15693ReadMultipleBlocksConfiguration *)readConfiguration
-                          completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler NS_SWIFT_DISABLE_ASYNC API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
+                          completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler NS_SWIFT_DISABLE_ASYNC API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
 
 
 #pragma mark - Public APIs
@@ -226,7 +226,7 @@
  *
  * @discussion              Stay quiet command (0x02 command code) as defined in ISO15693-3 specification.
  */
-- (void)stayQuietWithCompletionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)stayQuietWithCompletionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readSingleBlockWithRequestFlags:blockNumber:completionHandler:
@@ -245,7 +245,7 @@
  */
 - (void)readSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                             blockNumber:(uint8_t)blockNumber
-                      completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                      completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method writeSingleBlockWithRequestFlags:blockNumber:dataBlock:completionHandler:
@@ -264,7 +264,7 @@
 - (void)writeSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                              blockNumber:(uint8_t)blockNumber
                                dataBlock:(NSData *)dataBlock
-                       completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                       completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
 * @method lockBlockWithRequestFlags:blockNumber:completionHandler:
@@ -282,7 +282,7 @@
 */
 - (void)lockBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                       blockNumber:(uint8_t)blockNumber
-                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readMultipleBlocksWithRequestFlags:blockRange:completionHandler:
@@ -302,7 +302,7 @@
  */
 - (void)readMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
                                 blockRange:(NSRange)blockRange
-                         completionHandler:(void(^)(NSArray<NSData *> *dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                         completionHandler:(void(^)(NSArray<NSData *> *dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method writeMultipleBlocksWithRequestFlags:blockRange:dataBlocks:completionHandler:
@@ -322,7 +322,7 @@
 - (void)writeMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
                                  blockRange:(NSRange)blockRange
                                  dataBlocks:(NSArray<NSData *> *)dataBlocks
-                          completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                          completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method selectWithRequestFlags:completionHandler:
@@ -337,7 +337,7 @@
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
 - (void)selectWithRequestFlags:(NFCISO15693RequestFlag)flags
-             completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+             completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method resetToReadyWithRequestFlags:completionHandler:
@@ -352,7 +352,7 @@
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
 - (void)resetToReadyWithRequestFlags:(NFCISO15693RequestFlag)flags
-                   completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                   completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method writeAFIWithRequestFlag:afi:completionHandler:
@@ -369,7 +369,7 @@
  */
 - (void)writeAFIWithRequestFlag:(NFCISO15693RequestFlag)flags
                             afi:(uint8_t)afi
-              completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+              completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method lockAFIWithRequestFlag:completionHandler:
@@ -384,7 +384,7 @@
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
 - (void)lockAFIWithRequestFlag:(NFCISO15693RequestFlag)flags
-             completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+             completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method writeDSFIDWithRequestFlag:dsfid:completionHandler:
@@ -401,7 +401,7 @@
  */
 - (void)writeDSFIDWithRequestFlag:(NFCISO15693RequestFlag)flags
                             dsfid:(uint8_t)dsfid
-                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method lockDFSIDWithRequestFlag:completionHandler:
@@ -415,7 +415,7 @@
  * @discussion              Use the replacement -lockDSFIDWithRequestFlag:completionHandler:.
  */
 - (void)lockDFSIDWithRequestFlag:(NFCISO15693RequestFlag)flags
-               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_DEPRECATED_WITH_REPLACEMENT("lockDSFIDWithRequestFlag:completionHandler:", ios(13.0, 14.0)) NS_SWIFT_DISABLE_ASYNC API_UNAVAILABLE(watchos, macos, tvos);
+               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_DEPRECATED_WITH_REPLACEMENT("lockDSFIDWithRequestFlag:completionHandler:", ios(13.0, 14.0)) NS_SWIFT_DISABLE_ASYNC API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method lockDSFIDWithRequestFlag:completionHandler:
@@ -430,7 +430,7 @@
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
 - (void)lockDSFIDWithRequestFlag:(NFCISO15693RequestFlag)flags
-               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method getSystemInfoWithRequestFlag:completionHandler:
@@ -447,7 +447,7 @@
  * @discussion              Use the replacement -getSystemInfoAndUIDWithRequestFlag:completionHandler:.
  */
 - (void)getSystemInfoWithRequestFlag:(NFCISO15693RequestFlag)flags
-                   completionHandler:(void(^)(NSInteger dsfid, NSInteger afi, NSInteger blockSize, NSInteger blockCount, NSInteger icReference, NSError * _Nullable error))completionHandler API_DEPRECATED_WITH_REPLACEMENT("getSystemInfoAndUIDWithRequestFlag:completionHandler:", ios(13.0, 14.0)) NS_SWIFT_DISABLE_ASYNC API_UNAVAILABLE(watchos, macos, tvos);
+                   completionHandler:(void(^)(NSInteger dsfid, NSInteger afi, NSInteger blockSize, NSInteger blockCount, NSInteger icReference, NSError * _Nullable error))completionHandler API_DEPRECATED_WITH_REPLACEMENT("getSystemInfoAndUIDWithRequestFlag:completionHandler:", ios(13.0, 14.0)) NS_SWIFT_DISABLE_ASYNC API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
 * @method getSystemInfoAndUIDWithRequestFlag:completionHandler:
@@ -471,7 +471,7 @@
                                                     NSInteger blockSize,
                                                     NSInteger blockCount,
                                                     NSInteger icReference,
-                                                    NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                                                    NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method getMultipleBlockSecurityStatusWithRequestFlag:blockRange:completionHandler:
@@ -489,7 +489,7 @@
  */
 - (void)getMultipleBlockSecurityStatusWithRequestFlag:(NFCISO15693RequestFlag)flags
                                            blockRange:(NSRange)blockRange
-                                    completionHandler:(void(^)(NSArray<NSNumber *> *securityStatus, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                                    completionHandler:(void(^)(NSArray<NSNumber *> *securityStatus, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method fastReadMultipleBlocksWithRequestFlag:blockRange:completionHandler:
@@ -501,7 +501,7 @@
  */
 - (void)fastReadMultipleBlocksWithRequestFlag:(NFCISO15693RequestFlag)flags
                                    blockRange:(NSRange)blockRange
-                            completionHandler:(void(^)(NSArray<NSData *> * dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                            completionHandler:(void(^)(NSArray<NSData *> * dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method customCommandWithRequestFlag:customCommandCode:customRequestParameters:completionHandler:
@@ -513,7 +513,7 @@
  *                                  A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
  *                                  A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
  *                                  responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
- *                                  The custom reponse parameters are returned on success.
+ *                                  The custom response parameters are returned on success.
  *
  * @discussion                      Custom command (0xA0 to 0xDF command code) as defined in ISO15693-3 specification.  IC manufacturer code from the tag is
  *                                  automatically inserted after the command byte before appending the custom request parameters in forming the packet.
@@ -521,7 +521,7 @@
 - (void)customCommandWithRequestFlag:(NFCISO15693RequestFlag)flags
                    customCommandCode:(NSInteger)customCommandCode
              customRequestParameters:(NSData *)customRequestParameters
-                   completionHandler:(void(^)(NSData *customResponseParameters, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                   completionHandler:(void(^)(NSData *customResponseParameters, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method extendedReadSingleBlockWithRequestFlags:blockNumber:completionHandler:
@@ -539,7 +539,7 @@
  */
 - (void)extendedReadSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                                     blockNumber:(NSInteger)blockNumber
-                              completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                              completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method extendedWriteSingleBlockWithRequestFlags:blockNumber:dataBlock:completionHandler:
@@ -558,7 +558,7 @@
 - (void)extendedWriteSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                                      blockNumber:(NSInteger)blockNumber
                                        dataBlock:(NSData *)dataBlock
-                               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method extendedLockBlockWithRequestFlags:blockNumber:completionHandler:
@@ -570,12 +570,12 @@
  *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
  *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
  *
- * @discussion              Extende lock single block command (0x32 command code) as defined in ISO15693-3 specification.  Address flag is automatically
+ * @discussion              Extended lock single block command (0x32 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
 - (void)extendedLockBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                               blockNumber:(NSInteger)blockNumber
-                        completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                        completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method extendedReadMultipleBlocksWithRequestFlags:blockRange:completionHandler:
@@ -594,7 +594,7 @@
  */
 - (void)extendedReadMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
                                         blockRange:(NSRange)blockRange
-                                 completionHandler:(void(^)(NSArray<NSData *> *dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                                 completionHandler:(void(^)(NSArray<NSData *> *dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method extendedWriteMultipleBlocksWithRequestFlags:blockRange:dataBlocks:completionHandler:
@@ -614,7 +614,7 @@
 - (void)extendedWriteMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
                                          blockRange:(NSRange)blockRange
                                          dataBlocks:(NSArray<NSData *> *)dataBlocks
-                                  completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                                  completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method authenticateWithRequestFlags:cryptoSuiteIdentifier:message:completionHandler:
@@ -633,7 +633,7 @@
 - (void)authenticateWithRequestFlags:(NFCISO15693RequestFlag)flags
                cryptoSuiteIdentifier:(NSInteger)cryptoSuiteIdentifier
                              message:(NSData *)message
-                   completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                   completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method keyUpdateWithRequestFlags:message:completionHandler:
@@ -652,7 +652,7 @@
 - (void)keyUpdateWithRequestFlags:(NFCISO15693RequestFlag)flags
                     keyIdentifier:(NSInteger)keyIdentifier
                           message:(NSData *)message
-                completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method challengeWithRequestFlags:message:completionHandler:
@@ -670,7 +670,7 @@
 - (void)challengeWithRequestFlags:(NFCISO15693RequestFlag)flags
             cryptoSuiteIdentifier:(NSInteger)cryptoSuiteIdentifier
                           message:(NSData *)message
-                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readBufferWithRequestFlags:completionHandler:
@@ -685,7 +685,7 @@
  * @discussion              Read buffer command (0x3A command code) as defined in ISO15693-3 specification.
  */
 - (void)readBufferWithRequestFlags:(NFCISO15693RequestFlag)flags
-                 completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                 completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method extendedGetMultipleBlockSecurityStatusWithRequestFlag:blockRange:completionHandler:
@@ -703,7 +703,7 @@
  */
 - (void)extendedGetMultipleBlockSecurityStatusWithRequestFlag:(NFCISO15693RequestFlag)flags
                                                    blockRange:(NSRange)blockRange
-                                            completionHandler:(void(^)(NSArray<NSNumber *> *securityStatus, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                                            completionHandler:(void(^)(NSArray<NSNumber *> *securityStatus, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 
 /*!
@@ -715,7 +715,7 @@
  */
 - (void)extendedFastReadMultipleBlocksWithRequestFlag:(NFCISO15693RequestFlag)flags
                                            blockRange:(NSRange)blockRange
-                                    completionHandler:(void(^)(NSArray<NSData *> * dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                                    completionHandler:(void(^)(NSArray<NSData *> * dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method sendRequestWithFlag:commandCode:parameters:data:completionHandler:
@@ -730,7 +730,7 @@
 - (void)sendRequestWithFlag:(NSInteger)flags
                 commandCode:(NSInteger)commandCode
                        data:(NSData * _Nullable)data
-          completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * _Nullable_result data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+          completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * _Nullable_result data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h	2024-04-13 15:03:12
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h	2024-05-30 02:27:54
@@ -18,37 +18,37 @@
  *
  * @discussion ISO7816 Application Data Unit (APDU).
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCISO7816APDU : NSObject<NSCopying>
 /*!
  * @property instructionClass   Class (CLA) byte.
  */
-@property (nonatomic, readonly, assign) uint8_t instructionClass API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, assign) uint8_t instructionClass API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property instructionCode    Instruction (INS) byte.
  */
-@property (nonatomic, readonly, assign) uint8_t instructionCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, assign) uint8_t instructionCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property p1Parameter     P1 parameter.
  */
-@property (nonatomic, readonly, assign) uint8_t p1Parameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, assign) uint8_t p1Parameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property p2Parameter     P2 parameter.
  */
-@property (nonatomic, readonly, assign) uint8_t p2Parameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, assign) uint8_t p2Parameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property data   Data field; nil if data field is absent
  */
-@property (nonatomic, readonly, copy, nullable) NSData *data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy, nullable) NSData *data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property expectedResponseLength     Expected response length (Le).  -1 means no response data field is expected.
  */
-@property (readonly, assign, nonatomic) NSInteger expectedResponseLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (readonly, assign, nonatomic) NSInteger expectedResponseLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 - (instancetype)init NS_UNAVAILABLE;
 
@@ -73,7 +73,7 @@
                              p1Parameter:(uint8_t)p1Parameter
                              p2Parameter:(uint8_t)p2Parameter
                                     data:(NSData *)data
-                  expectedResponseLength:(NSInteger)expectedResponseLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                  expectedResponseLength:(NSInteger)expectedResponseLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method initWithData:
@@ -82,7 +82,7 @@
  *
  * @return nil if input data does not contain a valid APDU.
  */
-- (_Nullable instancetype)initWithData:(NSData *)data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (_Nullable instancetype)initWithData:(NSData *)data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -106,7 +106,7 @@
  *              is found.  Tag must be in the connected state for NFCNDEFTag protocol properties and methods to work correctly.
  *
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCISO7816Tag <NFCTag, NFCNDEFTag>
 
 /*!
@@ -114,28 +114,28 @@
  *                              This will match one of the entries in the "com.apple.developer.nfc.readersession.iso7816.select-identifiers"
  *                              in the Info.plist.
  */
-@property (nonatomic, retain, readonly) NSString *initialSelectedAID API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, retain, readonly) NSString *initialSelectedAID API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion The hardware UID of the tag.
  */
-@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion The optional historical bytes extracted from the Type A Answer To Select response.
  */
-@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion The optional Application Data bytes extracted from the Type B Answer To Request response.
  */
-@property (nonatomic, readonly, copy, nullable) NSData *applicationData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy, nullable) NSData *applicationData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion Indicates if @link applicationData @link/ follows proprietary data coding.  If false, the format of the application data is
  *             defined in the ISO14443-3 specification.
  */
-@property (nonatomic, readonly) BOOL proprietaryApplicationDataCoding API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly) BOOL proprietaryApplicationDataCoding API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method sendCommandAPDU:completionHandler:
@@ -145,12 +145,12 @@
  *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.  responseData may be
  *                          empty.  Command processing status bytes (SW1-SW2) are always valid.
  *
- * @discussion  Send a command APDU to the tag and receives a response APDU.  Note that a SELECT command with a P1 value of 0x04 (seelction by DF name)
+ * @discussion  Send a command APDU to the tag and receives a response APDU.  Note that a SELECT command with a P1 value of 0x04 (selection by DF name)
  *              will be checked against the values listed in the "com.apple.developer.nfc.readersession.iso7816.select-identifiers" in the Info.plist.
  *              Selecting an application outside of the permissible list will result in a NFCReaderErrorSecurityViolation error.
  */
 - (void)sendCommandAPDU:(NFCISO7816APDU *)apdu
-      completionHandler:(void(^)(NSData *responseData, uint8_t sw1, uint8_t sw2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+      completionHandler:(void(^)(NSData *responseData, uint8_t sw1, uint8_t sw2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h	2024-04-13 15:03:12
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h	2024-05-30 02:27:54
@@ -24,12 +24,12 @@
  * @constant NFCMiFarePlus          MiFare Plus series.
  * @constant NFCMiFareDESFire       MiFare DESFire series.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 typedef NS_ENUM(NSUInteger, NFCMiFareFamily) {
-    NFCMiFareUnknown API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)       = 1,
-    NFCMiFareUltralight API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)    = 2,
-    NFCMiFarePlus API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)          = 3,
-    NFCMiFareDESFire API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)       = 4,
+    NFCMiFareUnknown API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)       = 1,
+    NFCMiFareUltralight API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)    = 2,
+    NFCMiFarePlus API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)          = 3,
+    NFCMiFareDESFire API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)       = 4,
 };
 
 
@@ -43,23 +43,23 @@
  *              @link NFCReaderErrorSecurityViolation @link/ will be returned from the @link NFCTagReaderSessionDelegate @link/ invalidation method if the required entitlement
  *              is missing when session is started.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCMiFareTag <NFCTag, NFCNDEFTag>
 
 /*!
  * @property mifareFamily   MiFare product type identifier.
  */
-@property (nonatomic, readonly, assign) NFCMiFareFamily mifareFamily API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, assign) NFCMiFareFamily mifareFamily API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion The hardware UID of the tag.
  */
-@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion The optional historical bytes extracted from the Answer To Select response.
  */
-@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method sendMiFareCommand:completionHandler:
@@ -69,11 +69,11 @@
  *                          is returned when there is a communication issue with the tag. Successfully read data blocks will be returned from the NSData object.
  *
  * @discussion              Send native MIFARE command to a tag.  Support MIFARE UltraLight, Plus, and DESFire products.
- *                          Crypto1 protocol is not supported.  Command chainning is handled internally by the method and the full response composed of the
+ *                          Crypto1 protocol is not supported.  Command chaining is handled internally by the method and the full response composed of the
  *                          individual fragment is returned in the completion handler.
  */
 - (void)sendMiFareCommand:(NSData *)command
-        completionHandler:(void(^)(NSData *response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+        completionHandler:(void(^)(NSData *response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method sendMiFareISO7816Command:completionHandler:
@@ -86,7 +86,7 @@
  * @discussion  Send a ISO7816 command APDU to the tag and receives a response APDU.  Only available when @link mifareFamily @link/ returns NFCMiFarePlus, NFCMiFareDESFire.
  */
 - (void)sendMiFareISO7816Command:(NFCISO7816APDU *)apdu
-      completionHandler:(void(^)(NSData *responseData, uint8_t sw1, uint8_t sw2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+      completionHandler:(void(^)(NSData *responseData, uint8_t sw1, uint8_t sw2, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFMessage.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFMessage.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFMessage.h	2024-04-13 15:04:25
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFMessage.h	2024-05-30 10:09:21
@@ -26,14 +26,14 @@
  *
  * @discussion Array of NFCNDEFPayload records contained in this message.
  */
-@property (nonatomic, copy) NSArray<NFCNDEFPayload *> *records API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, copy) NSArray<NFCNDEFPayload *> *records API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property length
  *
  * @discussion Length of the resulting NDEF message in bytes as it would be stored on a NFC tag.
  */
-@property (nonatomic, readonly) NSUInteger length API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly) NSUInteger length API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 - (instancetype)init NS_UNAVAILABLE;
 
@@ -42,7 +42,7 @@
  *
  * @param records  NSArray of NFCNDEFPayload object.  An empty array will create an empty NDEF message.
  */
-- (instancetype)initWithNDEFRecords:(NSArray<NFCNDEFPayload *> *)records API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (instancetype)initWithNDEFRecords:(NSArray<NFCNDEFPayload *> *)records API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method ndefMessageWithData:
@@ -51,7 +51,7 @@
  *              be valid according to the NFC Forum NDEF RTD specification and it shall only contain a single NDEF message.
  *
  */
-+ (_Nullable instancetype)ndefMessageWithData:(NSData *)data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
++ (_Nullable instancetype)ndefMessageWithData:(NSData *)data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h	2024-04-13 20:17:22
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h	2024-05-30 02:27:54
@@ -16,14 +16,15 @@
  * @discussion Type Name Format value defined by NFC Data Exchange Format (NDEF) Technical Specification
  *             from NFC Forum.
  */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 typedef NS_ENUM(uint8_t, NFCTypeNameFormat) {
-    NFCTypeNameFormatEmpty API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)            = 0x00,
-    NFCTypeNameFormatNFCWellKnown API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x01,
-    NFCTypeNameFormatMedia API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)            = 0x02,
-    NFCTypeNameFormatAbsoluteURI API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)      = 0x03,
-    NFCTypeNameFormatNFCExternal API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)      = 0x04,
-    NFCTypeNameFormatUnknown API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)          = 0x05,
-    NFCTypeNameFormatUnchanged API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)        = 0x06
+    NFCTypeNameFormatEmpty API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)            = 0x00,
+    NFCTypeNameFormatNFCWellKnown API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)     = 0x01,
+    NFCTypeNameFormatMedia API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)            = 0x02,
+    NFCTypeNameFormatAbsoluteURI API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)      = 0x03,
+    NFCTypeNameFormatNFCExternal API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)      = 0x04,
+    NFCTypeNameFormatUnknown API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)          = 0x05,
+    NFCTypeNameFormatUnchanged API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)        = 0x06
 };
 
 /*!
@@ -32,13 +33,13 @@
  * @discussion  A NDEF message payload consists of Type Name Format, Type, Payload Identifier, and Payload data.
  *              The NDEF payload cannot result into a record that is greater than 128KB in size.
  */
-NS_EXTENSION_UNAVAILABLE("Not available to extensions") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+NS_EXTENSION_UNAVAILABLE("Not available to extensions") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCNDEFPayload : NSObject<NSSecureCoding>
 
-@property (nonatomic, assign) NFCTypeNameFormat typeNameFormat API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
-@property (nonatomic, copy) NSData *type API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
-@property (nonatomic, copy) NSData *identifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
-@property (nonatomic, copy) NSData *payload API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NFCTypeNameFormat typeNameFormat API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
+@property (nonatomic, copy) NSData *type API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
+@property (nonatomic, copy) NSData *identifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
+@property (nonatomic, copy) NSData *payload API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 - (instancetype)init NS_UNAVAILABLE;
 
@@ -52,7 +53,7 @@
  *
  * This initializer uses the maximum payload chunk size defined by the NFC NDEF specification, i.e. 2^32-1 octets.
  */
-- (instancetype)initWithFormat:(NFCTypeNameFormat)format type:(NSData *)type identifier:(NSData *)identifier payload:(NSData *)payload API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (instancetype)initWithFormat:(NFCTypeNameFormat)format type:(NSData *)type identifier:(NSData *)identifier payload:(NSData *)payload API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method initWithFormat:type:identifier:paylaod:
@@ -63,7 +64,7 @@
  * @param payload       Payload data.  Empty data indicates field is absent from the payload.
  * @param chunkSize     Maximum size of a payload chunk.  0 means no chunking on the payload, i.e. payload is fit in a single record.
  */
-- (instancetype)initWithFormat:(NFCTypeNameFormat)format type:(NSData *)type identifier:(NSData *)identifier payload:(NSData *)payload chunkSize:(size_t)chunkSize API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (instancetype)initWithFormat:(NFCTypeNameFormat)format type:(NSData *)type identifier:(NSData *)identifier payload:(NSData *)payload chunkSize:(size_t)chunkSize API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -78,7 +79,7 @@
  * @discussion      Used for creating NDEF URI payloads which cannot be represented with NSURL object.  These are URIs that contain characters
  *                  such as 'ä' and 'ö' which cannot be represent by the 7 bits ASCII encoding.
  */
-+ (_Nullable instancetype)wellKnownTypeURIPayloadWithString:(NSString *)uri API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
++ (_Nullable instancetype)wellKnownTypeURIPayloadWithString:(NSString *)uri API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method wellKnownTypeURIPayloadWithURL:
@@ -87,7 +88,7 @@
  *
  * @discussion      Preferred convenience function for creating NDEF URI payload with common URLs such as "https://www.apple.com" or "tel:+1-555-555-5555".
  */
-+ (_Nullable instancetype)wellKnownTypeURIPayloadWithURL:(NSURL *)url API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
++ (_Nullable instancetype)wellKnownTypeURIPayloadWithURL:(NSURL *)url API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method wellKnownTypeTextPayloadWithString:locale:
@@ -95,15 +96,15 @@
  * @param text      Text message.
  * @param locale    NSLocale object.  IANA language code specified by the locale will be saved with the payload.
  */
-+ (_Nullable instancetype)wellKnownTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
-+ (_Nullable instancetype)wellKnowTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_UNAVAILABLE(watchos, macos, tvos) API_DEPRECATED_WITH_REPLACEMENT("-wellKnownTypeTextPayloadWithString:locale", ios(13.0, 13.0));
++ (_Nullable instancetype)wellKnownTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
++ (_Nullable instancetype)wellKnowTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_UNAVAILABLE(watchos, macos, tvos, visionos) API_DEPRECATED_WITH_REPLACEMENT("-wellKnownTypeTextPayloadWithString:locale", ios(13.0, 13.0));
 
 /*!
  * @method      wellKnownTypeURIPayload
  *
  * @return      NSURL object base on a valid Well Known Type URI payload. nil if payload is not a URI.
  */
-- (NSURL * _Nullable)wellKnownTypeURIPayload API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (NSURL * _Nullable)wellKnownTypeURIPayload API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method wellKnownTypeTextPayloadWithLocale:
@@ -111,7 +112,7 @@
  * @param locale    Returns NSLocale object that is constructed from the IANA language code stored with the text payload.
  * @return          NSString object base on a valid Well Known Type Text payload.  nil if payload is not a text.
  */
-- (NSString * _Nullable)wellKnownTypeTextPayloadWithLocale:(NSLocale * _Nullable * _Nonnull)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (NSString * _Nullable)wellKnownTypeTextPayloadWithLocale:(NSLocale * _Nullable * _Nonnull)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFReaderSession.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFReaderSession.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFReaderSession.h	2024-04-13 20:17:22
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFReaderSession.h	2024-05-30 02:27:54
@@ -20,14 +20,14 @@
 /*!
  * @protocol NFCNDEFReaderSessionDelegate
  *
- * @discussion NDEF reader session callbacks.  Presence of the -readerSession:didDetectTags: optional method will change the session behaviour
+ * @discussion NDEF reader session callbacks.  Presence of the -readerSession:didDetectTags: optional method will change the session behavior
  *             into a read-write session where @link NFCNDEFTag @link/ objects are returned.
  *
  * @note       A read-write session does not trigger the -readerSession:didDetectNDEFs: method.
  * @note       A read-write session does not get invalidate automatically after a successful tag detection.  Invalidation occurs when
  *             the invalidation method is called explicitly or the 60 seconds session time limit is reached.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCNDEFReaderSessionDelegate <NSObject>
 
 @required
@@ -41,7 +41,7 @@
  * @discussion      Gets called when a session becomes invalid.  At this point the client is expected to discard
  *                  the returned session object.
  */
-- (void)readerSession:(NFCNDEFReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSession:(NFCNDEFReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readerSession:didDetectNDEFs:
@@ -54,7 +54,7 @@
  *                  is only get call if the optional -readerSession:didDetectTags: method is not
  *                  implemented.
  */
-- (void)readerSession:(NFCNDEFReaderSession *)session didDetectNDEFs:(NSArray<NFCNDEFMessage *> *)messages API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSession:(NFCNDEFReaderSession *)session didDetectNDEFs:(NSArray<NFCNDEFMessage *> *)messages API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @optional
 
@@ -67,7 +67,7 @@
  * @discussion      Gets called when the reader detects NDEF tag(s) in the RF field.  Presence of this method overrides -readerSession:didDetectNDEFs: and enables
  *                  read-write capability for the session.
  */
-- (void)readerSession:(NFCNDEFReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCNDEFTag>> *)tags API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSession:(NFCNDEFReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCNDEFTag>> *)tags API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readerSessionDidBecomeActive:
@@ -76,7 +76,7 @@
  *
  * @discussion      Gets called when the NFC reader session has become active. RF is enabled and reader is scanning for tags.
  */
-- (void)readerSessionDidBecomeActive:(NFCNDEFReaderSession *)session API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSessionDidBecomeActive:(NFCNDEFReaderSession *)session API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -97,7 +97,7 @@
  * @note       The error symbol will not be drawn on the action sheet if -invalidateSessionWithError: method is called on a session that is not a read-write session;
  *             -invalidateSession: method should be used in a read-only session.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCNDEFReaderSession : NFCReaderSession
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -135,7 +135,7 @@
  */
 - (instancetype)initWithDelegate:(id<NFCNDEFReaderSessionDelegate>)delegate
                            queue:(nullable dispatch_queue_t)queue
-        invalidateAfterFirstRead:(BOOL)invalidateAfterFirstRead NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
+        invalidateAfterFirstRead:(BOOL)invalidateAfterFirstRead NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
 
 /*!
  * @method restartPolling
@@ -146,7 +146,7 @@
  *             will have no effect; a new reader session is required to restart the reader. Calling this method on an instance initiated with a delegate object that does not implement
  *             the optional -readerSession:didDetectTags: method has no effect as RF polling restart is done automatically.
  */
-- (void)restartPolling API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)restartPolling API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method connectToTag:completionHandler:
@@ -160,7 +160,7 @@
  *              Connecting to a different tag will automatically terminate the previous tag connection and put it into the halt state.  Tag stays in the
  *              connected state until another tag is connected or the polling is restarted.
  */
-- (void)connectToTag:(id<NFCNDEFTag>)tag completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)connectToTag:(id<NFCNDEFTag>)tag completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h	2024-04-13 15:04:25
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h	2024-05-30 10:09:21
@@ -21,11 +21,11 @@
  * @constant NFCNDEFStatusReadWrite     Tag is NDEF read and writable.
  * @constant NFCNDEFStatusReadOnly      Tag is NDEF read-only; NDEF writing is disallowed.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 typedef NS_ENUM(NSUInteger, NFCNDEFStatus) {
-    NFCNDEFStatusNotSupported API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 1,
-    NFCNDEFStatusReadWrite API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 2,
-    NFCNDEFStatusReadOnly API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)      = 3,
+    NFCNDEFStatusNotSupported API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)  = 1,
+    NFCNDEFStatusReadWrite API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)     = 2,
+    NFCNDEFStatusReadOnly API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)      = 3,
 };
 
 /*!
@@ -34,7 +34,7 @@
  * @discussion Operations on a NDEF formatted tag.  Unless it is specified all block completion handlers are dispatched on the session work queue that is associated with the tag.
  *
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCNDEFTag <NSObject, NSSecureCoding, NSCopying>
 
 /*!
@@ -45,7 +45,7 @@
  *
  * @discussion  Check whether a detected NDEF tag is available.
  */
-@property (nonatomic, getter=isAvailable, readonly) BOOL available API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, getter=isAvailable, readonly) BOOL available API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method queryNDEFStatusWithCompletionHandler:
@@ -55,7 +55,7 @@
  *
  * @discussion Query the NDEF support status of the tag.
  */
-- (void)queryNDEFStatusWithCompletionHandler:(void(^)(NFCNDEFStatus status, NSUInteger capacity, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)queryNDEFStatusWithCompletionHandler:(void(^)(NFCNDEFStatus status, NSUInteger capacity, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readNDEFWithCompletionHandler:
@@ -65,7 +65,7 @@
  *
  * @discussion Reads NDEF message from the tag.
  */
-- (void)readNDEFWithCompletionHandler:(void(^)(NFCNDEFMessage * _Nullable, NSError * _Nullable))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readNDEFWithCompletionHandler:(void(^)(NFCNDEFMessage * _Nullable, NSError * _Nullable))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method writeNDEF:completionHandler:
@@ -74,17 +74,17 @@
  *
  * @discussion Writes a NDEF message to the tag.
  */
-- (void)writeNDEF:(NFCNDEFMessage *)ndefMessage completionHandler:(void(^)(NSError * _Nullable))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)writeNDEF:(NFCNDEFMessage *)ndefMessage completionHandler:(void(^)(NSError * _Nullable))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method writeLockWithCompletionHandler:
  *
  * @param completionHandler Returns operation status. A nil NSError object indicates a successful lock operation.
  *
- * @discussion Locks the NDEF tag to read-only state; tag can no longer be written afterward.  This is a permanent operation.  A successful lock operaiton via this method
+ * @discussion Locks the NDEF tag to read-only state; tag can no longer be written afterward.  This is a permanent operation.  A successful lock operation via this method
  *             will change the NFCNDEFStatus value of the tag to @link NFCNDEFStatusReadOnly @link/.
  */
-- (void)writeLockWithCompletionHandler:(void(^)(NSError * _Nullable))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)writeLockWithCompletionHandler:(void(^)(NSError * _Nullable))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h	2024-04-13 15:03:12
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h	2024-05-30 02:27:54
@@ -23,7 +23,7 @@
  *
  * @discussion General reader session functions
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCReaderSession <NSObject>
 
 /*!
@@ -34,7 +34,7 @@
  * @discussion The RF discovery polling begins immediately when a reader session is activated successfully.
  *             The @link readerSession:didDetectTags: @link/ will be called when a tag is detected.
  */
-@property (nonatomic, getter=isReady, readonly) BOOL ready API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, getter=isReady, readonly) BOOL ready API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property alertMessage
@@ -43,7 +43,7 @@
  *             dynamically in any thread context as long as the session is valid.  This should be set prior to calling @link beginSession @link/ to display
  *             the correct message.  Use this string to provide additional context about the NFC reader mode operation.
  */
-@property (nonatomic, copy) NSString *alertMessage API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, copy) NSString *alertMessage API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 
 /*!
@@ -54,14 +54,14 @@
  *                  conformed to the @link NFCTag @link/ protocol.  @link [NFCReaderSessionDelegate readerSession:didInvalidateWithError:] will return
  *                  errors related to the session start.
  */
-- (void)beginSession API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)beginSession API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method invalidateSession
  *
  * @discussion Closes the reader session.  The session cannot be re-used.
  */
-- (void)invalidateSession API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)invalidateSession API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method invalidateSessionWithErrorMessage:
@@ -69,7 +69,7 @@
  * @discussion Closes the reader session.  The session cannot be re-used.  The specified error message and an error symbol will be displayed momentarily
  *             on the action sheet before it is automatically dismissed.
  */
-- (void)invalidateSessionWithErrorMessage:(NSString *)errorMessage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)invalidateSessionWithErrorMessage:(NSString *)errorMessage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -80,7 +80,7 @@
  *
  * @discussion General reader session callbacks
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCReaderSessionDelegate <NSObject>
 @required
 
@@ -92,7 +92,7 @@
  * @discussion      Gets called when the NFC reader session has become active. RF is enabled and reader is scanning for tags.
  *                  The @link readerSession:didDetectTags: @link/ will be called when a tag is detected.
  */
-- (void)readerSessionDidBecomeActive:(NFCReaderSession *)session API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSessionDidBecomeActive:(NFCReaderSession *)session API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readerSession:didInvalidateWithError:
@@ -103,7 +103,7 @@
  * @discussion      Gets called when a session becomes invalid.  At this point the client is expected to discard
  *                  the returned session object.
  */
-- (void)readerSession:(NFCReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSession:(NFCReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @optional
 /*!
@@ -114,7 +114,7 @@
  *
  * @discussion      Gets called when the reader detects NFC tag(s) in the polling sequence.
  */
-- (void)readerSession:(NFCReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCTag>> *)tags API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSession:(NFCReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCTag>> *)tags API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -126,24 +126,24 @@
  * @discussion      This represents a NFC reader session for processing tags; this base class cannot be instantiate. Only one NFCReaderSession 
  *                  can be active at any time in the system.  Subsequent opened sessions will get queued up and processed by the system in FIFO order.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCReaderSession : NSObject<NFCReaderSession>
 
-@property (nonatomic, weak, readonly) id delegate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, weak, readonly) id delegate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property readingAvailable
  *
  * @discussion YES if device supports NFC tag reading.
  */
-@property (class, nonatomic, readonly) BOOL readingAvailable API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (class, nonatomic, readonly) BOOL readingAvailable API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property sessionQueue
  *
  * @discussion  The NFCReaderSessionDelegate delegate callbacks and the completion block handlers for tag operation will be dispatched on this queue.
  */
-@property (nonatomic, readonly) dispatch_queue_t sessionQueue API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly) dispatch_queue_t sessionQueue API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h	2024-04-13 15:04:25
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h	2024-05-30 02:27:54
@@ -20,12 +20,12 @@
  * @constant NFCTagTypeISO7816Compatible    ISO14443-4 type A / B tag with ISO7816 communication.
  * @constant NFCTagTypeMiFare               MiFare technology tag (MIFARE Plus, UltraLight, DESFire) base on ISO14443.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 typedef NS_ENUM(NSUInteger, NFCTagType) {
-    NFCTagTypeISO15693 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)           = 1,
-    NFCTagTypeFeliCa API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)             = 2,
-    NFCTagTypeISO7816Compatible API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 3,
-    NFCTagTypeMiFare API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)             = 4,
+    NFCTagTypeISO15693 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)           = 1,
+    NFCTagTypeFeliCa API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)             = 2,
+    NFCTagTypeISO7816Compatible API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)  = 3,
+    NFCTagTypeMiFare API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)             = 4,
 };
 
 @protocol NFCReaderSession;
@@ -40,7 +40,7 @@
  *
  * @discussion A NFC / RFID tag object conforms to this protocol.  The NFCReaderSession returns an instance of this type when a tag is detected.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCTag <NSObject, NSSecureCoding, NSCopying>
 
 @required
@@ -50,14 +50,14 @@
  * 
  * @discussion See @link CNFCTagType @link/
  */
-@property (nonatomic, readonly, assign) NFCTagType type API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, assign) NFCTagType type API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property    session
  *
  * @discussion  Session that provides this tag.
  */
-@property (nonatomic, weak, readonly) id<NFCReaderSession> session API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, weak, readonly) id<NFCReaderSession> session API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property available:
@@ -67,35 +67,35 @@
  *
  * @discussion  Check whether a detected tag is available.
  */
-@property (nonatomic, getter=isAvailable, readonly) BOOL available API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, getter=isAvailable, readonly) BOOL available API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method asNFCISO15693Tag
  *
  * @return      Returns self if it conforms to the NFCISO15693Tag protocol; else returns nil.
  */
-- (nullable id<NFCISO15693Tag>)asNFCISO15693Tag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (nullable id<NFCISO15693Tag>)asNFCISO15693Tag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method asNFCISO7816Tag
  *
  * @return      Returns self if it conforms to the NFCISO7816Tag protocol; else returns nil.
  */
-- (nullable id<NFCISO7816Tag>)asNFCISO7816Tag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (nullable id<NFCISO7816Tag>)asNFCISO7816Tag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property asNFCFeliCaTag
  *
  * @discussion Returns nil if tag does not conform to NFCFeliCaTag.
  */
-- (nullable id<NFCFeliCaTag>)asNFCFeliCaTag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (nullable id<NFCFeliCaTag>)asNFCFeliCaTag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property asNFCMiFareTag
  *
  * @discussion Returns nil if tag does not conform to NFCMiFareTag.
  */
-- (nullable id<NFCMiFareTag>)asNFCMiFareTag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (nullable id<NFCMiFareTag>)asNFCMiFareTag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -106,18 +106,18 @@
  *
  * @discussion  Define configuration parameters for tag commands.
  */
-NS_EXTENSION_UNAVAILABLE("Not available to extensions") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
+NS_EXTENSION_UNAVAILABLE("Not available to extensions") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCTagCommandConfiguration : NSObject<NSCopying>
 
 /*!
  * @discussion  Maximum number of retries.  Valid value is 0 to 256.  Default is 0.
  */
-@property (nonatomic, assign) NSUInteger maximumRetries API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NSUInteger maximumRetries API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @discussion  Delay in seconds before retry occurs.  Default is 0.
  */
-@property (nonatomic, assign) NSTimeInterval retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NSTimeInterval retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h	2024-04-13 15:04:25
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h	2024-05-30 10:17:05
@@ -20,7 +20,7 @@
  *
  * @discussion Tag reader session delegate
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCTagReaderSessionDelegate <NSObject>
 @required
 
@@ -33,7 +33,7 @@
  * @discussion      Gets called when a session becomes invalid.  At this point the client is expected to discard
  *                  the returned session object.
  */
-- (void)tagReaderSession:(NFCTagReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)tagReaderSession:(NFCTagReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @optional
 
@@ -45,7 +45,7 @@
  * @discussion      Gets called when the NFC reader session has become active. RF is enabled and reader is scanning for tags.
  *                  The @link readerSession:didDetectTags: @link/ will be called when a tag is detected.
  */
-- (void)tagReaderSessionDidBecomeActive:(NFCTagReaderSession *)session API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)tagReaderSessionDidBecomeActive:(NFCTagReaderSession *)session API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method tagReaderSession:didDetectTags:
@@ -55,7 +55,7 @@
  *
  * @discussion      Gets called when the reader detects NFC tag(s) in the polling sequence.
  */
-- (void)tagReaderSession:(NFCTagReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCTag>> *)tags API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)tagReaderSession:(NFCTagReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCTag>> *)tags API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -77,13 +77,13 @@
  *   will return a tag instance conform to the @link NFCISO7816Tag @link/ protocol.
  * - Use of @link NFCPollingPACE @link/ requires "PACE" to be added into the "com.apple.developer.nfc.readersession.formats" entitlement.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCTagReaderSession : NFCReaderSession
 
 /*!
  *  @property connectedTag  Current connected tag object; nil if no tag is connected in the session.
  */
-@property (nonatomic, readonly, retain, nullable) id<NFCTag> connectedTag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, readonly, retain, nullable) id<NFCTag> connectedTag API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @enum NFCPollingOption
@@ -95,10 +95,10 @@
  *                                  This is an exclusive value that cannot be combine with other NFCPollingOption values; this will override all other combinations.
  */
 typedef NS_OPTIONS(NSInteger, NFCPollingOption) {
-    NFCPollingISO14443 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x1,
-    NFCPollingISO15693 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x2,
-    NFCPollingISO18092 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x4,
-    NFCPollingPACE API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(watchos, macos, tvos)         = 0x8,
+    NFCPollingISO14443 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)     = 0x1,
+    NFCPollingISO15693 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)     = 0x2,
+    NFCPollingISO18092 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)     = 0x4,
+    NFCPollingPACE API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)         = 0x8,
 };
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -115,7 +115,7 @@
  */
 - (instancetype)initWithPollingOption:(NFCPollingOption)pollingOption
                              delegate:(id<NFCTagReaderSessionDelegate>)delegate
-                                queue:(nullable dispatch_queue_t)queue API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) NS_EXTENSION_UNAVAILABLE("Not available to extensions") ;
+                                queue:(nullable dispatch_queue_t)queue API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) NS_EXTENSION_UNAVAILABLE("Not available to extensions") ;
 
 /*!
  * @method restartPolling
@@ -125,7 +125,7 @@
  *             and all references to these tags shall be removed to properly release the resources.  Calling this method on an invalidated session
  *             will have no effect; a new reader session is required to restart the reader.
  */
-- (void)restartPolling API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)restartPolling API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method connectToTag:completionHandler:
@@ -139,7 +139,7 @@
  *              Connecting to a different tag will automatically terminate the previous tag connection and put it into the halt state.  Tag stays in the
  *              connected state until another tag is connected or the polling is restarted.
  */
-- (void)connectToTag:(id<NFCTag>)tag completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)connectToTag:(id<NFCTag>)tag completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2024-04-13 20:17:22
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2024-05-30 02:27:54
@@ -22,44 +22,44 @@
  * @constant NFCVASModeNormal      Full VAS protocol.
  */
 typedef NS_ENUM(NSInteger, NFCVASMode) {
-    NFCVASModeURLOnly API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)    = 0,
-    NFCVASModeNormal API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 1,
+    NFCVASModeURLOnly API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)    = 0,
+    NFCVASModeNormal API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)     = 1,
     
-    VASModeURLOnly API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeURLOnly", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASModeURLOnly API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeURLOnly", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASModeURLOnly,
-    VASModeNormal API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeNormal", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASModeNormal API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeNormal", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASModeNormal,
 } API_AVAILABLE(ios(13.0));
 
-typedef NFCVASMode VASMode API_DEPRECATED_WITH_REPLACEMENT("NFCVASMode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+typedef NFCVASMode VASMode API_DEPRECATED_WITH_REPLACEMENT("NFCVASMode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @class NFCVASCommandConfiguration
  *
  * @discussion Configuration for one GET VAS DATA command.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCVASCommandConfiguration : NSObject<NSCopying>
 
 /*!
  * @property mode
  * @discussion  VAS protocol mode.
  */
-@property (nonatomic, assign) NFCVASMode mode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign) NFCVASMode mode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property passTypeIdentifier
  * @discussion  Wallet Pass Type Identifier of the Wallet Pass.  The string value will be used to calculate the
  *              Merchant ID value for the GET VAS DATA command.
  */
-@property (nonatomic, retain) NSString *passTypeIdentifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, retain) NSString *passTypeIdentifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property url
  * @discussion  Merchant URL object.  Maximum length of the URL is 64 characters, including the schema.
  *              Set to nil to disable the merchant URL.
  */
-@property (nonatomic, retain, nullable) NSURL *url API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, retain, nullable) NSURL *url API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method initWithVASMode:passTypeIdentifier:url:
@@ -77,41 +77,41 @@
  * @discussion Response APDU status word.
  */
 typedef NS_ENUM(NSInteger, NFCVASErrorCode) {
-    NFCVASErrorCodeSuccess API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                        = 0x9000,
-    NFCVASErrorCodeDataNotFound API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                   = 0x6A83,
-    NFCVASErrorCodeDataNotActivated API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)               = 0x6287,
-    NFCVASErrorCodeWrongParameters API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                = 0x6B00,
-    NFCVASErrorCodeWrongLCField API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                   = 0x6700,
-    NFCVASErrorCodeUserIntervention API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)               = 0x6984,
-    NFCVASErrorCodeIncorrectData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                  = 0x6A80,
-    NFCVASErrorCodeUnsupportedApplicationVersion API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 0x6340,
+    NFCVASErrorCodeSuccess API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                        = 0x9000,
+    NFCVASErrorCodeDataNotFound API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                   = 0x6A83,
+    NFCVASErrorCodeDataNotActivated API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)               = 0x6287,
+    NFCVASErrorCodeWrongParameters API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                = 0x6B00,
+    NFCVASErrorCodeWrongLCField API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                   = 0x6700,
+    NFCVASErrorCodeUserIntervention API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)               = 0x6984,
+    NFCVASErrorCodeIncorrectData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)                  = 0x6A80,
+    NFCVASErrorCodeUnsupportedApplicationVersion API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)  = 0x6340,
     
-    VASErrorCodeSuccess API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeSuccess", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeSuccess API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeSuccess", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeSuccess,
-    VASErrorCodeDataNotFound API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotFound", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeDataNotFound API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotFound", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeDataNotFound,
-    VASErrorCodeDataNotActivated API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotActivated", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeDataNotActivated API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotActivated", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeDataNotActivated,
-    VASErrorCodeWrongParameters API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongParameters", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeWrongParameters API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongParameters", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeWrongParameters,
-    VASErrorCodeWrongLCField API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongLCField", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeWrongLCField API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongLCField", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeWrongLCField,
-    VASErrorCodeUserIntervention API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUserIntervention", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeUserIntervention API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUserIntervention", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeUserIntervention,
-    VASErrorCodeIncorrectData API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeIncorrectData", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeIncorrectData API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeIncorrectData", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeIncorrectData,
-    VASErrorCodeUnsupportedApplicationVersion API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUnsupportedApplicationVersion", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos)
+    VASErrorCodeUnsupportedApplicationVersion API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUnsupportedApplicationVersion", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
         = NFCVASErrorCodeUnsupportedApplicationVersion,
 } API_AVAILABLE(ios(13.0));
 
-typedef NFCVASErrorCode VASErrorCode API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+typedef NFCVASErrorCode VASErrorCode API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCode", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @class NFCVASResponse
  *
  * @discussion Response from one GET VAS DATA command.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCVASResponse : NSObject<NSCopying>
 
 /*!
@@ -119,21 +119,21 @@
  *
  * @discussion Response APDU status.
  */
-@property (nonatomic, assign, readonly) NFCVASErrorCode status API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, assign, readonly) NFCVASErrorCode status API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property vasData
  *
  * @discussion VAS data.
  */
-@property (nonatomic, retain, readonly) NSData *vasData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, retain, readonly) NSData *vasData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @property mobileToken
  *
  * @discussion Mobile token value.
  */
-@property (nonatomic, retain, readonly) NSData *mobileToken API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, retain, readonly) NSData *mobileToken API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -142,7 +142,7 @@
  *
  * @discussion  Value Added Service (VAS) reader session callbacks.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @protocol NFCVASReaderSessionDelegate <NSObject>
 @optional
 
@@ -154,7 +154,7 @@
  * @discussion      Gets called when the NFC reader session has become active. RF is enabled and reader is scanning for VAS tags.
  *                  The @link readerSession:didReceiveVASResponses: @link/ will be called when a VAS transaction is completed.
  */
-- (void)readerSessionDidBecomeActive:(NFCVASReaderSession *)session API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSessionDidBecomeActive:(NFCVASReaderSession *)session API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @required
 
@@ -167,7 +167,7 @@
  * @discussion      Gets called when a session becomes invalid.  At this point the client is expected to discard
  *                  the returned session object.
  */
-- (void)readerSession:(NFCVASReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSession:(NFCVASReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 /*!
  * @method readerSession:didReceiveVASResponses:
@@ -179,7 +179,7 @@
  * @discussion      Gets called when the reader completes the requested VAS transaction.  Polling
  *                  is automatically restarted once the detected tag is removed from the reader's read range.
  */
-- (void)readerSession:(NFCVASReaderSession *)session didReceiveVASResponses:(NSArray<NFCVASResponse *> *)responses API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)readerSession:(NFCVASReaderSession *)session didReceiveVASResponses:(NSArray<NFCVASResponse *> *)responses API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 
@@ -194,7 +194,7 @@
  * NOTE:
  * Only one NFCReaderSession can be active at any time in the system. Subsequent opened sessions will get queued up and processed by the system in FIFO order.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos)
 @interface NFCVASReaderSession : NFCReaderSession
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -228,7 +228,7 @@
  */
 - (instancetype)initWithVASCommandConfigurations:(NSArray<NFCVASCommandConfiguration *> *)commandConfigurations
                                         delegate:(id<NFCVASReaderSessionDelegate>)delegate
-                                           queue:(nullable dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
+                                           queue:(nullable dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos) NS_EXTENSION_UNAVAILABLE("Not available to extensions");
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h	2024-04-13 15:04:25
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h	2024-05-30 10:09:21
@@ -19,13 +19,14 @@
  *
  * @discussion  Core NFC category for NSUserActivity.
  */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 @interface NSUserActivity (CoreNFC)
 /*!
  *  @property ndefMessagePayload
  *
- *  @discussion The NFC NDEF message with an Universial Link object that triggers the application launch.
+ *  @discussion The NFC NDEF message with an Universal Link object that triggers the application launch.
  */
-@property (readonly, nonnull, nonatomic) NFCNDEFMessage *ndefMessagePayload API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (readonly, nonnull, nonatomic) NFCNDEFMessage *ndefMessagePayload API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos, macos, tvos, visionos);
 
 @end
 

```