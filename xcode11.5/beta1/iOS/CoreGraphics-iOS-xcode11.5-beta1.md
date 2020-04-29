#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-04-25 13:48:44.000000000 -0400
+++ /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-03-09 19:12:31.000000000 -0400
@@ -129,22 +129,22 @@
 CG_AVAILABLE_STARTING(10.14.3, 12.3);
 
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
-CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4);
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.16, 13.0, 14.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ
-CG_AVAILABLE_STARTING(10.15.4, 13.4);
+CG_AVAILABLE_STARTING(10.16, 14.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ_EOTF
-CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4);
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.16, 13.0, 14.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ
-CG_AVAILABLE_STARTING(10.15.4, 13.4);
+CG_AVAILABLE_STARTING(10.16, 14);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_HLG
-CG_AVAILABLE_STARTING(10.14.6, 12.6);
+CG_AVAILABLE_STARTING(10.14.6, 13);
 
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_HLG
-CG_AVAILABLE_STARTING(10.14.6, 12.6);
+CG_AVAILABLE_STARTING(10.14.6, 13);
 
 /*  The name of the extended sRGB color space.
     The extended sRGB color space allows to specify colors beyond the range of [0.0, 1.0],

```