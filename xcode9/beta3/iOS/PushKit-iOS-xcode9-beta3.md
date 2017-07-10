#PushKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h	2017-06-09 20:20:12.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h	2017-06-27 19:06:07.000000000 -0400
@@ -82,12 +82,12 @@
                 PKPushType.
  @param         registry
                 The PKPushRegistry instance responsible for the delegate callback.
- @param         credentials
+ @param         pushCredentials
                 The push credentials that can be used to send pushes to the device for the specified PKPushType.
  @param         type
                 This is a PKPushType constant which is present in [registry desiredPushTypes].
  */
-- (void)pushRegistry:(PKPushRegistry *)registry didUpdatePushCredentials:(PKPushCredentials *)credentials forType:(PKPushType)type;
+- (void)pushRegistry:(PKPushRegistry *)registry didUpdatePushCredentials:(PKPushCredentials *)pushCredentials forType:(PKPushType)type;
 
 
 @optional
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PushKit.apinotes /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PushKit.apinotes
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PushKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PushKit.apinotes	2017-06-27 18:41:58.000000000 -0400
@@ -0,0 +1,43 @@
+---
+Name: PushKit
+Protocols:
+- Name: PKPushRegistryDelegate
+  Methods:
+  - Selector: 'pushRegistry:didUpdatePushCredentials:forType:'
+    MethodKind: Instance
+    SwiftName: 'pushRegistry(_:didUpdate:for:)'
+  - Selector: 'pushRegistry:didReceiveIncomingPushWithPayload:forType:'
+    MethodKind: Instance
+    SwiftName: 'pushRegistry(_:didReceiveIncomingPushWith:for:)'
+  - Selector: 'pushRegistry:didReceiveIncomingPushWithPayload:forType:withCompletionHandler:'
+    MethodKind: Instance
+    SwiftName: 'pushRegistry(_:didReceiveIncomingPushWith:for:completion:)'
+  - Selector: 'pushRegistry:didInvalidatePushTokenForType:'
+    MethodKind: Instance
+    SwiftName: 'pushRegistry(_:didInvalidatePushTokenFor:)'
+Classes:
+- Name: PKPushRegistry
+  Methods:
+  - Selector: 'pushTokenForType:'
+    MethodKind: Instance
+    SwiftName: 'pushToken(for:)'
+SwiftVersions:
+- Version: 3
+  Protocols:
+  - Name: PKPushRegistryDelegate
+    Methods:
+    - Selector: 'pushRegistry:didUpdatePushCredentials:forType:'
+      MethodKind: Instance
+      SwiftName: 'pushRegistry(_:didUpdate:forType:)'
+    - Selector: 'pushRegistry:didReceiveIncomingPushWithPayload:forType:'
+      MethodKind: Instance
+      SwiftName: 'pushRegistry(_:didReceiveIncomingPushWith:forType:)'
+    - Selector: 'pushRegistry:didInvalidatePushTokenForType:'
+      MethodKind: Instance
+      SwiftName: 'pushRegistry(_:didInvalidatePushTokenForType:)'
+  Classes:
+  - Name: PKPushRegistry
+    Methods:
+    - Selector: 'pushTokenForType:'
+      MethodKind: Instance
+      SwiftName: 'pushToken(forType:)'

```