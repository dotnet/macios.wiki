#Metal.framework

``` diff
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2017-01-28 04:21:58.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2017-02-09 20:46:02.000000000 -0500
@@ -12,11 +12,11 @@
 @protocol MTLDrawable;
 
 /*!
- @typedef CAMetalDrawablePresentedHandler
+ @typedef MTLDrawablePresentedHandler
  @abstract The presented callback function protocol
  @disucssion Be careful when you use delta between this presentedTime and previous frame's presentedTime to animate next frame. If the frame was presented using presentAfterMinimumDuration or presentAtTime, the presentedTime might includes delays to meet your specified present time. If you want to measure how much frame you can achieve, use GPUStartTime in the first command buffer of your frame rendering and GPUEndTime of your last frame rendering to calculate the frame interval.
 */
-typedef void (^CAMetalDrawablePresentedHandler)(id<MTLDrawable>);
+typedef void (^MTLDrawablePresentedHandler)(id<MTLDrawable>);
 
 /*!
  @protocol MTLDrawable
@@ -33,8 +33,8 @@
 
 /*!
  @method presentAfterMinimumDuration
- @abstract Present this drawable to allow the previous frame presented for at least the given duration time.
- @param duration The previous frame's duration time, in unit of seconds
+ @abstract Present this drawable while setting a minimum duration in seconds before allowing this drawable to appear on the display.
+ @param duration Duration in seconds before this drawable is allowed to appear on the display
  */
 - (void)presentAfterMinimumDuration:(CFTimeInterval)duration NS_AVAILABLE_IOS(10_3);
 
@@ -42,7 +42,7 @@
  @method addPresentedHandler
  @abstract Add a block to be called when this drawable is presented on screen.
  */
-- (void)addPresentedHandler:(CAMetalDrawablePresentedHandler)block NS_AVAILABLE_IOS(10_3);
+- (void)addPresentedHandler:(MTLDrawablePresentedHandler)block NS_AVAILABLE_IOS(10_3);
 
 /*!
  @property presentedTime

```