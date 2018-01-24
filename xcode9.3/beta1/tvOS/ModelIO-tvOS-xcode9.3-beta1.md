#ModelIO.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h	2017-08-05 02:18:46.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h	2018-01-12 02:26:34.000000000 -0500
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <ModelIO/MDLValueTypes.h>
 #import <ModelIO/MDLAnimatedValueTypes.h>
+#import <ModelIO/MDLObject.h> // <rdar://problem/33854609> ModelKit headers need change to allow standalone inclusion
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h	2017-07-28 03:08:03.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h	2018-01-12 02:27:39.000000000 -0500
@@ -277,14 +277,14 @@
 /*!
  @property masters
  @abstract Master objects that can be instanced into the asset's object hierarchy
- @discussion @see MDLObjectContainerComponent
+ @see MDLObjectContainerComponent
  */
 @property (nonatomic, retain) id<MDLObjectContainerComponent> masters;
 
 /*!
  @property animations
  @abstract Animations that can be bound to MDLObjects (@see MDLAnimationBindComponent)
- @discussion @see MDLObjectContainerComponent
+ @see MDLObjectContainerComponent
  */
 @property (nonatomic, retain) id<MDLObjectContainerComponent> animations API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 

```