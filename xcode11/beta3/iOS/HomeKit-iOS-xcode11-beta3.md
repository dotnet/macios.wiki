#HomeKit.framework
https://github.com/xamarin/xamarin-macios/pull/6710

``` diff
diff -ruN /tmp/92554-22398/HomeKit.framework/Headers/HMActionSet.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h
--- /tmp/92554-22398/HomeKit.framework/Headers/HMActionSet.h	2019-07-02 15:15:22.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h	2019-06-28 06:31:31.000000000 -0400
@@ -13,6 +13,9 @@
 @class HMAction;
 @class HMCharacteristic;
 
+
+typedef NSString * HMActionSetType NS_STRING_ENUM;
+
 /*!
  * @brief This class represents a collection of action objects that can be executed. 
  *        The order of execution of these actions is undefined.
@@ -42,7 +45,7 @@
  *        Builtin action sets cannot be removed from the home. trigger-owned action sets cannot
  *        be executed, renamed or associated with another trigger.
  */
-@property(readonly, copy, nonatomic) NSString *actionSetType API_AVAILABLE(ios(9.0));
+@property(readonly, copy, nonatomic) HMActionSetType actionSetType API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief A unique identifier for the action set.
@@ -89,8 +92,6 @@
 
 @end
 
-typedef NSString * HMActionSetType NS_STRING_ENUM;
-
 /*!
  * @brief Builtin action set type for WakeUp.
  */
diff -ruN /tmp/92554-22398/HomeKit.framework/Headers/HMAddAccessoryRequest.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h
--- /tmp/92554-22398/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2019-07-02 15:15:22.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2019-06-28 09:41:42.000000000 -0400
@@ -11,6 +11,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class HMAccessory;
+@class HMAccessoryCategory;
 @class HMAccessoryOwnershipToken;
 @class HMAccessorySetupPayload;
 @class HMHome;
@@ -29,6 +30,11 @@
 @property (nonatomic, readonly) NSString *accessoryName;
 
 /*!
+ * @brief The category of the accessory to be added.
+ */
+@property (nonatomic, strong, readonly) HMAccessoryCategory *accessoryCategory;
+
+/*!
  * @brief Indication if the setup URL needs to be updated in this payload. If this is YES, you must use payloadWithURL:ownershipToken: to create your HMAccessorySetupPayload.
  */
 @property (nonatomic, assign, readonly) BOOL requiresSetupPayloadURL;
diff -ruN /tmp/92554-22398/HomeKit.framework/Headers/HMError.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h
--- /tmp/92554-22398/HomeKit.framework/Headers/HMError.h	2019-07-02 15:15:21.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2019-06-28 06:31:31.000000000 -0400
@@ -115,6 +115,7 @@
     HMErrorCodeObjectWithSimilarNameExists             API_AVAILABLE(ios(12.0)) = 95,
     HMErrorCodeOwnershipFailure                        API_AVAILABLE(ios(13.0)) = 96,
     HMErrorCodeMaximumAccessoriesOfTypeInHome          API_AVAILABLE(ios(13.0)) = 97,
+    HMErrorCodeWiFiCredentialGenerationFailed          API_AVAILABLE(ios(13.0)) = 98,
 } API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/92554-22398/HomeKit.framework/Headers/HMHomeManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h
--- /tmp/92554-22398/HomeKit.framework/Headers/HMHomeManager.h	2019-07-02 15:15:23.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h	2019-06-28 06:31:32.000000000 -0400
@@ -16,70 +16,90 @@
 @protocol HMHomeManagerDelegate;
 
 /*!
- * @brief Manages collection of one or more homes.
+ *  @abstract   The home data authorization status of the client process.
  *
- * @discussion This class is responsible for managing a collection of homes. 
+ *  @constant   HMHomeManagerAuthorizationStatusDetermined  Indicates the user has not yet made a choice regarding the access of the application.
+ *  @constant   HMHomeManagerAuthorizationStatusRestricted      Access to home data is currently restricted by the system.
+ *  @constant   HMHomeManagerAuthorizationStatusAuthorized      The application is authorized to access home data.
+ */
+typedef NS_OPTIONS( NSUInteger, HMHomeManagerAuthorizationStatus )
+{
+    HMHomeManagerAuthorizationStatusDetermined  = (1 << 0),
+    HMHomeManagerAuthorizationStatusRestricted  = (1 << 1),
+    HMHomeManagerAuthorizationStatusAuthorized  = (1 << 2),
+} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+
+/*!
+ *  @abstract   Manages collection of one or more homes.
+ *
+ *  @discussion This class is responsible for managing a collection of homes.
  */
 HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
 @interface HMHomeManager : NSObject
 
 /*!
- * @brief Delegate that receives updates on the collection of homes.
+ *  @abstract   Delegate that receives updates on the collection of homes.
  */
-@property(weak, nonatomic, nullable) id<HMHomeManagerDelegate> delegate;
+@property (weak, nonatomic, nullable) id<HMHomeManagerDelegate> delegate;
 
 /*!
- * @brief The primary home for this collection.
+ *  @abstract   The current authorization status of the application.
+ *  @discussion The authorization is managed by the system, there is no need to explicitly request authorization.
  */
-@property(readonly, strong, nonatomic, nullable) HMHome *primaryHome;
+@property (readonly) HMHomeManagerAuthorizationStatus authorizationStatus API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Array of HMHome objects that represents the homes associated with the home manager.
+ *  @abstract   The primary home for this collection.
+ */
+@property (readonly, strong, nonatomic, nullable) HMHome *primaryHome;
+
+/*!
+ *  @abstract   Array of HMHome objects that represents the homes associated with the home manager.
  *
- * @discussion When a new home manager is created, this array is inialized as an empty array. It is
- *             not guaranteed to be filled with the list of homes, represented as HMHome objects,
- *             until the homeManagerDidUpdateHomes: delegate method has been invoked.
+ *  @discussion When a new home manager is created, this array is inialized as an empty array. It is
+ *              not guaranteed to be filled with the list of homes, represented as HMHome objects,
+ *              until the homeManagerDidUpdateHomes: delegate method has been invoked.
  */
-@property(readonly, copy, nonatomic) NSArray<HMHome *> *homes;
+@property (readonly, copy, nonatomic) NSArray<HMHome *> *homes;
 
 /*!
- * @brief This method is used to change the primary home.
+ *  @abstract   This method is used to change the primary home.
  *
- * @param home New primary home.
+ *  @param      home        New primary home.
  *
- * @param completion Block that is invoked once the request is processed. 
- *                   The NSError provides more information on the status of the request, error
- *                   will be nil on success.
+ *  @param      completion  Block that is invoked once the request is processed.
+ *                          The NSError provides more information on the status of the request, error
+ *                          will be nil on success.
  */
 - (void)updatePrimaryHome:(HMHome *)home completionHandler:(void (^)(NSError * __nullable error))completion API_UNAVAILABLE(watchos, tvos);
 
 /*!
- * @brief Adds a new home to the collection.
+ *  @abstract   Adds a new home to the collection.
  *
- * @param homeName Name of the  home to create and add to the collection.
+ *  @param      homeName    Name of the  home to create and add to the collection.
  *
- * @param completion Block that is invoked once the request is processed. 
- *                   The NSError provides more information on the status of the request, error
- *                   will be nil on success.
+ *  @param      completion  Block that is invoked once the request is processed.
+ *                          The NSError provides more information on the status of the request, error
+ *                          will be nil on success.
  *
  */
 - (void)addHomeWithName:(NSString *)homeName completionHandler:(void (^)(HMHome * __nullable home, NSError * __nullable error))completion API_UNAVAILABLE(watchos, tvos);
 
 /*!
- * @brief Removes an existing home from the collection.
+ *  @abstract   Removes an existing home from the collection.
  *
- * @param home Home object that needs to be removed from the collection.
+ *  @param      home        Home object that needs to be removed from the collection.
  *
- * @param completion Block that is invoked once the request is processed. 
- *                   The NSError provides more information on the status of the request, error
- *                   will be nil on success.
+ *  @param      completion  Block that is invoked once the request is processed.
+ *                          The NSError provides more information on the status of the request, error
+ *                          will be nil on success.
  */
 - (void)removeHome:(HMHome *)home completionHandler:(void (^)(NSError * __nullable error))completion API_UNAVAILABLE(watchos, tvos);
 
 @end
 
 /*!
- * @brief This delegate receives updates on homes being managed via the home manager.
+ *  @abstract   This delegate receives updates on homes being managed via the home manager.
  */
 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
 @protocol HMHomeManagerDelegate <NSObject>
@@ -87,48 +107,56 @@
 @optional
 
 /*!
- * @brief Informs the delegate when homes configured by the user have been detected by the system.
+ *  @abstract   Informs the delegate a change in authorization status has occurred.
+ *
+ *  @param      manager     Sender of this message.
+ *  @param      status      The updated authorization status.
+ */
+- (void)homeManager:(HMHomeManager *)manager didUpdateAuthorizationStatus:(HMHomeManagerAuthorizationStatus)status API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+
+/*!
+ *  @abstract   Informs the delegate when homes configured by the user have been detected by the system.
  *
- * @discussion This delegate method is also invoked to inform an application of significant changes
- *             to the home configuration. Applications should use this as a cue to invalidate their
- *             current references to HomeKit objects and refresh their views with the new list of homes.
+ *  @discussion This delegate method is also invoked to inform an application of significant changes
+ *              to the home configuration. Applications should use this as a cue to invalidate their
+ *              current references to HomeKit objects and refresh their views with the new list of homes.
  *
- * @param manager Sender of this message.
+ *  @param      manager     Sender of this message.
  */
 - (void)homeManagerDidUpdateHomes:(HMHomeManager *)manager;
 
 /*!
- * @brief Informs the delegate when the primary home is modified.
+ *  @abstract   Informs the delegate when the primary home is modified.
  *
- * @param manager Sender of this message.
+ *  @param      manager     Sender of this message.
  */
 - (void)homeManagerDidUpdatePrimaryHome:(HMHomeManager *)manager;
 
 /*!
- * @brief Informs the delegate when a new home is added.
+ *  @abstract   Informs the delegate when a new home is added.
  *
- * @param manager Sender of this message.
+ *  @param      manager     Sender of this message.
  *
- * @param home New home that was added.
+ *  @param      home        New home that was added.
  */
 - (void)homeManager:(HMHomeManager *)manager didAddHome:(HMHome *)home;
 
 /*!
- * @brief Informs the delegate when an existing home is removed.
+ *  @abstract   Informs the delegate when an existing home is removed.
  *
- * @param manager Sender of this message.
+ *  @param      manager     Sender of this message.
  *
- * @param home Home that was removed.
+ *  @param      home        Home that was removed.
  */
 - (void)homeManager:(HMHomeManager *)manager didRemoveHome:(HMHome *)home;
 
 /*!
- * @brief Informs the delegate an accessory needs to be added to the home by using one of the
+ *  @abstract   Informs the delegate an accessory needs to be added to the home by using one of the
  *        HMAccessorySetupPayload factory methods on the request parameter.
  *
- * @param manager Sender of this message.
+ *  @param      manager     Sender of this message.
  *
- * @param request Information for the add accessory request.
+ *  @param      request     Information for the add accessory request.
  */
 - (void)homeManager:(HMHomeManager *)manager didReceiveAddAccessoryRequest:(HMAddAccessoryRequest *)request API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos) NS_SWIFT_NAME(homeManager(_:didReceiveAddAccessoryRequest:));
 
diff -ruN /tmp/92554-22398/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h
--- /tmp/92554-22398/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h	2019-06-28 09:41:42.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  HMNetworkConfigurationProfile.h
+//  HomeKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <HomeKit/HMAccessoryProfile.h>
+#import <HomeKit/HMDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol HMNetworkConfigurationProfileDelegate;
+
+HM_EXTERN API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos)
+@interface HMNetworkConfigurationProfile : HMAccessoryProfile
+
+/*!
+ *  @abstract   The delegate of the receiver.
+ */
+@property (nonatomic, weak) id<HMNetworkConfigurationProfileDelegate> delegate;
+
+/*!
+ *  @abstract   Indicates if the associated accessory's access to the network is restricted.
+ */
+@property (nonatomic, readonly, assign, getter=isNetworkAccessRestricted) BOOL networkAccessRestricted;
+
+@end
+
+API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos)
+@protocol HMNetworkConfigurationProfileDelegate <NSObject>
+
+@optional
+
+/*!
+ * @brief Informs the delegate that the network access mode has updated.
+ *
+ * @param profile Sender of the message.
+ */
+- (void)profileDidUpdateNetworkAccessMode:(HMNetworkConfigurationProfile *)profile;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/92554-22398/HomeKit.framework/Headers/HomeKit.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes
--- /tmp/92554-22398/HomeKit.framework/Headers/HomeKit.apinotes	2019-06-10 01:01:25.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes	2019-06-28 02:15:26.000000000 -0400
@@ -69,10 +69,10 @@
     MethodKind: Instance
 - Name: HMAddAccessoryRequest
   Methods:
-  - Selector: 'makePayloadWithOwnershipToken:'
+  - Selector: 'payloadWithOwnershipToken:'
     SwiftName: 'makePayload(ownershipToken:)'
     MethodKind: Instance
-  - Selector: 'makePayloadWithURL:ownershipToken:'
+  - Selector: 'payloadWithURL:ownershipToken:'
     SwiftName: 'makePayload(url:ownershipToken:)'
     MethodKind: Instance
 Tags:
diff -ruN /tmp/92554-22398/HomeKit.framework/Headers/HomeKit.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h
--- /tmp/92554-22398/HomeKit.framework/Headers/HomeKit.h	2019-07-02 15:15:22.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2019-06-28 09:41:41.000000000 -0400
@@ -45,6 +45,7 @@
 #import <HomeKit/HMPresenceEventDefines.h>
 #import <HomeKit/HMAccessorySetupPayload.h>
 #import <HomeKit/HMAddAccessoryRequest.h>
+#import <HomeKit/HMNetworkConfigurationProfile.h>
 
 #import <HomeKit/HMCameraView.h>
 

```