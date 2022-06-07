#Security.framework

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCustomTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCustomTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCustomTransform.h	2022-02-23 10:57:41.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCustomTransform.h	2022-05-31 15:03:48.000000000 -0400
@@ -320,7 +320,7 @@
     kSecTransformMetaAttributeExternalize,
     kSecTransformMetaAttributeHasOutboundConnections,
     kSecTransformMetaAttributeHasInboundConnection
-};
+} API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @typedef        SecTransformAttributeRef
@@ -330,7 +330,8 @@
                     the need to look
     it up by name.
 */
-typedef CFTypeRef SecTransformAttributeRef;
+typedef CFTypeRef SecTransformAttributeRef
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 
 /*!
@@ -339,7 +340,8 @@
     @abstract       This type signifies that either a CFStringRef or
                     a SecTransformAttributeRef may be used.
 */
-typedef CFTypeRef SecTransformStringOrAttributeRef;
+typedef CFTypeRef SecTransformStringOrAttributeRef
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 
 /*!
@@ -404,7 +406,8 @@
 @/textblock
 </pre>
 */
-typedef CFTypeRef __nullable (^SecTransformActionBlock)(void);
+typedef CFTypeRef __nullable (^SecTransformActionBlock)(void)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @typedef        SecTransformAttributeActionBlock
@@ -428,7 +431,8 @@
 */
 typedef CFTypeRef __nullable (^SecTransformAttributeActionBlock)(
                                 SecTransformAttributeRef attribute,
-                                CFTypeRef value);
+                                CFTypeRef value)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
                                 
 /*!
     @typedef        SecTransformDataBlock
@@ -535,7 +539,8 @@
 CFErrorRef SecTransformSetAttributeAction(SecTransformImplementationRef ref,
                                 CFStringRef action,
                                 SecTransformStringOrAttributeRef __nullable attribute,
-                                SecTransformAttributeActionBlock newAction);
+                                SecTransformAttributeActionBlock newAction)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 /*!
     @function       SecTransformSetDataAction
 
@@ -588,7 +593,8 @@
 CF_EXPORT __nullable
 CFErrorRef SecTransformSetDataAction(SecTransformImplementationRef ref,
                                     CFStringRef action,
-                                    SecTransformDataBlock newAction);
+                                    SecTransformDataBlock newAction)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*
     @function       SecTransformSetTransformAction
@@ -638,7 +644,8 @@
 CF_EXPORT __nullable
 CFErrorRef SecTransformSetTransformAction(SecTransformImplementationRef ref,
                                 CFStringRef action, 
-                                SecTransformActionBlock newAction);
+                                SecTransformActionBlock newAction)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
  @function       SecTranformCustomGetAttribute
@@ -684,7 +691,8 @@
 CF_EXPORT __nullable
 CFTypeRef SecTransformCustomGetAttribute(SecTransformImplementationRef ref, 
                                         SecTransformStringOrAttributeRef attribute,
-                                        SecTransformMetaAttributeType type) __asm__("_SecTranformCustomGetAttribute");
+                                        SecTransformMetaAttributeType type) __asm__("_SecTranformCustomGetAttribute")
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @function       SecTransformCustomSetAttribute
@@ -715,7 +723,8 @@
 CFTypeRef SecTransformCustomSetAttribute(SecTransformImplementationRef ref,
                                     SecTransformStringOrAttributeRef attribute,
                                     SecTransformMetaAttributeType type,
-                                    CFTypeRef __nullable value);
+                                    CFTypeRef __nullable value)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 /*!
     @function       SecTransformPushbackAttribute
 
@@ -739,7 +748,8 @@
 CF_EXPORT __nullable
 CFTypeRef SecTransformPushbackAttribute(SecTransformImplementationRef ref,
                                 SecTransformStringOrAttributeRef attribute,
-                                CFTypeRef value);
+                                CFTypeRef value)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @typedef        SecTransformCreateFP
@@ -770,7 +780,8 @@
 
 typedef SecTransformInstanceBlock __nonnull (*SecTransformCreateFP)(CFStringRef name,
                             SecTransformRef newTransform, 
-                            SecTransformImplementationRef ref);
+                            SecTransformImplementationRef ref)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /************** custom Transform transform override actions   **************/
 
@@ -785,7 +796,8 @@
                 ready to run then the override should return a CFErrorRef
                 stipulating the error.
  */
