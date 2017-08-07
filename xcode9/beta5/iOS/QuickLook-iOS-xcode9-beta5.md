#QuickLook.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h	2017-07-14 20:11:06.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h	2017-07-27 23:49:06.000000000 -0400
@@ -27,7 +27,8 @@
  You can create a reply with a drawing block that will draw into a given context with the coordinate system of Core Graphics.
  
  @param contextSize The desired size of the context that will be passed to the drawing block.
- It should be as close as possible to the maximumSize of the QLFileThumbnailRequest. It can be smaller than maximumSize, not larger.
+ It should be as close as possible to the maximumSize of the QLFileThumbnailRequest and it has to be greater than or equal to its minimumSize.
+ 
  Ideally, at least either contextSize's width matches maximumSize's width or contextSize's height matches maximumSize's height.
  The context size will be scaled to QLFileThumbnailRequest's scale value (if you pass (x, y), the size of the context will be (scale * x, scale * y)).
  @param drawingBlock The thumbnail should be drawn into the context passed to this block. It is a context of type CGBitmapContext, set up to be used with the coordinate system of Core Graphics.
@@ -39,14 +40,15 @@
  You can create a reply with a drawing block that will draw into the current context with the coordinate system of UIKit.
  
  @param contextSize The desired size of the context that will be passed to the drawing block.
- It should be as close as possible to the maximumSize of the QLFileThumbnailRequest. It can be smaller than maximumSize, not larger.
+ It should be as close as possible to the maximumSize of the QLFileThumbnailRequest and it has to be greater than or equal to its minimumSize.
+ 
  Ideally, at least either contextSize's width matches maximumSize's width or contextSize's height matches maximumSize's height.
  The context size will be scaled to QLFileThumbnailRequest's scale value (if you pass (x, y), the size of the context will be (scale * x, scale * y)).
  @param drawingBlock A block that draws the thumbnail into the current context which you can access via UIGraphicsGetCurrentContext().
  It is a context of type CGBitmapContext, set up to be used with the coordinate system of UIKit.
  Return YES if the thumbnail was successfully drawn into the current context. Return NO otherwise.
  */
-+ (instancetype)replyWithContextSize:(CGSize)contextSize currentContextDrawingBlock:(BOOL (^)())drawingBlock;
++ (instancetype)replyWithContextSize:(CGSize)contextSize currentContextDrawingBlock:(BOOL (^)(void))drawingBlock;
 
 /**
  You can create a reply object with a file URL of an image that will be used as the thumbnail.
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h	2017-07-14 20:11:06.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h	2017-07-27 23:49:06.000000000 -0400
@@ -18,6 +18,7 @@
 NS_CLASS_AVAILABLE_IOS(11_0) QL_EXPORT @interface QLFileThumbnailRequest : NSObject
 
 @property (nonatomic, readonly) CGSize maximumSize;
+@property (nonatomic, readonly) CGSize minimumSize;
 @property (nonatomic, readonly) CGFloat scale;
 @property (nonatomic, copy, readonly) NSURL* fileURL;
 

```