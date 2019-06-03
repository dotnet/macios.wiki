#EventKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h	2018-10-19 17:07:30.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h	2019-05-31 04:00:09.000000000 -0400
@@ -11,9 +11,15 @@
 #import <CoreGraphics/CoreGraphics.h>
 #import <EventKit/EKTypes.h>
 
+
+
 NS_ASSUME_NONNULL_BEGIN
 
-@class EKEventStore, EKSource, NSColor;
+@class EKEventStore, EKSource;
+#if TARGET_OS_OSX
+@class NSColor;
+#endif
+
 
 /*!
     @class       EKCalendar
@@ -89,20 +95,20 @@
 */
 @property(nonatomic, readonly, getter=isImmutable) BOOL immutable NS_AVAILABLE(10_8, 5_0);
 
-#if TARGET_OS_IPHONE
 /*!
     @property   color
     @abstract   Returns the calendar color as a CGColorRef.
     @discussion This will be nil for new calendars until you set it.
 */
-@property(null_unspecified, nonatomic) CGColorRef CGColor;
-#else
+@property(null_unspecified, nonatomic) CGColorRef CGColor API_AVAILABLE(ios(4.0), macos(10.15), watchos(2.0));
+
+#if TARGET_OS_OSX
 /*!
-    @property   color
-    @abstract   Returns the calendar color as a NSColor.
-    @discussion This will be nil for new calendars until you set it.
-*/
-@property(null_unspecified, nonatomic, copy) NSColor *color;
+ @property   color
+ @abstract   Returns the calendar color as a NSColor.
+ @discussion This will be nil for new calendars until you set it.
+ */
+@property(null_unspecified, nonatomic, copy) NSColor *color API_AVAILABLE(macos(10.8));
 #endif
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKError.h	2018-10-01 21:19:59.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKError.h	2019-05-31 04:00:08.000000000 -0400
@@ -53,6 +53,11 @@
     @constant   EKErrorProcedureAlarmsNotMutable        Procedure alarms may not be created or modified.
     @constant   EKErrorEventStoreNotAuthorized          The user has not authorized your application to access their events and/or reminders.
     @constant   EKErrorOSNotSupported                   The action is not supported on the current operating system.
+    @constant   EKErrorInvalidCalendar                  The given calendar is invalid or nil.
+    @constant   EKErrorNotificationsCollectionFlagNotSet  The given notification collection does not have the EKNotificationsCollectionFlag set.
+    @constant   EKErrorSourceMismatch                     The source for an object does not match its containers source.
+    @constant   EKErrorNotificationCollectionMismatch     The notification collection containing a given notification does not match the collection we are trying to save.
+    @constant   EKErrorNotificationSavedWithoutCollection The notification is being saved without first adding it to a notification collection and saving the collection.
 */
 
 #if __IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED || !TARGET_OS_IPHONE
@@ -88,7 +93,12 @@
     EKErrorProcedureAlarmsNotMutable,
     EKErrorEventStoreNotAuthorized,
     EKErrorOSNotSupported,
-
+    EKErrorInvalidInviteReplyCalendar,
+    EKErrorNotificationsCollectionFlagNotSet,
+    EKErrorSourceMismatch,
+    EKErrorNotificationCollectionMismatch,
+    EKErrorNotificationSavedWithoutCollection,
+    
     EKErrorLast // used internally
 };
 #endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h	2018-10-19 17:06:29.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h	2019-05-31 04:00:08.000000000 -0400
@@ -110,7 +110,7 @@
                 method, that you're interested in.
     @see        initWithSources:
  */
-@property (nonatomic, readonly) NSArray<EKSource *> *delegateSources NS_AVAILABLE(10_11, NA);
+@property (nonatomic, readonly) NSArray<EKSource *> *delegateSources NS_AVAILABLE(10_11, 12_0);
 
 /*!
     @property   sources
@@ -251,7 +251,7 @@
     @param      span        The span to use (this event, or this and future events).
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)saveEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(NA, 4_0) __WATCHOS_PROHIBITED;
+- (BOOL)saveEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(10_14, 4_0) __WATCHOS_PROHIBITED;
 
 /*!
     @method     removeEvent:span:error:
@@ -270,7 +270,7 @@
     @param      span        The span to use (this event, or this and future events).
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)removeEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(NA, 4_0) __WATCHOS_PROHIBITED;
+- (BOOL)removeEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(10_14, 4_0) __WATCHOS_PROHIBITED;
 
 // These variants of the above allow you to batch changes by passing NO to commit. You can commit
 // all changes later with [EKEventStore commit:]
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h	2018-10-19 17:05:53.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h	2019-06-01 16:44:18.000000000 -0400
@@ -10,13 +10,14 @@
 #import <EventKit/EKTypes.h>
 
 #if TARGET_OS_IPHONE
-#if !TARGET_OS_WATCH
+#if !TARGET_OS_WATCH && !TARGET_OS_UIKITFORMAC
 #import <AddressBook/ABPerson.h>
 #endif
 #else
-#import <AddressBook/AddressBook.h>
+@class ABPerson, ABAddressBook;
 #endif
 
+
 NS_ASSUME_NONNULL_BEGIN
 
 #if !TARGET_OS_IPHONE
@@ -81,27 +82,28 @@
 @property(nonatomic, readonly) NSPredicate *contactPredicate NS_AVAILABLE(10_11, 9_0);
 
 #if TARGET_OS_IPHONE
-#if !TARGET_OS_WATCH
+#if !TARGET_OS_WATCH && !TARGET_OS_UIKITFORMAC
 /*!
-    @method     ABRecordWithAddressBook
-    @abstract   Returns the ABRecordRef that represents this participant.
-    @discussion This method returns the ABRecordRef that represents this participant,
-                if a match can be found based on email address in the address book
-                passed. If we cannot find the participant, nil is returned.
-*/
+ @method     ABRecordWithAddressBook
+ @abstract   Returns the ABRecordRef that represents this participant.
+ @discussion This method returns the ABRecordRef that represents this participant,
+ if a match can be found based on email address in the address book
+ passed. If we cannot find the participant, nil is returned.
+ */
 - (nullable ABRecordRef)ABRecordWithAddressBook:(ABAddressBookRef)addressBook NS_DEPRECATED_IOS(4_0, 9_0, "Use contactPredicate instead") CF_RETURNS_NOT_RETAINED;
 #endif
 #else
 /*!
-    @method     ABPersonInAddressBook
-    @abstract   Returns the ABPerson that represents this participant.
-    @discussion This method returns the ABPerson that represents this participant,
-                if a match can be found based on email address in the address book
-                passed. If we cannot find the participant, nil is returned.
+ @method     ABPersonInAddressBook
+ @abstract   Returns the ABPerson that represents this participant.
+ @discussion This method returns the ABPerson that represents this participant,
+ if a match can be found based on email address in the address book
+ passed. If we cannot find the participant, nil is returned.
  */
 - (nullable ABPerson *)ABPersonInAddressBook:(ABAddressBook *)addressBook NS_DEPRECATED_MAC(10_8, 10_11, "Use contactPredicate instead");
 #endif
 
+
 @end
 
 NS_ASSUME_NONNULL_END

```