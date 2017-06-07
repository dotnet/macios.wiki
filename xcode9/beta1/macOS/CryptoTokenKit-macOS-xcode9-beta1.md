#CryptoTokenKit.framework
## not bound

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.apinotes	2017-05-20 22:39:32.000000000 -0400
@@ -0,0 +1,81 @@
+---
+Name: CryptoTokenKit
+Classes:
+- Name: TKSmartCardSlotManager
+  Methods:
+  - Selector: 'getSlotWithName:reply:'
+    MethodKind: Instance
+    SwiftName: getSlot(withName:reply:)
+- Name: TKSmartCard
+  Properties:
+  - Name: valid
+    SwiftName: isValid
+  - Name: sensitive
+    SwiftName: isSensitive
+  Methods:
+  - Selector: 'transmitRequest:reply:'
+    MethodKind: Instance
+    SwiftName: transmit(_:reply:)
+  - Selector: 'userInteractionForSecurePINVerificationWithPINFormat:APDU:PINByteOffset:'
+    MethodKind: Instance
+    SwiftName: userInteractionForSecurePINVerification(_:apdu:pinByteOffset:)
+  - Selector: 'userInteractionForSecurePINChangeWithPINFormat:APDU:currentPINByteOffset:newPINByteOffset:'
+    MethodKind: Instance
+    SwiftName: userInteractionForSecurePINChange(_:apdu:currentPINByteOffset:newPINByteOffset:)
+  - Selector: 'sendIns:p1:p2:data:le:reply:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'sendIns:p1:p2:data:le:sw:error:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'inSessionWithError:executeBlock:'
+    MethodKind: Instance
+    SwiftPrivate: true
+- Name: TKSmartCardATRInterfaceGroup
+  SwiftName: TKSmartCardATR.InterfaceGroup
+Protocols:
+- Name: TKTokenSessionDelegate
+  Methods:
+  - Selector: 'tokenSession:supportsOperation:usingKey:algorithm:'
+    MethodKind: Instance
+    SwiftName: tokenSession(_:supports:keyObjectID:algorithm:)
+  - Selector: 'tokenSession:signData:usingKey:algorithm:error:'
+    MethodKind: Instance
+    SwiftName: tokenSession(_:sign:keyObjectID:algorithm:)
+  - Selector: 'tokenSession:decryptData:usingKey:algorithm:error:'
+    MethodKind: Instance
+    SwiftName: tokenSession(_:decrypt:keyObjectID:algorithm:)
+  - Selector: 'tokenSession:performKeyExchangeWithPublicKey:usingKey:algorithm:parameters:error:'
+    MethodKind: Instance
+    SwiftName: tokenSession(_:performKeyExchange:keyObjectID:algorithm:parameters:)
+- Name: TKTokenDelegate
+  Methods:
+  - Selector: 'token:createSessionWithError:'
+    MethodKind: Instance
+    SwiftName: createSession(_:)
+Enumerators:
+- Name: TKSmartCardPINEncodingASCII
+  SwiftName: ascii
+- Name: TKSmartCardPINEncodingBCD
+  SwiftName: bcd
+- Name: TKSmartCardProtocolT0
+  SwiftName: t0
+- Name: TKSmartCardProtocolT1
+  SwiftName: t1
+- Name: TKSmartCardProtocolT15
+  SwiftName: t15
+Tags:
+- Name: TKSmartCardSlotState
+  SwiftName: TKSmartCardSlot.State
+- Name: TKSmartCardPINCharset
+  SwiftName: TKSmartCardPINFormat.Charset
+- Name: TKSmartCardPINEncoding
+  SwiftName: TKSmartCardPINFormat.Encoding
+- Name: TKSmartCardPINJustification
+  SwiftName: TKSmartCardPINFormat.Justification
+- Name: TKSmartCardPINCompletion
+  SwiftName: TKSmartCardUserInteractionForPINOperation.Completion
+- Name: TKSmartCardPINConfirmation
+  SwiftName: TKSmartCardUserInteractionForSecurePINChange.Confirmation
+- Name: TKErrorCode
+  NSErrorDomain: TKErrorDomain
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h	2017-03-03 21:00:17.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h	2017-05-20 22:39:32.000000000 -0400
@@ -23,9 +23,13 @@
 /// Array of currently known slots in the system.  Slots are identified by NSString name instances.  Use KVO to be notified about slots arrivals and removals.
 @property (readonly) NSArray<NSString *> *slotNames;
 
