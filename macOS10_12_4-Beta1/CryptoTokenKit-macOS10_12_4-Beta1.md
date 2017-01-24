#CryptoTokenKit.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h	2016-10-09 19:58:51.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h	2017-01-16 23:26:44.000000000 -0500
@@ -12,11 +12,11 @@
 @class TKSmartCardSlot;
 @class TKSmartCardUserInteraction;
 
-/// Represents pool of smart card reader slots.
+/// Represents pool of SmartCard reader slots.
 NS_CLASS_AVAILABLE(10_10, 9_0)
 @interface TKSmartCardSlotManager : NSObject
 
-/// Global pool of smart card reader slots.
+/// Global pool of SmartCard reader slots.
 /// Note that defaultManager instance is accessible only if the calling application has 'com.apple.security.smartcard' entitlement set to Boolean:YES.  If the calling application does not have this entitlement, defaultManager is always set to nil.
 @property (class, nullable, readonly) TKSmartCardSlotManager *defaultManager;
 
@@ -147,7 +147,7 @@
 
 @end
 
-/// Delegate for user interactions involving the smart card reader.
+/// Delegate for user interactions involving the SmartCard reader.
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @protocol TKSmartCardUserInteractionDelegate
 @optional
@@ -175,7 +175,7 @@
 
 @end
 
-/// Represents handle to a user interaction involving the smart card reader.
+/// Represents handle to a user interaction involving the SmartCard reader.
 /// @discussion It is a proxy object obtained as a result of invoking the userInteractionFor*** family of methods in TKSmartCardSlot and TKSmartCard.
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface TKSmartCardUserInteraction : NSObject
@@ -200,7 +200,7 @@
 
 @end
 
-/// User interaction for the secure PIN operations on the smart card reader.
+/// User interaction for the secure PIN operations on the SmartCard reader.
 /// @note Result is available after the interaction has been successfully completed.
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface TKSmartCardUserInteractionForPINOperation : TKSmartCardUserInteraction
@@ -226,14 +226,14 @@
 
 @end
 
-/// User interaction for the secure PIN verification on the smart card reader.
+/// User interaction for the secure PIN verification on the SmartCard reader.
 /// @note Result is available after the interaction has been successfully completed.
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface TKSmartCardUserInteractionForSecurePINVerification : TKSmartCardUserInteractionForPINOperation
 
 @end
 
-/// User interaction for the secure PIN change on the smart card reader.
+/// User interaction for the secure PIN change on the SmartCard reader.
 /// @note Result is available after the interaction has been successfully completed.
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface TKSmartCardUserInteractionForSecurePINChange : TKSmartCardUserInteractionForPINOperation
@@ -244,17 +244,17 @@
 
 @end
 
-/// Represents single slot which can contain smartcard.
+/// Represents single slot which can contain SmartCard.
 NS_CLASS_AVAILABLE(10_10, 9_0)
 @interface TKSmartCardSlot : NSObject
 
 /// Current state of the slot.  Use KVO to be notified about state changes.
 @property (readonly) TKSmartCardSlotState state;
 
-/// ATR of the inserted smartcard, or nil if no or mute smartcard is inserted.
+/// ATR of the inserted SmartCard, or nil if no or mute SmartCard is inserted.
 @property (readonly, nullable) TKSmartCardATR *ATR;
 
-/// Name of the smart card reader slot.
+/// Name of the SmartCard reader slot.
 @property (nonatomic, readonly) NSString *name;
 
 /// Maximal length of input APDU that the slot is able to transfer to the card.
@@ -264,13 +264,13 @@
 @property (nonatomic, readonly) NSInteger maxOutputLength;
 
 /// Creates new object representing currently inserted and valid card.
-/// @discussion It is possible to instantiate multiple objects for single card, exclusivity is handled by sessions on the level of created smart card objects.
-/// @return Newly created smart card object, or nil if slot does not contain valid card.
+/// @discussion It is possible to instantiate multiple objects for single card, exclusivity is handled by sessions on the level of created SmartCard objects.
+/// @return Newly created SmartCard object, or nil if slot does not contain valid card.
 - (nullable TKSmartCard *)makeSmartCard;
 
 @end
 
-/// Represents smart card inserted in the slot. Once the card is physically removed from the slot, the session object is invalid and will always fail the operation invoked on it.  In order to communicate with the card, an exclusive session must be established.
+/// Represents SmartCard inserted in the slot. Once the card is physically removed from the slot, the session object is invalid and will always fail the operation invoked on it.  In order to communicate with the card, an exclusive session must be established.
 NS_CLASS_AVAILABLE(10_10, 9_0)
 @interface TKSmartCard : NSObject
 
