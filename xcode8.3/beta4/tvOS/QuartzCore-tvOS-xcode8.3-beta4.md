#QuartzCore.framework

``` diff
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2017-02-13 00:43:37.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2017-02-23 01:51:55.000000000 -0500
@@ -70,12 +70,11 @@
 @property(nonatomic) NSInteger frameInterval
   CA_AVAILABLE_BUT_DEPRECATED_IOS (3.1, 10.0, 9.0, 10.0, 2.0, 3.0, "use preferredFramesPerSecond");
 
-/* Defines the desired callback rate in frames per second for this display link.
- * A value of 60 would indicate a preference for 60 callbacks per second.
- *
- * The default value is zero, which means the display link will fire at the
- * native cadence of the display hardware. CoreAnimation will make the best
- * attempt at issuing callbacks at the requested rate. */
+/* Defines the desired callback rate in frames-per-second for this
+ * display link. The default value is 60. If set to zero, the
+ * display link will fire at the native cadence of the display hardware.
+ * The display link will make a best-effort attempt at issuing callbacks
+ * at the requested rate. */
 
 @property(nonatomic) NSInteger preferredFramesPerSecond CA_AVAILABLE_IOS_STARTING(10.0, 10.0, 3.0);
 

```