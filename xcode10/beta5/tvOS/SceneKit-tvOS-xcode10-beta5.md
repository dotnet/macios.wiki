#SceneKit.framework
https://github.com/xamarin/xamarin-macios/pull/4541

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsBody.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsBody.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsBody.h	2018-07-12 05:48:49.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsBody.h	2018-07-21 20:00:11.000000000 -0400
@@ -136,12 +136,11 @@
 // Specifies an offset for the center of mass of the body. Defaults to (0,0,0).
 @property(nonatomic) SCNVector3 centerOfMassOffset API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
 
-
 // Linear velocity threshold under which the body may be considered resting. Defaults to 0.1.
-@property (nonatomic) CGFloat linearSleepingThreshold API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
+@property (nonatomic) CGFloat linearRestingThreshold API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
 
 // Angular velocity threshold under which the body may be considered resting. Defaults to 0.1.
-@property (nonatomic) CGFloat angularSleepingThreshold API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
+@property (nonatomic) CGFloat angularRestingThreshold API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
 
 
 @end
```