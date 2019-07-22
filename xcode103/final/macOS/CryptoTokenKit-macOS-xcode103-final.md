#CryptoTokenKit.framework

``` diff
diff -ruN /tmp/28951-8561/CryptoTokenKit.framework/Headers/TKSmartCard.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h
--- /tmp/28951-8561/CryptoTokenKit.framework/Headers/TKSmartCard.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCard.h	2019-06-24 00:07:30.000000000 -0500
@@ -48,7 +48,7 @@
 
     /// Card properly answered to reset.
     TKSmartCardSlotStateValidCard      = 4,
-} API_AVAILABLE(macos(10.10), ios(9.0));
+} NS_ENUM_AVAILABLE(10_10, 9_0);
 
 /// Enumerates all possible PIN character sets.
 typedef NS_ENUM(NSInteger, TKSmartCardPINCharset) {
@@ -60,7 +60,7 @@
 
     /// PIN can be composed of digits and uppercase letters.
     TKSmartCardPINCharsetUpperAlphanumeric   = 2,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /// Enumerates all possible PIN encoding types.
 typedef NS_ENUM(NSInteger, TKSmartCardPINEncoding) {
@@ -72,7 +72,7 @@
 
     /// Characters (only digits) are encoded in BCD format (1234 => 12h 34h).
     TKSmartCardPINEncodingBCD       = 2,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /// Enumerates all posible PIN justification types.
 typedef NS_ENUM(NSInteger, TKSmartCardPINJustification) {
@@ -81,7 +81,7 @@
 
     /// Justify to the right.
     TKSmartCardPINJustificationRight    = 1,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /// Bitmask specifying condition(s) under which PIN entry should be considered complete.
 typedef NS_OPTIONS(NSUInteger, TKSmartCardPINCompletion) {
@@ -93,7 +93,7 @@
 
     /// Completion by timeout expiration.
     TKSmartCardPINCompletionTimeout    = (1L << 2),
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /// Bitmask specifying whether PIN confirmation should be requested.
 typedef NS_OPTIONS(NSUInteger, TKSmartCardPINConfirmation) {
@@ -105,7 +105,7 @@
 
     /// Confirmation (entry) of the current PIN requested.
     TKSmartCardPINConfirmationCurrent   = (1L << 1),
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /// Specifies PIN formatting properties.
 NS_CLASS_AVAILABLE(10_11, 9_0)
@@ -320,7 +320,7 @@
 - (nullable TKSmartCardUserInteractionForSecurePINVerification *)userInteractionForSecurePINVerificationWithPINFormat:(TKSmartCardPINFormat *)PINFormat
                                                                                                                   APDU:(NSData *)APDU
                                                                                                          PINByteOffset:(NSInteger)PINByteOffset
-                                                                                                                API_AVAILABLE(macos(10.11), ios(9.0));
+                                                                                                                NS_AVAILABLE(10_11, 9_0);
 
 /// Creates a new user interaction object for secure PIN change using the SmartCard reader facilities (typically a HW keypad).
 /// @note This interaction is only allowed within a session.
@@ -333,7 +333,7 @@
                                                                                                      APDU:(NSData *)APDU
                                                                                      currentPINByteOffset:(NSInteger)currentPINByteOffset
                                                                                          newPINByteOffset:(NSInteger)newPINByteOffset
-                                                                                                API_AVAILABLE(macos(10.11), ios(9.0));
+                                                                                                NS_AVAILABLE(10_11, 9_0);
 
 @end
 
diff -ruN /tmp/28951-8561/CryptoTokenKit.framework/Headers/TKSmartCardATR.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h
--- /tmp/28951-8561/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2019-07-22 14:17:04.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2019-06-24 00:07:30.000000000 -0500
@@ -16,7 +16,7 @@
     TKSmartCardProtocolT1    = (1L << 1),
     TKSmartCardProtocolT15   = (1L << 15),
     TKSmartCardProtocolAny   = (1L << 16) - 1,
-} API_AVAILABLE(macos(10.10), ios(9.0));
+} NS_ENUM_AVAILABLE(10_10, 9_0);
 
 /// Represents single interface-bytes group of ATR.
 NS_CLASS_AVAILABLE(10_10, 9_0)

```