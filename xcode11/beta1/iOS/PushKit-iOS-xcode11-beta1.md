#PushKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushCredentials.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushCredentials.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushCredentials.h	2018-10-19 17:06:06.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushCredentials.h	2019-06-01 16:44:16.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(8_0)
+API_AVAILABLE(macos(10.15), uikitformac(13.0), ios(8.0), watchos(6.0), tvos(13.0))
 @interface PKPushCredentials : NSObject
 
 @property (readonly,copy) PKPushType type;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushPayload.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushPayload.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushPayload.h	2018-10-19 17:06:06.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushPayload.h	2019-06-01 16:44:16.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(8_0)
+API_AVAILABLE(macos(10.15), uikitformac(13.0), ios(8.0), watchos(6.0), tvos(13.0))
 @interface PKPushPayload : NSObject
 
 @property (readonly,copy) PKPushType type;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h	2018-10-19 17:06:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PushKit.framework/Headers/PKPushRegistry.h	2019-05-31 04:00:45.000000000 -0400
@@ -13,9 +13,9 @@
 /* PKPushType constants can be used to register for a PKPushType-specific push token or to identify received push
    notifications.
  */
-PK_EXPORT PKPushType const PKPushTypeVoIP NS_AVAILABLE_IOS(8_0);
-PK_EXPORT PKPushType const PKPushTypeComplication NS_AVAILABLE_IOS(9_0);
-PK_EXPORT PKPushType const PKPushTypeFileProvider NS_AVAILABLE_IOS(11_0);
+PK_EXPORT PKPushType const PKPushTypeVoIP API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, uikitformac, watchos, tvos);
+PK_EXPORT PKPushType const PKPushTypeComplication API_AVAILABLE(watchos(6.0)) API_DEPRECATED("Complication pushes are supported directly on watchOS now, so this should no longer be used on iOS.", ios(9.0, 13.0))  API_UNAVAILABLE(macos, uikitformac, tvos);
+PK_EXPORT PKPushType const PKPushTypeFileProvider API_AVAILABLE(macos(10.15), ios(11.0), uikitformac(13.0)) API_UNAVAILABLE(watchos, tvos);
 
 @protocol PKPushRegistryDelegate;
 @class PKPushCredentials, PKPushPayload;
@@ -25,7 +25,7 @@
  @abstract      An instance of this class can be used to register for 3rd party notifications. The supported push
                 notification types are listed above as PKPushType constants.
  */
-NS_CLASS_AVAILABLE_IOS(8_0)
+API_AVAILABLE(macos(10.15), uikitformac(13.0), ios(8.0), watchos(6.0), tvos(13.0))
 @interface PKPushRegistry : NSObject
 
 /*!
@@ -102,7 +102,7 @@
  @param         type
                 This is a PKPushType constant which is present in [registry desiredPushTypes].
  */
-- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type NS_DEPRECATED_IOS(8_0, 11_0);
+- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type API_DEPRECATED_WITH_REPLACEMENT("-pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type withCompletionHandler:(void(^)(void))completion", ios(8.0, 11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  @method        pushRegistry:didReceiveIncomingPushWithPayload:forType:withCompletionHandler:
@@ -116,7 +116,7 @@
  @param         completion
                 This completion handler should be called to signify the completion of payload processing.
  */
-- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type withCompletionHandler:(void(^)(void))completion NS_AVAILABLE_IOS(11_0);
+- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type withCompletionHandler:(void(^)(void))completion API_AVAILABLE(macos(10.15), uikitformac(13.0), ios(11.0), watchos(6.0), tvos(13.0));
 
 /*!
  @method        pushRegistry:didInvalidatePushTokenForType:

```