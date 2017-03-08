#Metal.framework

``` diff
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2017-02-09 21:01:20.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2017-02-22 01:40:11.000000000 -0500
@@ -153,13 +153,15 @@
 /*!
  @method presentDrawable:
  @abstract Add a drawable present that will be invoked when this command buffer has been scheduled for execution.
+ @discussion The submission thread will be lock stepped with present call been serviced by window server
  */
 - (void)presentDrawable:(id <MTLDrawable>)drawable;
 
 /*!
  @method presentDrawable:atTime:
  @abstract Add a drawable present for a specific host time that will be invoked when this command buffer has been scheduled for execution.
- */
+ @discussion The submission thread will be lock stepped with present call been serviced by window server
+*/
 - (void)presentDrawable:(id <MTLDrawable>)drawable atTime:(CFTimeInterval)presentationTime;
 
 /*!
@@ -168,6 +170,7 @@
  @param drawable The drawable to be presented
  @param duration The minimum time that previous frame should be displayed. The time is double preceision floating point in the unit of seconds.
  @discussion The difference of this API versus presentDrawable:atTime is that this API defers calculation of the presentation time until the previous frame's actual presentation time is known, thus to be able to maintain a more consistent and stable frame time. This also provides an easy way to set frame rate.
+    The submission thread will be lock stepped with present call been serviced by window server 
  */
 - (void)presentDrawable:(id <MTLDrawable>)drawable afterMinimumDuration:(CFTimeInterval)duration;
 

```