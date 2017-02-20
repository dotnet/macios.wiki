#IOKit.framework

``` diff
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-01-31 22:26:35.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-02-11 18:42:37.000000000 -0500
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     45
+#define IOGRAPHICSTYPES_REV     46
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -218,6 +218,11 @@
 
 //// CLUTs
 
+// IOFBSetGamma Sync Types
+#define kIOFBSetGammaSyncNotSpecified       -1
+#define kIOFBSetGammaSyncNoSync             0
+#define kIOFBSetGammaSyncVerticalBlankSync  1
+
 typedef UInt16 IOColorComponent;
 
 /*!

```