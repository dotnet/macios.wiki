# CoreText.framework
https://github.com/xamarin/xamarin-macios/pull/6731

``` diff
diff -ruN /tmp/25765-3964/CoreText.framework/Headers/CTFont.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h
--- /tmp/25765-3964/CoreText.framework/Headers/CTFont.h	2019-07-17 15:22:41.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h	2019-07-06 05:58:09.000000000 -0400
@@ -475,6 +475,36 @@
     CFStringRef     string,
     CFRange         range ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
+/*!
+    @function   CTFontCreateForStringWithLanguage
+    @abstract   Returns a new font reference that can best map the given string range based on the current font and language specified.
+
+    @discussion The current font itself can be returned if it covers the string provided.
+
+    @param      currentFont
+                The current font that contains a valid cascade list.
+
+    @param      string
+                A unicode string containing characters that cannot be encoded by the current font.
+
+    @param      range
+                A CFRange specifying the range of the string that needs to be mapped.
+
+    @param      language
+                Language identifier to select a font for a particular localization. If unspecified, the current system language is used. The format of the language identifier should conform to UTS #35.
+
+    @result     This function returns the best substitute font that can encode the specified string range.
+
+    @seealso    CTFontCopyCharacterSet
+    @seealso    CTFontGetGlyphsForCharacters
+    @seealso    kCTFontCascadeListAttribute
+*/
+CTFontRef CTFontCreateForStringWithLanguage(
+    CTFontRef               currentFont,
+    CFStringRef             string,
+    CFRange                 range,
+    CFStringRef _Nullable   language ) CT_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
+
 /*! --------------------------------------------------------------------------
     @group Font Accessors
 *///--------------------------------------------------------------------------
@@ -1107,6 +1137,18 @@
     @discussion This key is used with a selector dictionary to get or specify the current setting for the selector. This value is a CFBooleanRef to indicate whether this selector is on or off. If this key is not present, the default setting is used.
 */
 CT_EXPORT const CFStringRef kCTFontFeatureSelectorSettingKey CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+/*!
+     @defined    kCTFontFeatureSampleTextKey
+     @abstract   Key to get the font feature sample text.
+     @discussion This key can be used with a font feature dictionary to get the localized sample text as a CFStringRef.
+*/
+CT_EXPORT const CFStringRef kCTFontFeatureSampleTextKey CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+/*!
+     @defined    kCTFontFeatureTooltipTextKey
+     @abstract   Key to get the font feature tooltip text.
+     @discussion This key can be used with a font feature dictionary to get the localized tooltip text as a CFStringRef.
+*/
+CT_EXPORT const CFStringRef kCTFontFeatureTooltipTextKey CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
 /*!
     @function   CTFontCopyFeatures
diff -ruN /tmp/25765-3964/CoreText.framework/Headers/CTFontManagerErrors.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h
--- /tmp/25765-3964/CoreText.framework/Headers/CTFontManagerErrors.h	2019-07-17 15:22:41.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h	2019-07-12 11:16:36.000000000 -0400
@@ -75,6 +75,8 @@
                 The operation was cancelled by the user.
     @constant   kCTFontManagerErrorDuplicatedName
                 The file could not be registered because of a duplicated font name.
+    @constant   kCTFontManagerErrorInvalidFilePath
+                The file is not in an allowed location. It must be either in the application's bundle or an on-demand resource.
 */
 typedef CF_ENUM(CFIndex, CTFontManagerError) {
     kCTFontManagerErrorFileNotFound             = 101,
@@ -90,6 +92,7 @@
     kCTFontManagerErrorInsufficientInfo         = 303,
     kCTFontManagerErrorCancelledByUser          = 304,
     kCTFontManagerErrorDuplicatedName           = 305,
+    kCTFontManagerErrorInvalidFilePath          = 306,
 };
 
 CF_ASSUME_NONNULL_END
diff -ruN /tmp/25765-3964/CoreText.framework/Headers/CTGlyphInfo.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h
--- /tmp/25765-3964/CoreText.framework/Headers/CTGlyphInfo.h	2019-07-17 15:22:41.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h	2019-07-11 10:31:00.000000000 -0400
@@ -2,7 +2,7 @@
  *  CTGlyphInfo.h
  *  CoreText
  *
- *  Copyright (c) 2006-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2006-2019 Apple Inc. All rights reserved.
  *
  */
 
@@ -196,6 +196,23 @@
 
 
 /*!
+    @function   CTGlyphInfoGetGlyph
+    @abstract   Gets the glyph for a glyph info, if applicable.
+
+    @discussion This function will return the glyph.
+
+    @param      glyphInfo
+                The glyph info from which you would like the glyph.
+
+    @result     If the glyph info object was created with a font, it will be
+                returned. Otherwise, this function will return 0.
+*/
+
+CGGlyph CTGlyphInfoGetGlyph(
+    CTGlyphInfoRef glyphInfo ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+
+/*!
     @function   CTGlyphInfoGetCharacterIdentifier
     @abstract   Gets the character identifier for a glyph info.
 

```