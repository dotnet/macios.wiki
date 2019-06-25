# CoreText.framework
## Sebastien

``` diff
diff -ruN /tmp/67513-15552/CoreText.framework/Headers/CTFontManager.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h
--- /tmp/67513-15552/CoreText.framework/Headers/CTFontManager.h	2019-06-17 14:07:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h	2019-06-13 23:51:46.000000000 -0400
@@ -255,7 +255,7 @@
 	@function   CTFontManagerRegisterFontURLs
 	@abstract   Registers fonts from the specified font URLs with the font manager. Registered fonts are discoverable through font descriptor matching in the calling process
 
-	@discussion Fonts registered with the persistent scope are not automatically available to other processes. Other process may call CTFontManagerRequestFonts to get access to these fonts.
+	@discussion In iOS, fonts registered with the persistent scope are not automatically available to other processes. Other process may call CTFontManagerRequestFonts to get access to these fonts.
  
 	@param      fontURLs
 				Array of font URLs.
@@ -267,7 +267,7 @@
 				Boolean value indicating whether the font derived from the URL should be enabled for font descriptor matching and/or discoverable via CTFontManagerRequestFonts.
 
 	@param      registrationHandler
-				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all files are registered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font URLs corresponding to kCTFontManagerErrorFontURLsKey. These URLs represent the font files that caused the error, and were not successfully registered. The handler may be called multiple times during the registration process. The done parameter will be set to true when the registration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+				Block called as errors are discovered or upon completion. The errors parameter contains an array of CFError references. An empty array indicates no errors. Each error reference will contain a CFArray of font URLs corresponding to kCTFontManagerErrorFontURLsKey. These URLs represent the font files that caused the error, and were not successfully registered. Note, the handler may be called multiple times during the registration process. The done parameter will be set to true when the registration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
  */
 void CTFontManagerRegisterFontURLs(
 	CFArrayRef              fontURLs,
@@ -287,7 +287,7 @@
 				Scope constant defining the availability and lifetime of the registration. Should match the scope the fonts are registered in. See scope constants for more details.
 	
 	@param      registrationHandler
-				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all files are unregistered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font URLs corresponding to kCTFontManagerErrorFontURLsKey. These URLs represent the font files that caused the error, and were not successfully unregistered. The handler may be called multiple times during the unregistration process. The done parameter will be set to true when the unregistration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all files are unregistered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font URLs corresponding to kCTFontManagerErrorFontURLsKey. These URLs represent the font files that caused the error, and were not successfully unregistered. Note, the handler may be called multiple times during the unregistration process. The done parameter will be set to true when the unregistration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
  */
 void CTFontManagerUnregisterFontURLs(
 	CFArrayRef              fontURLs,
@@ -298,7 +298,7 @@
 	@function   CTFontManagerRegisterFontDescriptors
 	@abstract   Registers font descriptors with the font manager. Registered fonts are discoverable through font descriptor matching in the calling process.
 	
-	@discussion Fonts descriptors registered in disabled state are not immediately available for descriptor matching but the font manager will know the descriptors could be made available if necessary. These decriptors can be enabled by making this called again with the enabled parameter set to true. This operation may fail if there is another font registered and enabled with the same Postscript name. Fonts registered with the persistent scope are not automatically available to other processes. Other process may call CTFontManagerRequestFonts to get access to these fonts.
+	@discussion Fonts descriptors registered in disabled state are not immediately available for descriptor matching but the font manager will know the descriptors could be made available if necessary. These decriptors can be enabled by making this called again with the enabled parameter set to true. This operation may fail if there is another font registered and enabled with the same Postscript name. In iOS, fonts registered with the persistent scope are not automatically available to other processes. Other process may call CTFontManagerRequestFonts to get access to these fonts.
 	
 	@param      fontDescriptors
 				Array of font descriptors to register. Font descriptor keys used for registration are: kCTFontURLAttribute, kCTFontNameAttribute, kCTFontFamilyNameAttribute, or kCTFontRegistrationUserInfoAttribute.
@@ -310,7 +310,7 @@
 				Boolean value indicating whether the font descriptors should be enabled for font descriptor matching and/or discoverable via CTFontManagerRequestFonts.
 	
 	@param      registrationHandler
-				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all font descriptors are registered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font descriptors corresponding to kCTFontManagerErrorFontDescriptorsKey. These represent the font descriptors that caused the error, and were not successfully registered. The handler may be called multiple times during the registration process. The done parameter will be set to true when the registration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+				Block called as errors are discovered or upon completion. The errors parameter contains an array of CFError references. An empty array indicates no errors. Each error reference will contain a CFArray of font descriptors corresponding to kCTFontManagerErrorFontDescriptorsKey. These represent the font descriptors that caused the error, and were not successfully registered. Note, the handler may be called multiple times during the registration process. The done parameter will be set to true when the registration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
  */
 void CTFontManagerRegisterFontDescriptors(
 	CFArrayRef              fontDescriptors,
@@ -329,7 +329,7 @@
 				Scope constant defining the availability and lifetime of the registration. See scope constants for more details.
 	
 	@param      registrationHandler
-				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all font descriptors are unregistered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font descriptors corresponding to kCTFontManagerErrorFontDescriptorsKey. These represent the font descriptors that caused the error, and were not successfully unregistered. The handler may be called multiple times during the unregistration process. The done parameter will be set to true when the unregistration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+				Block called as errors are discovered or upon completion. The errors parameter will be an empty array if all font descriptors are unregistered. Otherwise, it will contain an array of CFError references. Each error reference will contain a CFArray of font descriptors corresponding to kCTFontManagerErrorFontDescriptorsKey. These represent the font descriptors that caused the error, and were not successfully unregistered. Note, the handler may be called multiple times during the unregistration process. The done parameter will be set to true when the unregistration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
  */
 void CTFontManagerUnregisterFontDescriptors(
 	CFArrayRef              fontDescriptors,
@@ -338,6 +338,35 @@
 #endif // defined(__BLOCKS__)
 
 /*!
+	@function   CTFontManagerRegisterFontsWithAssetNames
+	@abstract   Registers named font assets in the specified bundle with the font manager. Registered fonts are discoverable through font descriptor matching in the calling process.
+
+	@discussion Font assets are extracted from the asset catalog and registered. This call must be made after the completion handler of either NSBundleResourceRequest beginAccessingResourcesWithCompletionHandler: or conditionallyBeginAccessingResourcesWithCompletionHandler: is called successfully.
+	Name the assets using Postscript names for individual faces, or family names for variable/collection fonts. The same names can be used to unregister the fonts with CTFontManagerUnregisterFontDescriptors. In iOS, fonts registered with the persistent scope are not automatically available to other processes. Other process may call CTFontManagerRequestFonts to get access to these fonts.
+ 
+	@param      fontAssetNames
+				Array of font name assets in asset catalog.
+	
+	@param      bundle
+				Bundle containing asset catalog. A null value resolves to the main bundle.
+
+	@param      scope
+				Scope constant defining the availability and lifetime of the registration. kCTFontManagerScopePersistent is the only supported scope for iOS.
+	
+	@param      enabled
+				Boolean value indicating whether the font assets should be enabled for font descriptor matching and/or discoverable via CTFontManagerRequestFonts.
+
+	@param      registrationHandler
+				Block called as errors are discovered, or upon completion. The errors parameter contains an array of CFError references. An empty array indicates no errors. Each error reference will contain a CFArray of font asset names corresponding to kCTFontManagerErrorFontAssetNameKey. These represent the font asset names that were not successfully registered. Note, the handler may be called multiple times during the registration process. The done parameter will be set to true when the registration process has completed. The handler should return false if the operation is to be stopped. This may be desirable after receiving an error.
+ */
+void CTFontManagerRegisterFontsWithAssetNames(
+	CFArrayRef              fontAssetNames,
+	CFBundleRef _Nullable   bundle,
+	CTFontManagerScope      scope,
+	bool                    enabled,
+	bool                    (^ _Nullable registrationHandler)(CFArrayRef errors, bool done) ) CT_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
     @function   CTFontManagerEnableFontDescriptors
     @abstract   Enables or disables the matching font descriptors for font descriptor matching.
 
@@ -396,7 +425,7 @@
  */
 void CTFontManagerRequestFonts(
 	CFArrayRef              fontDescriptors,
-	void                    (^completionHandler)(CFArrayRef unresolvedFontDescriptors) ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+	void                    (^completionHandler)(CFArrayRef unresolvedFontDescriptors) ) CT_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 #endif // defined(__BLOCKS__)
 
 /*!
diff -ruN /tmp/67513-15552/CoreText.framework/Headers/CTFontManagerErrors.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h
--- /tmp/67513-15552/CoreText.framework/Headers/CTFontManagerErrors.h	2019-06-17 14:07:57.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h	2019-06-14 02:37:04.000000000 -0400
@@ -38,6 +38,13 @@
 CT_EXPORT const CFStringRef kCTFontManagerErrorFontDescriptorsKey CT_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
+    @constant   kCTFontManagerErrorFontAssetNameKey
+    @abstract   User info key to be used with CFError references returned from registration functions.
+    @discussion The value associated with this key in the user info dictionary of a CFError is a CFArray of font asset name strings that failed with given error.
+ */
+CT_EXPORT const CFStringRef kCTFontManagerErrorFontAssetNameKey CT_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
     @enum
     @abstract   Font registration errors
     @discussion Errors that would prevent registration of fonts for a specified font file URL.
@@ -58,6 +65,16 @@
                 The font file is actively in use and cannot be unregistered.
     @constant   kCTFontManagerErrorSystemRequired
                 The file is required by the system and cannot be unregistered.
+    @constant   kCTFontManagerErrorRegistrationFailed
+                The file could not be processed due to an unexpected FontProvider error.
+    @constant   kCTFontManagerErrorMissingEntitlement
+                The file could not be processed because the provider does not have a necessary entitlement.
+    @constant   kCTFontManagerErrorInsufficientInfo
+                The font descriptor does not have information to specify a font file.
+    @constant   kCTFontManagerErrorCancelledByUser
+                The operation was cancelled by the user.
+    @constant   kCTFontManagerErrorDuplicatedName
+                The file could not be registered because of a duplicated font name.
 */
 typedef CF_ENUM(CFIndex, CTFontManagerError) {
     kCTFontManagerErrorFileNotFound             = 101,
@@ -68,6 +85,11 @@
     kCTFontManagerErrorNotRegistered            = 201,
     kCTFontManagerErrorInUse                    = 202,
     kCTFontManagerErrorSystemRequired           = 203,
+    kCTFontManagerErrorRegistrationFailed       = 301,
+    kCTFontManagerErrorMissingEntitlement       = 302,
+    kCTFontManagerErrorInsufficientInfo         = 303,
+    kCTFontManagerErrorCancelledByUser          = 304,
+    kCTFontManagerErrorDuplicatedName           = 305,
 };
 
 CF_ASSUME_NONNULL_END

```