-/// Instantiates smartcard reader slot of specified name.  If specified name is not registered, returns nil.
+/// Instantiates smartcard reader slot of specified name.  If specified name is not registered, reports nil.
 - (void)getSlotWithName:(NSString *)name reply:(void(^)(TKSmartCardSlot *__nullable slot))reply;
 
+/// Gets SmartCard reader slot with specified name.  If reader slot with this name does not exist, returns nil.
+- (nullable TKSmartCardSlot *)slotNamed:(NSString *)name
+API_AVAILABLE(macos(10.13));
+
 @end
 
 /// Enumerates all possible slot states.
@@ -338,15 +342,15 @@
 
 /// CLA byte which will be used for sendIns: APDU transmits.  Default value is 0x00.
 @property UInt8 cla
-__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /// Flag indicating whether extended length APDUs should be used. It is automatically enabled only when used slot supports transmitting extended length commands and card announces that extended length APDU are supported in its ATR. However, caller can explicitly override this decision.
 @property BOOL useExtendedLength
-__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /// Flag indicating whether command chaining of APDU with data field longer than 255 bytes can be used.  It is automatically enabled when card announces that command chaining is supported in its ATR.  However, caller can explicitly override this decision.
 @property BOOL useCommandChaining
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /// Transmits APDU to the card and returns response.
 /// @discussion Asynchronous high level variant of command for transmitting APDU to the card.  Handles all ISO7816-4 APDU cases translation to proper sequences according to used protocol.  Consults useExtendedAPDU and useCommandChaining properties and uses these modes whenever appropriate and beneficial for sending requested APDU request.
@@ -360,14 +364,14 @@
 /// @param error Contains error details when nil is returned.  Specific error is also filled in if there was no communication error, but card returned other SW code than 0x9000.
 - (void)sendIns:(UInt8)ins p1:(UInt8)p1 p2:(UInt8)p2 data:(nullable NSData *)requestData le:(nullable NSNumber *)le
           reply:(void(^)(NSData *__nullable replyData, UInt16 sw, NSError *__nullable error))reply
-__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /// Synchronous variant of session creation.  Begins the session, executes given block and ends session.
 /// @param error Error receiving more information when transaction failed to start or block failed for some reason.
 /// @param block Block to be executed when the session was successfully begun.
 /// @return Returns YES if the session was successfully begun and block returned YES, otherwise NO.
 - (BOOL)inSessionWithError:(NSError **)error executeBlock:(BOOL(^)(NSError **error))block
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /// Transmits APDU to the card and returns response.
 /// @discussion Synchronous high level variant of command for transmitting APDU to the card.  Handles all ISO7816-4 APDU cases translation to proper sequences according to used protocol.  Should be used in block passed to -[TKSmartCard inSessionWithError:executeBlock:] method.
