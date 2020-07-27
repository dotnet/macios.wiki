# CoreText.framework
https://github.com/xamarin/xamarin-macios/pull/9204

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h	2020-06-09 03:23:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h	2020-07-17 15:48:47.000000000 -0400
@@ -151,10 +151,10 @@
     @function   CTFontCreateWithName
     @abstract   Returns a new font reference for the given name.
 
-    @discussion This function uses font descriptor matching so only registered fonts can be returned; see CTFontManager.h for more information.
+    @discussion This function uses font descriptor matching so only registered fonts can be returned; see CTFontManager.h for more information. If you are trying to create a system UI font (with name beginning with a "."), you should use CTFontCreateUIFontForLanguage() or appropriate AppKit/UIKit APIs instead.
 
     @param      name
-                The font name for which you wish to create a new font reference. A valid PostScript name is preferred, although other font name types will be matched in a fallback manner.
+                The font name for which you wish to create a new font reference. A valid PostScript name is preferred, although other font name types will be matched in a fallback manner. Any font name beginning with a "." is reserved for the system and should not be used here.
 
     @param      size
                 The point size for the font reference. If 0.0 is specified, the default font size of 12.0 will be used.
@@ -208,10 +208,10 @@
     @function   CTFontCreateWithNameAndOptions
     @abstract   Returns a new font reference for the given name.
 
-    @discussion This function uses font descriptor matching so only registered fonts can be returned; see CTFontManager.h for more information.
+    @discussion This function uses font descriptor matching so only registered fonts can be returned; see CTFontManager.h for more information. If you are trying to create a system UI font (with name beginning with a "."), you should use CTFontCreateUIFontForLanguage() or appropriate AppKit/UIKit APIs instead.
 
     @param      name
-                The font name for which you wish to create a new font reference. A valid PostScript name is preferred, although other font name types will be matched in a fallback manner.
+                The font name for which you wish to create a new font reference. A valid PostScript name is preferred, although other font name types will be matched in a fallback manner. Any font name beginning with a "." is reserved for the system and should not be used here.
 
     @param      size
                 The point size for the font reference. If 0.0 is specified, the default font size of 12.0 will be used.
@@ -1256,7 +1256,7 @@
 
 ATSFontRef CTFontGetPlatformFont(
     CTFontRef               font,
-    CTFontDescriptorRef _Nullable * _Nullable attributes ) CT_DEPRECATED("ATS is deprecated", macos(10.5, 10.16)) CT_UNAVAILABLE(ios, watchos, tvos);
+    CTFontDescriptorRef _Nullable * _Nullable attributes ) CT_DEPRECATED("ATS is deprecated", macos(10.5, 11.0)) CT_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function   CTFontCreateWithPlatformFont
@@ -1280,7 +1280,7 @@
     ATSFontRef                  platformFont,
     CGFloat                     size,
     const CGAffineTransform * _Nullable matrix,
-    CTFontDescriptorRef _Nullable attributes ) CT_DEPRECATED("ATS is deprecated", macos(10.5, 10.16)) CT_UNAVAILABLE(ios, watchos, tvos);
+    CTFontDescriptorRef _Nullable attributes ) CT_DEPRECATED("ATS is deprecated", macos(10.5, 11.0)) CT_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function   CTFontCreateWithQuickdrawInstance
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2020-06-09 03:23:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2020-07-16 19:35:23.000000000 -0400
@@ -295,12 +295,14 @@
     @abstract   Creates a new font descriptor with the provided PostScript name and size.
 
     @param      name
-                The PostScript name to be used for the font descriptor as a CFStringRef.
+                The PostScript name to be used for the font descriptor as a CFStringRef. Any font name beginning with a "." is reserved for the system and should not be used here.
 
     @param      size
                 The point size. If 0.0, the kCTFontSizeAttribute will be omitted from the font descriptor.
 
     @result     This function creates a new font descriptor reference with the given PostScript name and point size.
+
+    @discussion If you are trying to create a system UI font descriptor (with name beginning with a "."), you should create a font with CTFontCreateUIFontForLanguage() or appropriate AppKit/UIKit APIs instead, then use CTFontCopyFontDescriptor() to get its font descriptor.
 */
 CTFontDescriptorRef CTFontDescriptorCreateWithNameAndSize(
     CFStringRef         name,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h	2020-06-09 03:23:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.h	2020-07-17 06:22:46.000000000 -0400
@@ -54,10 +54,11 @@
                     }
 
     @result     The version number. This value is for comparison with the
-                constants beginning with kCTVersionNumber.
+                constants beginning with kCTVersionNumber and will not exceed
+                kCTVersionNumber11_0.
 */
 
-uint32_t CTGetCoreTextVersion( void ) CT_DEPRECATED("Use -[NSProcessInfo operatingSystemVersion]", macos(10.5, 10.16), ios(3.2, 14.0), watchos(2.0, 7.0), tvos(9.0, 14.0));
+uint32_t CTGetCoreTextVersion( void ) CT_DEPRECATED("Use -[NSProcessInfo operatingSystemVersion]", macos(10.5, 11.0), ios(3.2, 14.0), watchos(2.0, 7.0), tvos(9.0, 14.0));
 
 #define kCTVersionNumber10_5 0x00020000
 #define kCTVersionNumber10_5_2 0x00020001
@@ -73,7 +74,7 @@
 #define kCTVersionNumber10_13 0x000A0000
 #define kCTVersionNumber10_14 0x000B0000
 #define kCTVersionNumber10_15 0x000C0000
-#define kCTVersionNumber10_16 0x000D0000
+#define kCTVersionNumber11_0 0x000D0000
 
 CF_EXTERN_C_END
 

```