#iTunesLibrary.framework

``` diff
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h	2026-10-12 05:40:50
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibDefines.h	2026-11-04 09:32:09
@@ -27,4 +27,9 @@
 */
 #define ITLIB_AVAILABLE( version )		WEAK_IMPORT_ATTRIBUTE
 
+/*!
+	Marks a given property or method of iTunesLibrary deprecated.
+*/
+#define ITLIB_DEPRECATED(...) __API_DEPRECATED(__VA_ARGS__) ITLIB_EXPORT
+
 #endif // ITLIB_DEFINES_H

```