-CF_EXPORT const CFStringRef kSecTransformActionCanExecute;
+CF_EXPORT const CFStringRef kSecTransformActionCanExecute
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 /*!
     @constant  kSecTransformActionStartingExecution
                 Overrides the standard behavior that occurs just before starting
@@ -793,7 +805,8 @@
                 to allow for initialization. This is used with the
                 SecTransformOverrideTransformAction block.
  */
-CF_EXPORT const CFStringRef kSecTransformActionStartingExecution;
+CF_EXPORT const CFStringRef kSecTransformActionStartingExecution
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @constant kSecTransformActionFinalize
@@ -802,7 +815,8 @@
                 memory clean up of a custom transform.  This is used with the
                 SecTransformOverrideTransformAction block.
  */
-CF_EXPORT const CFStringRef kSecTransformActionFinalize;
+CF_EXPORT const CFStringRef kSecTransformActionFinalize
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 
@@ -813,7 +827,8 @@
                 externalized data. A common use of this override is to write out
                 a version number of a custom transform.
  */
-CF_EXPORT const CFStringRef kSecTransformActionExternalizeExtraData;
+CF_EXPORT const CFStringRef kSecTransformActionExternalizeExtraData
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @constant  kSecTransformActionProcessData
@@ -822,7 +837,8 @@
                 the return value of their block sets the output attribute. This
                 is used with the SecTransformOverrideAttributeAction block.
  */
-CF_EXPORT const CFStringRef kSecTransformActionProcessData;
+CF_EXPORT const CFStringRef kSecTransformActionProcessData
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @constant kSecTransformActionInternalizeExtraData
@@ -835,7 +851,8 @@
                 of this override would be to read in the version number of the
                 externalized custom transform.
  */
-CF_EXPORT const CFStringRef kSecTransformActionInternalizeExtraData;
+CF_EXPORT const CFStringRef kSecTransformActionInternalizeExtraData
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @constant SecTransformActionAttributeNotification
@@ -847,7 +864,8 @@
                 data has been processed the action block can call
                 SecTransformCustomSetAttribute to update and other attribute.
  */
-CF_EXPORT const CFStringRef kSecTransformActionAttributeNotification;
+CF_EXPORT const CFStringRef kSecTransformActionAttributeNotification
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @constant kSecTransformActionAttributeValidation
@@ -857,7 +875,8 @@
                 value is ok to set on the attribute or a CFErrorRef otherwise.
 
 */
-CF_EXPORT const CFStringRef kSecTransformActionAttributeValidation;
+CF_EXPORT const CFStringRef kSecTransformActionAttributeValidation
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @function       SecTransformRegister
@@ -886,7 +905,7 @@
 Boolean SecTransformRegister(CFStringRef uniqueName, 
                                     SecTransformCreateFP createTransformFunction,
                                     CFErrorRef* error)
-                            __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
      @function      SecTransformCreate
@@ -907,7 +926,7 @@
  */
 CF_EXPORT __nullable
 SecTransformRef SecTransformCreate(CFStringRef name, CFErrorRef *error)
-                            __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @Function       SecTransformNoData
@@ -937,7 +956,8 @@
 
 */
 CF_EXPORT
-CFTypeRef SecTransformNoData(void);
+CFTypeRef SecTransformNoData(void)
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDecodeTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDecodeTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDecodeTransform.h	2022-02-23 10:57:42.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDecodeTransform.h	2022-05-31 15:03:48.000000000 -0400
@@ -63,7 +63,7 @@
 	SecTransformRef SecDecodeTransformCreate(CFTypeRef DecodeType,
 											 CFErrorRef* error
 											 )
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h	2022-02-23 10:57:40.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h	2022-05-31 15:03:46.000000000 -0400
@@ -38,49 +38,57 @@
 	@abstract
 		Specifies an MD2 digest
 */
-extern const CFStringRef kSecDigestMD2;
+extern const CFStringRef kSecDigestMD2
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@abstract
 		Specifies an MD4 digest
  */
-extern const CFStringRef kSecDigestMD4;
+extern const CFStringRef kSecDigestMD4
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@abstract
 		Specifies an MD5 digest
  */
-extern const CFStringRef kSecDigestMD5;
+extern const CFStringRef kSecDigestMD5
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@abstract
 		Specifies a SHA1 digest
  */
