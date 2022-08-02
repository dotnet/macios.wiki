#CoreNFC.framework
https://github.com/xamarin/xamarin-macios/pull/9089

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes	2020-04-22 00:18:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.apinotes	2020-06-18 04:03:26.000000000 -0400
@@ -41,6 +41,9 @@
       - Selector: "lockDFSIDWithRequestFlag:completionHandler:"
         MethodKind: Instance
         SwiftName: "lockDFSID(requestFlags:completionHandler:)"
+      - Selector: "lockDSFIDWithRequestFlag:completionHandler:"
+        MethodKind: Instance
+        SwiftName: "lockDSFID(requestFlags:completionHandler:)"
       - Selector: "getSystemInfoWithRequestFlag:completionHandler:"
         MethodKind: Instance
         SwiftName: "getSystemInfo(requestFlags:completionHandler:)"
@@ -59,9 +62,40 @@
       - Selector: "extendedLockBlockWithRequestFlags:blockNumber:completionHandler:"
         MethodKind: Instance
         SwiftName: "extendedLockBlock(requestFlags:blockNumber:completionHandler:)"
+      - Selector: "fastReadMultipleBlocksWithRequestFlag:blockRange:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
       - Selector: "extendedReadMultipleBlocksWithRequestFlags:blockRange:completionHandler:"
         MethodKind: Instance
-        SwiftName: "extendedReadMultipleBlocks(requestFlags:blockRange:completionHandler:)"      
+        SwiftName: "extendedReadMultipleBlocks(requestFlags:blockRange:completionHandler:)"
+      - Selector: "extendedWriteMultipleBlocksWithRequestFlags:blockRange:dataBlocks:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "authenticateWithRequestFlags:cryptoSuiteIdentifier:message:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "keyUpdateWithRequestFlags:keyIdentifier:message:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "challengeWithRequestFlags:cryptoSuiteIdentifier:message:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "readBufferWithRequestFlags:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "extendedGetMultipleBlockSecurityStatusWithRequestFlag:blockRange:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "extendedFastReadMultipleBlocksWithRequestFlag:blockRange:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "sendRequestWithFlag:commandCode:data:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+      - Selector: "getSystemInfoAndUIDWithRequestFlag:completionHandler:"
+        MethodKind: Instance
+        SwiftPrivate: true
+
   - Name: NFCISO7816Tag
     Methods:
       - Selector: "sendCommandAPDU:completionHandler:"
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2020-05-02 22:39:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCError.h	2020-06-18 10:43:08.000000000 -0400
@@ -24,10 +24,12 @@
  * @constant    NFCReaderErrorInvalidParameter                                  Input parameter is invalid.
  * @constant    NFCReaderErrorInvalidParameterLength                            Length of input parameter is invalid, i.e. size of data container.
  * @constant    NFCReaderErrorParameterOutOfBound                               Parameter value is outside of the acceptable boundary / range.
+ * @constant    NFCReaderErrorRadioDisabled                                     NFC Radio is disabled.
  * @constant    NFCReaderTransceiveErrorTagConnectionLost                       Connection to the tag is lost.
  * @constant    NFCReaderTransceiveErrorRetryExceeded                           Maximum data transmission retry has reached.
  * @constant    NFCReaderTransceiveErrorTagResponseError                        Tag response is invalid.  Additional error information may be contain in the underlying user info dictionary.
  * @constant    NFCReaderTransceiveErrorSessionInvalidated                      Session has been previously invalidated.
+ * @constant    NFCReaderTransceiveErrorPacketTooLong                           Packet length has exceeded the limit.
  * @constant    NFCReaderTransceiveErrorTagNotConnected                         Tag is not in the connected state.
  * @constant    NFCReaderSessionInvalidationErrorUserCanceled                   Session is invalidated by the user.
  * @constant    NFCReaderSessionInvalidationErrorSessionTimeout                 Session is timed out.
@@ -42,27 +44,29 @@
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
 typedef NS_ERROR_ENUM(NFCErrorDomain, NFCReaderError) {
-    NFCReaderErrorUnsupportedFeature = 1,
-    NFCReaderErrorSecurityViolation,
+    NFCReaderErrorUnsupportedFeature API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)                             = 1,
+    NFCReaderErrorSecurityViolation API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
     NFCReaderErrorInvalidParameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
     NFCReaderErrorInvalidParameterLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
     NFCReaderErrorParameterOutOfBound API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderErrorRadioDisabled API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos),
 
-    NFCReaderTransceiveErrorTagConnectionLost = 100,
-    NFCReaderTransceiveErrorRetryExceeded,
-    NFCReaderTransceiveErrorTagResponseError,
+    NFCReaderTransceiveErrorTagConnectionLost API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)                    = 100,
+    NFCReaderTransceiveErrorRetryExceeded API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderTransceiveErrorTagResponseError API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
     NFCReaderTransceiveErrorSessionInvalidated API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
     NFCReaderTransceiveErrorTagNotConnected API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderTransceiveErrorPacketTooLong API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos),
 
-    NFCReaderSessionInvalidationErrorUserCanceled = 200,
-    NFCReaderSessionInvalidationErrorSessionTimeout,
-    NFCReaderSessionInvalidationErrorSessionTerminatedUnexpectedly,
-    NFCReaderSessionInvalidationErrorSystemIsBusy,
-    NFCReaderSessionInvalidationErrorFirstNDEFTagRead,
+    NFCReaderSessionInvalidationErrorUserCanceled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)                = 200,
+    NFCReaderSessionInvalidationErrorSessionTimeout API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderSessionInvalidationErrorSessionTerminatedUnexpectedly API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderSessionInvalidationErrorSystemIsBusy API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
+    NFCReaderSessionInvalidationErrorFirstNDEFTagRead API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos),
 
-    NFCTagCommandConfigurationErrorInvalidParameters = 300,
+    NFCTagCommandConfigurationErrorInvalidParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)             = 300,
 
