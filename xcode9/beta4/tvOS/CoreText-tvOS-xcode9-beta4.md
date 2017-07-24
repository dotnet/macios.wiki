#CoreText.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRun.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRun.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRun.h	2017-06-29 02:23:35.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRun.h	2017-07-13 23:24:55.000000000 -0400
@@ -392,7 +392,9 @@
 
     @discussion The image bounds for a run is the union of all non-empty glyph
                 bounding rects, each positioned as it would be if drawn using
-                CTRunDraw using the current context. Note that the result is
+                CTRunDraw using the current context (for clients linked against
+                macOS High Sierra or iOS 11 and later) or the text position of
+                the supplied context (for all others). Note that the result is
                 ideal and does not account for raster coverage due to rendering.
                 This function is purely a convenience for using glyphs as an
                 image and should not be used for typographic purposes.

```