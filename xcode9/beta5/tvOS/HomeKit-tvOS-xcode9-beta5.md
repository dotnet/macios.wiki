#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h	2017-07-14 04:30:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h	2017-08-03 00:14:34.000000000 -0400
@@ -21,7 +21,7 @@
  *
  * @param duration The duration of time in seconds.
  *
- * @return Instance object representing the significant event.
+ * @return Instance object representing the duration event.
  */
 - (instancetype)initWithDuration:(NSTimeInterval)duration;
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h	2017-07-14 19:35:33.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h	2017-07-28 06:53:28.000000000 -0400
@@ -87,7 +87,7 @@
                       events:(NSArray<HMEvent *> *)events
                    endEvents:(nullable NSArray<HMEvent *> *)endEvents
                  recurrences:(nullable NSArray<NSDateComponents *> *)recurrences
-                   predicate:(nullable NSPredicate *)predicate NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+                   predicate:(nullable NSPredicate *)predicate API_AVAILABLE(ios(11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  * @brief The events associated with the trigger.
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h	2017-07-14 04:30:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h	2017-08-03 00:14:34.000000000 -0400
@@ -5,12 +5,12 @@
 
 #import <Foundation/Foundation.h>
 #import <HomeKit/HMEvent.h>
-#import <HomeKit/HMPresenceTypes.h>
+#import <HomeKit/HMPresenceEventDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
- * @brief This class is used to represent the presence of users or other entities in a home.
+ * @brief This class is used to represent the presence of users in a home.
  */
 API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
 @interface HMPresenceEvent : HMEvent <NSCopying, NSMutableCopying>
@@ -20,22 +20,29 @@
 /*!
  * @brief Creates a presence based event.
  *
- * @param presenceType The type of presence desired for the event.
+ * @param presenceEventType The event type desired for the event.
  *
- * @return Instance object representing the significant event.
+ * @param presenceUserType The user type whose presence will trigger the event.
+ *
+ * @return Instance object representing the presence event.
+ */
+- (instancetype)initWithPresenceEventType:(HMPresenceEventType)presenceEventType presenceUserType:(HMPresenceEventUserType)presenceUserType;
+
+/*!
+ * @brief presenceEventType The event type that will trigger the event.
  */
-- (instancetype)initWithPresenceType:(HMPresenceType)presenceType;
+@property(readonly, nonatomic) HMPresenceEventType presenceEventType;
 
 /*!
- * @brief presenceType The type of presence that will trigger the event.
+ * @brief presenceUserType The user type whose presence will trigger the event.
  */
-@property(readonly, copy, nonatomic) HMPresenceType presenceType;
+@property(readonly, nonatomic) HMPresenceEventUserType presenceUserType;
 
 @end
 
 
 /*!
- * @brief This class is used to represent the presence of users or other entities in a home.
+ * @brief This class is used to represent the presence of users in a home.
  */
 API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
 @interface HMMutablePresenceEvent : HMPresenceEvent
@@ -43,9 +50,14 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /*!
- * @brief presenceType The type of presence that will trigger the event.
+ * @brief presenceEventType The event type that will trigger the event.
+ */
+@property(readwrite, nonatomic) HMPresenceEventType presenceEventType;
+
+/*!
+ * @brief presenceUserType The user type whose presence will trigger the event.
  */
-@property(readwrite, copy, nonatomic) HMPresenceType presenceType;
+@property(readwrite, nonatomic) HMPresenceEventUserType presenceUserType;
 
 @end
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h	2017-08-03 00:14:34.000000000 -0400
@@ -0,0 +1,69 @@
+//
+//  HMPresenceEventDefines.h
+//  HomeKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+/*!
+ * @abstract This enumeration describes the different types of presence events.
+ */
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+typedef NS_ENUM(NSUInteger, HMPresenceEventType)
+{
+    /*!
+     * This corresponds to trigger an event for every user entering a home.
+     * This cannot be added as predicate.
+     */
+    HMPresenceEventTypeEveryEntry = 1,
+    
+    /*!
+     * This corresponds to trigger an event for every user exiting a home.
+     * This cannot be added as predicate.
+     */
+    HMPresenceEventTypeEveryExit = 2,
+    
+    /*!
+     * This corresponds to trigger an event for the first user entering a home.
+     */
+    HMPresenceEventTypeFirstEntry = 3,
+    
+    /*!
+     * This corresponds to trigger an event for the last user exiting a home.
+     */
+    HMPresenceEventTypeLastExit = 4,
+    
+    /*!
+     * Convenience value for First Entry to use in predicate of HMEventTrigger.
+     */
+    HMPresenceEventTypeAtHome = HMPresenceEventTypeFirstEntry,
+    
+    /*!
+     * Convenience value for Last Exit to use in predicate of HMEventTrigger.
+     */
+    HMPresenceEventTypeNotAtHome = HMPresenceEventTypeLastExit,
+};
+
+/*!
+ * @abstract This enumeration describes the different types of user sets in presence events.
+ */
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+typedef NS_ENUM(NSUInteger, HMPresenceEventUserType)
+{
+    /*!
+     * Only current user's presence is used.
+     */
+    HMPresenceEventUserTypeCurrentUser = 1,
+    
+    /*!
+     * Presence of all home users is used.
+     */
+    HMPresenceEventUserTypeHomeUsers = 2,
+    
+    /*!
+     * Presence of custom set of home users is used.
+     */
+    HMPresenceEventUserTypeCustomUsers = 3,
+};
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceTypes.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceTypes.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceTypes.h	2017-07-14 04:30:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceTypes.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,42 +0,0 @@
-//
-//  HMPresenceTypes.h
-//  HomeKit
-//
-//  Copyright © 2017 Apple Inc. All rights reserved.
-//
-
-/*!
- * @brief Type representing presence.
- */
-typedef NSString * HMPresenceType NS_EXTENSIBLE_STRING_ENUM;
-
-/*!
- * @brief Event describing when the current user is at home.
- */
-extern HMPresenceType const HMPresenceTypeCurrentUserAtHome API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
-
-/*!
- * @brief Event describing when the current user is not at home.
- */
-extern HMPresenceType const HMPresenceTypeCurrentUserNotAtHome API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
-
-/*!
- * @brief Event describing when any user is present is at home.
- */
-extern HMPresenceType const HMPresenceTypeAnyUserAtHome API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
-
-/*!
- * @brief Event describing when no user is present is at home.
- */
-extern HMPresenceType const HMPresenceTypeNoUserAtHome API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
-
-/*!
- * @brief Event describing selecting customs users present at home.
- */
-extern HMPresenceType const HMPresenceTypeUsersAtHome API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
-
-/*!
- * @brief Event describing selecting customs users not being present at home.
- */
-extern HMPresenceType const HMPresenceTypeUsersNotAtHome API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
-
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h	2017-07-14 04:30:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h	2017-08-03 00:14:34.000000000 -0400
@@ -48,8 +48,10 @@
 
 
 
-
-
+/*!
+ * @brief This class is used to represent a significant time event.
+ */
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
 @interface HMMutableSignificantTimeEvent : HMSignificantTimeEvent
 
 /*!
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2017-07-14 04:30:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2017-08-03 00:14:34.000000000 -0400
@@ -35,11 +35,11 @@
 #import <HomeKit/HMSignificantTimeEvent.h>
 #import <HomeKit/HMDurationEvent.h>
 #import <HomeKit/HMCharacteristicThresholdRangeEvent.h>
-#import <HomeKit/HMPresenceTypes.h>
 #import <HomeKit/HMPresenceEvent.h>
 #import <HomeKit/HMNumberRange.h>
 #import <HomeKit/HMEventTriggerActivationState.h>
 #import <HomeKit/HMSignificantEvents.h>
+#import <HomeKit/HMPresenceEventDefines.h>
 
 #if __has_include(<UIKit/UIView.h>)
 #import <HomeKit/HMCameraView.h>

```