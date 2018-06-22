#IOSurface.framework
https://github.com/xamarin/xamarin-macios/pull/4322

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h	2018-01-18 20:56:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h	2018-05-15 12:05:59.000000000 -0700
@@ -22,14 +22,14 @@
 CF_ASSUME_NONNULL_BEGIN
 
 /* This call lets you get an xpc_object_t that holds a reference to the IOSurface.
-   Note: Any live XPC objects created from an IOSurfaceRef implicity increase the IOSurface's global use
-   count by one until the object is destroyed. */
+ Note: Any live XPC objects created from an IOSurfaceRef implicity increase the IOSurface's global use
+ count by one until the object is destroyed. */
 xpc_object_t IOSurfaceCreateXPCObject(IOSurfaceRef aSurface) XPC_RETURNS_RETAINED
-	IOSFC_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
 
 /* This call lets you take an xpc_object_t created via IOSurfaceCreatePort() and recreate an IOSurfaceRef from it. */
 IOSurfaceRef _Nullable IOSurfaceLookupFromXPCObject(xpc_object_t xobj) CF_RETURNS_RETAINED
-	IOSFC_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
 
 __END_DECLS
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h	2018-01-18 20:56:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h	2018-05-15 12:05:59.000000000 -0700
@@ -14,7 +14,7 @@
 #include <Availability.h>
 #include <TargetConditionals.h>
 
-#if !(defined(MAC_OS_X_VERSION_10_13) || defined(__IPHONE_11_0)) || defined(IOSFC_BUILDING_IOSFC)
+#if !(defined(MAC_OS_X_VERSION_10_14) || defined(__IPHONE_12_0)) || defined(IOSFC_BUILDING_IOSFC)
 #  define IOSFC_DEPRECATED 
 #  define IOSFC_DEPRECATED_MSG(s)
 #  define IOSFC_IOS_DEPRECATED_MSG(s)
@@ -24,7 +24,7 @@
 #else /* !defined(IOSFC_BUILDING_IOSFC) */
 #  define IOSFC_DEPRECATED DEPRECATED_ATTRIBUTE
 #  define IOSFC_DEPRECATED_MSG(s) DEPRECATED_MSG_ATTRIBUTE(s)
-#if TARGET_OS_EMBEDDED
+#if TARGET_OS_IPHONE
 #  define IOSFC_IOS_DEPRECATED_MSG(s) DEPRECATED_MSG_ATTRIBUTE(s)
 #else
 #  define IOSFC_IOS_DEPRECATED_MSG(s)
@@ -42,7 +42,7 @@
 
 #include <mach/kern_return.h>
 #include <CoreFoundation/CoreFoundation.h>
-#if !TARGET_OS_EMBEDDED
+#if TARGET_OS_OSX
 #include <xpc/xpc.h>
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h	2018-04-25 16:32:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h	2018-05-31 01:40:31.000000000 -0700
@@ -24,10 +24,10 @@
 
 /* The following list of properties are used with the CFDictionary passed to IOSurfaceCreate(). */
 
-/* IOSurfacePropertyAllocSizeKey    - NSNumber of the total allocation size of the buffer including all planes.    
+/* IOSurfacePropertyKeyAllocSize    - NSNumber of the total allocation size of the buffer including all planes.    
    Defaults to BufferHeight * BytesPerRow if not specified.   Must be specified for
    dimensionless buffers. */
-extern IOSurfacePropertyKey IOSurfacePropertyAllocSizeKey                   IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+extern IOSurfacePropertyKey IOSurfacePropertyKeyAllocSize                   IOSFC_AVAILABLE_STARTING(__MAC_10_14, __IPHONE_12_0);
 
 /* IOSurfacePropertyKeyWidth  - NSNumber for the width of the IOSurface buffer in pixels.   Required for planar IOSurfaces. */
 extern IOSurfacePropertyKey IOSurfacePropertyKeyWidth                       IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
