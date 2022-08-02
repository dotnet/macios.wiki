#IOSurface.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h	2020-08-13 13:16:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h	2020-08-10 13:39:31.000000000 -0400
@@ -24,9 +24,12 @@
 /* This call lets you get an xpc_object_t that holds a reference to the IOSurface.
  Note: Any live XPC objects created from an IOSurfaceRef implicity increase the IOSurface's global use
  count by one until the object is destroyed. */
-xpc_object_t IOSurfaceCreateXPCObject(IOSurfaceRef aSurface) XPC_RETURNS_RETAINED API_AVAILABLE(macos(10.7), ios(11.0), watchos(4.0), tvos(11.0));
+xpc_object_t IOSurfaceCreateXPCObject(IOSurfaceRef aSurface) XPC_RETURNS_RETAINED
+    IOSFC_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+
 /* This call lets you take an xpc_object_t created via IOSurfaceCreatePort() and recreate an IOSurfaceRef from it. */
-IOSurfaceRef _Nullable IOSurfaceLookupFromXPCObject(xpc_object_t xobj) CF_RETURNS_RETAINED API_AVAILABLE(macos(10.7), ios(11.0), watchos(4.0), tvos(11.0));
+IOSurfaceRef _Nullable IOSurfaceLookupFromXPCObject(xpc_object_t xobj) CF_RETURNS_RETAINED
+    IOSFC_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
 
 __END_DECLS
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h	2020-08-13 13:16:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h	2020-08-10 13:39:31.000000000 -0400
@@ -14,16 +14,24 @@
 #include <Availability.h>
 #include <TargetConditionals.h>
 
-#if defined(IOSFC_BUILDING_IOSFC)
+#if !(defined(MAC_OS_X_VERSION_10_15) || defined(__IPHONE_13_0)) || defined(IOSFC_BUILDING_IOSFC)
+#  define IOSFC_DEPRECATED 
 #  define IOSFC_DEPRECATED_MSG(s)
 #  define IOSFC_IOS_DEPRECATED_MSG(s)
+#  define IOSFC_AVAILABLE_STARTING(_mac,_iphone)
+#  define IOSFC_AVAILABLE_BUT_DEPRECATED(_mac,_macDep,_iphone,_iphoneDep)
+#  define IOSFC_CLASS_AVAILABLE(a, b)
 #else /* !defined(IOSFC_BUILDING_IOSFC) */
+#  define IOSFC_DEPRECATED DEPRECATED_ATTRIBUTE
 #  define IOSFC_DEPRECATED_MSG(s) DEPRECATED_MSG_ATTRIBUTE(s)
 #if TARGET_OS_IPHONE
 #  define IOSFC_IOS_DEPRECATED_MSG(s) DEPRECATED_MSG_ATTRIBUTE(s)
 #else
 #  define IOSFC_IOS_DEPRECATED_MSG(s)
 #endif
+#  define IOSFC_AVAILABLE_STARTING __OSX_AVAILABLE_STARTING
+#  define IOSFC_AVAILABLE_BUT_DEPRECATED __OSX_AVAILABLE_BUT_DEPRECATED
+#  define IOSFC_CLASS_AVAILABLE NS_CLASS_AVAILABLE
 #endif /* !defined(IOSFC_BUILDING_IOSFC) */
 
 #if __has_feature(objc_class_property)
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h	2020-08-21 12:58:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h	2020-08-10 13:39:31.000000000 -0400
@@ -27,83 +27,83 @@
 /* IOSurfacePropertyKeyAllocSize    - NSNumber of the total allocation size of the buffer including all planes.    
    Defaults to BufferHeight * BytesPerRow if not specified.   Must be specified for
    dimensionless buffers. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyAllocSize                   API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyAllocSize                   IOSFC_AVAILABLE_STARTING(__MAC_10_14, __IPHONE_12_0);
 
 /* IOSurfacePropertyKeyWidth  - NSNumber for the width of the IOSurface buffer in pixels.   Required for planar IOSurfaces. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyWidth                       API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyWidth                       IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyHeight - NSNumber for the height of the IOSurface buffer in pixels.  Required for planar IOSurfaces. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyHeight                      API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyHeight                      IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyBytesPerRow - NSNumber for the bytes per row of the buffer.   If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element for this surface.
    That value will then be appropriately aligned. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyBytesPerRow                 API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyBytesPerRow                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* Optional properties for non-planar two dimensional images */
  
 /* IOSurfacePropertyKeyBytesPerElement - NSNumber for the total number of bytes in an element.  Default to 1. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyBytesPerElement             API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyBytesPerElement             IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyElementWidth   - NSNumber for how many pixels wide each element is.   Defaults to 1. */ 
