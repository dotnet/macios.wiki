# CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/9070

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2020-06-18 10:47:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2020-07-06 00:32:38.000000000 -0400
@@ -185,6 +185,39 @@
 #define CG_UNAVAILABLE_DESKTOP API_UNAVAILABLE(macos)
 #define CG_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos)
 
+# if TARGET_OS_OSX
+#  define CG_OSX_VERSION(v) ((v) > 0 && __MAC_OS_X_VERSION_MAX_ALLOWED >= (v))
+# else
+#  define CG_OSX_VERSION(v) (0)
+#endif
+
+# if TARGET_OS_IPHONE
+#  define CG_IOS_VERSION(v) ((v) > 0 && __IPHONE_OS_VERSION_MIN_REQUIRED >= (v))
+# else
+#  define CG_IOS_VERSION(v) (0)
+# endif
+
+# if TARGET_OS_TV
+#  define CG_TV_VERSION(v) ((v) > 0 && __TV_OS_VERSION_MIN_REQUIRED >= (v))
+# else
+#  define CG_TV_VERSION(v) (0)
+# endif
+
+# if TARGET_OS_WATCH
+#  define CG_WATCH_VERSION(v) ((v) > 0 && __WATCH_OS_VERSION_MIN_REQUIRED >= (v))
+# else
+#  define CG_WATCH_VERSION(v) (0)
+# endif
+
+
+#  define CG_BRIDGE_VERSION(v) (0)
+
+
+# define CG_OS_VERSION_2020 (CG_OSX_VERSION(__MAC_10_16)     || \
+                             CG_IOS_VERSION(__IPHONE_14_0)   || \
+                             CG_TV_VERSION(__TVOS_14_0)      || \
+                             CG_WATCH_VERSION(__WATCHOS_7_0) || \
+                             CG_BRIDGE_VERSION(50000))
 
 #ifndef __OSX_AVAILABLE_STARTING
 # define __OSX_AVAILABLE_STARTING(m0,i)
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-06-18 10:41:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-07-01 15:08:35.000000000 -0400
@@ -130,31 +130,39 @@
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearDisplayP3
 CG_AVAILABLE_STARTING(10.14.3, 12.3);
 
+#if CG_OS_VERSION_2020
+
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2100_PQ
+CG_AVAILABLE_STARTING(10.16, 14.0);
+
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2100_HLG
+CG_AVAILABLE_STARTING(10.16, 14.0);
+
+#else
+
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
-CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4); // Use kCGColorSpaceITUR_2100_PQ. This is only a name change, color space remains the same
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4); // Use kCGColorSpaceITUR_2100_PQ.
 
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ
-CG_AVAILABLE_BUT_DEPRECATED(10.15.4, 10.16, 13.4, 14.0);   // Use kCGColorSpaceITUR_2100_PQ. This is only a name change, color space remains the same
+CG_AVAILABLE_BUT_DEPRECATED(10.15.4, 10.16, 13.4, 14.0);   // Use kCGColorSpaceITUR_2100_PQ.
 
-CG_EXTERN const CFStringRef kCGColorSpaceITUR_2100_PQ
-CG_AVAILABLE_STARTING(10.16, 14.0);
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_HLG
+CG_AVAILABLE_BUT_DEPRECATED(10.15.6, 10.16, 12.6, 14.0);   // Use kCGColorSpaceITUR_2100_HLG.
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ_EOTF
 CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4);
 
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4);
+
+#endif
+
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ
 CG_AVAILABLE_STARTING(10.15.4, 13.4);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_HLG
 CG_AVAILABLE_STARTING(10.14.6, 12.6);
 
-CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_HLG
-CG_AVAILABLE_BUT_DEPRECATED(10.15.6, 10.16, 12.6, 14.0); // Use kCGColorSpaceITUR_2100_HLG. This is only a name change, color space remains the same
-
-CG_EXTERN const CFStringRef kCGColorSpaceITUR_2100_HLG
-CG_AVAILABLE_STARTING(10.16, 14.0);
-
-
 /*  The name of the extended sRGB color space.
     The extended sRGB color space allows to specify colors beyond the range of [0.0, 1.0],
     while still preserving the colorimetry and encoding of sRGB (see above for more details).

```