@@ -38,7 +38,7 @@
 /* IOSurfacePropertyKeyBytesPerRow - NSNumber for the bytes per row of the buffer.   If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element for this surface.
    That value will then be appropriately aligned. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyBytesPerRow	                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+extern IOSurfacePropertyKey IOSurfacePropertyKeyBytesPerRow                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* Optional properties for non-planar two dimensional images */
  
@@ -63,7 +63,7 @@
 extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneWidth                  IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneHeight  - NSNumber for the height of this plane in pixels.  Required for image planes. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneHeight	                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneHeight                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneBytesPerRow    - NSNumber for the bytes per row of this plane.  If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element for this plane.  
@@ -72,7 +72,7 @@
 
 /* IOSurfacePropertyKeyPlaneOffset  - NSNumber for the offset into the buffer for this plane.  If not specified then IOSurface
    will lay out each plane sequentially based on the previous plane's allocation size. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneOffset	                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneOffset                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneSize    - NSNumber for the total data size of this plane.  Defaults to plane height * plane bytes per row if not specified. */
 extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneSize                   IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
@@ -93,11 +93,11 @@
 
 /* Optional properties global to the entire IOSurface */
 
-/* IOSurfacePropertyKeyCacheMode		- NSNumber for the CPU cache mode to be used for the allocation.  Default is kIOMapDefaultCache. */
+/* IOSurfacePropertyKeyCacheMode        - NSNumber for the CPU cache mode to be used for the allocation.  Default is kIOMapDefaultCache. */
 extern IOSurfacePropertyKey IOSurfacePropertyKeyCacheMode                   IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
-/* IOSurfacePropertyKeyPixelFormat - NSNumber	A 32-bit unsigned integer that stores the traditional Mac OS X buffer format  */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPixelFormat	                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+/* IOSurfacePropertyKeyPixelFormat - NSNumber   A 32-bit unsigned integer that stores the traditional Mac OS X buffer format  */
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPixelFormat                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPixelSizeCastingAllowed - If false the creator promises that there will be no pixel size casting when used on the GPU.  Default is true.  */
 extern IOSurfacePropertyKey IOSurfacePropertyKeyPixelSizeCastingAllowed     IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
@@ -209,10 +209,13 @@
 
 /* See comments in IOSurfaceAPI.h */
 - (kern_return_t)setPurgeable:(IOSurfacePurgeabilityState)newState oldState:(IOSurfacePurgeabilityState * __nullable)oldState
-	IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 @end 
 
+// This key was misnamed.
+extern IOSurfacePropertyKey IOSurfacePropertyAllocSizeKey                   IOSFC_AVAILABLE_BUT_DEPRECATED(__MAC_10_12, __MAC_10_14, __IPHONE_10_0, __IPHONE_12_0);
+
 NS_ASSUME_NONNULL_END
 
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h	2018-04-27 19:11:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h	2018-05-30 21:11:27.000000000 -0700
@@ -12,7 +12,7 @@
 #include <IOSurface/IOSurfaceBase.h>
 #include <IOSurface/IOSurfaceTypes.h>
 
-typedef struct CF_BRIDGED_TYPE(id) __IOSurface *IOSurfaceRef IOSFC_SWIFT_NAME(IOSurfaceRef);
+typedef struct CF_BRIDGED_TYPE(id) CF_BRIDGED_MUTABLE_TYPE(IOSurface) __IOSurface *IOSurfaceRef IOSFC_SWIFT_NAME(IOSurfaceRef);
 
 __BEGIN_DECLS
 
@@ -22,148 +22,148 @@
 /* The following list of properties are used with the CFDictionary passed to IOSurfaceCreate(). */
 
 /* kIOSurfaceAllocSize    - CFNumber of the total allocation size of the buffer including all planes.    
-				    Defaults to BufferHeight * BytesPerRow if not specified.   Must be specified for
-				    dimensionless buffers. */
-extern const CFStringRef kIOSurfaceAllocSize					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+   Defaults to BufferHeight * BytesPerRow if not specified.   Must be specified for
+   dimensionless buffers. */
+extern const CFStringRef kIOSurfaceAllocSize                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceWidth  - CFNumber for the width of the IOSurface buffer in pixels.   Required for planar IOSurfaces. */
-extern const CFStringRef kIOSurfaceWidth					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfaceWidth                                    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceHeight - CFNumber for the height of the IOSurface buffer in pixels.  Required for planar IOSurfaces. */
-extern const CFStringRef kIOSurfaceHeight					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfaceHeight                                   IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceBytesPerRow - CFNumber for the bytes per row of the buffer.   If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element
    for this buffer.   That value will then be appropriately aligned. */