@@ -283,10 +283,10 @@
 /// Bitmask containing allowed protocols to be used when communicating with the card.  This property is consulted only during connection to the card, changes are not propagated to already connected session.  By default, any protocol can be used.
 @property TKSmartCardProtocol allowedProtocols;
 
-/// Protocol used for communication with the smartcard.  If no card session is established, TKSmartCardProtocolNone is set.
+/// Protocol used for communication with the SmartCard.  If no card session is established, TKSmartCardProtocolNone is set.
 @property (readonly) TKSmartCardProtocol currentProtocol;
 
-/// Flag indicating whether card session should be considered as sensitive.  Sensitive session always gets card after reset before communicating with it and never leaves card without reset to be used by another smart card object.  This might be important in case that card session contain some important state which should not leak to another smart card object (possibly running in another, foreign application).  Default is NO.
+/// Flag indicating whether card session should be considered as sensitive.  Sensitive session always gets card after reset before communicating with it and never leaves card without reset to be used by another SmartCard object.  This might be important in case that card session contain some important state which should not leak to another SmartCard object (possibly running in another, foreign application).  Default is NO.
 @property BOOL sensitive;
 
 /// User-specified context kept as long as the card is powered.  Once the card is removed or another TKSmartCard object opens session, this property is automatically set to nil.
@@ -307,24 +307,24 @@
 /// Terminates the transaction. If no transaction is pending any more, the connection will be closed if there is another session in the system waiting for the transaction.
 - (void)endSession;
 
-/// Creates a new user interaction object for secure PIN verification using the smart card reader facilities (typically a HW keypad).
+/// Creates a new user interaction object for secure PIN verification using the SmartCard reader facilities (typically a HW keypad).
 /// @note This interaction is only allowed within a session.
 /// @param PINFormat PIN format descriptor.
-/// @param APDU Predefined APDU in which the smart card reader fills in the PIN.
+/// @param APDU Predefined APDU in which the SmartCard reader fills in the PIN.
 /// @param PINByteOffset Offset in bytes within APDU data field to mark a location of a PIN block for filling in the entered PIN (currently unused, must be 0).
-/// @return A new user interaction object, or nil if this feature is not supported by the smart card reader. After the interaction has been successfully completed the operation result is available in the result properites.
+/// @return A new user interaction object, or nil if this feature is not supported by the SmartCard reader. After the interaction has been successfully completed the operation result is available in the result properites.
 - (nullable TKSmartCardUserInteractionForSecurePINVerification *)userInteractionForSecurePINVerificationWithPINFormat:(TKSmartCardPINFormat *)PINFormat
                                                                                                                   APDU:(NSData *)APDU
                                                                                                          PINByteOffset:(NSInteger)PINByteOffset
                                                                                                                 NS_AVAILABLE(10_11, 9_0);
 
-/// Creates a new user interaction object for secure PIN change using the smart card reader facilities (typically a HW keypad).
+/// Creates a new user interaction object for secure PIN change using the SmartCard reader facilities (typically a HW keypad).
 /// @note This interaction is only allowed within a session.
 /// @param PINFormat PIN format descriptor.
-/// @param APDU Predefined APDU in which the smart card reader fills in the PIN(s).
+/// @param APDU Predefined APDU in which the SmartCard reader fills in the PIN(s).
 /// @param currentPINByteOffset Offset in bytes within APDU data field to mark a location of a PIN block for filling in the current PIN.
 /// @param newPINByteOffset Offset in bytes within APDU data field to mark a location of a PIN block for filling in the new PIN.