-extern const CFStringRef kSecDigestSHA1;
+extern const CFStringRef kSecDigestSHA1
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@abstract
 		Specifies a SHA2 digest.
  */
-extern const CFStringRef kSecDigestSHA2;
+extern const CFStringRef kSecDigestSHA2
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@abstract
 		Specifies an HMAC using the MD5 digest algorithm.
  */
-extern const CFStringRef kSecDigestHMACMD5;
+extern const CFStringRef kSecDigestHMACMD5
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@abstract
 		Specifies an HMAC using the SHA1 digest algorithm.
  */
-extern const CFStringRef kSecDigestHMACSHA1;
+extern const CFStringRef kSecDigestHMACSHA1
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@abstract
 		Specifies an HMAC using one of the SHA2 digest algorithms.
  */
-extern const CFStringRef kSecDigestHMACSHA2;
+extern const CFStringRef kSecDigestHMACSHA2
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 
 /*!
@@ -88,14 +96,16 @@
 		Used with SecTransformGetAttribute to query the attribute type.
 		Returns one of the strings defined in the previous section.
  */
-extern const CFStringRef kSecDigestTypeAttribute;
+extern const CFStringRef kSecDigestTypeAttribute
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@constant kSecDigestLengthAttribute
 		Used with SecTransformGetAttribute to query the length attribute.
 		Returns a CFNumberRef that contains the length in bytes.
  */
-extern const CFStringRef kSecDigestLengthAttribute;
+extern const CFStringRef kSecDigestLengthAttribute
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@constant kSecDigestHMACKeyAttribute
@@ -104,7 +114,8 @@
 		a CFDataRef.  If this value is not set, the transform will assume
 		a zero length key.
 */
-extern const CFStringRef kSecDigestHMACKeyAttribute;
+extern const CFStringRef kSecDigestHMACKeyAttribute
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@function SecDigestTransformCreate
@@ -131,7 +142,7 @@
 										 CFIndex digestLength,
 										 CFErrorRef* error
 										 )
-										 __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 
 /*!
@@ -141,7 +152,7 @@
 */
 
     CFTypeID SecDigestTransformGetTypeID(void)
-										 __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncodeTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncodeTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncodeTransform.h	2022-02-23 10:57:42.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncodeTransform.h	2022-05-31 15:03:49.000000000 -0400
@@ -36,17 +36,17 @@
 /*!
     @abstract Specifies a base 64 encoding
  */
-extern const CFStringRef kSecBase64Encoding;
+extern const CFStringRef kSecBase64Encoding API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @abstract Specifies a base 32 encoding
  */
-extern const CFStringRef kSecBase32Encoding;
+extern const CFStringRef kSecBase32Encoding API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
     @abstract Specifies a compressed encoding.
  */
-extern const CFStringRef kSecZLibEncoding;
+extern const CFStringRef kSecZLibEncoding API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
  @constant kSecEncodeTypeAttribute
@@ -54,11 +54,11 @@
  Returns one of the strings defined in the previous section.
  */
 
-extern const CFStringRef kSecEncodeTypeAttribute;
+extern const CFStringRef kSecEncodeTypeAttribute API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 
-extern const CFStringRef kSecLineLength64;
-extern const CFStringRef kSecLineLength76;
+extern const CFStringRef kSecLineLength64 API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
+extern const CFStringRef kSecLineLength76 API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	
 /*!
  @constant kSecEncodeLineLengthAttribute
@@ -76,9 +76,9 @@
  (RFC1421), or kSecLineLength76 (RFC2045) may be used to
  set line lengths of 64 or 76 bytes.
  */
-extern const CFStringRef kSecEncodeLineLengthAttribute;
+extern const CFStringRef kSecEncodeLineLengthAttribute API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
-extern const CFStringRef kSecCompressionRatio;
+extern const CFStringRef kSecCompressionRatio API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
  @function SecEncodeTransformCreate
@@ -102,7 +102,7 @@
 SecTransformRef SecEncodeTransformCreate(CFTypeRef encodeType,
 										 CFErrorRef* error
 										 )