@@ -381,7 +385,7 @@
 /// @return Returned data field, excluding SW status bytes.  If an error occured, returns nil.
 - (nullable NSData *)sendIns:(UInt8)ins p1:(UInt8)p1 p2:(UInt8)p2 data:(nullable NSData *)requestData
                           le:(nullable NSNumber *)le sw:(UInt16 *)sw error:(NSError **)error
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2017-03-03 21:00:17.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2017-05-20 22:39:32.000000000 -0400
@@ -74,7 +74,7 @@
 ///       appended into the returned records as if historical bytes would begin with 0x80 and 0x8 record is present
 ///       in historical bytes.
 @property (nonatomic, readonly, nullable) NSArray<TKCompactTLVRecord *> *historicalRecords
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h	2017-03-03 21:00:17.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h	2017-05-20 22:39:32.000000000 -0400
@@ -16,7 +16,7 @@
 /*!
  @discussion Context of a SmartCard PIN authentication operation.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenSmartCardPINAuthOperation : TKTokenAuthOperation
 
 /*!
@@ -51,7 +51,7 @@
  @abstract TKSmartCardTokenSession represents token session based on SmartCard token.
  @discussion When implementing SmartCard token extension, subclass TKSmartCardTokenSession and implement TKTokenSessionDelegate on it.  Use #token property to get access and send APDUs to the underlying SmartCard.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKSmartCardTokenSession : TKTokenSession
 
 /*!
@@ -68,7 +68,7 @@
  @abstract TKSmartCardToken base class for implementing SmartCard based token.
  @discussion When implementing SmartCard token extension, subclass TKSmartCardToken and implement TKTokenDelegate on it.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKSmartCardToken : TKToken
 
 /*!
@@ -92,7 +92,7 @@
 /*!
  @abstract TKSmartCardTokenDriver represents driver for specific SmartCard type.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKSmartCardTokenDriver : TKTokenDriver
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTLVRecord.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTLVRecord.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTLVRecord.h	2016-10-09 19:58:51.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTLVRecord.h	2017-05-20 22:39:32.000000000 -0400
@@ -11,13 +11,13 @@
 /// Although for some encodings tags can have theoretically any length,
 /// this implementation supports tag length only up to 64bits.
 typedef UInt64 TKTLVTag
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /// Base class representing Tag-Length-Value record.
 /// Every record has its tag and binary value represented as NSData instance.  Allows retrieving record's tag,
 /// value (as NSData object) and binary representation of the record. Existing subclasses implement assorted
 /// encodings - TKBERTLVRecord, TKSimpleTLVRecord and TKCompactTLVRecord.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTLVRecord : NSObject
 
 /// Tag value of the record.
@@ -30,13 +30,13 @@
 @property (nonatomic, readonly) NSData *data;
 
 /// Parses TLV record from data block
-/// @param bytes Data block containing serialized form of TLV record.
+/// @param data Data block containing serialized form of TLV record.
 /// @return newly parsed record instance or nil if data do not represent valid record.
 + (nullable instancetype)recordFromData:(NSData *)data;
 
 /// Parses sequence of TLV records from data block.
 /// The amount of records is determined by the length of input data block.
-/// @param bytes Data block containing zero or more serialized forms of TLV record.
+/// @param data Data block containing zero or more serialized forms of TLV record.
 /// @return An array of TLV record instances parsed from input data block or nil if data do not form valid TLV record sequence.
 + (nullable NSArray<TKTLVRecord *> *)sequenceOfRecordsFromData:(NSData *)data;
 
@@ -47,7 +47,7 @@
 /// TKBERTLVRecord implements encoding using BER-TLV encoding rules.
 /// It is able to parse BER-encoded data and always produces DER-encoded data.
 /// No interpretation of tag values is made, all values are treated only as NSData irrespective of the tag.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKBERTLVRecord : TKTLVRecord
 
 /// Encodes tag using BER-TLV tag encoding rules.
@@ -72,7 +72,7 @@
 /// TKSimpleTLVRecord implements Simple-TLV encoding according to ISO7816-4.
 /// Tag is number in range <1..254> encoded as single byte, length is either single byte specifying length 0-254
 /// or 3 bytes encoded as 0xff followed by 2 bytes of big-endian encoded number.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKSimpleTLVRecord : TKTLVRecord
 
 /// Creates TLV record with specified tag and value.
@@ -86,7 +86,7 @@
 /// TKCompactTLVRecord implements Compact-TLV encoding according to ISO7816-4
 /// Tag is number in range <0..15> encoded as high 4 bits of initial byte, length is number in range <0..15>
 /// encoded as low 4 bits of initial byte.  Value immediatelly follows leading byte.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKCompactTLVRecord : TKTLVRecord
 
 /// Creates TLV record with specified tag and value.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h	2017-03-03 21:00:17.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h	2017-05-20 22:39:32.000000000 -0400
@@ -26,7 +26,7 @@
  @discussion Uniquely and persistently identifies objects (keys and certificates) present on the token.  Type of this identifier must be compatible with plist and its format is defined by the implementation of token extension.
  */
 typedef id TKTokenObjectID
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /*!
  @enum TKTokenOperation enumerates operations which can be performed with objects (keys and certificates) on the token.
@@ -45,7 +45,7 @@
 
     /*! Performing Diffie-Hellman style of cryptographic key exchange using private key. */
     TKTokenOperationPerformKeyExchange  = 4,