-    NFCNdefReaderSessionErrorTagNotWritable API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) = 400 ,
+    NFCNdefReaderSessionErrorTagNotWritable API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                      = 400 ,
     NFCNdefReaderSessionErrorTagUpdateFailure API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
     NFCNdefReaderSessionErrorTagSizeTooSmall API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
     NFCNdefReaderSessionErrorZeroLengthMessage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos),
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h	2020-05-02 22:37:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCFeliCaTag.h	2020-06-18 10:43:08.000000000 -0400
@@ -16,6 +16,52 @@
 @protocol NFCTag, NFCNDEFTag;
 
 /*!
+ * @discussion Request code parameter for the polling command
+ */
+typedef NS_ENUM(NSInteger, NFCFeliCaPollingRequestCode) {
+    NFCFeliCaPollingRequestCodeNoRequest API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                  = 0,
+    NFCFeliCaPollingRequestCodeSystemCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                 = 1,
+    NFCFeliCaPollingRequestCodeCommunicationPerformance API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)   = 2,
+    
+    PollingRequestCodeNoRequest API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeNoRequest", ios(13.0, 14.0))                                = NFCFeliCaPollingRequestCodeNoRequest,
+    PollingRequestCodeSystemCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeSystemCode", ios(13.0, 14.0))                              = NFCFeliCaPollingRequestCodeSystemCode,
+    PollingRequestCodeCommunicationPerformance API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCodeCommunicationPerformance", ios(13.0, 14.0))  = NFCFeliCaPollingRequestCodeCommunicationPerformance,
+} API_AVAILABLE(ios(14.0));
+
+typedef NFCFeliCaPollingRequestCode PollingRequestCode API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingRequestCode", ios(13.0, 14.0));
+/*!
+ * @discussion Time slot parameter for the polling command
+ */
+typedef NS_ENUM(NSInteger, NFCFeliCaPollingTimeSlot) {
+    NFCFeliCaPollingTimeSlotMax1 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 0,
+    NFCFeliCaPollingTimeSlotMax2 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 1,
+    NFCFeliCaPollingTimeSlotMax4 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 3,
+    NFCFeliCaPollingTimeSlotMax8 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 7,
+    NFCFeliCaPollingTimeSlotMax16 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) = 15,
+    
+    PollingTimeSlotMax1 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax1", ios(13.0, 14.0))    = NFCFeliCaPollingTimeSlotMax1,
+    PollingTimeSlotMax2 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax2", ios(13.0, 14.0))    = NFCFeliCaPollingTimeSlotMax2,
+    PollingTimeSlotMax4 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax4", ios(13.0, 14.0))    = NFCFeliCaPollingTimeSlotMax4,
+    PollingTimeSlotMax8 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax18", ios(13.0, 14.0))   = NFCFeliCaPollingTimeSlotMax8,
+    PollingTimeSlotMax16 API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlotMax16", ios(13.0, 14.0))  = NFCFeliCaPollingTimeSlotMax16,
+} API_AVAILABLE(ios(14.0));
+
+typedef NFCFeliCaPollingTimeSlot PollingTimeSlot API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaPollingTimeSlot", ios(13.0, 14.0));
+
+/*!
+ * @discussion Encryption Identifier parameter in response of Request Service V2
+ */
+typedef NS_ENUM(NSInteger, NFCFeliCaEncryptionId) {
+    NFCFeliCaEncryptionIdAES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)       = 0x4F,
+    NFCFeliCaEncryptionIdAES_DES API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)   = 0x41,
+    
+    EncryptionIdAES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES", ios(13.0, 14.0))            = NFCFeliCaEncryptionIdAES,
+    EncryptionIdAES_DES API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionIdAES_DES", ios(13.0, 14.0))    = NFCFeliCaEncryptionIdAES_DES,
+};
+
+typedef NFCFeliCaEncryptionId EncryptionId API_DEPRECATED_WITH_REPLACEMENT("NFCFeliCaEncryptionId", ios(13.0, 14.0));
+
+/*!
  * @protocol NFCFeliCaTag
  *
  * @discussion  A @link NFCTagReaderSession @link/ reader session returns an instance conforming to this protocol
@@ -37,34 +83,6 @@
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
 @protocol NFCFeliCaTag <NFCTag, NFCNDEFTag>
 
-/*!
- * @discussion Request code parameter for the polling command
- */
-typedef NS_ENUM(NSInteger, PollingRequestCode) {
-    PollingRequestCodeNoRequest = 0,
-    PollingRequestCodeSystemCode = 1,
-    PollingRequestCodeCommunicationPerformance = 2,
-};
-
-/*!
- * @discussion Time slot parameter for the polling command
- */
-typedef NS_ENUM(NSInteger, PollingTimeSlot) {
-    PollingTimeSlotMax1 = 0,
-    PollingTimeSlotMax2 = 1,
-    PollingTimeSlotMax4 = 3,
-    PollingTimeSlotMax8 = 7,
-    PollingTimeSlotMax16 = 15,
-};
-
-/*!
- * @discussion Encryption Identifier parameter in response of Request Service V2
- */
-typedef NS_ENUM(NSInteger, EncryptionId) {
-    EncryptionIdAES = 0x4F,
-    EncryptionIdAES_DES = 0x41,
-};
-
 @required
 
 /*!
@@ -104,8 +122,8 @@
  *                          Polling with wildcard value in the upper or lower byte is not supported.
  */
 - (void)pollingWithSystemCode:(NSData *)systemCode
-                  requestCode:(PollingRequestCode)requestCode
-                     timeSlot:(PollingTimeSlot)timeSlot
+                  requestCode:(NFCFeliCaPollingRequestCode)requestCode
+                     timeSlot:(NFCFeliCaPollingTimeSlot)timeSlot
             completionHandler:(void(^)(NSData *pmm, NSData *requestData, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
@@ -191,7 +209,7 @@
  * @discussion              Request Service V2 command defined by FeliCa card specification.  Refer to the FeliCa specification for details.
  */
 - (void)requestServiceV2WithNodeCodeList:(NSArray<NSData *> *)nodeCodeList
-                       completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, EncryptionId encryptionIdentifier, NSArray<NSData *> *nodeKeyVersionListAES, NSArray<NSData *> *nodeKeyVersionListDES, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+                       completionHandler:(void(^)(NSInteger statusFlag1, NSInteger statusFlag2, NFCFeliCaEncryptionId encryptionIdentifier, NSArray<NSData *> *nodeKeyVersionListAES, NSArray<NSData *> *nodeKeyVersionListDES, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method requestSpecificationVersionWithCompletionHandler:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2020-05-02 22:37:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO15693Tag.h	2020-06-18 10:43:08.000000000 -0400
@@ -15,6 +15,36 @@
 @class NFCTagCommandConfiguration;
 @protocol NFCTag, NFCNDEFTag;
 
+typedef NS_OPTIONS(uint8_t, NFCISO15693RequestFlag) {
+    NFCISO15693RequestFlagDualSubCarriers API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)     = (1 << 0),
+    NFCISO15693RequestFlagHighDataRate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)        = (1 << 1),
+    NFCISO15693RequestFlagProtocolExtension API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)   = (1 << 3),
+    NFCISO15693RequestFlagSelect API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)              = (1 << 4),
+    NFCISO15693RequestFlagAddress API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)             = (1 << 5),
+    NFCISO15693RequestFlagOption API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)              = (1 << 6),
+    NFCISO15693RequestFlagCommandSpecificBit8 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos) = (1 << 7),
+    
+    RequestFlagDualSubCarriers API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagDualSubCarriers", ios(11.0, 14.0))    = NFCISO15693RequestFlagDualSubCarriers,
+    RequestFlagHighDataRate API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagHighDataRate", ios(11.0,14.0))           = NFCISO15693RequestFlagHighDataRate,
+    RequestFlagProtocolExtension API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagProtocolExtension", ios(11.0,14.0)) = NFCISO15693RequestFlagProtocolExtension,
+    RequestFlagSelect API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagSelect", ios(11.0,14.0))                       = NFCISO15693RequestFlagSelect,
+    RequestFlagAddress API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagAddress", ios(11.0,14.0))                     = NFCISO15693RequestFlagAddress,
+    RequestFlagOption API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlagOption", ios(11.0,14.0))                       = NFCISO15693RequestFlagOption
+
+} API_AVAILABLE(ios(14.0));
+
+typedef NFCISO15693RequestFlag RequestFlag API_AVAILABLE(ios(11.0)) API_DEPRECATED_WITH_REPLACEMENT("NFCISO15693RequestFlag", ios(11.0, 14.0));
+
+typedef NS_OPTIONS(uint8_t, NFCISO15693ResponseFlag) {
+    NFCISO15693ResponseFlagError API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)                     = (1 << 0),
+    NFCISO15693ResponseFlagResponseBufferValid API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)       = (1 << 1),
+    NFCISO15693ResponseFlagFinalResponse API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)             = (1 << 2),
+    NFCISO15693ResponseFlagProtocolExtension API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)         = (1 << 3),
+    NFCISO15693ResponseFlagBlockSecurityStatusBit5 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)   = (1 << 4),
+    NFCISO15693ResponseFlagBlockSecurityStatusBit6 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)   = (1 << 5),
+    NFCISO15693ResponseFlagWaitTimeExtension API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos)         = (1 << 6),
+} API_AVAILABLE(ios(14.0));
+
 /*!
  * @class       NFCISO15693CustomCommandConfiguration
  *
@@ -27,17 +57,17 @@
 /*!
  * @discussion  Manufacturer code. Valid range is 0x00 to 0xFF.
  */