-__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h	2022-02-23 10:57:41.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h	2022-05-31 15:03:47.000000000 -0400
@@ -46,32 +46,42 @@
 CF_IMPLICIT_BRIDGING_ENABLED
 
 	/*! @abstract Indicates that no padding will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecPaddingNoneKey;
+	extern const CFStringRef kSecPaddingNoneKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*! Indicates that PKCS1 padding will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecPaddingPKCS1Key;
+	extern const CFStringRef kSecPaddingPKCS1Key
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*! Indicates that PKCS5 padding will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecPaddingPKCS5Key;
+	extern const CFStringRef kSecPaddingPKCS5Key
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*! Indicates that PKCS7 padding will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecPaddingPKCS7Key;
+	extern const CFStringRef kSecPaddingPKCS7Key
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
     /*! Indicates that PKCS7 padding will be used when encrypting or decrypting. */
     extern const CFStringRef kSecPaddingOAEPKey
-        __OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.8, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*! Indicates that no mode will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecModeNoneKey;
+	extern const CFStringRef kSecModeNoneKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*! Indicates that ECB mode will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecModeECBKey;
+	extern const CFStringRef kSecModeECBKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
     /*! Indicates that CBC mode will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecModeCBCKey;
+	extern const CFStringRef kSecModeCBCKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*! Indicates that CFB mode will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecModeCFBKey;
+	extern const CFStringRef kSecModeCFBKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*! Indicates that OFB mode will be used when encrypting or decrypting. */
-	extern const CFStringRef kSecModeOFBKey;
+	extern const CFStringRef kSecModeOFBKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	
 	/*!
 	    @abstract
 		This attribute holds the encryption key for the transform. (ReadOnly)
 	 */
-	extern const CFStringRef kSecEncryptKey;
+	extern const CFStringRef kSecEncryptKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 	/*!
 	    @abstract
@@ -80,7 +90,8 @@
 		This key is optional.  If you do not supply a value for this key,
 	 	an appropriate value will be supplied for you.
 	*/
-	extern const CFStringRef kSecPaddingKey;
+	extern const CFStringRef kSecPaddingKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 	/*!
 	    @abstract
@@ -89,7 +100,8 @@
 		This key is optional.  If you do not supply a
 	 	value for this key, an appropriate value will be supplied for you.
 	*/
-	extern const CFStringRef kSecIVKey;
+	extern const CFStringRef kSecIVKey
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 	/*!
      @abstract
@@ -98,7 +110,8 @@
      This key is optional.  If you do not supply this key,
      an appropriate value will be supplied for you.
      */
-	extern const CFStringRef kSecEncryptionMode;
+	extern const CFStringRef kSecEncryptionMode
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	
 	/*!
      @abstract
@@ -109,7 +122,7 @@
      will be added.   It is ignored when the padding mode is not OAEP.
      */
 	extern const CFStringRef kSecOAEPMessageLengthAttributeName
-        __OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*!
      @abstract
      Specifies the OAEP encoding paramaters
@@ -119,7 +132,7 @@
      OAEP padding modes.
      */
     extern const CFStringRef kSecOAEPEncodingParametersAttributeName
-         __OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	/*!
      @abstract
      Specifies the OAEP MGF1 digest algorithm.
@@ -128,7 +141,7 @@
      If unset SHA1 is used.   It is ifnored by non OAEP padding modes.
      */
     extern const CFStringRef kSecOAEPMGF1DigestAlgorithmAttributeName
-         __OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 	/*!
 	 @function SecEncryptTransformCreate
@@ -146,7 +159,7 @@
 	
 	SecTransformRef SecEncryptTransformCreate(SecKeyRef keyRef,
 											  CFErrorRef* error)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	
 	/*!
 	 @function SecDecryptTransformCreate
@@ -164,7 +177,7 @@
 	
 	SecTransformRef SecDecryptTransformCreate(SecKeyRef keyRef,
 											  CFErrorRef* error)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	
 /*!
 	@function SecDecryptTransformGetTypeID
@@ -173,7 +186,7 @@
 */
 
     CFTypeID SecDecryptTransformGetTypeID(void)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@function SecEncryptTransformGetTypeID
@@ -182,7 +195,7 @@
 */
 
     CFTypeID SecEncryptTransformGetTypeID(void)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2022-02-23 07:16:21.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2022-05-31 15:04:27.000000000 -0400
@@ -1023,6 +1023,8 @@
     @constant kSecUseDataProtectionKeychain Specifies a dictionary key whose value
         is a CFBooleanRef. Set to kCFBooleanTrue to use kSecAttrAccessGroup and/or
         kSecAttrAccessible on macOS without requiring the item to be marked synchronizable.
