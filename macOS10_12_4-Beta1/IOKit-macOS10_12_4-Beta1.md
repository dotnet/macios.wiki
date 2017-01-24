#IOKit.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2016-11-17 23:41:23.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2017-01-16 20:40:17.000000000 -0500
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     44
+#define IOGRAPHICSTYPES_REV     45
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -268,6 +268,19 @@
     kIOClamshellStateAttribute          = 'clam',
 
 	kIOFBDisplayPortTrainingAttribute   = 'dpta',
+
+    kIOFBDisplayState                   = 'dstt',
+};
+
+// <rdar://problem/29184178> IOGraphics: Implement display state attribute for deteriming display state post wake
+// kIOFBDisplayState
+enum {
+    kIOFBDisplayState_AlreadyActive     = (1 << 0),
+    kIOFBDisplayState_RestoredProfile   = (1 << 1),
+    kIOFBDisplayState_PipelineBlack     = (1 << 2),
+    kIOFBDisplayState_Mask              = (kIOFBDisplayState_AlreadyActive |
+                                           kIOFBDisplayState_RestoredProfile |
+                                           kIOFBDisplayState_PipelineBlack)
 };
 
 // values for kIOWindowServerActiveAttribute
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2016-10-05 23:59:49.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2017-01-16 20:47:42.000000000 -0500
@@ -383,10 +383,12 @@
  @abstract Describes different types of scaling that can be performed on element values.
  @constant kIOHIDValueScaleTypeCalibrated Type for value that is scaled with respect to the calibration properties.
  @constant kIOHIDValueScaleTypePhysical Type for value that is scaled with respect to the physical min and physical max of the element.
+ @constant kIOHIDValueScaleTypeExponent Type for value that is scaled with respect to the element's unit exponent.
  */
 enum {
     kIOHIDValueScaleTypeCalibrated,
-    kIOHIDValueScaleTypePhysical
+    kIOHIDValueScaleTypePhysical,
+    kIOHIDValueScaleTypeExponent
 };
 typedef uint32_t IOHIDValueScaleType;
 
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2016-10-05 23:59:49.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDUsageTables.h	2017-01-16 20:47:42.000000000 -0500
@@ -1351,7 +1351,7 @@
     kHIDUsage_AD_Reserved = 0xFFFF
 };
 
-/* Sensor Page (0x14) */
+/* Sensor Page (0x20) */
 /* The Sensor page is intended for use by devices that capture biometric, electrical, environmental, light, location, mechanical, motion, orientation, scanner, etc events. */
 enum
 {
@@ -1552,7 +1552,15 @@
     kHIDUsage_Snsr_Light_Illuminance                            = 0x04D1,
     
     /* Specific Sensor Type Data Fields */
-    /*** TODO ***/
+    
+    /* Biometric Sensor Data Fields */
+    kHIDUsage_Snsr_Data_Biometric                               = 0x04B0,
+    kHIDUsage_Snsr_Data_Biometric_HumanPresence                 = 0x04B1,
+    kHIDUsage_Snsr_Data_Biometric_HumanProximityRange           = 0x04B2,
+    kHIDUsage_Snsr_Data_Biometric_HumanProximityOutOfRange      = 0x04B3,
+    kHIDUsage_Snsr_Data_Biometric_HumanTouchState               = 0x04B4,
+    /* 0x04B5 - 0x04CF Reserved */
+    
 };
 
 /* Power Device Page (0x84) */

```