-extern const CFStringRef kIOSurfaceBytesPerRow					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfaceBytesPerRow                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Optional properties for non-planar two dimensional images */
  
 /* kIOSurfaceBytesPerElement - CFNumber for the total number of bytes in an element.  Default to 1. */
-extern const CFStringRef kIOSurfaceBytesPerElement				IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfaceBytesPerElement                          IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceElementWidth   - CFNumber for how many pixels wide each element is.   Defaults to 1. */ 
-extern const CFStringRef kIOSurfaceElementWidth					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfaceElementWidth                             IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceElementHeight  - CFNumber for how many pixels high each element is.   Defaults to 1. */ 
-extern const CFStringRef kIOSurfaceElementHeight				IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfaceElementHeight                            IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceOffset - CFNumber for the starting offset into the buffer.  Defaults to 0. */
-extern const CFStringRef kIOSurfaceOffset					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfaceOffset                                   IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Properties for planar surface buffers */
 
 /* kIOSurfacePlaneInfo    - CFArray describing each image plane in the buffer as a CFDictionary.   The CFArray must have at least one entry. */
-extern const CFStringRef kIOSurfacePlaneInfo					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneInfo                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneWidth  - CFNumber for the width of this plane in pixels.  Required for image planes. */
-extern const CFStringRef kIOSurfacePlaneWidth					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneWidth                               IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneHeight  - CFNumber for the height of this plane in pixels.  Required for image planes. */
-extern const CFStringRef kIOSurfacePlaneHeight					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneHeight                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneBytesPerRow    - CFNumber for the bytes per row of this plane.  If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element
    for this plane.   That value will then be appropriately aligned. */
-extern const CFStringRef kIOSurfacePlaneBytesPerRow				IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneBytesPerRow                         IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneOffset  - CFNumber for the offset into the buffer for this plane.  If not specified then IOSurface
    will lay out each plane sequentially based on the previous plane's allocation size. */
-extern const CFStringRef kIOSurfacePlaneOffset					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneOffset                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneSize    - CFNumber for the total data size of this plane.  Defaults to plane height * plane bytes per row if not specified. */
-extern const CFStringRef kIOSurfacePlaneSize					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneSize                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Optional properties for planar surface buffers */
 
 /* kIOSurfacePlaneBase    - CFNumber for the base offset into the buffer for this plane. Optional, defaults to the plane offset */
-extern const CFStringRef kIOSurfacePlaneBase					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneBase                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneBitsPerElement    - CFNumber for the bits per element of this plane.  Optional, default is 1. 
    For use in cases where kIOSurfacePlaneBytesPerElement doesn't allow sufficient precision. */
-extern const CFStringRef kIOSurfacePlaneBitsPerElement				IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+extern const CFStringRef kIOSurfacePlaneBitsPerElement                      IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 /* kIOSurfacePlaneBytesPerElement    - CFNumber for the bytes per element of this plane.  Optional, default is 1. */
-extern const CFStringRef kIOSurfacePlaneBytesPerElement				IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneBytesPerElement                     IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneElementWidth    - CFNumber for the element width of this plane.  Optional, default is 1. */
-extern const CFStringRef kIOSurfacePlaneElementWidth				IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneElementWidth                        IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneElementHeight   - CFNumber for the element height of this plane.  Optional, default is 1. */
-extern const CFStringRef kIOSurfacePlaneElementHeight				IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+extern const CFStringRef kIOSurfacePlaneElementHeight                       IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Optional properties global to the entire IOSurface */
 
