#ImageKit.framework
##issoto

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h	2022-02-12 08:48:12.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h	2022-05-21 10:45:49.000000000 -0400
@@ -41,6 +41,7 @@
 
 #import <Foundation/Foundation.h>
 #import <QuartzCore/QuartzCore.h>
+#import <CoreImage/CoreImage.h>
 #import <ImageKit/ImageKitBase.h>
 #import <ImageKit/IKFilterUIView.h>
 
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h	2022-02-23 10:56:28.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h	2022-05-31 15:02:45.000000000 -0400
@@ -25,7 +25,7 @@
  @method image
  @abstract Returns an image.
  */
-- (CGImageRef)image;
+@property (NS_NONATOMIC_IOSONLY, readonly) CGImageRef image;
 
 /*! 
  @method setImage:imageProperties:
@@ -46,25 +46,25 @@
  @method imageProperties
  @abstract Returns a dictionary of the image properties associated with the image in the image edit panel.
  */
-- (NSDictionary *)imageProperties;
+@property (NS_NONATOMIC_IOSONLY, readonly, copy) NSDictionary *imageProperties;
 
 /*! 
  @method hasAdjustMode
  @abstract Show the adjust view tab
  */
-- (BOOL)hasAdjustMode;
+@property (NS_NONATOMIC_IOSONLY, readonly) BOOL hasAdjustMode;
 
 /*! 
  @method hasEffectsMode
  @abstract Show the effects view tab
  */
-- (BOOL)hasEffectsMode;
+@property (NS_NONATOMIC_IOSONLY, readonly) BOOL hasEffectsMode;
 
 /*! 
  @method hasDetailsMode
  @abstract Show the details view tab
  */
-- (BOOL)hasDetailsMode;
+@property (NS_NONATOMIC_IOSONLY, readonly) BOOL hasDetailsMode;
 @end
 
 

```