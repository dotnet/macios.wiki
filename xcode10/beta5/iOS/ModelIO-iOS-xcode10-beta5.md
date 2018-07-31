#ModelIO.framework
https://github.com/xamarin/xamarin-macios/pull/4536

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h	2018-07-12 05:48:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAnimation.h	2018-07-28 01:15:51.000000000 -0400
@@ -17,8 +17,13 @@
 @interface MDLSkeleton : MDLObject<NSCopying>
 
 @property (nonatomic, readonly) NSArray<NSString *> *jointPaths;
+
+ // world space bind transforms
 @property (nonatomic, readonly) MDLMatrix4x4Array *jointBindTransforms;
 
+ // local space default transforms, used for joints not animated in a MDLPackedJointAnimation
+@property (nonatomic, readonly) MDLMatrix4x4Array *jointRestTransforms;
+
 -(instancetype) initWithName:(NSString *)name
                   jointPaths:(NSArray<NSString *> *)jointPaths;
 @end

```