-/* kIOSurfaceCacheMode		- CFNumber for the CPU cache mode to be used for the allocation.  Default is kIOMapDefaultCache. */
-extern const CFStringRef kIOSurfaceCacheMode					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+/* kIOSurfaceCacheMode  - CFNumber for the CPU cache mode to be used for the allocation.  Default is kIOMapDefaultCache. */
+extern const CFStringRef kIOSurfaceCacheMode                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
-/* kIOSurfaceIsGlobal - CFBoolean     If true, the IOSurface may be looked up by any task in the system by its ID. */
-extern const CFStringRef kIOSurfaceIsGlobal					IOSFC_AVAILABLE_BUT_DEPRECATED(__MAC_10_6, __MAC_10_11, __IPHONE_3_0, __IPHONE_9_0);
+/* kIOSurfaceIsGlobal   - CFBoolean     If true, the IOSurface may be looked up by any task in the system by its ID. */
+extern const CFStringRef kIOSurfaceIsGlobal                                 IOSFC_AVAILABLE_BUT_DEPRECATED(__MAC_10_6, __MAC_10_11, __IPHONE_3_0, __IPHONE_9_0);
 
-/* kIOSurfacePixelFormat - CFNumber	A 32-bit unsigned integer that stores the traditional Mac OS X buffer format  */
-extern const CFStringRef kIOSurfacePixelFormat					IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+/* kIOSurfacePixelFormat - CFNumber     A 32-bit unsigned integer that stores the traditional Mac OS X buffer format  */
+extern const CFStringRef kIOSurfacePixelFormat                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePixelSizeCastingAllowed - If false the creator promises that there will be no pixel size casting when used on the GPU.  Default is true.  */
-extern const CFStringRef kIOSurfacePixelSizeCastingAllowed					IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+extern const CFStringRef kIOSurfacePixelSizeCastingAllowed                  IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* kIOSurfacePlaneComponentBitDepths   - CFArray[CFNumber] for bit depth of each component in this plane. */
-extern const CFStringRef kIOSurfacePlaneComponentBitDepths		IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+extern const CFStringRef kIOSurfacePlaneComponentBitDepths                  IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 /* kIOSurfacePlaneComponentBitOffsets   - CFArray[CFNumber] for bit offset of each component in this plane, (low bit zero, high bit 7). For example 'BGRA' would be {0, 8, 16, 24} */
-extern const CFStringRef kIOSurfacePlaneComponentBitOffsets		IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+extern const CFStringRef kIOSurfacePlaneComponentBitOffsets                 IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceComponentName) {
-	kIOSurfaceComponentNameUnknown = 0,
-	kIOSurfaceComponentNameAlpha = 1,
-	kIOSurfaceComponentNameRed = 2,
-	kIOSurfaceComponentNameGreen = 3,
-	kIOSurfaceComponentNameBlue = 4,
-	kIOSurfaceComponentNameLuma = 5,
-	kIOSurfaceComponentNameChromaRed = 6,
-	kIOSurfaceComponentNameChromaBlue = 7,
+    kIOSurfaceComponentNameUnknown      = 0,
+    kIOSurfaceComponentNameAlpha        = 1,
+    kIOSurfaceComponentNameRed          = 2,
+    kIOSurfaceComponentNameGreen        = 3,
+    kIOSurfaceComponentNameBlue         = 4,
+    kIOSurfaceComponentNameLuma         = 5,
+    kIOSurfaceComponentNameChromaRed    = 6,
+    kIOSurfaceComponentNameChromaBlue   = 7,
 };
 
 /* kIOSurfacePlaneComponentNames   - CFArray[CFNumber] for IOSurfaceComponentName of each component in this plane. 
     For example 'BGRA' would be {4, 3, 2, 1} */
