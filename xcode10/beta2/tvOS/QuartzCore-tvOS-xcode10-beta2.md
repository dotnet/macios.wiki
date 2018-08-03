#QuartzCore.framework
https://github.com/xamarin/xamarin-macios/pull/4571

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2018-05-31 04:40:40.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2018-06-14 00:57:18.000000000 -0400
@@ -251,11 +251,11 @@
 - (void)insertSublayer:(CALayer *)layer below:(nullable CALayer *)sibling;
 - (void)insertSublayer:(CALayer *)layer above:(nullable CALayer *)sibling;
 
-/* Remove 'layer' from the sublayers array of the receiver and insert
- * 'layer2' if non-nil in its position. If the superlayer of 'layer'
+/* Remove 'oldLayer' from the sublayers array of the receiver and insert
+ * 'newLayer' if non-nil in its position. If the superlayer of 'oldLayer'
  * is not the receiver, the behavior is undefined. */
 
-- (void)replaceSublayer:(CALayer *)layer with:(CALayer *)layer2;
+- (void)replaceSublayer:(CALayer *)oldLayer with:(CALayer *)newLayer;
 
 /* A transform applied to each member of the `sublayers' array while
  * rendering its contents into the receiver's output. Typically used as

```