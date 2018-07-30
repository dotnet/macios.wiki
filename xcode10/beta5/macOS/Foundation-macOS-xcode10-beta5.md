#Foundation.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h	2018-07-12 05:48:37.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h	2018-07-27 12:34:51.000000000 -0400
@@ -34,7 +34,7 @@
 } API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 NS_CLASS_AVAILABLE(10_0, 4_0)
-@interface NSFileWrapper : NSObject<NSCoding> {
+@interface NSFileWrapper : NSObject<NSSecureCoding> {
     @private
     NSDictionary *_fileAttributes;
     NSString *_preferredFileName;
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2018-07-12 03:23:51.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2018-07-28 01:16:17.000000000 -0400
@@ -3,17 +3,16 @@
 */
 
 #import <Foundation/NSObject.h>
+#import <Foundation/NSObjCRuntime.h>
 
 #if __OBJC2__
 
-
 NS_ASSUME_NONNULL_BEGIN
 
-
 @class NSArray, NSArray<ObjectType>, NSDictionary<KeyType, ObjectType>, NSSet<ObjectType>, NSString, NSURL, NSInputStream, NSOutputStream, NSError;
 @protocol NSUserActivityDelegate;
 
-typedef NSString* NSUserActivityPersistentIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString* NSUserActivityPersistentIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
 /* NSUserActivity encapsulates the state of a user activity in an application on a particular device, in a way that allows the same activity to be continued on another device in a corresponding application from the same developer. Examples of user user activities include editing a document, viewing a web page, or watching a video.
 */
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h	2018-07-10 22:24:23.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserNotification.h	2018-07-26 23:16:29.000000000 -0400
@@ -18,10 +18,9 @@
     NSUserNotificationActivationTypeActionButtonClicked = 2,
     NSUserNotificationActivationTypeReplied API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(ios, watchos, tvos) = 3,
     NSUserNotificationActivationTypeAdditionalActionClicked API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos) = 4,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} NS_DEPRECATED_MAC(10_8, API_TO_BE_DEPRECATED, "All NSUserNotifications API should be replaced with UserNotifications.frameworks API");
 
-/* All NSUserNotifications API are deprecated. Please switch to the UserNotifications.framework for all notifications work. */
-NS_CLASS_AVAILABLE(10_8, NA)
+NS_DEPRECATED_MAC(10_8, API_TO_BE_DEPRECATED, "All NSUserNotifications API should be replaced with UserNotifications.frameworks API")
 @interface NSUserNotification : NSObject <NSCopying> {
 @private
     id _internal;
@@ -99,9 +98,9 @@
 
 @end
 
-/* All NSUserNotifications API are deprecated. Please switch to the UserNotifications.framework for all notifications work. */
 // An action shown to the user as part of a NSUserNotification in the additionalActions property.
-NS_CLASS_AVAILABLE_MAC(10_10)
+NS_DEPRECATED_MAC(10_10, API_TO_BE_DEPRECATED, "All NSUserNotifications API should be replaced with UserNotifications.frameworks API")
+
 @interface NSUserNotificationAction : NSObject <NSCopying>
 
 + (instancetype)actionWithIdentifier:(nullable NSString *)identifier title:(nullable NSString *)title;
@@ -113,10 +112,9 @@
 
 @end
 
-FOUNDATION_EXPORT NSString * const NSUserNotificationDefaultSoundName API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, watchos, tvos);
+FOUNDATION_EXPORT NSString * const NSUserNotificationDefaultSoundName NS_DEPRECATED_MAC(10_8, API_TO_BE_DEPRECATED, "All NSUserNotifications API should be replaced with UserNotifications.frameworks API") API_UNAVAILABLE(ios, watchos, tvos);
 
-/* All NSUserNotifications API are deprecated. Please switch to the UserNotifications.framework for all notifications work. */
-NS_CLASS_AVAILABLE(10_8, NA)
+NS_DEPRECATED_MAC(10_8, API_TO_BE_DEPRECATED, "All NSUserNotifications API should be replaced with UserNotifications.frameworks API")
 @interface NSUserNotificationCenter : NSObject {
 @private
     id _internal;

```