-extern const CFStringRef kIOSurfacePlaneComponentNames		IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+extern const CFStringRef kIOSurfacePlaneComponentNames                      IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceComponentType) {
-	kIOSurfaceComponentTypeUnknown = 0,
-	kIOSurfaceComponentTypeUnsignedInteger = 1,
-	kIOSurfaceComponentTypeSignedInteger = 2,
-	kIOSurfaceComponentTypeFloat = 3,
+    kIOSurfaceComponentTypeUnknown          = 0,
+    kIOSurfaceComponentTypeUnsignedInteger  = 1,
+    kIOSurfaceComponentTypeSignedInteger    = 2,
+    kIOSurfaceComponentTypeFloat            = 3,
 };
 
 /* kIOSurfacePlaneComponentTypes   - CFArray[CFNumber] for IOSurfaceComponentType of each component in this plane. */
-extern const CFStringRef kIOSurfacePlaneComponentTypes		IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+extern const CFStringRef kIOSurfacePlaneComponentTypes                      IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceComponentRange) {
-	kIOSurfaceComponentRangeUnknown = 0,
-	kIOSurfaceComponentRangeFullRange = 1,
-	kIOSurfaceComponentRangeVideoRange = 2,
-	kIOSurfaceComponentRangeWideRange = 3,
+    kIOSurfaceComponentRangeUnknown     = 0,
+    kIOSurfaceComponentRangeFullRange   = 1,
+    kIOSurfaceComponentRangeVideoRange  = 2,
+    kIOSurfaceComponentRangeWideRange   = 3,
 };
 
 /* kIOSurfacePlaneComponentRanges   - CFArray[CFNumber] for IOSurfaceComponentRange of each component in this plane. */
-extern const CFStringRef kIOSurfacePlaneComponentRanges		IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+extern const CFStringRef kIOSurfacePlaneComponentRanges                     IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceSubsampling) {
-	kIOSurfaceSubsamplingUnknown = 0,
-	kIOSurfaceSubsamplingNone = 1, // Includes "4:4:4"
-	kIOSurfaceSubsampling422 = 2, // Chroma downsampled by 2x1
-	kIOSurfaceSubsampling420 = 3, // Chroma downsampled by 2x2
-	kIOSurfaceSubsampling411 = 4, // Chroma downsampled by 4x1
+    kIOSurfaceSubsamplingUnknown    = 0,
+    kIOSurfaceSubsamplingNone       = 1, // Includes "4:4:4"
+    kIOSurfaceSubsampling422        = 2, // Chroma downsampled by 2x1
+    kIOSurfaceSubsampling420        = 3, // Chroma downsampled by 2x2
+    kIOSurfaceSubsampling411        = 4, // Chroma downsampled by 4x1
 };
 
 /* kIOSurfaceSubsampling   - CFNumber(IOSurfaceSubsampling) describing the chroma subsampling. */
-extern const CFStringRef kIOSurfaceSubsampling		IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+extern const CFStringRef kIOSurfaceSubsampling                              IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 CFTypeID IOSurfaceGetTypeID(void)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Create a brand new IOSurface object */
 IOSurfaceRef _Nullable IOSurfaceCreate(CFDictionaryRef properties)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Perform an atomic lookup and retain of a IOSurface by its IOSurfaceID.
    Note: Performing multiple lookups of the same IOSurface will *NOT* return
