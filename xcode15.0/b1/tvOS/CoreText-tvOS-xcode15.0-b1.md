#CoreText.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2023-03-09 19:12:29
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2023-05-19 20:57:03
@@ -2,7 +2,7 @@
  *  CTDefines.h
  *  CoreText
  *
- *  Copyright (c) 2010-2020 Apple Inc. All rights reserved.
+ *  Copyright (c) 2010-2023 Apple Inc. All rights reserved.
  *
  */
 
@@ -58,6 +58,12 @@
 @class NSTextTab;
 # endif /* defined(__OBJC__) */
 #endif /*  __has_attribute(objc_bridge) */
+
+#if __has_attribute(__swift_attr__)
+# define CT_SWIFT_SENDABLE __attribute__((__swift_attr__("@Sendable")))
+#else
+# define CT_SWIFT_SENDABLE
+#endif // __has_attribute(__swift_attr__)
 
 #if TARGET_OS_WIN32
 #define _Nullable
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2023-03-09 19:20:25
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2023-05-19 20:57:03
@@ -2,7 +2,7 @@
  *  CTFontDescriptor.h
  *  CoreText
  *
- *  Copyright (c) 2006-2022 Apple Inc. All rights reserved.
+ *  Copyright (c) 2006-2023 Apple Inc. All rights reserved.
  *
  */
 
@@ -341,7 +341,7 @@
     CFDictionaryRef         attributes ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 /*!
-    @function   CTFontCreateCopyWithFamily
+    @function   CTFontDescriptorCreateCopyWithFamily
     @abstract   Returns a new font descriptor in the specified family based on the traits of the original descriptor.
 
     @param      original
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h	2023-03-09 23:52:08
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h	2023-05-19 21:10:32
@@ -2,7 +2,7 @@
  *  CTGlyphInfo.h
  *  CoreText
  *
- *  Copyright (c) 2006-2019 Apple Inc. All rights reserved.
+ *  Copyright (c) 2006-2023 Apple Inc. All rights reserved.
  *
  */
 
@@ -28,9 +28,9 @@
 /* --------------------------------------------------------------------------- */
 
 #if TARGET_OS_IPHONE
-typedef const struct CF_BRIDGED_TYPE(id) __CTGlyphInfo * CTGlyphInfoRef;
+typedef const struct CF_BRIDGED_TYPE(id) CT_SWIFT_SENDABLE __CTGlyphInfo * CTGlyphInfoRef;
 #else
-typedef const struct CF_BRIDGED_TYPE(NSGlyphInfo) __CTGlyphInfo * CTGlyphInfoRef;
+typedef const struct CF_BRIDGED_TYPE(NSGlyphInfo) CT_SWIFT_SENDABLE __CTGlyphInfo * CTGlyphInfoRef;
 #endif
 
 /*!
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTLine.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTLine.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTLine.h	2023-03-09 19:12:29
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTLine.h	2023-05-19 21:02:31
@@ -57,7 +57,8 @@
                 default typographic bounds.
 
     @constant   kCTLineBoundsUseOpticalBounds
-                Pass this option to use optical bounds. This option overrides
+                Pass this option to use optical bounds, as determined by
+                CTFontGetOpticalBoundsForGlyphs. This option overrides
                 kCTLineBoundsUseGlyphPathBounds.
                 
     @constant   kCTLineBoundsIncludeLanguageExtents

```