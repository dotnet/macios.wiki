#HomeKit.framework
https://github.com/xamarin/xamarin-macios/pull/6979

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2019-09-03 21:29:22.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2019-09-19 11:07:54.000000000 -0400
@@ -35,14 +35,15 @@
 @property (nonatomic, strong, readonly) HMAccessoryCategory *accessoryCategory;
 
 /*!
- * @brief Indication if the setup URL needs to be updated in this payload. If this is YES, you must use payloadWithURL:ownershipToken: to create your HMAccessorySetupPayload.
+ * @brief Indication if the setup URL needs to be updated for this request. If this is true,
+ *        payloadWithURL:ownershipToken: must be used to create the HMAccessorySetupPayload.
  */
 @property (nonatomic, assign, readonly) BOOL requiresSetupPayloadURL;
 
 /*!
- * @brief Indication if the ownership token needs to be updated in this payload. If this is YES, you may either use payloadWithOwnershipToken: or payloadWithURL:ownershipToken:.
+ * @brief Indication if the ownership token needs to be updated for this request.
  */
-@property (nonatomic, assign, readonly) BOOL requiresOwnershipToken;
+@property (nonatomic, assign, readonly) BOOL requiresOwnershipToken API_DEPRECATED("No longer supported", ios(13.0, 13.0));
 
 /*!
  * @brief Creates an accessory setup payload with ownership token
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2019-09-03 21:29:22.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2019-09-19 11:07:54.000000000 -0400
@@ -13,4 +13,7 @@
 #endif
 #endif
 
-typedef void (^HMErrorBlock)(NSError * _Nullable error);
+/*!
+ * @brief A generic handler for callbacks containing a single error parameter.
+ */
+typedef void (^HMErrorBlock)(NSError * _Nullable error) API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);

```