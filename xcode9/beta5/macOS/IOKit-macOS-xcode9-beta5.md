#IOKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-07-13 23:24:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-08-01 21:23:24.000000000 -0400
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     55
+#define IOGRAPHICSTYPES_REV     56
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -279,6 +279,7 @@
     kIOFBVariableRefreshRate            = 'vrr?',
 
     kIOFBLimitHDCPAttribute             = 'hdcp',
+    kIOFBLimitHDCPStateAttribute        = 'sHDC',
 
     kIOFBStop                           = 'stop',
 
@@ -287,6 +288,13 @@
     kIOFBBlueGammaScaleAttribute        = 'gslb',    // as of IOGRAPHICSTYPES_REV 54
 };
 
+enum {
+    kIOFBHDCPLimit_AllowAll             = 0,
+    kIOFBHDCPLimit_NoHDCP1x             = 1 << 0,
+    kIOFBHDCPLimit_NoHDCP20Type0        = 1 << 1,
+    kIOFBHDCPLimit_NoHDCP20Type1        = 1 << 2,   // Default case
+};
+
 // <rdar://problem/29184178> IOGraphics: Implement display state attribute for deteriming display state post wake
 // kIOFBDisplayState
 enum {
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOGUIDPartitionScheme.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOGUIDPartitionScheme.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOGUIDPartitionScheme.h	2017-07-13 23:22:14.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/storage/IOGUIDPartitionScheme.h	2017-08-01 21:21:16.000000000 -0400
@@ -89,6 +89,26 @@
 
 #define GPT_ENT_ATTR_PLATFORM 0x00000001
 
+/*!
+ * @defined kIOGUIDPartitionSchemeUUIDKey
+ * @abstract
+ * A property of IOGUIDPartitionSchemeGUID objects
+ * @discussion
+ * The kIOGUIDPartitionSchemeUUIDKey property has an OSString value and contains
+ * a persistent GUID for the disk define in GPT header
+ */
+#define kIOGUIDPartitionSchemeUUIDKey	"UUID"
+
+/*!
+ * @defined kIOMediaGPTPartitionAttributesKey
+ * @abstrat
+ * A property of IOMedia objects for GPT partitions
+ * @discussion
+ * The kIOMediaGPTPartitionAttributesKey property has an OSNumber value of 64bit
+ * GPT partition attributes
+ */
+#define kIOMediaGPTPartitionAttributesKey "GPT Attributes"
+
 #pragma pack(pop)                        /* (reset to default struct packing) */
 
 #endif /* !_IOGUIDPARTITIONSCHEME_H */

```