-extern IOSurfacePropertyKey IOSurfacePropertyKeyElementWidth                API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyElementWidth                IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyElementHeight  - NSNumber for how many pixels high each element is.   Defaults to 1. */ 
-extern IOSurfacePropertyKey IOSurfacePropertyKeyElementHeight               API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyElementHeight               IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyOffset - NSNumber for the starting offset into the buffer.  Defaults to 0. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyOffset                      API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyOffset                      IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* Properties for planar surface buffers */
 
 /* IOSurfacePropertyKeyPlaneInfo    - NSArray describing each image plane in the buffer as a CFDictionary.   The CFArray must have at least one entry. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneInfo                   API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneInfo                   IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneWidth  - NSNumber for the width of this plane in pixels.  Required for image planes. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneWidth                  API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneWidth                  IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneHeight  - NSNumber for the height of this plane in pixels.  Required for image planes. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneHeight                 API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneHeight                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneBytesPerRow    - NSNumber for the bytes per row of this plane.  If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element for this plane.  
    That value will then be appropriately aligned. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneBytesPerRow            API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneBytesPerRow            IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneOffset  - NSNumber for the offset into the buffer for this plane.  If not specified then IOSurface
    will lay out each plane sequentially based on the previous plane's allocation size. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneOffset                 API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneOffset                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneSize    - NSNumber for the total data size of this plane.  Defaults to plane height * plane bytes per row if not specified. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneSize                   API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneSize                   IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* Optional properties for planar surface buffers */
 
 /* IOSurfacePropertyKeyPlaneBase    - NSNumber for the base offset into the buffer for this plane. Optional, defaults to the plane offset */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneBase                   API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneBase                   IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneBytesPerElement    - NSNumber for the bytes per element of this plane.  Optional, default is 1. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneBytesPerElement        API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneBytesPerElement        IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneElementWidth    - NSNumber for the element width of this plane.  Optional, default is 1. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneElementWidth           API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneElementWidth           IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPlaneElementHeight   - NSNumber for the element height of this plane.  Optional, default is 1. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneElementHeight          API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPlaneElementHeight          IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* Optional properties global to the entire IOSurface */
 
 /* IOSurfacePropertyKeyCacheMode        - NSNumber for the CPU cache mode to be used for the allocation.  Default is kIOMapDefaultCache. */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyCacheMode                   API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyCacheMode                   IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPixelFormat - NSNumber   A 32-bit unsigned integer that stores the traditional Mac OS X buffer format  */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPixelFormat                 API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPixelFormat                 IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* IOSurfacePropertyKeyPixelSizeCastingAllowed - If false the creator promises that there will be no pixel size casting when used on the GPU.  Default is true.  */
