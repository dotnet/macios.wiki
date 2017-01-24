#QuartzCore.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2016-11-09 00:13:34.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2017-01-13 22:36:27.000000000 -0500
@@ -65,13 +65,13 @@
  * link will fire for every display frame. Setting the interval to two
  * will cause the display link to fire every other display frame, and
  * so on. The behavior when using values less than one is undefined.
- * DEPRECATED - use preferredFrameRate. */
+ * DEPRECATED - use preferredFramesPerSecond. */
 
 @property(nonatomic) NSInteger frameInterval
   CA_AVAILABLE_BUT_DEPRECATED_IOS (3.1, 10.0, 9.0, 10.0, 2.0, 3.0, "use preferredFramesPerSecond");
 
 /* Defines the desired callback rate in frames per second for this display link.
- * A value of 100.0 would result in 100 callbacks per second.
+ * A value of 60 would indicate a preference for 60 callbacks per second.
  *
  * Default value is zero, which means the display link will fire at the native
  * cadence of the display hardware. CoreAnimation will make the best attempt

```