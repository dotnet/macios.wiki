#LocalAuthentication.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-05-20 22:33:33.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2017-06-14 00:26:03.000000000 -0400
@@ -242,18 +242,6 @@
                         reply:(void(^)(BOOL success, NSError * __nullable error))reply
                         NS_AVAILABLE(10_11, 9_0) __WATCHOS_AVAILABLE(3.0) __TVOS_UNAVAILABLE;
 
-/// Executes the specified block in the given queue. Internal components that can take advantage of the
-/// LAContext (e.g. Keychain or SecKeys) will get access to it while the block is being executed.
-///
-/// @discussion The block is executed asynchronously.
-///
-/// @param block A block to be executed.
-///
-/// @param queue A queue to be used for the execution of the block.
-- (void)withCurrentContextExecute:(void(^)())block
-                            queue:(dispatch_queue_t)queue
-                            API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
-
 /// Fallback button title.
 /// @discussion Allows fallback button title customization. A default title "Enter Password" is used when
 ///             this property is left nil. If set to empty string, the button will be hidden.

```