-extern IOSurfacePropertyKey IOSurfacePropertyKeyPixelSizeCastingAllowed     API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern IOSurfacePropertyKey IOSurfacePropertyKeyPixelSizeCastingAllowed     IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 // Note: IOSurface objects are "toll free bridged" to IOSurfaceRef objects
-API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0))
+IOSFC_CLASS_AVAILABLE(10_12, 10_0)
 @interface IOSurface : NSObject <NSSecureCoding>
 {
 @package
@@ -209,13 +209,12 @@
 
 /* See comments in IOSurfaceAPI.h */
 - (kern_return_t)setPurgeable:(IOSurfacePurgeabilityState)newState oldState:(IOSurfacePurgeabilityState * __nullable)oldState
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 @end 
 
 // This key was misnamed.
-extern IOSurfacePropertyKey IOSurfacePropertyAllocSizeKey
-    API_DEPRECATED_WITH_REPLACEMENT("IOSurfacePropertyKeyAllocSize",macos(10.12,10.14),ios(11.0,12.0),watchos(4.0,5.0),tvos(11.0,12.0));
+extern IOSurfacePropertyKey IOSurfacePropertyAllocSizeKey                   IOSFC_AVAILABLE_BUT_DEPRECATED(__MAC_10_12, __MAC_10_14, __IPHONE_10_0, __IPHONE_12_0);
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h	2020-08-21 12:58:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h	2020-08-10 13:39:31.000000000 -0400
@@ -24,93 +24,93 @@
 /* kIOSurfaceAllocSize    - CFNumber of the total allocation size of the buffer including all planes.    
    Defaults to BufferHeight * BytesPerRow if not specified.   Must be specified for
    dimensionless buffers. */
-extern const CFStringRef kIOSurfaceAllocSize                                API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceAllocSize                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceWidth  - CFNumber for the width of the IOSurface buffer in pixels.   Required for planar IOSurfaces. */
-extern const CFStringRef kIOSurfaceWidth                                    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceWidth                                    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceHeight - CFNumber for the height of the IOSurface buffer in pixels.  Required for planar IOSurfaces. */
-extern const CFStringRef kIOSurfaceHeight                                   API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceHeight                                   IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceBytesPerRow - CFNumber for the bytes per row of the buffer.   If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element
    for this buffer.   That value will then be appropriately aligned. */
-extern const CFStringRef kIOSurfaceBytesPerRow                              API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceBytesPerRow                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Optional properties for non-planar two dimensional images */
  
 /* kIOSurfaceBytesPerElement - CFNumber for the total number of bytes in an element.  Default to 1. */
-extern const CFStringRef kIOSurfaceBytesPerElement                          API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceBytesPerElement                          IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceElementWidth   - CFNumber for how many pixels wide each element is.   Defaults to 1. */ 
-extern const CFStringRef kIOSurfaceElementWidth                             API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceElementWidth                             IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceElementHeight  - CFNumber for how many pixels high each element is.   Defaults to 1. */ 
-extern const CFStringRef kIOSurfaceElementHeight                            API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceElementHeight                            IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceOffset - CFNumber for the starting offset into the buffer.  Defaults to 0. */
-extern const CFStringRef kIOSurfaceOffset                                   API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceOffset                                   IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Properties for planar surface buffers */
 
 /* kIOSurfacePlaneInfo    - CFArray describing each image plane in the buffer as a CFDictionary.   The CFArray must have at least one entry. */
-extern const CFStringRef kIOSurfacePlaneInfo                                API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneInfo                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneWidth  - CFNumber for the width of this plane in pixels.  Required for image planes. */
-extern const CFStringRef kIOSurfacePlaneWidth                               API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneWidth                               IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneHeight  - CFNumber for the height of this plane in pixels.  Required for image planes. */
-extern const CFStringRef kIOSurfacePlaneHeight                              API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneHeight                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneBytesPerRow    - CFNumber for the bytes per row of this plane.  If not specified, IOSurface will first calculate
    the number full elements required on each row (by rounding up), multiplied by the bytes per element
    for this plane.   That value will then be appropriately aligned. */
-extern const CFStringRef kIOSurfacePlaneBytesPerRow                         API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneBytesPerRow                         IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneOffset  - CFNumber for the offset into the buffer for this plane.  If not specified then IOSurface
    will lay out each plane sequentially based on the previous plane's allocation size. */
-extern const CFStringRef kIOSurfacePlaneOffset                              API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneOffset                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneSize    - CFNumber for the total data size of this plane.  Defaults to plane height * plane bytes per row if not specified. */
-extern const CFStringRef kIOSurfacePlaneSize                                API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneSize                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Optional properties for planar surface buffers */
 
 /* kIOSurfacePlaneBase    - CFNumber for the base offset into the buffer for this plane. Optional, defaults to the plane offset */
-extern const CFStringRef kIOSurfacePlaneBase                                API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneBase                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneBitsPerElement    - CFNumber for the bits per element of this plane.  Optional, default is 1. 
    For use in cases where kIOSurfacePlaneBytesPerElement doesn't allow sufficient precision. */
-extern const CFStringRef kIOSurfacePlaneBitsPerElement                      API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneBitsPerElement                      IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 /* kIOSurfacePlaneBytesPerElement    - CFNumber for the bytes per element of this plane.  Optional, default is 1. */
-extern const CFStringRef kIOSurfacePlaneBytesPerElement                     API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneBytesPerElement                     IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneElementWidth    - CFNumber for the element width of this plane.  Optional, default is 1. */
-extern const CFStringRef kIOSurfacePlaneElementWidth                        API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneElementWidth                        IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePlaneElementHeight   - CFNumber for the element height of this plane.  Optional, default is 1. */
-extern const CFStringRef kIOSurfacePlaneElementHeight                       API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneElementHeight                       IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Optional properties global to the entire IOSurface */
 
 /* kIOSurfaceCacheMode  - CFNumber for the CPU cache mode to be used for the allocation.  Default is kIOMapDefaultCache. */
-extern const CFStringRef kIOSurfaceCacheMode                                API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceCacheMode                                IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfaceIsGlobal   - CFBoolean     If true, the IOSurface may be looked up by any task in the system by its ID. */
-extern const CFStringRef kIOSurfaceIsGlobal                                 API_DEPRECATED("Global surfaces are insecure",macos(10.6,10.11), ios(11.0,11.0), watchos(4.0,4.0), tvos(11.0,11.0));
+extern const CFStringRef kIOSurfaceIsGlobal                                 IOSFC_AVAILABLE_BUT_DEPRECATED(__MAC_10_6, __MAC_10_11, __IPHONE_3_0, __IPHONE_9_0);
 
 /* kIOSurfacePixelFormat - CFNumber     A 32-bit unsigned integer that stores the traditional Mac OS X buffer format  */
-extern const CFStringRef kIOSurfacePixelFormat                              API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePixelFormat                              IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* kIOSurfacePixelSizeCastingAllowed - If false the creator promises that there will be no pixel size casting when used on the GPU.  Default is true.  */
-extern const CFStringRef kIOSurfacePixelSizeCastingAllowed                  API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePixelSizeCastingAllowed                  IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /* kIOSurfacePlaneComponentBitDepths   - CFArray[CFNumber] for bit depth of each component in this plane. */
-extern const CFStringRef kIOSurfacePlaneComponentBitDepths                  API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneComponentBitDepths                  IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 /* kIOSurfacePlaneComponentBitOffsets   - CFArray[CFNumber] for bit offset of each component in this plane, (low bit zero, high bit 7). For example 'BGRA' would be {0, 8, 16, 24} */
-extern const CFStringRef kIOSurfacePlaneComponentBitOffsets                 API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneComponentBitOffsets                 IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceComponentName) {
     kIOSurfaceComponentNameUnknown      = 0,
@@ -125,7 +125,7 @@
 
 /* kIOSurfacePlaneComponentNames   - CFArray[CFNumber] for IOSurfaceComponentName of each component in this plane. 
     For example 'BGRA' would be {4, 3, 2, 1} */
-extern const CFStringRef kIOSurfacePlaneComponentNames                      API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneComponentNames                      IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceComponentType) {
     kIOSurfaceComponentTypeUnknown          = 0,
@@ -135,7 +135,7 @@
 };
 
 /* kIOSurfacePlaneComponentTypes   - CFArray[CFNumber] for IOSurfaceComponentType of each component in this plane. */