+    @constant kSecUseUserIndependentKeychain Specifies a dctionary key whose value is a CFBooleanRef
+        indicating whether the item is shared with other personas on the system.
 */
 extern const CFStringRef kSecUseItemList
     API_AVAILABLE(macos(10.6))
@@ -1040,6 +1042,9 @@
     API_AVAILABLE(macos(10.11), ios(9.0));
 extern const CFStringRef kSecUseDataProtectionKeychain
     API_AVAILABLE(macos(10.15), ios(13.0));
+extern const CFStringRef kSecUseUserIndependentKeychain
+    API_AVAILABLE(tvos(16.0))
+    API_UNAVAILABLE(macos, ios, watchos, macCatalyst);
 
 /*!
     @enum kSecUseAuthenticationUI Value Constants
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h	2022-02-23 07:59:50.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h	2022-05-31 15:03:47.000000000 -0400
@@ -34,8 +34,6 @@
 #include <dispatch/dispatch.h>
 #include <os/object.h>
 
-#define SEC_PROTOCOL_CERT_COMPRESSION_DEFAULT 1
-
 /*!
  * The following diagram shows how clients interact with sec_protocol_options
  * and sec_protocol_metadata when configuring and using network security protocols.
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecSignVerifyTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecSignVerifyTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecSignVerifyTransform.h	2022-02-23 10:57:41.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecSignVerifyTransform.h	2022-05-31 15:03:47.000000000 -0400
@@ -36,9 +36,9 @@
     CF_ASSUME_NONNULL_BEGIN
     CF_IMPLICIT_BRIDGING_ENABLED
 
-	extern const CFStringRef kSecKeyAttributeName, kSecSignatureAttributeName, kSecInputIsAttributeName;
+	extern const CFStringRef kSecKeyAttributeName, kSecSignatureAttributeName, kSecInputIsAttributeName API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	// WARNING: kSecInputIsRaw is frequently cryptographically unsafe (for example if you don't blind a DSA or ECDSA signature you give away the key very quickly), please only use it if you really know the math.
-	extern const CFStringRef kSecInputIsPlainText, kSecInputIsDigest, kSecInputIsRaw;
+	extern const CFStringRef kSecInputIsPlainText, kSecInputIsDigest, kSecInputIsRaw API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	// Supported optional attributes: kSecDigestTypeAttribute (kSecDigestMD2, kSecDigestMD4, kSecDigestMD5, kSecDigestSHA1, kSecDigestSHA2), kSecDigestLengthAttribute
 	
 	/*!
@@ -62,7 +62,7 @@
 	SecTransformRef SecSignTransformCreate(SecKeyRef key,
 											 CFErrorRef* error
 											 )
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 	
 	/*!
 	 @function SecVerifyTransformCreate
@@ -89,7 +89,7 @@
 											 CFDataRef __nullable signature,
 											 CFErrorRef* error
 											 )
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+    API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
     CF_IMPLICIT_BRIDGING_DISABLED
     CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransform.h	2022-02-23 10:57:41.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransform.h	2022-05-31 15:03:48.000000000 -0400
@@ -199,10 +199,12 @@
 	kSecTransformErrorAborted = 20,
 	kSecTransformInvalidArgument = 21
 	
-};
+} API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
-typedef CFTypeRef SecTransformRef;
-typedef CFTypeRef SecGroupTransformRef;
+typedef CFTypeRef SecTransformRef
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
+typedef CFTypeRef SecGroupTransformRef
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 /*!
 	@function SecTransformGetTypeID
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransformReadTransform.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransformReadTransform.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransformReadTransform.h	2022-02-23 10:57:42.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTransformReadTransform.h	2022-05-31 15:03:48.000000000 -0400
@@ -59,7 +59,7 @@
 */
 
 SecTransformRef SecTransformCreateReadTransformWithReadStream(CFReadStreamRef inputStream)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+API_DEPRECATED("SecTransform is no longer supported", macos(10.7, 13.0), ios(NA, NA), tvos(NA, NA), watchos(NA, NA), macCatalyst(NA, NA));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2022-02-23 07:14:15.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2022-05-31 15:03:47.000000000 -0400
@@ -534,6 +534,7 @@
     certificate chain regardless of the errors being presented, for the
     current application/server/protocol combination.
  */
+__nullable
 CFDataRef SecTrustCopyExceptions(SecTrustRef trust)
     __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
 

```