-@property (nonatomic, assign) NSUInteger manufacturerCode;
+@property (nonatomic, assign) NSUInteger manufacturerCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion  Manufacturer Custom Command Index.  Valid range is 0xA0 to 0xDF.
  */
-@property (nonatomic, assign) NSUInteger customCommandCode;
+@property (nonatomic, assign) NSUInteger customCommandCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion  Custom request data.
  */
-@property (nonatomic, copy) NSData *requestParameters;
+@property (nonatomic, copy) NSData *requestParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method initWithManufacturerCode:customCommandCode:requestParameters:
@@ -50,7 +80,7 @@
  */
 - (instancetype)initWithManufacturerCode:(NSUInteger)manufacturerCode
                        customCommandCode:(NSUInteger)customCommandCode
-                       requestParameters:(nullable NSData *)requestParameters;
+                       requestParameters:(nullable NSData *)requestParameters API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method initWithManufacturerCode:customCommandCode:requestParameters:maximumRetries:retryInterval:
@@ -65,7 +95,7 @@
                        customCommandCode:(NSUInteger)customCommandCode
                        requestParameters:(nullable NSData *)requestParameters
                           maximumRetries:(NSUInteger)maximumRetries
-                           retryInterval:(NSTimeInterval)retryInterval;
+                           retryInterval:(NSTimeInterval)retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 @end
 
 /*!
@@ -79,18 +109,18 @@
 /*!
  * @discussion  Range to read in blocks.  Valid start index range is 0x00 to 0xFF.  Length shall not be 0.
  */
-@property (nonatomic, assign) NSRange range;
+@property (nonatomic, assign) NSRange range API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion  Number of blocks to read per Read Multiple Blocks command. This may be limited by the tag hardware.
  */
-@property (nonatomic, assign) NSUInteger chunkSize;
+@property (nonatomic, assign) NSUInteger chunkSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion  Initialize with default zero maximum retry and zero retry interval.
  */
 - (instancetype)initWithRange:(NSRange)range
-                    chunkSize:(NSUInteger)chunkSize;
+                    chunkSize:(NSUInteger)chunkSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 /*!
  * @method initWithRange:chunkSize:maximumRetries:retryInterval:
  *
@@ -102,7 +132,7 @@
 - (instancetype)initWithRange:(NSRange)range
                     chunkSize:(NSUInteger)chunkSize
                maximumRetries:(NSUInteger)maximumRetries
-                retryInterval:(NSTimeInterval)retryInterval;
+                retryInterval:(NSTimeInterval)retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 @end
 
@@ -115,37 +145,28 @@
  *              entitlement to receive this tag object from the @link NFCReaderSessionDelegate @link/ delegate.
  *              @link NFCReaderErrorSecurityViolation @link/ will be returned from the @link NFCTagReaderSessionDelegate @link/ invalidation method if the required
  *              entitlement is missing when session is started.
- *              Tag must be in the connected state for NFCNDEFTag protocol properties and methods to work correctly.
+ *              Tag must be in the connected state for NFCNDEFTag protocol properties and methods to work correctly.  Each data frame send out by the reader may not
+ *              exceed 256 bytes total.
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
 @protocol NFCISO15693Tag <NFCTag, NFCNDEFTag>
 
-typedef NS_OPTIONS(uint8_t, RequestFlag) {
-    RequestFlagDualSubCarriers      = (1 << 0),
-    RequestFlagHighDataRate         = (1 << 1),
-    RequestFlagProtocolExtension    = (1 << 3),
-    RequestFlagSelect               = (1 << 4),
-    RequestFlagAddress              = (1 << 5),
-    RequestFlagOption               = (1 << 6),
-};
-
-
 @required
 
 /*!
  * @discussion The 64 bit hardware UID of the tag. Data is in Big Endian byte order.
  */
-@property (nonatomic, readonly, copy) NSData *identifier;
+@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion  The IC manufacturer code (bits 56 – 49) in UID according to ISO/IEC 7816-6:2004.
  */
-@property (nonatomic, readonly) NSUInteger icManufacturerCode;
+@property (nonatomic, readonly) NSUInteger icManufacturerCode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion  The IC serial number (bits 48 – 1) in UID assigned by the manufacturer.  Data is in Big Endian byte order.
  */
-@property (nonatomic, readonly, copy) NSData *icSerialNumber;
+@property (nonatomic, readonly, copy) NSData *icSerialNumber API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 
 #pragma mark - Legacy APIs
@@ -216,7 +237,7 @@
  * @discussion              Read single block command (0x20 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)readSingleBlockWithRequestFlags:(RequestFlag)flags
+- (void)readSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                             blockNumber:(uint8_t)blockNumber
                       completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
@@ -234,7 +255,7 @@
  * @discussion              Write single block command (0x21 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)writeSingleBlockWithRequestFlags:(RequestFlag)flags
+- (void)writeSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                              blockNumber:(uint8_t)blockNumber
                                dataBlock:(NSData *)dataBlock
                        completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
@@ -253,7 +274,7 @@
 * @discussion              Lock block command (0x22 command code) as defined in ISO15693-3 specification.  Address flag is automatically
 *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
 */
-- (void)lockBlockWithRequestFlags:(RequestFlag)flags
+- (void)lockBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                       blockNumber:(uint8_t)blockNumber
                 completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
@@ -273,7 +294,7 @@
  * @discussion              Read multiple blocks command (0x23 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)readMultipleBlocksWithRequestFlags:(RequestFlag)flags