-extern const CFStringRef kIOSurfacePlaneComponentTypes                      API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneComponentTypes                      IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceComponentRange) {
     kIOSurfaceComponentRangeUnknown     = 0,
@@ -145,7 +145,7 @@
 };
 
 /* kIOSurfacePlaneComponentRanges   - CFArray[CFNumber] for IOSurfaceComponentRange of each component in this plane. */
-extern const CFStringRef kIOSurfacePlaneComponentRanges                     API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfacePlaneComponentRanges                     IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 typedef CF_ENUM(int32_t, IOSurfaceSubsampling) {
     kIOSurfaceSubsamplingUnknown    = 0,
@@ -156,14 +156,14 @@
 };
 
 /* kIOSurfaceSubsampling   - CFNumber(IOSurfaceSubsampling) describing the chroma subsampling. */
-extern const CFStringRef kIOSurfaceSubsampling                              API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+extern const CFStringRef kIOSurfaceSubsampling                              IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 CFTypeID IOSurfaceGetTypeID(void)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Create a brand new IOSurface object */
 IOSurfaceRef _Nullable IOSurfaceCreate(CFDictionaryRef properties)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Perform an atomic lookup and retain of a IOSurface by its IOSurfaceID.
    Note: Performing multiple lookups of the same IOSurface will *NOT* return
