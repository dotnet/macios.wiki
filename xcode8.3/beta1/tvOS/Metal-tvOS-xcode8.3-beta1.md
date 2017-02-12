#Metal.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2016-09-23 20:28:30.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2017-01-17 03:12:56.000000000 -0500
@@ -118,6 +118,20 @@
  */
 @property (nullable, copy, atomic) NSString *label;
 
+@property (readonly) CFTimeInterval kernelStartTime NS_AVAILABLE_IOS(10_3);
+@property (readonly) CFTimeInterval kernelEndTime NS_AVAILABLE_IOS(10_3);
+
+/*!
+ @property GPUStartTime
+ @abstract The host time in seconds that GPU starts exeucting this command buffer. Returns zero if it has not started. This usually can be called in command buffer completion handler.
+ */
+@property (readonly) CFTimeInterval GPUStartTime NS_AVAILABLE_IOS(10_3);
+/*!
+ @property GPUEndTime
+ @abstract The host time in seconds that GPU finishes exeucting this command buffer. Returns zero if CPU has not received completion notification. This usually can be called in command buffer completion handler.
+ */
+@property (readonly) CFTimeInterval GPUEndTime NS_AVAILABLE_IOS(10_3);
+
 /*!
  @method enqueue
  @abstract Append this command buffer to the end of its MTLCommandQueue.
@@ -148,6 +162,14 @@
  */
 - (void)presentDrawable:(id <MTLDrawable>)drawable atTime:(CFTimeInterval)presentationTime;
 
+/*!
+ @method presentDrawable:afterMinimumDuration:
+ @abstract Add a drawable present for a specific host time that allows previous frame to be on screen for at least duration time.
+ @param drawable The drawable to be presented
+ @param duration The minimum time that previous frame should be displayed. The time is double preceision floating point in the unit of seconds.
+ @discussion The difference of this API versus presentDrawable:atTime is that this API defers calculation of the presentation time until the previous frame's actual presentation time is known, thus to be able to maintain a more consistent and stable frame time. This also provides an easy way to set frame rate.
+ */
+- (void)presentDrawable:(id <MTLDrawable>)drawable afterMinimumDuration:(CFTimeInterval)duration;
 
 /*!
  @method waitUntilScheduled
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2016-08-01 22:05:05.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDrawable.h	2017-01-17 03:12:57.000000000 -0500
@@ -9,7 +9,14 @@
 #import <Metal/MTLDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
+@protocol MTLDrawable;
 
+/*!
+ @typedef CAMetalDrawablePresentedHandler
+ @abstract The presented callback function protocol
+ @disucssion Be careful when you use delta between this presentedTime and previous frame's presentedTime to animate next frame. If the frame was presented using presentAfterMinimumDuration or presentAtTime, the presentedTime might includes delays to meet your specified present time. If you want to measure how much frame you can achieve, use GPUStartTime in the first command buffer of your frame rendering and GPUEndTime of your last frame rendering to calculate the frame interval.
+*/
+typedef void (^CAMetalDrawablePresentedHandler)(id<MTLDrawable>);
 
 /*!
  @protocol MTLDrawable
@@ -24,6 +31,32 @@
 /* Present this drawable at the given host time */
 - (void)presentAtTime:(CFTimeInterval)presentationTime;
 
+/*!
+ @method presentAfterMinimumDuration
+ @abstract Present this drawable to allow the previous frame presented for at least the given duration time.
+ @param duration The previous frame's duration time, in unit of seconds
+ */
+- (void)presentAfterMinimumDuration:(CFTimeInterval)duration NS_AVAILABLE_IOS(10_3);
+
+/*!
+ @method addPresentedHandler
+ @abstract Add a block to be called when this drawable is presented on screen.
+ */
+- (void)addPresentedHandler:(CAMetalDrawablePresentedHandler)block NS_AVAILABLE_IOS(10_3);
+
+/*!
+ @property presentedTime
+ @abstract The host time that this drawable was presented on screen.
+ @discussion Returns 0 if a frame has not been presented or has been skipped.
+ */
+@property(nonatomic, readonly) CFTimeInterval presentedTime NS_AVAILABLE_IOS(10_3);
+
+/*!
+ @property drawableID
+ @abstract The monotonically incremented ID for all MTLDrawable objects created from the same CAMetalLayer object.
+  @discussion The value starts from 0.
+*/
+@property (nonatomic, readonly) NSUInteger drawableID NS_AVAILABLE_IOS(10_3);
 
 @end
 NS_ASSUME_NONNULL_END

```