-} __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+} __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /*!
  @abstract TKTokenOperationConstraint represents authentication constraint of token object for specific token operation.
@@ -55,13 +55,13 @@
   - any other plist-compatible value: defined by the token extension implementation.  Such constraint is opaque to the system and is required to stay constant for the given object during the whole token's lifetime.  For example, SmartCard token extension might decide to use string 'PIN' to indicate that the operation is protected by presenting valid PIN to the card first.
  */
 typedef id TKTokenOperationConstraint
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
 
 /*!
  @abstract TKTokenKeyAlgorithm Encapsulates cryptographic algorithm, possibly with additional associated required algorithms.
  @discussion An algorithm supported by a key can be usually described by one value of @c SecKeyAlgorithm enumeration.  However, some tokens (notably smartcards) require that input data for the operation are in generic format, but that generic format must be formatted according to some more specific algorithm.  An example for this would be token accepting raw data for cryptographic signature but requiring that raw data are formatted according to PKCS1 padding rules.  To express such requirement, TKTokenKeyAlgorithm defines target algorithm (@c kSecKeyAlgorithmRSASignatureRaw in our example) and a set of other algorithms which were used (continuing example above, @c kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA1 will be reported as supported).
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenKeyAlgorithm : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -81,7 +81,7 @@
 /*!
  @abstract TKTokenKeyExchangeParameters Encapsulates parameters needed for performing specific Key Exchange operation types.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenKeyExchangeParameters : NSObject
 
 /*!
@@ -104,7 +104,7 @@
 
  TKTokenSession is always instantiated by TKToken when framework detects access to the token from new authentication session.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenSession : NSObject
 
 /*!
@@ -121,14 +121,14 @@
 /*!
  @abstract TKTokenSessionDelegate contains operations with token objects provided by token implementors which should be performed in the context of authentication session.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @protocol TKTokenSessionDelegate<NSObject>
 
 @optional
 
 /*!
  @discussion Establishes a context for the requested authentication operation.
- @param tokenSession Related TKTokenSession instance.
+ @param session Related TKTokenSession instance.
  @param operation Identifier of the operation.
  @param constraint Constraint to be satisfied by this authentication operation.
  @param error Error details (see TKError.h).
@@ -138,7 +138,7 @@
 
 /*!
  @discussion Checks whether specified operation and algorithm is supported on specified key.
- @param tokenSession Related TKTokenSession instance.
+ @param session Related TKTokenSession instance.
  @param operation Type of cryptographic operation for which the list of supported algorithms should be retrieved.
  @param keyObjectID Identifier of the private key object.
  @param algorithm Algorithm with which the oepration should be performed.
@@ -148,7 +148,7 @@
 
 /*!
  @discussion Performs cryptographic signature operation.
- @param tokenSession Related TKTokenSession instance.
+ @param session Related TKTokenSession instance.
  @param dataToSign Input data for the signature operation.
  @param keyObjectID Identifier of the private key object.
  @param algorithm Requested signature algorithm to be used.
@@ -159,7 +159,7 @@
 
 /*!
  @discussion Decrypts ciphertext using private key.
- @param tokenSession Related TKTokenSession instance.
+ @param session Related TKTokenSession instance.
  @param ciphertext Encrypted data to decrypt.
  @param keyObjectID Identifier of the private key object.
  @param algorithm Requested encryption/decryption algorithm to be used.
@@ -170,9 +170,9 @@
 
 /*!
  @discussion Performs Diffie-Hellman style key exchange operation.
- @param tokenSession Related TKTokenSession instance.
+ @param session Related TKTokenSession instance.
  @param otherPartyPublicKeyData Raw public data of other party public key.
- @param keyObjectID Identifier of the private key object.
+ @param objectID Identifier of the private key object.
  @param algorithm Requested key exchange algorithm to be used.
  @param parameters Additional parameters for key exchange operation.  Chosen algorithm dictates meaning of parameters.
  @param error Error details (see TKError.h).  If authentication is required (by invoking beginAuthForOperation:), @c TKErrorCodeAuthenticationNeeded should be used.
@@ -185,7 +185,7 @@
 /*!
  @discussion Class representing single token.  When implementing SmartCard based token, it is recommended to inherit the implementation from TKSmartCardToken.  Token object serves as synchronization point, all operations invoked upon token and all its sessions are serialized.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKToken : NSObject
 
 /*!
@@ -210,7 +210,7 @@
  @abstract TKTokenDelegate contains operations implementing functionality of token class.
  @discussion TKTokenDelegate represents protocol which must be implemented by token implementors' class representing token.  Apart from being able to identify itself with its unique identifier, and must be able to establish new TKTokenSession when requested.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @protocol TKTokenDelegate<NSObject>
 
 @required
@@ -235,7 +235,7 @@
 /*!
  @discussion Base class for token drivers.  SmartCard token drivers should use TKSmartCardTokenDriver subclass.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenDriver : NSObject
 
 @property (weak, nullable) id<TKTokenDriverDelegate> delegate;
@@ -245,7 +245,7 @@
 /*!
  @discussion Delegate for customizing token driver operations.  SmartCard tokens should implement TKSmartcardTokenDriverDelegate instead of this base protocol.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @protocol TKTokenDriverDelegate<NSObject>
 
 @optional
@@ -260,7 +260,7 @@
 /*!
  @discussion Context of a pending authentication operation.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenAuthOperation : NSObject<NSSecureCoding>
 
 /*!
@@ -275,7 +275,7 @@
 /*!
  @discussion Context of a password authentication operation.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenPasswordAuthOperation : TKTokenAuthOperation
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h	2016-10-09 19:58:51.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h	2017-05-20 22:39:32.000000000 -0400
@@ -18,7 +18,7 @@
  @interface TKTokenKeychainItem
  @brief Base interface for propagation token's items into the keychain.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenKeychainItem : NSObject
 
 /*! @brief Initializes item with objectID. */