-/// @return A new user interaction object, or nil if this feature is not supported by the smart card reader. After the interaction has been successfully completed the operation result is available in the result properites.
+/// @return A new user interaction object, or nil if this feature is not supported by the SmartCard reader. After the interaction has been successfully completed the operation result is available in the result properites.
 - (nullable TKSmartCardUserInteractionForSecurePINChange *)userInteractionForSecurePINChangeWithPINFormat:(TKSmartCardPINFormat *)PINFormat
                                                                                                      APDU:(NSData *)APDU
                                                                                      currentPINByteOffset:(NSInteger)currentPINByteOffset
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2016-10-09 19:58:51.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2017-01-16 23:26:44.000000000 -0500
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/// Bitmask of available smartcard protocols.
+/// Bitmask of available SmartCard protocols.
 typedef NS_OPTIONS(NSUInteger, TKSmartCardProtocol) {
     TKSmartCardProtocolNone  = 0,
     TKSmartCardProtocolT0    = (1L << 0),
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h	2016-10-09 19:58:51.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardToken.h	2017-01-16 23:26:44.000000000 -0500
@@ -48,34 +48,34 @@
 @end
 
 /*!
- @abstract TKSmartCardTokenSession represents token session based on smart card token.
- @discussion When implementing Smart Card token extension, subclass TKSmartCardTokenSession and implement TKTokenSessionDelegate on it.  Use #token property to get access and send APDUs to the underlying smart card.
+ @abstract TKSmartCardTokenSession represents token session based on SmartCard token.
+ @discussion When implementing SmartCard token extension, subclass TKSmartCardTokenSession and implement TKTokenSessionDelegate on it.  Use #token property to get access and send APDUs to the underlying SmartCard.
  */
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
 @interface TKSmartCardTokenSession : TKTokenSession
 
 /*!
- @abstract contains TKSmartCard instance with active exclusive session and smart card application selected.
- @discussion This property can be accessed only when handling one of the methods of TKTokenSessionDelegate protocol.  If associated token has set AID property, then the returned card has opened exclusive session to the card and the application is already selected.  Therefore there is no need to call -[TKSmartCard beginSessionWithReply:]) on returned smart card instance in such case and system will take care of terminating session when current token request servicing is finished,  -[TKSmartCard endSession] must not be called either.
+ @abstract contains TKSmartCard instance with active exclusive session and SmartCard application selected.
+ @discussion This property can be accessed only when handling one of the methods of TKTokenSessionDelegate protocol.  If associated token has set AID property, then the returned card has opened exclusive session to the card and the application is already selected.  Therefore there is no need to call -[TKSmartCard beginSessionWithReply:]) on returned SmartCard instance in such case and system will take care of terminating session when current token request servicing is finished,  -[TKSmartCard endSession] must not be called either.
 
- You can store any kind of context state information representing state of the card into smartCard.context property.  This property will be automatically set to nil if the card is reset or accessed by different TKSmartCard instance (possibly in another process).  Checking TKSmartCard.context property for previously stored value can be used to avoid potentially costly restoring of smart card state before performing the operation.
+ You can store any kind of context state information representing state of the card into smartCard.context property.  This property will be automatically set to nil if the card is reset or accessed by different TKSmartCard instance (possibly in another process).  Checking TKSmartCard.context property for previously stored value can be used to avoid potentially costly restoring of SmartCard state before performing the operation.
  */
 @property (readonly) TKSmartCard *smartCard;
 
 @end
 
 /*!
- @abstract TKSmartCardToken base class for implementing smart card based token.
- @discussion When implementing Smart Card token extension, subclass TKSmartCardToken and implement TKTokenDelegate on it.
+ @abstract TKSmartCardToken base class for implementing SmartCard based token.
+ @discussion When implementing SmartCard token extension, subclass TKSmartCardToken and implement TKTokenDelegate on it.
  */
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
 @interface TKSmartCardToken : TKToken
 
 /*!
  @discussion Initializes token instance with specified attributes.
- @param smartCard TKSmartCard instance representing connection to smart card on which the intance should operate.
+ @param smartCard TKSmartCard instance representing connection to SmartCard on which the intance should operate.
  @param AID ISO7816-4 application ID which is preselected on the card.
- @param instanceID Unique, persistent identifier of this token.  This is typically implemented by some kind of smart card serial number.
+ @param instanceID Unique, persistent identifier of this token.  This is typically implemented by some kind of SmartCard serial number.
  @param tokenDriver associated driver which initiated creation of this token.
  */
 - (instancetype)initWithSmartCard:(TKSmartCard *)smartCard AID:(nullable NSData *)AID instanceID:(NSString *)instanceID tokenDriver:(TKSmartCardTokenDriver *)tokenDriver NS_DESIGNATED_INITIALIZER;
@@ -90,7 +90,7 @@
 @end
 
 /*!
- @abstract TKSmartCardTokenDriver represents driver for specific smart card type.
+ @abstract TKSmartCardTokenDriver represents driver for specific SmartCard type.
  */
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
 @interface TKSmartCardTokenDriver : TKTokenDriver
@@ -98,13 +98,13 @@
 @end
 
 /*!
- @discussion TKSmartCardTokenDriverDelegate is used to implement creation of new token instance according to the smart card.
+ @discussion TKSmartCardTokenDriverDelegate is used to implement creation of new token instance according to the SmartCard.
  */
 @protocol TKSmartCardTokenDriverDelegate<TKTokenDriverDelegate>
 
 /*!
- @discussion Called by system when new smart card is detected.  You must override this method to create a new valid token TKSmartCardToken instance for @c smartCard.
- @param smartCard Target smart card.
+ @discussion Called by system when new SmartCard is detected.  You must override this method to create a new valid token TKSmartCardToken instance for @c smartCard.
+ @param smartCard Target SmartCard.
  @param AID ISO7816-4 AID (application ID) which is already selected on the card.  If @c com.apple.ctk.aid is not present, no application is selected and this parameter is nil.
  @param error Error details if operation fails.
  @return Newly created token instance representing @c smartCard.  If an error occurs or driver decides that it does not want to handle specified smartCard as token, return nil.
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h	2016-11-18 00:41:03.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h	2017-01-16 23:26:44.000000000 -0500
@@ -52,7 +52,7 @@
  @discussion Persistently identifies constraint for performing specific operation on specific object.  Value of constraint can be either:
   - @YES: the operation is always allowed without any authentication needed
   - @NO: the operation is never allowed, typically not implemented
-  - any other plist-compatible value: defined by the token extension implementation.  Such constraint is opaque to the system and is required to stay constant for the given object during the whole token's lifetime.  For example, smart card token extension might decide to use string 'PIN' to indicate that the operation is protected by presenting valid PIN to the card first.
+  - any other plist-compatible value: defined by the token extension implementation.  Such constraint is opaque to the system and is required to stay constant for the given object during the whole token's lifetime.  For example, SmartCard token extension might decide to use string 'PIN' to indicate that the operation is protected by presenting valid PIN to the card first.
  */
 typedef id TKTokenOperationConstraint
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE;
@@ -98,9 +98,9 @@
 
 /*!
  @abstract TKTokenSession represents token session which shares authentication status.
- @discussion Token implementation must inherit its own session implementation from TKTokenSession (or its subclass TKSmartCardTokenSession in case of smart card tokens).
+ @discussion Token implementation must inherit its own session implementation from TKTokenSession (or its subclass TKSmartCardTokenSession in case of SmartCard tokens).
 
- TKTokenSession should keep an authentication state of the token.  Authentication status (e.g. entered PIN to unlock smart card) should not be shared across borders of single TKTokenSession instance.
+ TKTokenSession should keep an authentication state of the token.  Authentication status (e.g. entered PIN to unlock SmartCard) should not be shared across borders of single TKTokenSession instance.
 
  TKTokenSession is always instantiated by TKToken when framework detects access to the token from new authentication session.
  */
@@ -183,7 +183,7 @@
 @end
 
 /*!
- @discussion Class representing single token.  When implementing smart card based token, it is recommended to inherit the implementation from TKSmartCardToken.  Token object serves as synchronization point, all operations invoked upon token and all its sessions are serialized.
+ @discussion Class representing single token.  When implementing SmartCard based token, it is recommended to inherit the implementation from TKSmartCardToken.  Token object serves as synchronization point, all operations invoked upon token and all its sessions are serialized.
  */
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
 @interface TKToken : NSObject
@@ -191,7 +191,7 @@
 /*!
  @discussion Initializes token instance
  @param tokenDriver Creating token driver.
- @param instanceID Unique, persistent identifier of this token.  This is typically implemented by some kind of serial number of the target hardware, for example smart card serial number.
+ @param instanceID Unique, persistent identifier of this token.  This is typically implemented by some kind of serial number of the target hardware, for example SmartCard serial number.
  */
 - (instancetype)initWithTokenDriver:(TKTokenDriver *)tokenDriver instanceID:(NSString *)instanceID NS_DESIGNATED_INITIALIZER;
 @property (readonly) TKTokenDriver *tokenDriver;
@@ -233,7 +233,7 @@
 @end
 
 /*!
- @discussion Base class for token drivers.  Smart card token drivers should use TKSmartCardTokenDriver subclass.
+ @discussion Base class for token drivers.  SmartCard token drivers should use TKSmartCardTokenDriver subclass.
  */
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
 @interface TKTokenDriver : NSObject
@@ -243,7 +243,7 @@
 @end
 
 /*!
- @discussion Delegate for customizing token driver operations.  Smart card tokens should implement TKSmartcardTokenDriverDelegate instead of this base protocol.
+ @discussion Delegate for customizing token driver operations.  SmartCard tokens should implement TKSmartcardTokenDriverDelegate instead of this base protocol.
  */
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE
 @protocol TKTokenDriverDelegate<NSObject>

```