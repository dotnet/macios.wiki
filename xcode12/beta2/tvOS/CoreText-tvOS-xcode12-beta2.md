#CoreText.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h	2020-06-18 10:48:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h	2020-07-01 15:09:28.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2020-06-18 10:56:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2020-07-06 00:32:28.000000000 -0400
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

```