@@ -44,7 +44,7 @@
  @interface TKTokenKeychainCertificate
  @brief Interface for propagation token's certificates into the keychain.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenKeychainCertificate : TKTokenKeychainItem
 
 /*!
@@ -64,7 +64,7 @@
  @interface TKTokenKeychainKey
  @brief Interface for propagation token's keys into the keychain.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenKeychainKey : TKTokenKeychainItem
 
 /*!
@@ -123,7 +123,7 @@
 /*!
  @discussion Contains TKTokenKeychainItem instances (keys and certificates) which represent keychain state (i.e. set of items) of specific token.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenKeychainContents : NSObject
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenWatcher.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenWatcher.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenWatcher.h	2016-10-09 19:58:51.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenWatcher.h	2017-05-20 22:39:32.000000000 -0400
@@ -7,6 +7,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
 @interface TKTokenWatcher : NSObject
 
 /// Array of currently known TokenIDs in the system.  Tokens are identified by instance's names. It is possible to use KVO to be notified about token arrivals and removals.
@@ -18,7 +19,12 @@
 /// Init watcher with insertion handler
 /// @disscussion init watcher with insertion handler which is called when a new token arrives
 /// @param insertionHandler
-- (instancetype)initWithInsertionHandler:(void(^)(NSString* tokenID)) insertionHandler;
+- (instancetype)initWithInsertionHandler:(void(^)(NSString* tokenID)) insertionHandler __OSX_DEPRECATED(10.12, 10.13, "Use 'setInsertionHandler' instead") __IOS_DEPRECATED(10.12, 10.13, "Use 'setInsertionHandler' instead");
+
+/// Set insertion handler
+/// @disscussion when an insertion handler is set the TokenWatcher will call this handler when new token appears in the system. TokenWatcher will call the handler also for tokens which was registered in the system before the handler was set.
+/// @param insertionHandler
+- (void)setInsertionHandler:(void(^)(NSString* tokenID)) insertionHandler __OSX_AVAILABLE(10.13) __IOS_AVAILABLE(10.13);
 
 /// Add removal watcher for specific tokenID
 /// @disscussion after removalHandler for a specific tokenID is called the reference to this handler is removed. For one tokenID just one handler can be added, so next call to addRemovalHandler will replace previous handler
@@ -28,4 +34,4 @@
 
 @end
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END

```