#IOSurface.framework

``` diff
diff -ruN /tmp/59329-18111/IOSurface.framework/Headers/IOSurface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurface.h
--- /tmp/59329-18111/IOSurface.framework/Headers/IOSurface.h	2019-06-05 16:02:12.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurface.h	2019-05-18 17:29:30.000000000 -0700
@@ -6,8 +6,8 @@
  *
  */
 
-#ifndef _IOSURFACE_H
-#define _IOSURFACE_H 1
+#ifndef IOSURFACE_H
+#define IOSURFACE_H 1
 
 #include <IOSurface/IOSurfaceBase.h>
 #include <IOSurface/IOSurfaceAPI.h>
diff -ruN /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceAPI.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h
--- /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceAPI.h	2019-06-05 16:02:12.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceAPI.h	2019-05-18 17:29:30.000000000 -0700
@@ -6,8 +6,8 @@
  *
  */
 
-#ifndef _IOSURFACE_API_H
-#define _IOSURFACE_API_H 1
+#ifndef IOSURFACE_API_H
+#define IOSURFACE_API_H 1
 
 /* For legacy reasons, IOSurfaceAPI.h must also include <IOKit/IOKitLib.h> and <xpc/xpc.h> */
 #include <xpc/xpc.h>
diff -ruN /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceBase.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h
--- /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceBase.h	2019-06-05 16:02:12.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceBase.h	2019-05-18 17:29:30.000000000 -0700
@@ -6,15 +6,15 @@
  *
  */
 
-#ifndef _IOSURFACE_BASE_H
-#define _IOSURFACE_BASE_H
+#ifndef IOSURFACE_BASE_H
+#define IOSURFACE_BASE_H
 
 #include <sys/cdefs.h>
 
 #include <Availability.h>
 #include <TargetConditionals.h>
 
-#if !(defined(MAC_OS_X_VERSION_10_14) || defined(__IPHONE_12_0)) || defined(IOSFC_BUILDING_IOSFC)
+#if !(defined(MAC_OS_X_VERSION_10_15) || defined(__IPHONE_13_0)) || defined(IOSFC_BUILDING_IOSFC)
 #  define IOSFC_DEPRECATED 
 #  define IOSFC_DEPRECATED_MSG(s)
 #  define IOSFC_IOS_DEPRECATED_MSG(s)
diff -ruN /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceObjC.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h
--- /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceObjC.h	2019-06-05 16:02:12.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceObjC.h	2019-05-18 17:29:30.000000000 -0700
@@ -6,8 +6,8 @@
  *
  */
 
-#ifndef _IOSURFACE_OBJC_H
-#define _IOSURFACE_OBJC_H 1
+#ifndef IOSURFACE_OBJC_H
+#define IOSURFACE_OBJC_H 1
 
 #if defined(__OBJC__)
 
diff -ruN /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceRef.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h
--- /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceRef.h	2019-06-05 16:02:12.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceRef.h	2019-06-01 22:39:30.000000000 -0700
@@ -6,8 +6,8 @@
  *
  */
 
-#ifndef _IOSURFACE_REF_H
-#define _IOSURFACE_REF_H 1
+#ifndef IOSURFACE_REF_H
+#define IOSURFACE_REF_H 1
 
 #include <IOSurface/IOSurfaceBase.h>
 #include <IOSurface/IOSurfaceTypes.h>
diff -ruN /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceTypes.h
--- /tmp/59329-18111/IOSurface.framework/Headers/IOSurfaceTypes.h	2019-06-05 16:02:12.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOSurface.framework/Headers/IOSurfaceTypes.h	2019-05-18 17:29:30.000000000 -0700
@@ -6,8 +6,8 @@
  *
  */
 
-#ifndef _IOSURFACE_TYPES_H
-#define _IOSURFACE_TYPES_H
+#ifndef IOSURFACE_TYPES_H
+#define IOSURFACE_TYPES_H
 
 #include <IOSurface/IOSurfaceBase.h>
 

```