@@ -171,11 +171,11 @@
    for equality, you must either do so by comparing their IOSurfaceIDs, or by 
    using CFEqual(). */
 IOSurfaceRef _Nullable IOSurfaceLookup(IOSurfaceID csid) CF_RETURNS_RETAINED
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Retrieve the unique IOSurfaceID value for a IOSurface */
 IOSurfaceID IOSurfaceGetID(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* "Lock" or "Unlock" a IOSurface for reading or writing.
 
@@ -198,46 +198,46 @@
     particularly useful for keeping a cache of the buffer contents.
 */
 kern_return_t IOSurfaceLock(IOSurfaceRef buffer, IOSurfaceLockOptions options, uint32_t * _Nullable seed)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 kern_return_t IOSurfaceUnlock(IOSurfaceRef buffer, IOSurfaceLockOptions options, uint32_t * _Nullable seed)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* These routines are all fairly self explanatory.  0 is returned if buffer is invalid or NULL */
 size_t IOSurfaceGetAllocSize(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetWidth(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetHeight(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerElement(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerRow(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void *IOSurfaceGetBaseAddress(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementWidth(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementHeight(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 OSType IOSurfaceGetPixelFormat(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This will return the current seed value of the buffer and is a cheap call to make to see
    if the contents of the buffer have changed since the last lock/unlock. */
 uint32_t IOSurfaceGetSeed(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Return the number of planes in this buffer.  May be 0.   Returns 0 for an invalid or NULL buffer pointer. */
 size_t IOSurfaceGetPlaneCount(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* These routines return information about a particular plane of a IOSurface.   
 
@@ -247,72 +247,72 @@
    higher level code to treat planar and non-planar buffers is a more uniform fashion. */
 
 size_t IOSurfaceGetWidthOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetHeightOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerElementOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetBytesPerRowOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void *IOSurfaceGetBaseAddressOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementWidthOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 size_t IOSurfaceGetElementHeightOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* These routines return information about a particular component of a particular plane of a IOSurface.
  For non-planar IOSurfaces, pass zero for planeIndex. */
 
 size_t IOSurfaceGetNumberOfComponentsOfPlane(IOSurfaceRef buffer, size_t planeIndex)
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceComponentName IOSurfaceGetNameOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceComponentType IOSurfaceGetTypeOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceComponentRange IOSurfaceGetRangeOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 size_t IOSurfaceGetBitDepthOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 size_t IOSurfaceGetBitOffsetOfComponentOfPlane(IOSurfaceRef buffer, size_t planeIndex, size_t componentIndex)
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 IOSurfaceSubsampling IOSurfaceGetSubsampling(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
 
 /* These  calls let you attach CF property list types to a IOSurface buffer.  These calls are
    expensive (they essentially must serialize the data into the kernel) and thus should be avoided whenever
    possible.   Note:  These functions can not be used to change the underlying surface properties. */
 void IOSurfaceSetValue(IOSurfaceRef buffer, CFStringRef key, CFTypeRef value)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 CFTypeRef _Nullable IOSurfaceCopyValue(IOSurfaceRef buffer, CFStringRef key)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void IOSurfaceRemoveValue(IOSurfaceRef buffer, CFStringRef key)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Bulk setters and getters for setting, retrieving or removing the entire
    set of values at once .*/
 void IOSurfaceSetValues(IOSurfaceRef buffer, CFDictionaryRef keysAndValues)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 CFDictionaryRef _Nullable IOSurfaceCopyAllValues(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 void IOSurfaceRemoveAllValues(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This call lets you get a mach_port_t that holds a reference to the IOSurface. This is useful 
    if you need to atomically or securely pass an IOSurface to another task without making the surface global to
@@ -320,12 +320,12 @@
    Note: Any live mach ports created from an IOSurfaceRef implicity increase the IOSurface's global use
    count by one until the port is deleted. */
 mach_port_t IOSurfaceCreateMachPort(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This call lets you take a mach_port_t created via IOSurfaceCreatePort() and recreate an IOSurfaceRef from it.
    Note: This call does NOT destroy the port. */
 IOSurfaceRef _Nullable IOSurfaceLookupFromMachPort(mach_port_t port) CF_RETURNS_RETAINED
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* 
    IOSurfaceGetPropertyMaximum() will return the maximum of a given property that is guaranteed to be 
@@ -347,7 +347,7 @@
       
 */   
 size_t IOSurfaceGetPropertyMaximum(CFStringRef property)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* 
    If a property has a particular alignment requirement, then IOSurfaceGetPropertyAlignment() will return it.  
@@ -363,12 +363,12 @@
    
 */   
 size_t IOSurfaceGetPropertyAlignment(CFStringRef property)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* This is a convenience function to automatically align property values.  For properties with no alignment
    requirements, the original value will be returned. */
 size_t IOSurfaceAlignProperty(CFStringRef property, size_t value)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 
 /* There are cases where it is useful to know whether or not an IOSurface buffer is considered to be "in use"
@@ -393,23 +393,23 @@
    
 /* Increment the per-process usage count for an IOSurface */
 void IOSurfaceIncrementUseCount(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Decrement the per-process usage count for an IOSurface */
 void IOSurfaceDecrementUseCount(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Return the per-process usage count for an IOSurface */
 int32_t IOSurfaceGetUseCount(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Returns true of an IOSurface is in use by any process in the system, otherwise false. */
 Boolean IOSurfaceIsInUse(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.6), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_3_0);
 
 /* Rerturns true if this IOSurface allows pixel size casting */
 Boolean IOSurfaceAllowsPixelSizeCasting(IOSurfaceRef buffer)
-    API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 // This acts pretty much exactly like the Mach vm_purgeable object stuff does.
 // Note: Higher level OpenGL and/or Metal based purgeability APIs should not be used for
@@ -426,7 +426,7 @@
 // kIOSurfacePurgeableEmpty       - The IOSurface was empty and the contents have been discarded.
 // kIOSurfacePurgeableKeepCurrent - Don't change the current status, just return what the state is now.
 kern_return_t IOSurfaceSetPurgeable(IOSurfaceRef buffer, uint32_t newState, uint32_t * __nullable oldState)
-    API_AVAILABLE(macos(10.12), ios(11.0), watchos(4.0), tvos(11.0));
+    IOSFC_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 __END_DECLS
 

```