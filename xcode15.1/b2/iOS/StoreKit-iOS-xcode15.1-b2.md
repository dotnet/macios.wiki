#StoreKit.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayTransitionContext.h /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayTransitionContext.h
--- /Applications/Xcode_15.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayTransitionContext.h	2023-08-10 04:32:45
+++ /Applications/Xcode_15.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayTransitionContext.h	2023-10-16 03:15:14
@@ -21,11 +21,11 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /// Adds an animation that will be synchronized with an overlay's presentation/dismissal.
-- (void)addAnimationBlock:(void (^)(void))block NS_SWIFT_NAME(addAnimation(_:));
+- (void)addAnimationBlock:(void (^)(void))block NS_SWIFT_NAME(addAnimation(_:)) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos,watchos,visionos) __TVOS_PROHIBITED;
 
-@property (nonatomic, readonly) CGRect startFrame;
+@property (nonatomic, readonly) CGRect startFrame API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos,watchos,visionos) __TVOS_PROHIBITED;
 
-@property (nonatomic, readonly) CGRect endFrame;
+@property (nonatomic, readonly) CGRect endFrame API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos,watchos,visionos) __TVOS_PROHIBITED;
 
 @end
 

```