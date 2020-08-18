#OpenGLES.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2020-07-30 18:54:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2020-08-13 07:36:11.000000000 -0400
@@ -50,6 +50,7 @@
 /************************************************************************/
 
 EAGL_EXTERN_CLASS
+OPENGLES_DEPRECATED(ios(2.0, 12.0), tvos(9.0, 12.0))
 @interface EAGLSharegroup : NSObject
 {
 @package
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h	2020-07-30 18:54:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h	2020-08-13 07:36:11.000000000 -0400
@@ -26,20 +26,21 @@
 /*  Default Value: kEAGLColorFormatRGBA8                                */
 /*  Description: Format of pixels in renderbuffer                       */
 /************************************************************************/
-EAGL_EXTERN NSString * const kEAGLDrawablePropertyRetainedBacking;
-EAGL_EXTERN NSString * const kEAGLDrawablePropertyColorFormat;
+EAGL_EXTERN NSString * const kEAGLDrawablePropertyRetainedBacking OPENGLES_DEPRECATED(ios(2.0, 12.0), tvos(9.0, 12.0));
+EAGL_EXTERN NSString * const kEAGLDrawablePropertyColorFormat OPENGLES_DEPRECATED(ios(2.0, 12.0), tvos(9.0, 12.0));
 
 /************************************************************************/
 /* Values for kEAGLDrawablePropertyColorFormat key                      */
 /************************************************************************/
-EAGL_EXTERN NSString * const kEAGLColorFormatRGBA8;
-EAGL_EXTERN NSString * const kEAGLColorFormatRGB565;
-EAGL_EXTERN NSString * const kEAGLColorFormatSRGBA8 API_AVAILABLE(ios(7.0));
+EAGL_EXTERN NSString * const kEAGLColorFormatRGBA8 OPENGLES_DEPRECATED(ios(2.0, 12.0), tvos(9.0, 12.0));
+EAGL_EXTERN NSString * const kEAGLColorFormatRGB565 OPENGLES_DEPRECATED(ios(2.0, 12.0), tvos(9.0, 12.0));
+EAGL_EXTERN NSString * const kEAGLColorFormatSRGBA8 OPENGLES_DEPRECATED(ios(7.0, 12.0), tvos(9.0, 12.0));
 
 /************************************************************************/
 /* EAGLDrawable Interface                                               */
 /************************************************************************/
 
+OPENGLES_DEPRECATED(ios(2.0, 12.0), tvos(9.0, 12.0))
 @protocol EAGLDrawable 
 
 /* Contains keys from kEAGLDrawableProperty* above */

```