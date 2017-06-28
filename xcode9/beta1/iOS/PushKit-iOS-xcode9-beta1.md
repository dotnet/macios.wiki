# PushKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h	2016-09-23 20:28:33.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h	2017-05-19 22:53:03.000000000 -0400
@@ -15,6 +15,7 @@
  */
 PK_EXPORT PKPushType const PKPushTypeVoIP NS_AVAILABLE_IOS(8_0);
 PK_EXPORT PKPushType const PKPushTypeComplication NS_AVAILABLE_IOS(9_0);
+PK_EXPORT PKPushType const PKPushTypeFileProvider NS_AVAILABLE_IOS(11_0);
 
 @protocol PKPushRegistryDelegate;
 @class PKPushCredentials, PKPushPayload;
@@ -88,6 +89,9 @@
  */
 - (void)pushRegistry:(PKPushRegistry *)registry didUpdatePushCredentials:(PKPushCredentials *)credentials forType:(PKPushType)type;
 
+
+@optional
+
 /*!
  @method        pushRegistry:didReceiveIncomingPushWithPayload:forType:
  @abstract      This method is invoked when a push notification has been received for the specified PKPushType.
@@ -98,10 +102,21 @@
  @param         type
                 This is a PKPushType constant which is present in [registry desiredPushTypes].
  */
-- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type;
-
+- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type NS_DEPRECATED_IOS(8_0, 11_0);
 
-@optional
+/*!
+ @method        pushRegistry:didReceiveIncomingPushWithPayload:forType:withCompletionHandler:
+ @abstract      This method is invoked when a push notification has been received for the specified PKPushType.
+ @param         registry
+                The PKPushRegistry instance responsible for the delegate callback.
+ @param         payload
+                The push payload sent by a developer via APNS server API.
+ @param         type
+                This is a PKPushType constant which is present in [registry desiredPushTypes].
+ @param         completion
+                This completion handler should be called to signify the completion of payload processing.
+ */
+- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type withCompletionHandler:(void(^)(void))completion NS_AVAILABLE_IOS(11_0);
 
 /*!
  @method        pushRegistry:didInvalidatePushTokenForType:

```