#ApplicationServices.framework

``` diff
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h	2021-03-16 04:44:09.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h	2021-06-02 11:07:53.000000000 -0400
@@ -47,8 +47,15 @@
 #include <ImageIO/ImageIO.h>
 #endif
 
-#ifndef __LANGANALYSIS__
-#include <LangAnalysis/LangAnalysis.h>
+#if __MAC_OS_X_VERSION_MIN_REQUIRED < __MAC_12_0 || __LANGANALYSIS_FORCE_INCLUSION_FROM_APPLICATIONSERVICES__
+	//	LangAnalysis.framework was fully removed in macOS 12.0, after being deprecated in macOS 10.5
+	#ifndef __LANGANALYSIS__
+		#if defined(__has_include) && __has_include(<LangAnalysis/LangAnalysis.h>)
+			#include <LangAnalysis/LangAnalysis.h>
+		#elif __LANGANALYSIS_FORCE_INCLUSION_FROM_APPLICATIONSERVICES__
+			#include <LangAnalysis/LangAnalysis.h>
+		#endif
+	#endif
 #endif
 
 #ifndef __PRINTCORE__

```