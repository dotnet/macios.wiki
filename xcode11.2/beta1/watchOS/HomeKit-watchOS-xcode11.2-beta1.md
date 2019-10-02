#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2019-09-11 21:46:18.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2019-09-26 05:50:39.000000000 -0400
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
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2019-09-11 21:46:18.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2019-09-26 05:50:39.000000000 -0400
@@ -13,4 +13,7 @@
 #endif
 #endif
 
-typedef void (^HMErrorBlock)(NSError * _Nullable error);
+/*!
+ * @brief A generic handler for callbacks containing a single error parameter.
+ */
+typedef void (^HMErrorBlock)(NSError * _Nullable error) API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h	2019-08-13 03:25:54.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h	2019-09-27 13:37:01.000000000 -0400
@@ -181,6 +181,11 @@
  */
 - (void)addAndSetupAccessoriesWithPayload:(HMAccessorySetupPayload *)payload completionHandler:(void (^)(NSArray<HMAccessory *>* __nullable accessories, NSError * __nullable error))completion API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(watchos, tvos);
 
+/*!
+ * @brief True if this home supports all of the requirements for adding a network router.
+ */
+@property (readonly, assign, nonatomic) BOOL supportsAddingNetworkRouter API_AVAILABLE(ios(13.2), watchos(6.1), tvos(13.2)) API_UNAVAILABLE(macos);
+
 @end
 
 
@@ -745,6 +750,16 @@
  */
 - (void)home:(HMHome *)home didUpdateHomeHubState:(HMHomeHubState)homeHubState API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
 
+/*!
+ * @brief Informs the delegate when the supported features of this home changes.
+ *
+ * The supported features covered by this are currently:
+ *   - supportsAddingNetworkRouter
+ *
+ * @param home Sender of the message.
+ */
+- (void)homeDidUpdateSupportedFeatures:(HMHome *)home API_AVAILABLE(ios(13.2), watchos(6.1), tvos(13.2)) API_UNAVAILABLE(macos);
+
 @end
 
 /*!

```