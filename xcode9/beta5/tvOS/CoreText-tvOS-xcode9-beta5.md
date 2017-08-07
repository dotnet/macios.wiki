#CoreText.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h	2017-07-14 02:37:02.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h	2017-07-28 00:13:30.000000000 -0400
@@ -124,7 +124,7 @@
 
 /*!
     @function   CTFontManagerRegisterFontsForURL
-    @abstract   Registers fonts from the specified font URL with the font manager. Registered fonts are discoverable through font descriptor matching.
+    @abstract   Registers fonts from the specified font URL with the font manager. Registered fonts participate in font descriptor matching.
 
     @param      fontURL
                 Font URL.
@@ -144,7 +144,7 @@
 
 /*!
     @function   CTFontManagerUnregisterFontsForURL
-    @abstract   Unregisters fonts from the specified font URL with the font manager. Unregistered fonts are no longer discoverable through font descriptor matching.
+    @abstract   Unregisters fonts from the specified font URL with the font manager. Unregistered fonts do not participate in font descriptor matching.
                 iOS note: only fonts registered with CTFontManagerRegisterFontsForURL or CTFontManagerRegisterFontsForURLs can be unregistered with this API.
 
     @param      fontURL
@@ -166,7 +166,7 @@
 
 /*!
     @function   CTFontManagerRegisterGraphicsFont
-    @abstract   Registers the specified graphics font with the font manager. Registered fonts are discoverable through font descriptor matching.
+    @abstract   Registers the specified graphics font with the font manager. Registered fonts participate in font descriptor matching.
                 Attempts to register a font that is either already registered or contains the same PostScript name of an already registered font will fail.
                 This functionality is useful for fonts that may be embedded in documents or present/constructed in memory. A graphics font is obtained
                 by calling CGFontCreateWithDataProvider. Fonts that are backed by files should be registered using CTFontManagerRegisterFontsForURL.
@@ -185,7 +185,7 @@
     
 /*!
     @function   CTFontManagerUnregisterGraphicsFont
-    @abstract   Unregisters the specified graphics font with the font manager. Unregistered fonts are no longer discoverable through font descriptor matching.
+    @abstract   Unregisters the specified graphics font with the font manager. Unregistered fonts do not participate in font descriptor matching.
  
     @param      font
                 Graphics font to be unregistered.
@@ -221,7 +221,7 @@
 
 /*!
     @function   CTFontManagerUnregisterFontsForURLs
-    @abstract   Unregisters fonts from the specified font URLs with the font manager. Unregistered fonts are no longer discoverable through font descriptor matching.
+    @abstract   Unregisters fonts from the specified font URLs with the font manager. Unregistered fonts do not participate in font descriptor matching.
                 iOS note: only fonts registered with CTFontManagerRegisterFontsForURL or CTFontManagerRegisterFontsForURLs can be unregistered with this API.
 
     @param      fontURLs

```