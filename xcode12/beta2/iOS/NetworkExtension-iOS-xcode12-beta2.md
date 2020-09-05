#NetworkExtension.framework
https://github.com/xamarin/xamarin-macios/pull/9585

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h	2020-06-09 03:22:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h	2020-07-01 15:12:27.000000000 -0400
@@ -111,16 +111,6 @@
 - (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
- * @method sendMessageToProvider:message:completionHandler
- * @discussion This method allows the containing app to send a message to its provider when the user needs to perform an outgoing communication. Calling this method leads to
- * calling handleMessage method of the provider.
- * @param message A dictionary containing key-value pairs, where the data type of values must be one of the data types supported by property list.
- * @param completionHandler A block that will be called after provider calls completion handler passed to handleMessageFromAppWithOptions. A nil NSError object passed to the completion
- * handler indicates a successful operation, non-nil otherwise.
-*/
-- (void)sendMessageToProvider:(NSDictionary * _Nonnull)message completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_SWIFT_NAME(sendMessageToProvider(message:completionHandler:)) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
-
-/*!
  * @property localizedDescription
  * @discussion A string containing a description of the app push manager.
  */
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h	2020-06-18 10:43:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h	2020-07-01 15:13:54.000000000 -0400
@@ -48,15 +48,6 @@
 - (void)stopWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
- * @method handleMessage:message:completionHandler:
- * @discussion This function is called by the framework when containing application wants to perform an outgoing communication.
- * @param message NSDictionary object that was passed by containing application to the framework.
- * @param completionHandler A block that must be called when the provider has completed processing this message. It takes a parameters of type NSError.
- * A non-nil error indicates a failure in processing the message.
-*/
-- (void)handleMessage:(NSDictionary * _Nonnull)message completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
-
-/*!
  * @method reportIncomingCallWithUserInfo:userinfo:
  * @discussion This function is called by the provider when it determines incoming call on the conection.
  * @param userInfo A dictionary of custom information associated with the incoming call. This dictionary is passed to containg app as-is.

```