@@ -171,11 +171,11 @@
    for equality, you must either do so by comparing their IOSurfaceIDs, or by 
    using CFEqual(). */
 IOSurfaceRef _Nullable IOSurfaceLookup(IOSurfaceID csid) CF_RETURNS_RETAINED
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Retrieve the unique IOSurfaceID value for a IOSurface */
 IOSurfaceID IOSurfaceGetID(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* "Lock" or "Unlock" a IOSurface for reading or writing.
 
@@ -198,46 +198,46 @@
     particularly useful for keeping a cache of the buffer contents.
 */
 kern_return_t IOSurfaceLock(IOSurfaceRef buffer, IOSurfaceLockOptions options, uint32_t * _Nullable seed)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 kern_return_t IOSurfaceUnlock(IOSurfaceRef buffer, IOSurfaceLockOptions options, uint32_t * _Nullable seed)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* These routines are all fairly self explanatory.  0 is returned if buffer is invalid or NULL */
 size_t IOSurfaceGetAllocSize(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetWidth(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
-	
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+
 size_t IOSurfaceGetHeight(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerElement(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerRow(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void *IOSurfaceGetBaseAddress(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementWidth(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementHeight(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 OSType IOSurfaceGetPixelFormat(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This will return the current seed value of the buffer and is a cheap call to make to see
    if the contents of the buffer have changed since the last lock/unlock. */
 uint32_t IOSurfaceGetSeed(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Return the number of planes in this buffer.  May be 0.   Returns 0 for an invalid or NULL buffer pointer. */
 size_t IOSurfaceGetPlaneCount(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* These routines return information about a particular plane of a IOSurface.   
 
@@ -247,72 +247,72 @@
    higher level code to treat planar and non-planar buffers is a more uniform fashion. */
 
 size_t IOSurfaceGetWidthOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetHeightOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerElementOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerRowOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void *IOSurfaceGetBaseAddressOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementWidthOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementHeightOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* These routines return information about a particular component of a particular plane of a IOSurface.
  For non-planar IOSurfaces, pass zero for planeIndex. */
 
 size_t IOSurfaceGetNumberOfComponentsOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceComponentName IOSurfaceGetNameOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceComponentType IOSurfaceGetTypeOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceComponentRange IOSurfaceGetRangeOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 size_t IOSurfaceGetBitDepthOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 size_t IOSurfaceGetBitOffsetOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceSubsampling IOSurfaceGetSubsampling(IOSurfaceRef buffer)
-IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 /* These  calls let you attach CF property list types to a IOSurface buffer.  These calls are
    expensive (they essentially must serialize the data into the kernel) and thus should be avoided whenever
    possible.   Note:  These functions can not be used to change the underlying surface properties. */
 void IOSurfaceSetValue(IOSurfaceRef buffer, CFStringRef key, CFTypeRef value)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 CFTypeRef _Nullable IOSurfaceCopyValue(IOSurfaceRef buffer, CFStringRef key)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void IOSurfaceRemoveValue(IOSurfaceRef buffer, CFStringRef key)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Bulk setters and getters for setting, retrieving or removing the entire
    set of values at once .*/
 void IOSurfaceSetValues(IOSurfaceRef buffer, CFDictionaryRef keysAndValues)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 CFDictionaryRef _Nullable IOSurfaceCopyAllValues(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void IOSurfaceRemoveAllValues(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This call lets you get a mach_port_t that holds a reference to the IOSurface. This is useful 
    if you need to atomically or securely pass an IOSurface to another task without making the surface global to
@@ -320,12 +320,12 @@
    Note: Any live mach ports created from an IOSurfaceRef implicity increase the IOSurface's global use
    count by one until the port is deleted. */
 mach_port_t IOSurfaceCreateMachPort(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This call lets you take a mach_port_t created via IOSurfaceCreatePort() and recreate an IOSurfaceRef from it.
    Note: This call does NOT destroy the port. */
 IOSurfaceRef _Nullable IOSurfaceLookupFromMachPort(mach_port_t port) CF_RETURNS_RETAINED
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* 
    IOSurfaceGetPropertyMaximum() will return the maximum of a given property that is guaranteed to be 
@@ -346,8 +346,8 @@
    would be considered invalid (such as kIOSurfacePixelFormat).
       
 */   
-size_t	IOSurfaceGetPropertyMaximum(CFStringRef property)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+size_t IOSurfaceGetPropertyMaximum(CFStringRef property)
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* 
    If a property has a particular alignment requirement, then IOSurfaceGetPropertyAlignment() will return it.  
@@ -362,13 +362,13 @@
    kIOSurfacePlaneBytesPerRow
    
 */   
-size_t	IOSurfaceGetPropertyAlignment(CFStringRef property)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+size_t IOSurfaceGetPropertyAlignment(CFStringRef property)
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This is a convenience function to automatically align property values.  For properties with no alignment
    requirements, the original value will be returned. */
-size_t	IOSurfaceAlignProperty(CFStringRef property, size_t value)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+size_t IOSurfaceAlignProperty(CFStringRef property, size_t value)
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 
 /* There are cases where it is useful to know whether or not an IOSurface buffer is considered to be "in use"
@@ -393,23 +393,23 @@
    
 /* Increment the per-process usage count for an IOSurface */
 void IOSurfaceIncrementUseCount(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
-	
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+
 /* Decrement the per-process usage count for an IOSurface */
 void IOSurfaceDecrementUseCount(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Return the per-process usage count for an IOSurface */
 int32_t IOSurfaceGetUseCount(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
-	
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+
 /* Returns true of an IOSurface is in use by any process in the system, otherwise false. */
 Boolean IOSurfaceIsInUse(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Rerturns true if this IOSurface allows pixel size casting */
 Boolean IOSurfaceAllowsPixelSizeCasting(IOSurfaceRef buffer)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 // This acts pretty much exactly like the Mach vm_purgeable object stuff does.
 // Note: Higher level OpenGL and/or Metal based purgeability APIs should not be used for
@@ -426,7 +426,7 @@
 // kIOSurfacePurgeableEmpty       - The IOSurface was empty and the contents have been discarded.
 // kIOSurfacePurgeableKeepCurrent - Don't change the current status, just return what the state is now.
 kern_return_t IOSurfaceSetPurgeable(IOSurfaceRef buffer, uint32_t newState, uint32_t * __nullable oldState)
-	IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+    IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 __END_DECLS
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceTypes.h	2018-01-18 20:56:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceTypes.h	2018-05-15 12:05:59.000000000 -0700
@@ -15,23 +15,23 @@
 
 typedef CF_OPTIONS(uint32_t, IOSurfaceLockOptions)
 {
-	// If you are not going to modify the data while you hold the lock, you should set this flag to avoid invalidating
-	// any existing caches of the buffer contents.  This flag should be passed both to the lock and unlock functions.
-	// Non-symmetrical usage of this flag will result in undefined behavior.
-	kIOSurfaceLockReadOnly  =		0x00000001,
-	
-	// If you want to detect/avoid a potentially expensive paging operation (such as readback from a GPU to system memory)
-	// when you lock the buffer, you may include this flag.   If locking the buffer requires a readback, the lock will
-	// fail with an error return of kIOReturnCannotLock.
-	kIOSurfaceLockAvoidSync =		0x00000002,
+    // If you are not going to modify the data while you hold the lock, you should set this flag to avoid invalidating
+    // any existing caches of the buffer contents.  This flag should be passed both to the lock and unlock functions.
+    // Non-symmetrical usage of this flag will result in undefined behavior.
+    kIOSurfaceLockReadOnly  =   0x00000001,
+    
+    // If you want to detect/avoid a potentially expensive paging operation (such as readback from a GPU to system memory)
+    // when you lock the buffer, you may include this flag.   If locking the buffer requires a readback, the lock will
+    // fail with an error return of kIOReturnCannotLock.
+    kIOSurfaceLockAvoidSync =   0x00000002,
 };
 
 typedef CF_OPTIONS(uint32_t, IOSurfacePurgeabilityState)
 {
-	kIOSurfacePurgeableNonVolatile = 0,	// Mark the IOSurface as non-volatile
-	kIOSurfacePurgeableVolatile = 1,	// Mark the IOSurface as volatile (contents may be thrown away)
-	kIOSurfacePurgeableEmpty = 2,		// Throw away the contents of the IOSurface immediately
-	kIOSurfacePurgeableKeepCurrent = 3,	// Keep the current setting (useful for returning current status info)
+    kIOSurfacePurgeableNonVolatile = 0,   // Mark the IOSurface as non-volatile
+    kIOSurfacePurgeableVolatile    = 1,   // Mark the IOSurface as volatile (contents may be thrown away)
+    kIOSurfacePurgeableEmpty       = 2,   // Throw away the contents of the IOSurface immediately
+    kIOSurfacePurgeableKeepCurrent = 3,   // Keep the current setting (useful for returning current status info)
 };
 
 /*

```