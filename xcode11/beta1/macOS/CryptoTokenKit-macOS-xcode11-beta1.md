#CryptoTokenKit.framework

``` diff
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/CryptoTokenKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/CryptoTokenKit.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.h	2019-05-25 22:22:49.000000000 -0700
@@ -8,6 +8,7 @@
 #import <CryptoTokenKit/TKTLVRecord.h>
 
 #import <CryptoTokenKit/TKToken.h>
+#import <CryptoTokenKit/TKTokenConfiguration.h>
 #import <CryptoTokenKit/TKTokenKeychainItem.h>
 #import <CryptoTokenKit/TKSmartCardToken.h>
 
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKError.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKError.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKError.h	2019-05-25 22:22:49.000000000 -0700
@@ -8,8 +8,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-TK_EXTERN NSString *const TKErrorDomain;
+TK_EXTERN NSString *const TKErrorDomain
+API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0), watchos(2.0));
 
+API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0), watchos(2.0))
 typedef NS_ENUM(NSInteger, TKErrorCode) {
     TKErrorCodeNotImplemented        = -1,
     TKErrorCodeCommunicationError    = -2,
@@ -21,12 +23,9 @@
     TKErrorCodeBadParameter          = -8,
     TKErrorCodeAuthenticationNeeded  = -9,
 
-    TKErrorAuthenticationFailed NS_ENUM_DEPRECATED(10_10, 10_11, 9_0, 9_0, "Use TKErrorCodeAuthenticationFailed")
-      = TKErrorCodeAuthenticationFailed,
-    TKErrorObjectNotFound NS_ENUM_DEPRECATED(10_10, 10_11, 9_0, 9_0, "Use TKErrorCodeObjectNotFound")
-      = TKErrorCodeObjectNotFound,
-    TKErrorTokenNotFound NS_ENUM_DEPRECATED(10_10, 10_11, 9_0, 9_0, "Use TKErrorCodeTokenNotFound")
-      = TKErrorCodeTokenNotFound,
+    TKErrorAuthenticationFailed API_DEPRECATED_WITH_REPLACEMENT("TKErrorCodeAuthenticationFailed", macos(10.10, 10.11), ios(9.0, 9.0), tvos(9.0, 9.0), watchos(2.0, 2.0)) = TKErrorCodeAuthenticationFailed,
+    TKErrorObjectNotFound API_DEPRECATED_WITH_REPLACEMENT("TKErrorCodeObjectNotFound", macos(10.10, 10.11), ios(9.0, 9.0), tvos(9.0, 9.0), watchos(2.0, 2.0)) = TKErrorCodeObjectNotFound,
+    TKErrorTokenNotFound API_DEPRECATED_WITH_REPLACEMENT("TKErrorCodeTokenNotFound", macos(10.10, 10.11), ios(9.0, 9.0), tvos(9.0, 9.0), watchos(2.0, 2.0)) = TKErrorCodeTokenNotFound,
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKSmartCard.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKSmartCard.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h	2019-05-25 22:22:49.000000000 -0700
@@ -13,7 +13,7 @@
 @class TKSmartCardUserInteraction;
 
 /// Represents pool of SmartCard reader slots.
-NS_CLASS_AVAILABLE(10_10, 9_0)
+API_AVAILABLE(macos(10.10))
 @interface TKSmartCardSlotManager : NSObject
 
 /// Global pool of SmartCard reader slots.
@@ -48,7 +48,7 @@
 
     /// Card properly answered to reset.
     TKSmartCardSlotStateValidCard      = 4,
-} NS_ENUM_AVAILABLE(10_10, 9_0);
+} API_AVAILABLE(macos(10.10));
 
 /// Enumerates all possible PIN character sets.
 typedef NS_ENUM(NSInteger, TKSmartCardPINCharset) {
@@ -60,7 +60,7 @@
 
     /// PIN can be composed of digits and uppercase letters.
     TKSmartCardPINCharsetUpperAlphanumeric   = 2,
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11));
 
 /// Enumerates all possible PIN encoding types.
 typedef NS_ENUM(NSInteger, TKSmartCardPINEncoding) {
@@ -72,7 +72,7 @@
 
     /// Characters (only digits) are encoded in BCD format (1234 => 12h 34h).
     TKSmartCardPINEncodingBCD       = 2,
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11));
 
 /// Enumerates all posible PIN justification types.
 typedef NS_ENUM(NSInteger, TKSmartCardPINJustification) {
@@ -81,7 +81,7 @@
 
     /// Justify to the right.
     TKSmartCardPINJustificationRight    = 1,
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+}  API_AVAILABLE(macos(10.11));
 
 /// Bitmask specifying condition(s) under which PIN entry should be considered complete.
 typedef NS_OPTIONS(NSUInteger, TKSmartCardPINCompletion) {
@@ -93,7 +93,7 @@
 
     /// Completion by timeout expiration.
     TKSmartCardPINCompletionTimeout    = (1L << 2),
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+}  API_AVAILABLE(macos(10.11));
 
 /// Bitmask specifying whether PIN confirmation should be requested.
 typedef NS_OPTIONS(NSUInteger, TKSmartCardPINConfirmation) {
@@ -105,10 +105,10 @@
 
     /// Confirmation (entry) of the current PIN requested.
     TKSmartCardPINConfirmationCurrent   = (1L << 1),
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+}  API_AVAILABLE(macos(10.11));
 
 /// Specifies PIN formatting properties.
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11))
 @interface TKSmartCardPINFormat : NSObject
 
 /// Format of PIN characters.
@@ -152,7 +152,7 @@
 @end
 
 /// Delegate for user interactions involving the SmartCard reader.
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11))
 @protocol TKSmartCardUserInteractionDelegate
 @optional
 
@@ -181,7 +181,7 @@
 
 /// Represents handle to a user interaction involving the SmartCard reader.
 /// @discussion It is a proxy object obtained as a result of invoking the userInteractionFor*** family of methods in TKSmartCardSlot and TKSmartCard.
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11))
 @interface TKSmartCardUserInteraction : NSObject
 
 /// Delegate for state observing of the interaction.
@@ -206,7 +206,7 @@
 
 /// User interaction for the secure PIN operations on the SmartCard reader.
 /// @note Result is available after the interaction has been successfully completed.
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11))
 @interface TKSmartCardUserInteractionForPINOperation : TKSmartCardUserInteraction
 
 /// Bitmask specifying condition(s) under which PIN entry should be considered complete.
@@ -232,14 +232,14 @@
 
 /// User interaction for the secure PIN verification on the SmartCard reader.
 /// @note Result is available after the interaction has been successfully completed.
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11))
 @interface TKSmartCardUserInteractionForSecurePINVerification : TKSmartCardUserInteractionForPINOperation
 
 @end
 
 /// User interaction for the secure PIN change on the SmartCard reader.
 /// @note Result is available after the interaction has been successfully completed.
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11))
 @interface TKSmartCardUserInteractionForSecurePINChange : TKSmartCardUserInteractionForPINOperation
 
 /// Bitmask specifying whether PIN confirmation should be requested.
@@ -249,7 +249,7 @@
 @end
 
 /// Represents single slot which can contain SmartCard.
-NS_CLASS_AVAILABLE(10_10, 9_0)
+API_AVAILABLE(macos(10.10))
 @interface TKSmartCardSlot : NSObject
 
 /// Current state of the slot.  Use KVO to be notified about state changes.
@@ -275,7 +275,7 @@
 @end
 
 /// Represents SmartCard inserted in the slot. Once the card is physically removed from the slot, the session object is invalid and will always fail the operation invoked on it.  In order to communicate with the card, an exclusive session must be established.
-NS_CLASS_AVAILABLE(10_10, 9_0)
+API_AVAILABLE(macos(10.10))
 @interface TKSmartCard : NSObject
 
 /// Slot in which is this card inserted.
@@ -320,7 +320,7 @@
 - (nullable TKSmartCardUserInteractionForSecurePINVerification *)userInteractionForSecurePINVerificationWithPINFormat:(TKSmartCardPINFormat *)PINFormat
                                                                                                                   APDU:(NSData *)APDU
                                                                                                          PINByteOffset:(NSInteger)PINByteOffset
-                                                                                                                API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                                                                                                                NS_AVAILABLE(10_11, 9_0);
 
 /// Creates a new user interaction object for secure PIN change using the SmartCard reader facilities (typically a HW keypad).
 /// @note This interaction is only allowed within a session.
@@ -333,7 +333,7 @@
                                                                                                      APDU:(NSData *)APDU
                                                                                      currentPINByteOffset:(NSInteger)currentPINByteOffset
                                                                                          newPINByteOffset:(NSInteger)newPINByteOffset
-                                                                                                API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                                                                                                NS_AVAILABLE(10_11, 9_0);
 
 @end
 
@@ -342,15 +342,15 @@
 
 /// CLA byte which will be used for sendIns: APDU transmits.  Default value is 0x00.
 @property UInt8 cla
-__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.10));
 
 /// Flag indicating whether extended length APDUs should be used. It is automatically enabled only when used slot supports transmitting extended length commands and card announces that extended length APDU are supported in its ATR. However, caller can explicitly override this decision.
 @property BOOL useExtendedLength
-__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.10));
 
 /// Flag indicating whether command chaining of APDU with data field longer than 255 bytes can be used.  It is automatically enabled when card announces that command chaining is supported in its ATR.  However, caller can explicitly override this decision.
 @property BOOL useCommandChaining
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.12));
 
 /// Transmits APDU to the card and returns response.
 /// @discussion Asynchronous high level variant of command for transmitting APDU to the card.  Handles all ISO7816-4 APDU cases translation to proper sequences according to used protocol.  Consults useExtendedAPDU and useCommandChaining properties and uses these modes whenever appropriate and beneficial for sending requested APDU request.
@@ -364,14 +364,14 @@
 /// @param error Contains error details when nil is returned.  Specific error is also filled in if there was no communication error, but card returned other SW code than 0x9000.
 - (void)sendIns:(UInt8)ins p1:(UInt8)p1 p2:(UInt8)p2 data:(nullable NSData *)requestData le:(nullable NSNumber *)le
           reply:(void(^)(NSData *__nullable replyData, UInt16 sw, NSError *__nullable error))reply
-__OSX_AVAILABLE(10.10) __IOS_AVAILABLE(9.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.10));
 
 /// Synchronous variant of session creation.  Begins the session, executes given block and ends session.
 /// @param error Error receiving more information when transaction failed to start or block failed for some reason.
 /// @param block Block to be executed when the session was successfully begun.
 /// @return Returns YES if the session was successfully begun and block returned YES, otherwise NO.
 - (BOOL)inSessionWithError:(NSError **)error executeBlock:(BOOL(^)(NSError **error))block
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.12));
 
 /// Transmits APDU to the card and returns response.
 /// @discussion Synchronous high level variant of command for transmitting APDU to the card.  Handles all ISO7816-4 APDU cases translation to proper sequences according to used protocol.  Should be used in block passed to -[TKSmartCard inSessionWithError:executeBlock:] method.
@@ -385,7 +385,7 @@
 /// @return Returned data field, excluding SW status bytes.  If an error occured, returns nil.
 - (nullable NSData *)sendIns:(UInt8)ins p1:(UInt8)p1 p2:(UInt8)p2 data:(nullable NSData *)requestData
                           le:(nullable NSNumber *)le sw:(UInt16 *)sw error:(NSError **)error
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.12));
 
 @end
 
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKSmartCardATR.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2019-05-25 22:22:49.000000000 -0700
@@ -16,10 +16,10 @@
     TKSmartCardProtocolT1    = (1L << 1),
     TKSmartCardProtocolT15   = (1L << 15),
     TKSmartCardProtocolAny   = (1L << 16) - 1,
-} NS_ENUM_AVAILABLE(10_10, 9_0);
+} API_AVAILABLE(macos(10.10));
 
 /// Represents single interface-bytes group of ATR.
-NS_CLASS_AVAILABLE(10_10, 9_0)
+API_AVAILABLE(macos(10.10))
 @interface TKSmartCardATRInterfaceGroup : NSObject
 
 /// TA interface byte of ATR group, or nil if TA is not present.
@@ -37,7 +37,7 @@
 @end
 
 /// Represents parsed SmartCard ATR.  Provides routine for parsing byte stream or NSData with binary ATR and accessors to parsed ATR parts.
-NS_CLASS_AVAILABLE(10_10, 9_0)
+API_AVAILABLE(macos(10.10))
 @interface TKSmartCardATR : NSObject
 
 /// Parses ATR from binary data block
@@ -48,7 +48,7 @@
 /// Parses ATR from stream.
 /// @param source Provides one byte of ATR from the stream or -1 in case of an error
 /// @return Parsed ATR instance, or nil when #source method failed or an invalid ATR is detected
-- (nullable instancetype)initWithSource:(int(^)())source;
+- (nullable instancetype)initWithSource:(int(^)(void))source;
 
 /// Full ATR as string of bytes
 @property (nonatomic, readonly) NSData *bytes;
@@ -74,7 +74,7 @@
 ///       appended into the returned records as if historical bytes would begin with 0x80 and 0x8 record is present
 ///       in historical bytes.
 @property (nonatomic, readonly, nullable) NSArray<TKCompactTLVRecord *> *historicalRecords
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.12));
 
 @end
 
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKSmartCardToken.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKSmartCardToken.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h	2019-05-25 22:22:49.000000000 -0700
@@ -16,7 +16,7 @@
 /*!
  @discussion Context of a SmartCard PIN authentication operation.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenSmartCardPINAuthOperation : TKTokenAuthOperation
 
 /*!
@@ -51,7 +51,7 @@
  @abstract TKSmartCardTokenSession represents token session based on SmartCard token.
  @discussion When implementing SmartCard token extension, subclass TKSmartCardTokenSession and implement TKTokenSessionDelegate on it.  Use #token property to get access and send APDUs to the underlying SmartCard.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKSmartCardTokenSession : TKTokenSession
 
 /*!
@@ -68,7 +68,7 @@
  @abstract TKSmartCardToken base class for implementing SmartCard based token.
  @discussion When implementing SmartCard token extension, subclass TKSmartCardToken and implement TKTokenDelegate on it.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKSmartCardToken : TKToken
 
 /*!
@@ -92,7 +92,7 @@
 /*!
  @abstract TKSmartCardTokenDriver represents driver for specific SmartCard type.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKSmartCardTokenDriver : TKTokenDriver
 
 @end
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTLVRecord.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTLVRecord.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTLVRecord.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTLVRecord.h	2019-05-25 22:22:49.000000000 -0700
@@ -11,13 +11,13 @@
 /// Although for some encodings tags can have theoretically any length,
 /// this implementation supports tag length only up to 64bits.
 typedef UInt64 TKTLVTag
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0));
 
 /// Base class representing Tag-Length-Value record.
 /// Every record has its tag and binary value represented as NSData instance.  Allows retrieving record's tag,
 /// value (as NSData object) and binary representation of the record. Existing subclasses implement assorted
 /// encodings - TKBERTLVRecord, TKSimpleTLVRecord and TKCompactTLVRecord.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTLVRecord : NSObject
 
 /// Tag value of the record.
@@ -47,7 +47,7 @@
 /// TKBERTLVRecord implements encoding using BER-TLV encoding rules.
 /// It is able to parse BER-encoded data and always produces DER-encoded data.
 /// No interpretation of tag values is made, all values are treated only as NSData irrespective of the tag.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKBERTLVRecord : TKTLVRecord
 
 /// Encodes tag using BER-TLV tag encoding rules.
@@ -72,7 +72,7 @@
 /// TKSimpleTLVRecord implements Simple-TLV encoding according to ISO7816-4.
 /// Tag is number in range <1..254> encoded as single byte, length is either single byte specifying length 0-254
 /// or 3 bytes encoded as 0xff followed by 2 bytes of big-endian encoded number.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKSimpleTLVRecord : TKTLVRecord
 
 /// Creates TLV record with specified tag and value.
@@ -86,7 +86,7 @@
 /// TKCompactTLVRecord implements Compact-TLV encoding according to ISO7816-4
 /// Tag is number in range <0..15> encoded as high 4 bits of initial byte, length is number in range <0..15>
 /// encoded as low 4 bits of initial byte.  Value immediatelly follows leading byte.
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKCompactTLVRecord : TKTLVRecord
 
 /// Creates TLV record with specified tag and value.
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKToken.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKToken.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h	2019-05-25 22:22:49.000000000 -0700
@@ -18,7 +18,9 @@
 @class TKToken;
 @protocol TKTokenDriverDelegate;
 @class TKTokenDriver;
+@class TKTokenConfiguration;
 @class TKTokenKeychainContents;
+@class TKTokenKeychainItem;
 @class TKTokenAuthOperation;
 
 /*!
@@ -26,7 +28,28 @@
  @discussion Uniquely and persistently identifies objects (keys and certificates) present on the token.  Type of this identifier must be compatible with plist and its format is defined by the implementation of token extension.
  */
 typedef id TKTokenObjectID
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+NS_SWIFT_NAME(TKToken.ObjectID) NS_SWIFT_BRIDGED_TYPEDEF
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0));
+
+#if defined(__swift__) && TARGET_OS_OSX
+typedef id _TKTokenObjectID
+NS_SWIFT_NAME(TKTokenObjectID)
+API_DEPRECATED_WITH_REPLACEMENT("TKTokenObjectID", macos(10.12, 10.15));
+#endif
+
+/// TKTokenInstanceID Unique, persistent identifier of this token in the form of string.
+///
+/// InstanceID is Typically implemented by some kind of serial number of the target hardware, for example SmartCard serial number.
+typedef NSString *TKTokenInstanceID
+NS_SWIFT_NAME(TKToken.InstanceID) NS_SWIFT_BRIDGED_TYPEDEF
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+
+/// TKTokenDriverClassID ClassID of the token driver.
+///
+/// Identical with @p com.apple.ctk.class-id token extension attribute. Typically in the RDN form (com.company.id).
+typedef NSString *TKTokenDriverClassID
+NS_SWIFT_NAME(TKTokenDriver.ClassID) NS_SWIFT_BRIDGED_TYPEDEF
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
 /*!
  @enum TKTokenOperation enumerates operations which can be performed with objects (keys and certificates) on the token.
@@ -45,7 +68,7 @@
 
     /*! Performing Diffie-Hellman style of cryptographic key exchange using private key. */
     TKTokenOperationPerformKeyExchange  = 4,
-} __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+} API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0));
 
 /*!
  @abstract TKTokenOperationConstraint represents authentication constraint of token object for specific token operation.
@@ -55,13 +78,13 @@
   - any other plist-compatible value: defined by the token extension implementation.  Such constraint is opaque to the system and is required to stay constant for the given object during the whole token's lifetime.  For example, SmartCard token extension might decide to use string 'PIN' to indicate that the operation is protected by presenting valid PIN to the card first.
  */
 typedef id TKTokenOperationConstraint
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0));
 
 /*!
  @abstract TKTokenKeyAlgorithm Encapsulates cryptographic algorithm, possibly with additional associated required algorithms.
  @discussion An algorithm supported by a key can be usually described by one value of @c SecKeyAlgorithm enumeration.  However, some tokens (notably smartcards) require that input data for the operation are in generic format, but that generic format must be formatted according to some more specific algorithm.  An example for this would be token accepting raw data for cryptographic signature but requiring that raw data are formatted according to PKCS1 padding rules.  To express such requirement, TKTokenKeyAlgorithm defines target algorithm (@c kSecKeyAlgorithmRSASignatureRaw in our example) and a set of other algorithms which were used (continuing example above, @c kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA1 will be reported as supported).
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenKeyAlgorithm : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -81,7 +104,7 @@
 /*!
  @abstract TKTokenKeyExchangeParameters Encapsulates parameters needed for performing specific Key Exchange operation types.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenKeyExchangeParameters : NSObject
 
 /*!
@@ -104,7 +127,7 @@
 
  TKTokenSession is always instantiated by TKToken when framework detects access to the token from new authentication session.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenSession : NSObject
 
 /*!
@@ -121,7 +144,7 @@
 /*!
  @abstract TKTokenSessionDelegate contains operations with token objects provided by token implementors which should be performed in the context of authentication session.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @protocol TKTokenSessionDelegate<NSObject>
 
 @optional
@@ -185,19 +208,25 @@
 /*!
  @discussion Class representing single token.  When implementing SmartCard based token, it is recommended to inherit the implementation from TKSmartCardToken.  Token object serves as synchronization point, all operations invoked upon token and all its sessions are serialized.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKToken : NSObject
 
 /*!
  @discussion Initializes token instance
  @param tokenDriver Creating token driver.
- @param instanceID Unique, persistent identifier of this token.  This is typically implemented by some kind of serial number of the target hardware, for example SmartCard serial number.
+ @param instanceID Unique, persistent identifier of this token.
  */
-- (instancetype)initWithTokenDriver:(TKTokenDriver *)tokenDriver instanceID:(NSString *)instanceID NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithTokenDriver:(TKTokenDriver *)tokenDriver instanceID:(TKTokenInstanceID)instanceID NS_DESIGNATED_INITIALIZER;
 @property (readonly) TKTokenDriver *tokenDriver;
 @property (weak, nullable) id<TKTokenDelegate> delegate;
 
 /*!
+ Token configuration associated with this token instance.
+ */
+@property (readonly) TKTokenConfiguration *configuration
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+
+/*!
  @discussion Keychain contents (certificate and key items) representing this token.
  */
 @property (nullable, readonly) TKTokenKeychainContents *keychainContents;
@@ -210,7 +239,7 @@
  @abstract TKTokenDelegate contains operations implementing functionality of token class.
  @discussion TKTokenDelegate represents protocol which must be implemented by token implementors' class representing token.  Apart from being able to identify itself with its unique identifier, and must be able to establish new TKTokenSession when requested.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @protocol TKTokenDelegate<NSObject>
 
 @required
@@ -235,7 +264,7 @@
 /*!
  @discussion Base class for token drivers.  SmartCard token drivers should use TKSmartCardTokenDriver subclass.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenDriver : NSObject
 
 @property (weak, nullable) id<TKTokenDriverDelegate> delegate;
@@ -243,14 +272,20 @@
 @end
 
 /*!
- @discussion Delegate for customizing token driver operations.  SmartCard tokens should implement TKSmartcardTokenDriverDelegate instead of this base protocol.
+ @discussion Delegate for customizing token driver operations.  SmartCard tokens should implement TKSmartCardTokenDriverDelegate instead of this base protocol.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @protocol TKTokenDriverDelegate<NSObject>
 
 @optional
 
 /*!
+ @discussion Creates new token for specified configuration. SmartCard token drivers should not implement this method.
+ */
+- (nullable TKToken *)tokenDriver:(TKTokenDriver *)driver tokenForConfiguration:(TKTokenConfiguration *)configuration error:(NSError **)error
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+
+/*!
  @discussion Terminates previously created token, should release all resources associated with it.
  */
 - (void)tokenDriver:(TKTokenDriver *)driver terminateToken:(TKToken *)token;
@@ -260,7 +295,7 @@
 /*!
  @discussion Context of a pending authentication operation.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenAuthOperation : NSObject<NSSecureCoding>
 
 /*!
@@ -275,7 +310,7 @@
 /*!
  @discussion Context of a password authentication operation.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenPasswordAuthOperation : TKTokenAuthOperation
 
 /*!
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h	2019-05-25 22:22:49.000000000 -0700
@@ -0,0 +1,74 @@
+//
+//  TKTokenConfiguration.h
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CryptoTokenKit/TKTokenKeychainItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class TKToken;
+@class TKTokenDriver;
+@class TKTokenDriverConfiguration;
+@class TKTokenConfiguration;
+
+/// Holds configuration of one class of tokens
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0))
+NS_SWIFT_NAME(TKTokenDriver.Configuration)
+@interface TKTokenDriverConfiguration : NSObject
+
+/// Contains dictionary of token class configurations keyed by TKTokenDriverClassID of token driver.
+///
+/// Hosting application of token extension will contain the list of configurations for hosted token extensions. All other callers will get an empty array. This means that only token's hosting application can actually modify token's configuration. Typically, hosting application will contain only one token extension, therefore this dictionary will have one element.
+@property (class, nonatomic, readonly) NSDictionary<TKTokenDriverClassID, TKTokenDriverConfiguration *> *driverConfigurations;
+
+/// ClassID of the token configuration. ClassID is taken from @p com.apple.ctk.class-id token extension attribute.
+@property (nonatomic, readonly) TKTokenDriverClassID classID;
+
+/// Dictionary of all currently configured tokens for this token class, keyed by instanceID.
+@property (nonatomic, readonly, copy) NSDictionary<TKTokenInstanceID, TKTokenConfiguration *> *tokenConfigurations;
+
+/// Creates new configuration object for token with specified instanceID and adds it into tokenConfigurations dictionary. If configuration with specified instanceID already exists, it is replaced with new empty configuration.
+- (TKTokenConfiguration *)addTokenConfigurationForTokenInstanceID:(TKTokenInstanceID)instanceID
+NS_SWIFT_NAME(addTokenConfiguration(for:));
+
+/// Removes configuration with specified tokenID. Does nothing if no such token configuration exists.
+- (void)removeTokenConfigurationForTokenInstanceID:(TKTokenInstanceID)instanceID
+NS_SWIFT_NAME(removeTokenConfiguration(for:));
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/// Holds configuration of one token identified by unique token's instanceID
+API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0))
+NS_SWIFT_NAME(TKToken.Configuration)
+@interface TKTokenConfiguration : NSObject
+
+/// Unique, persistent identifier of this token, always created by specific token implementation. Typically implemented by some kind of serial number of the target hardware, for example SmartCard serial number.
+@property (nonatomic, readonly) TKTokenInstanceID instanceID;
+
+/// Additional configuration available for token instance.
+///
+/// Token implementation and its hosting application can use this data for specifying any additional configuration for the token. System does not interpret this data in any way. For example, network-based HSM can store here (using Codable or other serialization mechanisms) target network address, access credentials and the list of identities accessible in the HSM.
+@property (nonatomic, readwrite, nullable, copy) NSData *configurationData;
+
+/// All keychain items of this token.
+@property (nonatomic, readwrite, copy) NSArray<__kindof TKTokenKeychainItem *> *keychainItems;
+
+/// Returns keychain item key with specified objectID.  Fills error with TKTokenErrorCodeObjectNotFound if no such key exists.
+- (nullable TKTokenKeychainKey *)keyForObjectID:(TKTokenObjectID)objectID error:(NSError **)error
+NS_SWIFT_NAME(key(for:));
+
+/// Returns certificate with specified objectID.  Fills error with TKTokenErrorCodeObjectNotFound if no such certificate exists.
+- (nullable TKTokenKeychainCertificate *)certificateForObjectID:(TKTokenObjectID)objectID error:(NSError **)error
+NS_SWIFT_NAME(certificate(for:));
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenKeychainItem.h	2019-05-25 22:22:49.000000000 -0700
@@ -18,7 +18,7 @@
  @interface TKTokenKeychainItem
  @brief Base interface for propagation token's items into the keychain.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenKeychainItem : NSObject
 
 /*! @brief Initializes item with objectID. */
@@ -44,7 +44,7 @@
  @interface TKTokenKeychainCertificate
  @brief Interface for propagation token's certificates into the keychain.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenKeychainCertificate : TKTokenKeychainItem
 
 /*!
@@ -64,7 +64,7 @@
  @interface TKTokenKeychainKey
  @brief Interface for propagation token's keys into the keychain.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenKeychainKey : TKTokenKeychainItem
 
 /*!
@@ -123,7 +123,7 @@
 /*!
  @discussion Contains TKTokenKeychainItem instances (keys and certificates) which represent keychain state (i.e. set of items) of specific token.
  */
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenKeychainContents : NSObject
 
 /*!
diff -ruN /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTokenWatcher.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenWatcher.h
--- /tmp/59329-18111/CryptoTokenKit.framework/Headers/TKTokenWatcher.h	2019-06-05 16:02:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenWatcher.h	2019-05-25 22:22:49.000000000 -0700
@@ -7,7 +7,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-__OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0)
+API_AVAILABLE(macos(10.12), ios(10.0), tvos(11.0), watchos(4.0))
 @interface TKTokenWatcher : NSObject
 
 /// Array of currently known TokenIDs in the system.  Tokens are identified by instance's names. It is possible to use KVO to be notified about token arrivals and removals.
@@ -18,17 +18,19 @@
 
 /// Init watcher with insertion handler
 /// @disscussion init watcher with insertion handler which is called when a new token arrives
-/// @param insertionHandler
-- (instancetype)initWithInsertionHandler:(void(^)(NSString* tokenID)) insertionHandler __OSX_DEPRECATED(10.12, 10.13, "Use 'setInsertionHandler' instead") __IOS_DEPRECATED(10.12, 10.13, "Use 'setInsertionHandler' instead");
+/// @param insertionHandler called when a new token is inserted
+- (instancetype)initWithInsertionHandler:(void(^)(NSString* tokenID)) insertionHandler
+API_DEPRECATED_WITH_REPLACEMENT("setInsertionHandler", macos(10.12, 10.13), ios(10.0, 11.0));
 
 /// Set insertion handler
 /// @disscussion when an insertion handler is set the TokenWatcher will call this handler when new token appears in the system. TokenWatcher will call the handler also for tokens which was registered in the system before the handler was set.
-/// @param insertionHandler
-- (void)setInsertionHandler:(void(^)(NSString* tokenID)) insertionHandler __OSX_AVAILABLE(10.13) __IOS_AVAILABLE(10.13);
+/// @param insertionHandler called when a new token is inserted
+- (void)setInsertionHandler:(void(^)(NSString* tokenID)) insertionHandler
+API_AVAILABLE(macos(10.13), ios(11.0));
 
 /// Add removal watcher for specific tokenID
 /// @disscussion after removalHandler for a specific tokenID is called the reference to this handler is removed. For one tokenID just one handler can be added, so next call to addRemovalHandler will replace previous handler
-/// @param removalHandler
+/// @param removalHandler called when a token is removed
 /// @param tokenID specified tokenID, if tokenID does not exist removal handler is called imediately
 - (void)addRemovalHandler:(void(^)(NSString* tokenID)) removalHandler forTokenID:(NSString*) tokenID;
 

```