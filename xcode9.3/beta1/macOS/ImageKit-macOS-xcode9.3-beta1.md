#ImageKit.framework
## Sebastien 3437

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h	2017-10-16 23:33:32.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h	2018-01-13 03:19:09.000000000 -0500
@@ -166,8 +166,9 @@
 /*! 
   @class IKImageBrowserView
   @abstract An IKImageBrowserView object is a view that display and browse images and movies. It supports scrolling and zooming.  
-  @discussion The IKImageBrowserView will be deprecated soon. Please switch to NSCollectionView.
+  @discussion The IKImageBrowserView is deprecated. Please switch to NSCollectionView.
  */
+API_DEPRECATED("Deprecated - Please use NSCollectionView instead", macos(10.5, 10.14))
 @interface IKImageBrowserView : NSView <NSDraggingSource> {
 @private
 

```