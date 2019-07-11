# CoreText.framework
https://github.com/xamarin/xamarin-macios/pull/6562

``` diff
diff -ruN /tmp/68177-12107/CoreText.framework/Headers/CTFontManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h
--- /tmp/68177-12107/CoreText.framework/Headers/CTFontManager.h	2019-06-05 16:44:52.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h	2019-05-31 00:59:26.000000000 -0700
@@ -100,24 +100,39 @@
 
 /*!
     @enum       CTFontManagerScope
-    @abstract   Scope for font registration.
+    @abstract   Scope for font registration. A uses session refers to a login session in macOS, and the current booted session in iOS.
+    @constant   kCTFontManagerScopeNone
+                The font is not registered and does not participate in font descriptor matching. This isn't a valid scope to specify while registering fonts.
     @constant   kCTFontManagerScopeProcess
                 The font is available to the current process for the duration of the process unless directly unregistered.
-    @constant   kCTFontManagerScopeUser
+    @constant   kCTFontManagerScopePersistent
                 The font is available to all processes for the current user session and will be available in subsequent sessions unless unregistered.
-                User scope is unsupported in iOS.
     @constant   kCTFontManagerScopeSession
                 The font is available to the current user session, and will not be available in subsequent sessions.
-                User scope is unsupported in iOS.
+                Session scope is only available in macOS.
 */
 typedef CF_ENUM(uint32_t, CTFontManagerScope) {
-    kCTFontManagerScopeNone         = 0,
-    kCTFontManagerScopeProcess      = 1,
-    kCTFontManagerScopeUser         = 2,    /* not supported in iOS */
-    kCTFontManagerScopeSession      = 3     /* not supported in iOS */
+    kCTFontManagerScopeNone        = 0,
+    
+    kCTFontManagerScopeProcess     = 1,
+    
+    kCTFontManagerScopePersistent  CT_ENUM_AVAILABLE(macos(10.6), ios(13.0), watchos(6.0), tvos(13.0))
+                                   = 2,
+    
+    kCTFontManagerScopeSession     CT_ENUM_AVAILABLE(macos(10.6)) CT_ENUM_UNAVAILABLE(ios, watchos, tvos)
+                                   = 3,
+    
+    kCTFontManagerScopeUser        = kCTFontManagerScopePersistent
 };
 
 /*!
+    @defined    kCTFontRegistrationUserInfoAttribute
+    @abstract   Optional user defined information that can be attached to an entry in the Font Manager registration catalog.
+    @discussion This is the key for accessing font registration user information for the font descriptor. This information can be used in descriptor matching to disambiguate between two fonts with equivalent Postscript names. The value associated with this key is a CFStringRef.
+ */
+CT_EXPORT const CFStringRef kCTFontRegistrationUserInfoAttribute CT_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
     @function   CTFontManagerRegisterFontsForURL
     @abstract   Registers fonts from the specified font URL with the font manager. Registered fonts participate in font descriptor matching.
 
@@ -212,7 +227,7 @@
 bool CTFontManagerRegisterFontsForURLs(
     CFArrayRef              fontURLs,
     CTFontManagerScope      scope,
-    CFArrayRef _Nullable * _Nullable errors ) CT_AVAILABLE(macos(10.6), ios(4.1), watchos(2.0), tvos(9.0));
+    CFArrayRef _Nullable * _Nullable errors ) API_DEPRECATED_WITH_REPLACEMENT("CTFontManagerRegisterFontURLs", macos(10.6, 10.14), ios(4.1, 12.0), watchos(2.0, 5.0), tvos(9.0, 12.0));
 
 /*!
     @function   CTFontManagerUnregisterFontsForURLs
@@ -233,7 +248,94 @@
 bool CTFontManagerUnregisterFontsForURLs(
     CFArrayRef              fontURLs,
     CTFontManagerScope      scope,
-    CFArrayRef _Nullable * _Nullable errors ) CT_AVAILABLE(macos(10.6), ios(4.1), watchos(2.0), tvos(9.0));
+    CFArrayRef _Nullable * _Nullable errors ) API_DEPRECATED_WITH_REPLACEMENT("CTFontManagerUnregisterFontURLs", macos(10.6, 10.14), ios(4.1, 12.0), watchos(2.0, 5.0), tvos(9.0, 12.0));
+
+#if defined(__BLOCKS__)
+/*!
+	@function   CTFontManagerRegisterFontURLs
+	@abstract   Registers fonts from the specified font URLs with the font manager. Registered fonts are discoverable through font descriptor matching in the calling process
+
+	@discussion Fonts registered with the persistent scope are not automatically available to other processes. Other process may call CTFontManagerRequestFonts to get access to these fonts.
+ 
+	@param      fontURLs
+				Array of font URLs.
+	
+	@param      scope
+				Scope constant defining the availability and lifetime of the registration. See scope constants for more details.
+	
+	@param      enabled
+				Boolean value indicating whether the font derived from the URL should be enabled for font descriptor matching and/or discoverable via CTFontManagerRequestFonts.
+
+	@param      registrationHandler
+				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all files are registered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font URLs corresponding to kCTFontManagerErrorFontURLsKey. These URLs represent the font files that caused the error, and were not successfully registered. The handler may be called multiple times during the registration process. The done parameter will be set to true when the registration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+ */
+void CTFontManagerRegisterFontURLs(
+	CFArrayRef              fontURLs,
+	CTFontManagerScope      scope,
+	bool                    enabled,
+	bool                    (^ _Nullable registrationHandler)(CFArrayRef errors, bool done) ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*!
+	@function   CTFontManagerUnregisterFontURLs
+	@abstract   Unregisters fonts from the specified font URLs with the font manager. Unregistered fonts do not participate in font descriptor matching.
+	iOS note: only fonts registered with CTFontManagerRegisterFontsForURL or CTFontManagerRegisterFontsForURLs can be unregistered with this API.
+	 
+	@param      fontURLs
+				Array of font URLs.
+	
+	@param      scope
+				Scope constant defining the availability and lifetime of the registration. Should match the scope the fonts are registered in. See scope constants for more details.
+	
+	@param      registrationHandler
+				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all files are unregistered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font URLs corresponding to kCTFontManagerErrorFontURLsKey. These URLs represent the font files that caused the error, and were not successfully unregistered. The handler may be called multiple times during the unregistration process. The done parameter will be set to true when the unregistration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+ */
+void CTFontManagerUnregisterFontURLs(
+	CFArrayRef              fontURLs,
+	CTFontManagerScope      scope,
+	bool                    (^ _Nullable registrationHandler)(CFArrayRef errors, bool done) ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*!
+	@function   CTFontManagerRegisterFontDescriptors
+	@abstract   Registers font descriptors with the font manager. Registered fonts are discoverable through font descriptor matching in the calling process.
+	
+	@discussion Fonts descriptors registered in disabled state are not immediately available for descriptor matching but the font manager will know the descriptors could be made available if necessary. These decriptors can be enabled by making this called again with the enabled parameter set to true. This operation may fail if there is another font registered and enabled with the same Postscript name. Fonts registered with the persistent scope are not automatically available to other processes. Other process may call CTFontManagerRequestFonts to get access to these fonts.
+	
+	@param      fontDescriptors
+				Array of font descriptors to register. Font descriptor keys used for registration are: kCTFontURLAttribute, kCTFontNameAttribute, kCTFontFamilyNameAttribute, or kCTFontRegistrationUserInfoAttribute.
+	
+	@param      scope
+				Scope constant defining the availability and lifetime of the registration. See scope constants for more details.
+	
+	@param      enabled
+				Boolean value indicating whether the font descriptors should be enabled for font descriptor matching and/or discoverable via CTFontManagerRequestFonts.
+	
+	@param      registrationHandler
+				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all font descriptors are registered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font descriptors corresponding to kCTFontManagerErrorFontDescriptorsKey. These represent the font descriptors that caused the error, and were not successfully registered. The handler may be called multiple times during the registration process. The done parameter will be set to true when the registration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+ */
+void CTFontManagerRegisterFontDescriptors(
+	CFArrayRef              fontDescriptors,
+	CTFontManagerScope      scope,
+	bool                    enabled,
+	bool                    (^ _Nullable registrationHandler)(CFArrayRef errors, bool done) ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*!
+	@function   CTFontManagerUnregisterFontDescriptors
+	@abstract   Unregisters font descriptors with the font manager. Unregistered fonts do not participate in font descriptor matching.
+	
+	@param      fontDescriptors
+				Array of font descriptors to unregister.
+	
+	@param      scope
+				Scope constant defining the availability and lifetime of the registration. See scope constants for more details.
+	
+	@param      registrationHandler
+				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all font descriptors are unregistered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font descriptors corresponding to kCTFontManagerErrorFontDescriptorsKey. These represent the font descriptors that caused the error, and were not successfully unregistered. The handler may be called multiple times during the unregistration process. The done parameter will be set to true when the unregistration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+ */
+void CTFontManagerUnregisterFontDescriptors(
+	CFArrayRef              fontDescriptors,
+	CTFontManagerScope      scope,
+	bool                    (^ _Nullable registrationHandler)(CFArrayRef errors, bool done) ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+#endif // defined(__BLOCKS__)
 
 /*!
     @function   CTFontManagerEnableFontDescriptors
@@ -262,7 +364,43 @@
     CFURLRef                fontURL ) CT_AVAILABLE(macos(10.6)) CT_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
-    @function   CTFontManagerIsSupportedFontFile
+	@function   CTFontManagerCopyRegisteredFontDescriptors
+	@abstract   Returns the font descriptors that were registered with the font manager.
+	
+	@discussion In the case the persistent scope is specified, only macOS can return fonts registered by any process. Other platforms can only return font descriptors registered by the application's process.
+	
+	@param      scope
+				Scope constant defining the availability and lifetime of the registration. See scope constants for more details.
+	
+	@param      enabled
+				Boolean value indicating if the caller is interested in registered font descriptors that are enabled or disabled.
+	
+	@result     Array of of font descriptors registered by the application. Array may be empty if nothing is registered.
+ */
+CFArrayRef  CTFontManagerCopyRegisteredFontDescriptors(
+	CTFontManagerScope      scope,
+	bool                    enabled ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+#if defined(__BLOCKS__)
+/*!
+	@function   CTFontManagerRequestFonts
+	@abstract   Resolves font descriptors specified on input. On iOS only, if the font descriptors cannot be found, the user is presented with a dialog indicating fonts that could not be resolved. The user may optionally be provided with a way to resolve the missing fonts if the font manager has a way to enable them.
+	
+	@discussion On iOS, fonts registered by font provider applications in the persistent scope are not automatically available to other applications. Client applications must call this function to make the requested fonts available for font descriptor matching.
+	
+	@param      fontDescriptors
+				Array of font descriptors to make available to the process.  Keys used to describe the fonts may be a combination of: kCTFontNameAttribute, kCTFontFamilyNameAttribute, or kCTFontRegistrationUserInfoAttribute.
+	
+	@param      completionHandler
+				Block called after request operation completes. Block takes a single parameter containing an array of those descriptors that could not be resolved/found. The array can be empty if all descriptors were resolved.
+ */
+void CTFontManagerRequestFonts(
+	CFArrayRef              fontDescriptors,
+	void                    (^completionHandler)(CFArrayRef unresolvedFontDescriptors) ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+#endif // defined(__BLOCKS__)
+
+/*!
+    @function   CTFontManagerIsSupportedFont
     @abstract   Determines whether the referenced font data (usually by file URL) is supported on the current platform.
 
     @param      fontURL
diff -ruN /tmp/68177-12107/CoreText.framework/Headers/CTFontManagerErrors.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h
--- /tmp/68177-12107/CoreText.framework/Headers/CTFontManagerErrors.h	2019-06-05 16:44:52.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h	2019-06-01 13:41:49.000000000 -0700
@@ -27,10 +27,17 @@
     @constant   kCTFontManagerErrorFontURLsKey
     @abstract   User info key to be used with CFError references returned from registration functions.
     @discussion The value associated with this key in the user info dictionary of a CFError is a CFArray of font URLs that failed with given error.
-*/
+ */
 CT_EXPORT const CFStringRef kCTFontManagerErrorFontURLsKey CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
 
 /*!
+    @constant   kCTFontManagerErrorFontDescriptorsKey
+    @abstract   User info key to be used with CFError references returned from registration functions.
+    @discussion The value associated with this key in the user info dictionary of a CFError is a CFArray of font descriptors that failed with given error.
+ */
+CT_EXPORT const CFStringRef kCTFontManagerErrorFontDescriptorsKey CT_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
     @enum
     @abstract   Font registration errors
     @discussion Errors that would prevent registration of fonts for a specified font file URL.
diff -ruN /tmp/68177-12107/CoreText.framework/Headers/CTGlyphInfo.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h
--- /tmp/68177-12107/CoreText.framework/Headers/CTGlyphInfo.h	2019-06-05 16:44:52.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h	2019-06-01 13:41:49.000000000 -0700
@@ -116,7 +116,7 @@
     @result     This function will return a reference to a CTGlyphInfo object.
 */
 
-CTGlyphInfoRef CTGlyphInfoCreateWithGlyphName(
+CTGlyphInfoRef _Nullable CTGlyphInfoCreateWithGlyphName(
     CFStringRef glyphName,
     CTFontRef font,
     CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -142,7 +142,7 @@
     @result     This function will return a reference to a CTGlyphInfo object.
 */
 
-CTGlyphInfoRef CTGlyphInfoCreateWithGlyph(
+CTGlyphInfoRef _Nullable CTGlyphInfoCreateWithGlyph(
     CGGlyph glyph,
     CTFontRef font,
     CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -168,7 +168,7 @@
     @result     This function will return a reference to a CTGlyphInfo object.
 */
 
-CTGlyphInfoRef CTGlyphInfoCreateWithCharacterIdentifier(
+CTGlyphInfoRef _Nullable CTGlyphInfoCreateWithCharacterIdentifier(
     CGFontIndex cid,
     CTCharacterCollection collection,
     CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));

```