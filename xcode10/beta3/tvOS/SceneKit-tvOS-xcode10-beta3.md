#SceneKit.framework
https://github.com/xamarin/xamarin-macios/pull/4403

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h	2018-06-14 08:49:42.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h	2018-06-29 12:41:51.000000000 -0400
@@ -63,7 +63,9 @@
 @property(nonatomic) NSTimeInterval timeStep;
 
 //A delegate that is called when two physic bodies come in contact with each other.
-@property(atomic, assign, nullable) id <SCNPhysicsContactDelegate> contactDelegate;
+//On iOS 11 or lower the property is unsafe_unretained and it's the responsibility of the client to set it to nil before deallocating the delegate.
+//Starting in iOS12, the property is weak
+@property(atomic, weak, nullable) id <SCNPhysicsContactDelegate> contactDelegate;
 
 //Behaviors management
 - (void)addBehavior:(SCNPhysicsBehavior *)behavior;
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h	2018-06-14 05:00:04.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h	2018-06-29 12:41:51.000000000 -0400
@@ -94,7 +94,7 @@
  @property delegate
  @abstract Specifies the renderer delegate.
  */
-@property(nonatomic, assign, nullable) id <SCNSceneRendererDelegate> delegate;
+@property(nonatomic, weak, nullable) id <SCNSceneRendererDelegate> delegate;
 
 /*!
  @method hitTest:options:
```