+- (void)readMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
                                 blockRange:(NSRange)blockRange
                          completionHandler:(void(^)(NSArray<NSData *> *dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
@@ -292,7 +313,7 @@
  * @discussion              Write multiple blocks command (0x24 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)writeMultipleBlocksWithRequestFlags:(RequestFlag)flags
+- (void)writeMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
                                  blockRange:(NSRange)blockRange
                                  dataBlocks:(NSArray<NSData *> *)dataBlocks
                           completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
@@ -309,7 +330,7 @@
  * @discussion              Select command (0x25 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)selectWithRequestFlags:(RequestFlag)flags
+- (void)selectWithRequestFlags:(NFCISO15693RequestFlag)flags
              completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
@@ -324,7 +345,7 @@
  * @discussion              Reset To Ready command (0x26 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)resetToReadyWithRequestFlags:(RequestFlag)flags
+- (void)resetToReadyWithRequestFlags:(NFCISO15693RequestFlag)flags
                    completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
@@ -340,7 +361,7 @@
  * @discussion              Write AFI command (0x27 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)writeAFIWithRequestFlag:(RequestFlag)flags
+- (void)writeAFIWithRequestFlag:(NFCISO15693RequestFlag)flags
                             afi:(uint8_t)afi
               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
@@ -356,7 +377,7 @@
  * @discussion              Lock AFI command (0x28 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)lockAFIWithRequestFlag:(RequestFlag)flags
+- (void)lockAFIWithRequestFlag:(NFCISO15693RequestFlag)flags
              completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
@@ -372,7 +393,7 @@
  * @discussion              Write DSFID command (0x29 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)writeDSFIDWithRequestFlag:(RequestFlag)flags
+- (void)writeDSFIDWithRequestFlag:(NFCISO15693RequestFlag)flags
                             dsfid:(uint8_t)dsfid
                 completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
@@ -385,11 +406,25 @@
  *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
  *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
  *
+ * @discussion              Use the replacement -lockDSFIDWithRequestFlag:completionHandler:.
+ */
+- (void)lockDFSIDWithRequestFlag:(NFCISO15693RequestFlag)flags
+               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_DEPRECATED_WITH_REPLACEMENT("lockDSFIDWithRequestFlag:completionHandler:", ios(13.0, 14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method lockDSFIDWithRequestFlag:completionHandler:
+ *
+ * @param flags             Request flags.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+ *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+ *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+ *
  * @discussion              Lock DSFID command (0x2A command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)lockDFSIDWithRequestFlag:(RequestFlag)flags
-               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)lockDSFIDWithRequestFlag:(NFCISO15693RequestFlag)flags
+               completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method getSystemInfoWithRequestFlag:completionHandler:
@@ -399,15 +434,38 @@
  *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
  *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
  *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
- *                          Value of -1 will be returned from dsfid, afi, blockSize, blockNumber, or icReference if tag response does not contain the information.
+ *                          Value of -1 will be returned from dsfid, afi, blockSize, blockCount, or icReference if tag response does not contain the information.
  *                          blockSize returns the actual block size in bytes ranged from 1 to 32.  blockCount returns the actual number of blocks
  *                          ranged from 1 to 256 blocks.
  *
- * @discussion              Get system information command (0x2B command code) as defined in ISO15693-3 specification.  Address flag is automatically
- *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
+ * @discussion              Use the replacement -getSystemInfoAndUIDWithRequestFlag:completionHandler:.
  */
-- (void)getSystemInfoWithRequestFlag:(RequestFlag)flags
-                   completionHandler:(void(^)(NSInteger dsfid, NSInteger afi, NSInteger blockSize, NSInteger blockCount, NSInteger icReference, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+- (void)getSystemInfoWithRequestFlag:(NFCISO15693RequestFlag)flags
+                   completionHandler:(void(^)(NSInteger dsfid, NSInteger afi, NSInteger blockSize, NSInteger blockCount, NSInteger icReference, NSError * _Nullable error))completionHandler API_DEPRECATED_WITH_REPLACEMENT("getSystemInfoAndUIDWithRequestFlag:completionHandler:", ios(13.0, 14.0))  API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+* @method getSystemInfoAndUIDWithRequestFlag:completionHandler:
+*
+* @param flags             Request flags.
+* @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+*                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+*                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+*                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+*                          Value of -1 will be returned from dsfid, afi, blockSize, blockCount, or icReference, and a nil UID value if tag response does not contain the information.
+*                          blockSize returns the actual block size in bytes ranged from 1 to 32.  blockCount returns the actual number of blocks
+*                          ranged from 1 to 256 blocks.  64bits UID value in little endian byte order from the response packet is returned.
+*
+* @discussion              Get system information command (0x2B command code) as defined in ISO15693-3 specification.  Address flag is automatically
+*                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
+*/
+- (void)getSystemInfoAndUIDWithRequestFlag:(NFCISO15693RequestFlag)flags
+                         completionHandler:(void(^)(NSData * _Nullable uid,
+                                                    NSInteger dsfid,
+                                                    NSInteger afi,
+                                                    NSInteger blockSize,
+                                                    NSInteger blockCount,
+                                                    NSInteger icReference,
+                                                    NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method getMultipleBlockSecurityStatusWithRequestFlag:blockRange:completionHandler:
@@ -423,10 +481,21 @@
  * @discussion              Get multiple block security status command (0x2C command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)getMultipleBlockSecurityStatusWithRequestFlag:(RequestFlag)flags
+- (void)getMultipleBlockSecurityStatusWithRequestFlag:(NFCISO15693RequestFlag)flags
                                            blockRange:(NSRange)blockRange
                                     completionHandler:(void(^)(NSArray<NSNumber *> *securityStatus, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
+/*!
+ * @method fastReadMultipleBlocksWithRequestFlag:blockRange:completionHandler:
+ * @param flags             Request flags.
+ * @param blockRange        The range of blocks.  Valid start index range is 0 to 255 inclusively.  Valid length is 1 to 256 inclusively.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *
+ * @discussion              Fast read multiple blocks command (0x2D command code) as defined in ISO15693-3 specification.
+ */
+- (void)fastReadMultipleBlocksWithRequestFlag:(NFCISO15693RequestFlag)flags
+                                   blockRange:(NSRange)blockRange
+                            completionHandler:(void(^)(NSArray<NSData *> * dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method customCommandWithRequestFlag:customCommandCode:customRequestParameters:completionHandler:
@@ -443,15 +512,11 @@
  * @discussion                      Custom command (0xA0 to 0xDF command code) as defined in ISO15693-3 specification.  IC manufacturer code from the tag is
  *                                  automatically inserted after the command byte before appending the custom request parameters in forming the packet.
  */
-- (void)customCommandWithRequestFlag:(RequestFlag)flags
+- (void)customCommandWithRequestFlag:(NFCISO15693RequestFlag)flags
                    customCommandCode:(NSInteger)customCommandCode
              customRequestParameters:(NSData *)customRequestParameters
                    completionHandler:(void(^)(NSData *customResponseParameters, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
-/*
- * The following is defined by the NFC Forum Type 5 tag specification
- */
-
 /*!
  * @method extendedReadSingleBlockWithRequestFlags:blockNumber:completionHandler:
  *
@@ -463,10 +528,10 @@
  *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
  *                          If Option flag in the request flags is set, then first byte of the returned data block will contain the associated block security status.
  *
- * @discussion              Extended read single block command (0x30 command code) as defined in NFC Forum Type 5 tag specification.  Address flag is automatically
+ * @discussion              Extended read single block command (0x30 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)extendedReadSingleBlockWithRequestFlags:(RequestFlag)flags
+- (void)extendedReadSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                                     blockNumber:(NSInteger)blockNumber
                               completionHandler:(void(^)(NSData *data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
@@ -481,10 +546,10 @@
  *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
  *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
  *
- * @discussion              Extended write single block command (0x31 command code) as defined in NFC Forum Type 5 tag specification.  Address flag is automatically
+ * @discussion              Extended write single block command (0x31 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)extendedWriteSingleBlockWithRequestFlags:(RequestFlag)flags
+- (void)extendedWriteSingleBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                                      blockNumber:(NSInteger)blockNumber
                                        dataBlock:(NSData *)dataBlock
                                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
@@ -499,10 +564,10 @@
  *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
  *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
  *
- * @discussion              Extende lock single block command (0x32 command code) as defined in NFC Forum Type 5 tag specification.  Address flag is automatically
+ * @discussion              Extende lock single block command (0x32 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)extendedLockBlockWithRequestFlags:(RequestFlag)flags
+- (void)extendedLockBlockWithRequestFlags:(NFCISO15693RequestFlag)flags
                               blockNumber:(NSInteger)blockNumber
                         completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
@@ -518,12 +583,148 @@
  *                          Successfully read data blocks will be returned from NSData object.  If Option flag in the request flags is set,
  *                          then first byte of each returned data blocks will contain the associated block security status.
  *
- * @discussion              Extended read multiple block command (0x33 command code) as defined in NFC Forum Type 5 tag specification.  Address flag is automatically
+ * @discussion              Extended read multiple block command (0x33 command code) as defined in ISO15693-3 specification.  Address flag is automatically
  *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
  */
-- (void)extendedReadMultipleBlocksWithRequestFlags:(RequestFlag)flags
+- (void)extendedReadMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
                                         blockRange:(NSRange)blockRange
                                  completionHandler:(void(^)(NSArray<NSData *> *dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method extendedWriteMultipleBlocksWithRequestFlags:blockRange:dataBlocks:completionHandler:
+ *
+ * @param flags             Request flags.
+ * @param blockRange        The range of blocks.  Valid start index range is 0 to 65535 inclusively.  Valid length is 1 to 65536 inclusively.
+ * @param dataBlocks        Blocks of data represented in NSArray of NSData.  The number of blocks shall match the length value of the blockRange parameter.
+ *                          Each block element should have identical size and should match the physical block size of the tag.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+ *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+ *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+ *
+ * @discussion              Extended write multiple block command (0x34 command code) as defined in ISO15693-3 specification. Address flag is automatically
+ *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
+ */
+- (void)extendedWriteMultipleBlocksWithRequestFlags:(NFCISO15693RequestFlag)flags
+                                         blockRange:(NSRange)blockRange
+                                         dataBlocks:(NSArray<NSData *> *)dataBlocks
+                                  completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method authenticateWithRequestFlags:cryptoSuiteIdentifier:message:completionHandler:
+ *
+ * @param flags                 Request flags.
+ * @param cryptoSuiteIdentifier 8 bits Crypto Suite Indicator as defined in ISO/IEC 29167 specification.
+ * @param message               Content of the Authenticate command as dictated by the Crypto Suite Indicator.
+ * @param completionHandler     Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *                              A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+ *                              A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+ *                              responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+ *                              Successfully command response will be return as NSData object excluding the 8 bits response flag.
+ *
+ * @discussion                  Authenticate command (0x35 command code) as defined in ISO15693-3 specification.  Please note that in-process reply is returned to the caller without any processing.
+ */
+- (void)authenticateWithRequestFlags:(NFCISO15693RequestFlag)flags
+               cryptoSuiteIdentifier:(NSInteger)cryptoSuiteIdentifier
+                             message:(NSData *)message
+                   completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method keyUpdateWithRequestFlags:message:completionHandler:
+ *
+ * @param flags             Request flags.
+ * @param keyIdentifier     8 bits key identifier
+ * @param message           Content of the Key Update command as dictated by the Crypto Suite Indicator used in Authenticate.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+ *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+ *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+ *                          Successfully command response will be return as NSData object excluding the 8 bits response flag.
+ *
+ * @discussion              Key update command (0x36 command code) as defined in ISO15693-3 specification.  Please note that in-process reply is returned to the caller without any processing.
+ */
+- (void)keyUpdateWithRequestFlags:(NFCISO15693RequestFlag)flags
+                    keyIdentifier:(NSInteger)keyIdentifier
+                          message:(NSData *)message
+                completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * response, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method challengeWithRequestFlags:message:completionHandler:
+ *
+ * @param flags                 Request flags.
+ * @param cryptoSuiteIdentifier 8 bits Crypto Suite Indicator as defined in ISO/IEC 29167 specification.
+ * @param message               Content of the Key Update command as dictated by the Crypto Suite Indicator used in Authenticate.
+ * @param completionHandler     Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *                              A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+ *                              A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+ *                              responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+ *
+ * @discussion                  Challenge command (0x39 command code) as defined in ISO15693-3 specification.
+ */
+- (void)challengeWithRequestFlags:(NFCISO15693RequestFlag)flags
+            cryptoSuiteIdentifier:(NSInteger)cryptoSuiteIdentifier
+                          message:(NSData *)message
+                completionHandler:(void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method readBufferWithRequestFlags:completionHandler:
+ *
+ * @param flags             Request flags.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+ *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+ *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+ *                          Successfully command response will be return as NSData object excluding the 8 bits response flag.
+ *
+ * @discussion              Read buffer command (0x3A command code) as defined in ISO15693-3 specification.
+ */
+- (void)readBufferWithRequestFlags:(NFCISO15693RequestFlag)flags
+                 completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method extendedGetMultipleBlockSecurityStatusWithRequestFlag:blockRange:completionHandler:
+ *
+ * @param flags             Request flags.
+ * @param blockRange        The range of blocks.  Valid start index range is 0 to 255 inclusively.  Valid length is 1 to 256 inclusively.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *                          A @link NFCErrorDomain @link/ error is returned when there is a communication issue with the tag.
+ *                          A @link NFCISO15693TagResponseErrorKey @link/ in NSError userInfo dictionary is returned when the tag
+ *                          responded to the command with an error, and the error code value is defined in ISO15693-3 specification.
+ *                          The 8 bits security status of the requested blocks are returned in NSArray; the array will be empty when error occurs.
+ *
+ * @discussion              Get multiple block security status command (0x3C command code) as defined in ISO15693-3 specification.  Address flag is automatically
+ *                          enforced by default and the tag's UID is sent with the command; setting RequestFlagSelect to flags will disable the Address flag.
+ */
+- (void)extendedGetMultipleBlockSecurityStatusWithRequestFlag:(NFCISO15693RequestFlag)flags
+                                                   blockRange:(NSRange)blockRange
+                                            completionHandler:(void(^)(NSArray<NSNumber *> *securityStatus, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+
+/*!
+ * @method extendedFastReadMultipleBlocksWithRequestFlag:blockRange:completionHandler:
+ * @param flags             Request flags.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *
+ * @discussion              Fast read multiple blocks command (0x3D command code) as defined in ISO15693-3 specification.
+ */
+- (void)extendedFastReadMultipleBlocksWithRequestFlag:(NFCISO15693RequestFlag)flags
+                                           blockRange:(NSRange)blockRange
+                                    completionHandler:(void(^)(NSArray<NSData *> * dataBlocks, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+/*!
+ * @method sendRequestWithFlag:commandCode:parameters:data:completionHandler:
+ * @param flags             Request flags.
+ * @param commandCode       8 bits command code.
+ * @param data              Data follows after the command code.
+ * @param completionHandler Completion handler called when the operation is completed.  error is nil if operation succeeds.
+ *
+ * @discussion              Send a command according to the ISO15693-3 specification.  The request data frame is concatenation of 8 bits request flag, 8 bits command code, and optional data.
+ *                          Total length of the data frame cannot exceed 256 bytes.  The 8 bits response flag and the data are returned in the completion handler.
+ */
+- (void)sendRequestWithFlag:(NSInteger)flags
+                commandCode:(NSInteger)commandCode
+                       data:(NSData * _Nullable)data
+          completionHandler:(void(^)(NFCISO15693ResponseFlag responseFlag, NSData * _Nullable data, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h	2020-05-02 22:39:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCISO7816Tag.h	2020-06-18 10:43:08.000000000 -0400
@@ -23,32 +23,32 @@
 /*!
  * @property instructionClass   Class (CLA) byte.
  */
-@property (nonatomic, readonly, assign) uint8_t instructionClass;
+@property (nonatomic, readonly, assign) uint8_t instructionClass API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property instructionCode    Instruction (INS) byte.
  */
-@property (nonatomic, readonly, assign) uint8_t instructionCode;
+@property (nonatomic, readonly, assign) uint8_t instructionCode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property p1Parameter     P1 parameter.
  */
-@property (nonatomic, readonly, assign) uint8_t p1Parameter;
+@property (nonatomic, readonly, assign) uint8_t p1Parameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property p2Parameter     P2 parameter.
  */
-@property (nonatomic, readonly, assign) uint8_t p2Parameter;
+@property (nonatomic, readonly, assign) uint8_t p2Parameter API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property data   Data field; nil if data field is absent
  */
-@property (nonatomic, readonly, copy, nullable) NSData *data;
+@property (nonatomic, readonly, copy, nullable) NSData *data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property expectedResponseLength     Expected response length (Le).  -1 means no response data field is expected.
  */
-@property (readonly, assign, nonatomic) NSInteger expectedResponseLength;
+@property (readonly, assign, nonatomic) NSInteger expectedResponseLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 - (instancetype)init NS_UNAVAILABLE;
 
@@ -73,7 +73,7 @@
                              p1Parameter:(uint8_t)p1Parameter
                              p2Parameter:(uint8_t)p2Parameter
                                     data:(NSData *)data
-                  expectedResponseLength:(NSInteger)expectedResponseLength;
+                  expectedResponseLength:(NSInteger)expectedResponseLength API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method initWithData:
@@ -82,7 +82,7 @@
  *
  * @return nil if input data does not contain a valid APDU.
  */
-- (_Nullable instancetype)initWithData:(NSData *)data;
+- (_Nullable instancetype)initWithData:(NSData *)data API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 @end
 
@@ -119,23 +119,23 @@
 /*!
  * @discussion The hardware UID of the tag.
  */
-@property (nonatomic, readonly, copy) NSData *identifier;
+@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion The optional historical bytes extracted from the Type A Answer To Select response.
  */
-@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes;
+@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion The optional Application Data bytes extracted from the Type B Answer To Request response.
  */
-@property (nonatomic, readonly, copy, nullable) NSData *applicationData;
+@property (nonatomic, readonly, copy, nullable) NSData *applicationData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion Indicates if @link applicationData @link/ follows proprietary data coding.  If false, the format of the application data is
  *             defined in the ISO14443-3 specification.
  */
-@property (nonatomic, readonly) BOOL proprietaryApplicationDataCoding;
+@property (nonatomic, readonly) BOOL proprietaryApplicationDataCoding API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method sendCommandAPDU:completionHandler:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h	2020-05-02 22:37:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCMiFareTag.h	2020-06-18 10:43:08.000000000 -0400
@@ -26,10 +26,10 @@
  */
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
 typedef NS_ENUM(NSUInteger, NFCMiFareFamily) {
-    NFCMiFareUnknown        = 1,
-    NFCMiFareUltralight     = 2,
-    NFCMiFarePlus           = 3,
-    NFCMiFareDESFire        = 4,
+    NFCMiFareUnknown API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)       = 1,
+    NFCMiFareUltralight API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)    = 2,
+    NFCMiFarePlus API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)          = 3,
+    NFCMiFareDESFire API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)       = 4,
 };
 
 
@@ -54,12 +54,12 @@
 /*!
  * @discussion The hardware UID of the tag.
  */
-@property (nonatomic, readonly, copy) NSData *identifier;
+@property (nonatomic, readonly, copy) NSData *identifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion The optional historical bytes extracted from the Answer To Select response.
  */
-@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes;
+@property (nonatomic, readonly, copy, nullable) NSData *historicalBytes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method sendMiFareCommand:completionHandler:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h	2020-02-29 03:29:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h	2020-06-06 06:53:09.000000000 -0400
@@ -17,13 +17,13 @@
  *             from NFC Forum.
  */
 typedef NS_ENUM(uint8_t, NFCTypeNameFormat) {
-    NFCTypeNameFormatEmpty             = 0x00,
-    NFCTypeNameFormatNFCWellKnown      = 0x01,
-    NFCTypeNameFormatMedia             = 0x02,
-    NFCTypeNameFormatAbsoluteURI       = 0x03,
-    NFCTypeNameFormatNFCExternal       = 0x04,
-    NFCTypeNameFormatUnknown           = 0x05,
-    NFCTypeNameFormatUnchanged         = 0x06
+    NFCTypeNameFormatEmpty API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)            = 0x00,
+    NFCTypeNameFormatNFCWellKnown API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x01,
+    NFCTypeNameFormatMedia API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)            = 0x02,
+    NFCTypeNameFormatAbsoluteURI API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)      = 0x03,
+    NFCTypeNameFormatNFCExternal API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)      = 0x04,
+    NFCTypeNameFormatUnknown API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)          = 0x05,
+    NFCTypeNameFormatUnchanged API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)        = 0x06
 };
 
 /*!
@@ -35,10 +35,10 @@
 NS_EXTENSION_UNAVAILABLE("Not available to extensions") API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
 @interface NFCNDEFPayload : NSObject<NSSecureCoding>
 
-@property (nonatomic, assign) NFCTypeNameFormat typeNameFormat;
-@property (nonatomic, copy) NSData *type;
-@property (nonatomic, copy) NSData *identifier;
-@property (nonatomic, copy) NSData *payload;
+@property (nonatomic, assign) NFCTypeNameFormat typeNameFormat API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, copy) NSData *type API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, copy) NSData *identifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+@property (nonatomic, copy) NSData *payload API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h	2020-05-02 22:39:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFTag.h	2020-06-18 10:43:08.000000000 -0400
@@ -23,9 +23,9 @@
  */
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
 typedef NS_ENUM(NSUInteger, NFCNDEFStatus) {
-    NFCNDEFStatusNotSupported   = 1,
-    NFCNDEFStatusReadWrite      = 2,
-    NFCNDEFStatusReadOnly       = 3,
+    NFCNDEFStatusNotSupported API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 1,
+    NFCNDEFStatusReadWrite API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 2,
+    NFCNDEFStatusReadOnly API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)      = 3,
 };
 
 /*!
@@ -45,7 +45,7 @@
  *
  * @discussion  Check whether a detected NDEF tag is available.
  */
-@property (nonatomic, getter=isAvailable, readonly) BOOL available;
+@property (nonatomic, getter=isAvailable, readonly) BOOL available API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method queryNDEFStatusWithCompletionHandler:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h	2020-05-02 22:39:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCReaderSession.h	2020-06-06 06:53:09.000000000 -0400
@@ -34,7 +34,7 @@
  * @discussion The RF discovery polling begins immediately when a reader session is activated successfully.
  *             The @link readerSession:didDetectTags: @link/ will be called when a tag is detected.
  */
-@property (nonatomic, getter=isReady, readonly) BOOL ready;
+@property (nonatomic, getter=isReady, readonly) BOOL ready API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property alertMessage
@@ -43,7 +43,7 @@
  *             dynamically in any thread context as long as the session is valid.  This should be set prior to calling @link beginSession @link/ to display
  *             the correct message.  Use this string to provide additional context about the NFC reader mode operation.
  */
-@property (nonatomic, copy) NSString *alertMessage;
+@property (nonatomic, copy) NSString *alertMessage API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 
 /*!
@@ -54,14 +54,14 @@
  *                  conformed to the @link NFCTag @link/ protocol.  @link [NFCReaderSessionDelegate readerSession:didInvalidateWithError:] will return
  *                  errors related to the session start.
  */
-- (void)beginSession;
+- (void)beginSession API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method invalidateSession
  *
  * @discussion Closes the reader session.  The session cannot be re-used.
  */
-- (void)invalidateSession;
+- (void)invalidateSession API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method invalidateSessionWithErrorMessage:
@@ -92,7 +92,7 @@
  * @discussion      Gets called when the NFC reader session has become active. RF is enabled and reader is scanning for tags.
  *                  The @link readerSession:didDetectTags: @link/ will be called when a tag is detected.
  */
-- (void)readerSessionDidBecomeActive:(NFCReaderSession *)session;
+- (void)readerSessionDidBecomeActive:(NFCReaderSession *)session API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method readerSession:didInvalidateWithError:
@@ -103,7 +103,7 @@
  * @discussion      Gets called when a session becomes invalid.  At this point the client is expected to discard
  *                  the returned session object.
  */
-- (void)readerSession:(NFCReaderSession *)session didInvalidateWithError:(NSError *)error;
+- (void)readerSession:(NFCReaderSession *)session didInvalidateWithError:(NSError *)error API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 @optional
 /*!
@@ -114,7 +114,7 @@
  *
  * @discussion      Gets called when the reader detects NFC tag(s) in the polling sequence.
  */
-- (void)readerSession:(NFCReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCTag>> *)tags;
+- (void)readerSession:(NFCReaderSession *)session didDetectTags:(NSArray<__kindof id<NFCTag>> *)tags API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 @end
 
@@ -129,21 +129,21 @@
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
 @interface NFCReaderSession : NSObject<NFCReaderSession>
 
-@property (nonatomic, weak, readonly) id delegate;
+@property (nonatomic, weak, readonly) id delegate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property readingAvailable
  *
  * @discussion YES if device supports NFC tag reading.
  */
-@property (class, nonatomic, readonly) BOOL readingAvailable;
+@property (class, nonatomic, readonly) BOOL readingAvailable API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property sessionQueue
  *
  * @discussion  The NFCReaderSessionDelegate delegate callbacks and the completion block handlers for tag operation will be dispatched on this queue.
  */
-@property (nonatomic, readonly) dispatch_queue_t sessionQueue;
+@property (nonatomic, readonly) dispatch_queue_t sessionQueue API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h	2020-05-02 22:39:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTag.h	2020-06-18 10:43:08.000000000 -0400
@@ -22,10 +22,10 @@
  */
 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)
 typedef NS_ENUM(NSUInteger, NFCTagType) {
-    NFCTagTypeISO15693 = 1,
-    NFCTagTypeFeliCa API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) = 2,
-    NFCTagTypeISO7816Compatible API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) = 3,
-    NFCTagTypeMiFare API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos) = 4,
+    NFCTagTypeISO15693 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos)           = 1,
+    NFCTagTypeFeliCa API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)             = 2,
+    NFCTagTypeISO7816Compatible API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 3,
+    NFCTagTypeMiFare API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)             = 4,
 };
 
 @protocol NFCReaderSession;
@@ -50,14 +50,14 @@
  * 
  * @discussion See @link CNFCTagType @link/
  */
-@property (nonatomic, readonly, assign) NFCTagType type;
+@property (nonatomic, readonly, assign) NFCTagType type API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property    session
  *
  * @discussion  Session that provides this tag.
  */
-@property (nonatomic, weak, readonly) id<NFCReaderSession> session;
+@property (nonatomic, weak, readonly) id<NFCReaderSession> session API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property available:
@@ -67,7 +67,7 @@
  *
  * @discussion  Check whether a detected tag is available.
  */
-@property (nonatomic, getter=isAvailable, readonly) BOOL available;
+@property (nonatomic, getter=isAvailable, readonly) BOOL available API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method asNFCISO15693Tag
@@ -112,12 +112,12 @@
 /*!
  * @discussion  Maximum number of retries.  Valid value is 0 to 256.  Default is 0.
  */
-@property (nonatomic, assign) NSUInteger maximumRetries;
+@property (nonatomic, assign) NSUInteger maximumRetries API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @discussion  Delay in seconds before retry occurs.  Default is 0.
  */
-@property (nonatomic, assign) NSTimeInterval retryInterval;
+@property (nonatomic, assign) NSTimeInterval retryInterval API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h	2020-05-02 22:39:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCTagReaderSession.h	2020-06-06 06:53:09.000000000 -0400
@@ -92,9 +92,9 @@
  * @constant NFCPollingISO18092     NFCTagTypeFeliCa tag will be discovered.
  */
 typedef NS_OPTIONS(NSInteger, NFCPollingOption) {
-    NFCPollingISO14443      = 0x1,
-    NFCPollingISO15693      = 0x2,
-    NFCPollingISO18092      = 0x4,
+    NFCPollingISO14443 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x1,
+    NFCPollingISO15693 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x2,
+    NFCPollingISO18092 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 0x4,
 };
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2020-05-02 22:39:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCVASReaderSession.h	2020-06-18 10:41:51.000000000 -0400
@@ -16,43 +16,48 @@
 @class NFCVASReaderSession;
 
 /*!
- * @class NFCVASCommandConfiguration
+ * @enum NFCVASMode
  *
- * @discussion Configuration for one GET VAS DATA command.
+ * @constant NFCVASModeURLOnly     Reserved.
+ * @constant NFCVASModeNormal      Full VAS protocol.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
-@interface NFCVASCommandConfiguration : NSObject<NSCopying>
+typedef NS_ENUM(NSInteger, NFCVASMode) {
+    NFCVASModeURLOnly API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)    = 0,
+    NFCVASModeNormal API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)     = 1,
+    
+    VASModeURLOnly API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeURLOnly", ios(13.0, 14.0))    = NFCVASModeURLOnly,
+    VASModeNormal API_DEPRECATED_WITH_REPLACEMENT("NFCVASModeNormal", ios(13.0, 14.0))      = NFCVASModeNormal,
+} API_AVAILABLE(ios(14.0));
+
+typedef NFCVASMode VASMode API_DEPRECATED_WITH_REPLACEMENT("NFCVASMode", ios(13.0, 14.0));
 
 /*!
- * @enum VASMode
+ * @class NFCVASCommandConfiguration
  *
- * @constant VASModeURLOnly     Reserved.
- * @constant VASModeNormal      Full VAS protocol.
+ * @discussion Configuration for one GET VAS DATA command.
  */
-typedef NS_ENUM(NSInteger, VASMode) {
-    VASModeURLOnly  = 0,
-    VASModeNormal   = 1,
-};
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+@interface NFCVASCommandConfiguration : NSObject<NSCopying>
 
 /*!
  * @property mode
  * @discussion  VAS protocol mode.
  */
-@property (nonatomic, assign) VASMode mode;
+@property (nonatomic, assign) NFCVASMode mode API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property passTypeIdentifier
  * @discussion  Wallet Pass Type Identifier of the Wallet Pass.  The string value will be used to calculate the
  *              Merchant ID value for the GET VAS DATA command.
  */
-@property (nonatomic, retain) NSString *passTypeIdentifier;
+@property (nonatomic, retain) NSString *passTypeIdentifier API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property url
  * @discussion  Merchant URL object.  Maximum length of the URL is 64 characters, including the schema.
  *              Set to nil to disable the merchant URL.
  */
-@property (nonatomic, retain, nullable) NSURL *url;
+@property (nonatomic, retain, nullable) NSURL *url API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @method initWithVASMode:passTypeIdentifier:url:
@@ -61,53 +66,64 @@
  * @param passTypeIdentifier    Pass type identifier of the Wallet pass.
  * @param url                   URL for VAR URL Only mode.  Set to <i>nil</i> for VAS normal mode.
  */
-- (instancetype)initWithVASMode:(VASMode)mode passTypeIdentifier:(NSString *)passTypeIdentifier url:(NSURL * _Nullable)url NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithVASMode:(NFCVASMode)mode passTypeIdentifier:(NSString *)passTypeIdentifier url:(NSURL * _Nullable)url NS_DESIGNATED_INITIALIZER;
 @end
 
 /*!
- * @class NFCVASResponse
+ * @enum NFCVASErrorCode
  *
- * @discussion Response from one GET VAS DATA command.
+ * @discussion Response APDU status word.
  */
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
-@interface NFCVASResponse : NSObject<NSCopying>
+typedef NS_ENUM(NSInteger, NFCVASErrorCode) {
+    NFCVASErrorCodeSuccess API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                        = 0x9000,
+    NFCVASErrorCodeDataNotFound API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                   = 0x6A83,
+    NFCVASErrorCodeDataNotActivated API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)               = 0x6287,
+    NFCVASErrorCodeWrongParameters API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                = 0x6B00,
+    NFCVASErrorCodeWrongLCField API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                   = 0x6700,
+    NFCVASErrorCodeUserIntervention API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)               = 0x6984,
+    NFCVASErrorCodeIncorrectData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)                  = 0x6A80,
+    NFCVASErrorCodeUnsupportedApplicationVersion API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)  = 0x6340,
+    
+    VASErrorCodeSuccess API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeSuccess", ios(13.0, 14.0))                                              = NFCVASErrorCodeSuccess,
+    VASErrorCodeDataNotFound API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotFound", ios(13.0, 14.0))                                    = NFCVASErrorCodeDataNotFound,
+    VASErrorCodeDataNotActivated API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeDataNotActivated", ios(13.0, 14.0))                            = NFCVASErrorCodeDataNotActivated,
+    VASErrorCodeWrongParameters API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongParameters", ios(13.0, 14.0))                              = NFCVASErrorCodeWrongParameters,
+    VASErrorCodeWrongLCField API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeWrongLCField", ios(13.0, 14.0))                                    = NFCVASErrorCodeWrongLCField,
+    VASErrorCodeUserIntervention API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUserIntervention", ios(13.0, 14.0))                            = NFCVASErrorCodeUserIntervention,
+    VASErrorCodeIncorrectData API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeIncorrectData", ios(13.0, 14.0))                                  = NFCVASErrorCodeIncorrectData,
+    VASErrorCodeUnsupportedApplicationVersion API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCodeUnsupportedApplicationVersion", ios(13.0, 14.0))  = NFCVASErrorCodeUnsupportedApplicationVersion,
+} API_AVAILABLE(ios(14.0));
+
+typedef NFCVASErrorCode VASErrorCode API_DEPRECATED_WITH_REPLACEMENT("NFCVASErrorCode", ios(13.0, 14.0));
 
 /*!
- * @enum VASErrorCode
+ * @class NFCVASResponse
  *
- * @discussion Response APDU status word.
+ * @discussion Response from one GET VAS DATA command.
  */
