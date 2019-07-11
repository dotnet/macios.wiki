# CoreText.framework
https://github.com/xamarin/xamarin-macios/pull/6562

``` diff
diff -ruN /tmp/92554-22398/CoreText.framework/Headers/CTFont.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h
--- /tmp/92554-22398/CoreText.framework/Headers/CTFont.h	2019-07-02 15:15:24.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFont.h	2019-06-28 06:35:57.000000000 -0400
@@ -2,7 +2,7 @@
  *  CTFont.h
  *  CoreText
  *
- *  Copyright (c) 2006-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2006-2019 Apple Inc. All rights reserved.
  *
  */
 
@@ -1246,7 +1246,7 @@
     ConstStr255Param _Nullable name,
     int16_t             identifier,
     uint8_t             style,
-    CGFloat             size ) CT_AVAILABLE(macos(10.5)) CT_UNAVAILABLE(ios, watchos, tvos);
+    CGFloat             size ) CT_DEPRECATED("Quickdraw font references are deprecated", macos(10.5, 10.15)) CT_UNAVAILABLE(ios, watchos, tvos);
 
 /*! --------------------------------------------------------------------------
     @group Font Tables
diff -ruN /tmp/92554-22398/CoreText.framework/Headers/CTFontManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h
--- /tmp/92554-22398/CoreText.framework/Headers/CTFontManager.h	2019-07-02 15:15:25.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h	2019-06-28 06:35:57.000000000 -0400
@@ -99,6 +99,18 @@
     CFDataRef               data ) CT_AVAILABLE(macos(10.7), ios(7.0), watchos(2.0), tvos(9.0));
 
 /*!
+    @function   CTFontManagerCreateFontDescriptorsFromData
+    @abstract   Returns an array of font descriptors for the fonts in the supplied data.
+                Note: the font descriptors are not available through font descriptor matching.
+
+    @param      data
+                A CFData containing font data.
+
+    @result     An array of font descriptors. This can be an empty array in the event of invalid or unsupported font data.
+*/
+CFArrayRef CTFontManagerCreateFontDescriptorsFromData(CFDataRef data) CT_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+
+/*!
     @enum       CTFontManagerScope
     @abstract   Scope for font registration. A uses session refers to a login session in macOS, and the current booted session in iOS.
     @constant   kCTFontManagerScopeNone
diff -ruN /tmp/92554-22398/CoreText.framework/Headers/CTRun.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRun.h
--- /tmp/92554-22398/CoreText.framework/Headers/CTRun.h	2019-07-02 15:15:25.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRun.h	2019-06-28 09:38:15.000000000 -0400
@@ -447,6 +447,49 @@
 
 
 /*!
+    @function   CTRunGetBaseAdvancesAndOrigins
+    @abstract   Copies a range of base advances and/or origins into user-provided
+                buffers.
+
+    @discussion A run's base advances and origins determine the positions of its
+                glyphs but require additional processing before being used for
+                drawing. Similar to the advances returned by CTRunGetAdvances,
+                base advances are the displacement from the origin of a glyph
+                to the origin of the next glyph, except base advances do not
+                include any positioning the font layout tables may have done
+                relative to another glyph (such as a mark relative to its base).
+                The actual position of the current glyph is determined by the
+                displacement of its origin from the starting position, and the
+                position of the next glyph by the displacement of the current
+                glyph's base advance from the starting position.
+
+    @param      runRef
+                The run whose base advances and/or origins you wish to copy.
+
+    @param      range
+                The range of values to be copied. If the length of the
+                range is set to 0, then the copy operation will continue from the
+                range's start index to the end of the run.
+
+    @param      advancesBuffer
+                The buffer where the base advances will be copied to, or NULL.
+                If not NULL, the buffer must allow for at least as many elements
+                as specified by the range's length.
+
+    @param      originsBuffer
+                The buffer where the origins will be copied to, or NULL. If not
+                NULL, the buffer must allow for at least as many elements as
+                specified by the range's length.
+*/
+
+void CTRunGetBaseAdvancesAndOrigins(
+    CTRunRef runRef,
+    CFRange range,
+    CGSize advancesBuffer[_Nullable],
+    CGPoint originsBuffer[_Nullable] ) CT_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
+
+
+/*!
     @function   CTRunDraw
     @abstract   Draws a complete run or part of one.
 
diff -ruN /tmp/92554-22398/CoreText.framework/Headers/CTStringAttributes.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTStringAttributes.h
--- /tmp/92554-22398/CoreText.framework/Headers/CTStringAttributes.h	2019-07-02 15:15:25.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTStringAttributes.h	2019-06-28 06:37:21.000000000 -0400
@@ -73,6 +73,28 @@
 
 
 /*!
+    @const      kCTTrackingAttributeName
+    @abstract   Applies tracking (letterspacing).
+
+    @discussion Value must be a CFNumber. Default is zero (no tracking).
+                The tracking attribute indicates how much additional space, in
+                points, should be added to each character cluster after layout.
+                The effect of this attribute is similar to kCTKernAttributeName
+                but differs in that the added tracking is treated as trailing
+                whitespace and a non-zero amount disables non-essential ligatures
+                unless overridden by kCTLigatureAttributeName being present.
+                If both kCTKernAttributeName and kCTTrackingAttributeName are
+                present kCTKernAttributeName will be ignored unless zero;
+                kCTTrackingAttributeName will still be honored.
+
+    @seealso    kCTKernAttributeName
+    @seealso    kCTLigatureAttributeName
+*/
+
+CT_EXPORT const CFStringRef kCTTrackingAttributeName CT_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
+
+
+/*!
     @const      kCTLigatureAttributeName
     @abstract   Controls ligature formation.
 

```