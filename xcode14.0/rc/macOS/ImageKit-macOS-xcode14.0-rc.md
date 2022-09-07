#ImageKit.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h	2022-08-01 10:15:37.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h	2022-02-12 07:48:12.000000000 -0600
@@ -41,7 +41,6 @@
 
 #import <Foundation/Foundation.h>
 #import <QuartzCore/QuartzCore.h>
-#import <CoreImage/CoreImage.h>
 #import <ImageKit/ImageKitBase.h>
 #import <ImageKit/IKFilterUIView.h>
 
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h	2022-08-05 12:40:22.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h	2022-08-03 21:05:36.000000000 -0500
@@ -25,7 +25,7 @@
  @method image
  @abstract Returns an image.
  */
-@property (NS_NONATOMIC_IOSONLY, readonly) CGImageRef image;
+- (CGImageRef)image;
 
 /*! 
  @method setImage:imageProperties:
@@ -46,25 +46,25 @@
  @method imageProperties
  @abstract Returns a dictionary of the image properties associated with the image in the image edit panel.
  */
-@property (NS_NONATOMIC_IOSONLY, readonly, copy) NSDictionary *imageProperties;
+- (NSDictionary *)imageProperties;
 
 /*! 
  @method hasAdjustMode
  @abstract Show the adjust view tab
  */
-@property (NS_NONATOMIC_IOSONLY, readonly) BOOL hasAdjustMode;
+- (BOOL)hasAdjustMode;
 
 /*! 
  @method hasEffectsMode
  @abstract Show the effects view tab
  */
-@property (NS_NONATOMIC_IOSONLY, readonly) BOOL hasEffectsMode;
+- (BOOL)hasEffectsMode;
 
 /*! 
  @method hasDetailsMode
  @abstract Show the details view tab
  */
-@property (NS_NONATOMIC_IOSONLY, readonly) BOOL hasDetailsMode;
+- (BOOL)hasDetailsMode;
 @end
 
 

```