-typedef NS_ENUM(NSInteger, VASErrorCode) {
-    VASErrorCodeSuccess                         = 0x9000,
-    VASErrorCodeDataNotFound                    = 0x6A83,
-    VASErrorCodeDataNotActivated                = 0x6287,
-    VASErrorCodeWrongParameters                 = 0x6B00,
-    VASErrorCodeWrongLCField                    = 0x6700,
-    VASErrorCodeUserIntervention                = 0x6984,
-    VASErrorCodeIncorrectData                   = 0x6A80,
-    VASErrorCodeUnsupportedApplicationVersion   = 0x6340,
-};
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos)
+@interface NFCVASResponse : NSObject<NSCopying>
 
 /*!
  * @property status
  *
  * @discussion Response APDU status.
  */
-@property (nonatomic, assign, readonly) VASErrorCode status;
+@property (nonatomic, assign, readonly) NFCVASErrorCode status API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property vasData
  *
  * @discussion VAS data.
  */
-@property (nonatomic, retain, readonly) NSData *vasData;
+@property (nonatomic, retain, readonly) NSData *vasData API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
  * @property mobileToken
  *
  * @discussion Mobile token value.
  */
-@property (nonatomic, retain, readonly) NSData *mobileToken;
+@property (nonatomic, retain, readonly) NSData *mobileToken API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 @end
 

```