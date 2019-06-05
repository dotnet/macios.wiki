#EventKit.framework

``` diff
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKCalendar.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKCalendar.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h	2019-05-31 01:00:09.000000000 -0700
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
@@ -34,7 +40,7 @@
     @param      entityType    The entity type that this calendar may support.
     @param      eventStore    The event store in which to create this calendar.
  */
-+ (EKCalendar *)calendarForEntityType:(EKEntityType)entityType eventStore:(EKEventStore *)eventStore API_AVAILABLE(mac(10.8), ios(mac(10.8)));
++ (EKCalendar *)calendarForEntityType:(EKEntityType)entityType eventStore:(EKEventStore *)eventStore NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @property   source
@@ -53,7 +59,7 @@
                 with a calendar that is no longer fetchable by this property, e.g. by title, type, color, etc.
                 Use [EKEventStore calendarWithIdentifier:] to look up the calendar by this value.
 */
-@property(nonatomic, readonly) NSString         *calendarIdentifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly) NSString         *calendarIdentifier NS_AVAILABLE(10_8, 5_0);
 
 /*!
     @property   title
@@ -79,7 +85,7 @@
     @property   subscribed
     @abstract   YES if this calendar is a subscribed calendar.
 */
-@property(nonatomic, readonly, getter=isSubscribed) BOOL subscribed API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly, getter=isSubscribed) BOOL subscribed NS_AVAILABLE(10_8, 5_0);
 
 /*!
     @property   immutable
@@ -87,22 +93,22 @@
                 the calendar or delete it. It does NOT imply that you cannot add events 
                 or reminders to the calendar.
 */
-@property(nonatomic, readonly, getter=isImmutable) BOOL immutable API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly, getter=isImmutable) BOOL immutable NS_AVAILABLE(10_8, 5_0);
 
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
@@ -117,7 +123,7 @@
     @discussion Returns the entity types this calendar can contain. While our API only allows creation
                 of single-entity calendars, other servers might allow mixed-entity calendars.
 */
-@property(nonatomic, readonly) EKEntityMask allowedEntityTypes API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly) EKEntityMask allowedEntityTypes NS_AVAILABLE(10_8, 6_0);
 
 @end
 
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKCalendarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendarItem.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKCalendarItem.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendarItem.h	2019-06-01 13:43:04.000000000 -0700
@@ -36,7 +36,7 @@
                 with a reminder that is no longer fetchable by this property, e.g. by title, etc.
                 Use [EKEventStore calendarItemWithIdentifier:] to look up the item by this value.
 */
-@property(nonatomic, readonly) NSString *calendarItemIdentifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly) NSString *calendarItemIdentifier NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @property   calendarItemExternalIdentifier
@@ -63,7 +63,7 @@
                 - This identifier will be different between EventKit on iOS versus OS X
                 - This identifier will be different between devices for EKReminders
 */
-@property(nonatomic, readonly, null_unspecified) NSString *calendarItemExternalIdentifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly, null_unspecified) NSString *calendarItemExternalIdentifier NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @property title
@@ -73,21 +73,21 @@
 @property(nonatomic, copy, null_unspecified) NSString *title;
 @property(nonatomic, copy, nullable) NSString *location;
 @property(nonatomic, copy, nullable) NSString *notes;
-@property(nonatomic, copy, nullable) NSURL *URL API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, copy, nullable) NSURL *URL NS_AVAILABLE(10_8, 5_0);
 
 @property(nonatomic, readonly, nullable) NSDate *lastModifiedDate;
-@property(nonatomic, readonly, nullable, strong) NSDate *creationDate API_AVAILABLE(mac(10.8), ios(mac(10.8)));
-@property(nonatomic, copy, nullable) NSTimeZone *timeZone  API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly, nullable, strong) NSDate *creationDate NS_AVAILABLE(10_8, 5_0);
+@property(nonatomic, copy, nullable) NSTimeZone *timeZone  NS_AVAILABLE(10_8, 5_0);
 
 // These exist to do simple checks for the presence of data without
 // loading said data. While at present only hasRecurrenceRules has a
 // fast path, it is a good idea to use these if you only need to know
 // the data exists anyway since at some point they will all be a
 // simple check.
-@property(nonatomic, readonly) BOOL hasAlarms  API_AVAILABLE(mac(10.8), ios(mac(10.8)));
-@property(nonatomic, readonly) BOOL hasRecurrenceRules  API_AVAILABLE(mac(10.8), ios(mac(10.8)));
-@property(nonatomic, readonly) BOOL hasAttendees  API_AVAILABLE(mac(10.8), ios(mac(10.8)));
-@property(nonatomic, readonly) BOOL hasNotes  API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, readonly) BOOL hasAlarms  NS_AVAILABLE(10_8, 5_0);
+@property(nonatomic, readonly) BOOL hasRecurrenceRules  NS_AVAILABLE(10_8, 5_0);
+@property(nonatomic, readonly) BOOL hasAttendees  NS_AVAILABLE(10_8, 5_0);
+@property(nonatomic, readonly) BOOL hasNotes  NS_AVAILABLE(10_8, 5_0);
 
 // An array of EKParticipant objects
 @property(nonatomic, readonly, nullable) NSArray<__kindof EKParticipant *> *attendees;
@@ -115,7 +115,7 @@
     @property   recurrenceRules
     @abstract   An array of EKRecurrenceRules, or nil if none.
 */
-@property(nonatomic, copy, nullable) NSArray<EKRecurrenceRule *> *recurrenceRules API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(nonatomic, copy, nullable) NSArray<EKRecurrenceRule *> *recurrenceRules NS_AVAILABLE(10_8, 5_0);
 
 - (void)addRecurrenceRule:(EKRecurrenceRule *)rule;
 - (void)removeRecurrenceRule:(EKRecurrenceRule *)rule;
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKError.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKError.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKError.h	2019-05-31 01:00:08.000000000 -0700
@@ -14,7 +14,7 @@
     @discussion This error domain is used as the domain for all NSError instances stemming from the
                 EventKit Framework.
 */
-EVENTKIT_EXTERN NSString *const EKErrorDomain API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+EVENTKIT_EXTERN NSString *const EKErrorDomain NS_AVAILABLE(10_8, 4_0);
 
 /*!
     @enum       EKErrorCode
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
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKEvent.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEvent.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKEvent.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEvent.h	2019-05-31 01:00:08.000000000 -0700
@@ -91,7 +91,7 @@
                 The setter for EKEvent’s location property is equivalent to
                 [event setStructuredLocation:[EKStructuredLocation locationWithTitle:…]].
  */
-@property(nonatomic, copy, nullable) EKStructuredLocation *structuredLocation API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property(nonatomic, copy, nullable) EKStructuredLocation *structuredLocation NS_AVAILABLE(10_11, 9_0);
 
 /*!
     @method     compareStartDateWithEvent
@@ -147,7 +147,7 @@
  
                 This will be nil for new events until you set startDate.
  */
-@property(null_unspecified, nonatomic, readonly) NSDate *occurrenceDate API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property(null_unspecified, nonatomic, readonly) NSDate *occurrenceDate NS_AVAILABLE(10_8, 9_0);
 
 /*!
      @method     refresh
@@ -174,7 +174,7 @@
                 the contact identifier (for use with the Contacts framework) of the person this event was
                 created for. For any other type of event, this property returns nil.
  */
-@property(nonatomic, readonly, nullable) NSString *birthdayContactIdentifier API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property(nonatomic, readonly, nullable) NSString *birthdayContactIdentifier NS_AVAILABLE(10_11, 9_0);
 
 /*!
     @property   birthdayPersonID
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKEventStore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKEventStore.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h	2019-05-31 01:00:08.000000000 -0700
@@ -48,7 +48,7 @@
     @method     authorizationStatusForEntityType:
     @discussion Returns the authorization status for the given entity type
  */
-+ (EKAuthorizationStatus)authorizationStatusForEntityType:(EKEntityType)entityType API_AVAILABLE(mac(10.9), ios(mac(10.9)));
++ (EKAuthorizationStatus)authorizationStatusForEntityType:(EKEntityType)entityType NS_AVAILABLE(10_9, 6_0);
 
 /*!
     @method     initWithAccessToEntityTypes:
@@ -68,7 +68,7 @@
 /*!
         @method     init
  */
-- (id)init API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (id)init NS_AVAILABLE(10_9, 4_0);
 
 /*!
     @method     initWithSources:
@@ -90,7 +90,7 @@
                 requested; any subsequent instantiations of EKEventStore will use the existing permissions. When the user
                 taps to grant or deny access, the completion handler will be called on an arbitrary queue.
 */
-- (void)requestAccessToEntityType:(EKEntityType)entityType completion:(EKEventStoreRequestAccessCompletionHandler)completion API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)requestAccessToEntityType:(EKEntityType)entityType completion:(EKEventStoreRequestAccessCompletionHandler)completion NS_AVAILABLE(10_9, 6_0);
 
 /*!
     @property   eventStoreIdentifier
@@ -110,19 +110,19 @@
                 method, that you're interested in.
     @see        initWithSources:
  */
-@property (nonatomic, readonly) NSArray<EKSource *> *delegateSources NS_AVAILABLE(10_11, NA);
+@property (nonatomic, readonly) NSArray<EKSource *> *delegateSources NS_AVAILABLE(10_11, 12_0);
 
 /*!
     @property   sources
     @abstract   Returns an unordered array of sources.
 */
-@property (nonatomic, readonly) NSArray<EKSource *> *sources API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+@property (nonatomic, readonly) NSArray<EKSource *> *sources NS_AVAILABLE(10_8, 5_0);
 
 /*!
     @method     sourceWithIdentifier:
     @abstract   Returns a source with a specified identifier.
 */
-- (nullable EKSource *)sourceWithIdentifier:(NSString *)identifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (nullable EKSource *)sourceWithIdentifier:(NSString *)identifier NS_AVAILABLE(10_8, 5_0);
 
 //----------------------------------------------------
 // CALENDARS
@@ -140,7 +140,7 @@
     @method     calendarsForEntityType
     @abstract   Returns calendars that support a given entity type (reminders, events)
  */
-- (NSArray<EKCalendar *> *)calendarsForEntityType:(EKEntityType)entityType API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (NSArray<EKCalendar *> *)calendarsForEntityType:(EKEntityType)entityType NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @property   defaultCalendarForNewEvents
@@ -154,13 +154,13 @@
     @abstract   Returns the calendar that reminders should be added to by default.
     @discussion This may be nil if there is no default calendar for new reminders.
 */
-- (nullable EKCalendar *)defaultCalendarForNewReminders API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (nullable EKCalendar *)defaultCalendarForNewReminders NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @method     calendarWithIdentifier:
     @abstract   Returns a calendar with a specified identifier.
 */
-- (nullable EKCalendar *)calendarWithIdentifier:(NSString *)identifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (nullable EKCalendar *)calendarWithIdentifier:(NSString *)identifier NS_AVAILABLE(10_8, 5_0);
 
 /*!
     @method     saveCalendar:commit:error:
@@ -175,7 +175,7 @@
                             calendars and then call commit: to save them all at once.
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)saveCalendar:(EKCalendar *)calendar commit:(BOOL)commit error:(NSError **)error API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
+- (BOOL)saveCalendar:(EKCalendar *)calendar commit:(BOOL)commit error:(NSError **)error NS_AVAILABLE(10_8, 5_0) __WATCHOS_PROHIBITED;
 
 /*!
     @method     removeCalendar:commit:error:
@@ -200,7 +200,7 @@
                             changes and then call commit: to save them all at once.
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)removeCalendar:(EKCalendar *)calendar commit:(BOOL)commit error:(NSError **)error API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
+- (BOOL)removeCalendar:(EKCalendar *)calendar commit:(BOOL)commit error:(NSError **)error NS_AVAILABLE(10_8, 5_0) __WATCHOS_PROHIBITED;
 
 //----------------------------------------------------
 // CALENDAR ITEMS (apply to both reminders and events)
@@ -210,7 +210,7 @@
     @method     calendarItemWithIdentifier:
     @abstract   Returns either a reminder or the first occurrence of an event.
 */
-- (nullable EKCalendarItem *)calendarItemWithIdentifier:(NSString *)identifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (nullable EKCalendarItem *)calendarItemWithIdentifier:(NSString *)identifier NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @method     calendarItemsWithExternalIdentifier:
@@ -224,7 +224,7 @@
                 calendarItemExternalIdentifier property
     @result     An unsorted array of EKCalendarItem instances
 */
-- (NSArray<EKCalendarItem *> *)calendarItemsWithExternalIdentifier:(NSString *)externalIdentifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (NSArray<EKCalendarItem *> *)calendarItemsWithExternalIdentifier:(NSString *)externalIdentifier NS_AVAILABLE(10_8, 6_0);
 
 //----------------------------------------------------
 // EVENTS
@@ -251,7 +251,7 @@
     @param      span        The span to use (this event, or this and future events).
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)saveEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(NA, 4_0) __WATCHOS_PROHIBITED;
+- (BOOL)saveEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(10_14, 4_0) __WATCHOS_PROHIBITED;
 
 /*!
     @method     removeEvent:span:error:
@@ -270,12 +270,12 @@
     @param      span        The span to use (this event, or this and future events).
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)removeEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(NA, 4_0) __WATCHOS_PROHIBITED;
+- (BOOL)removeEvent:(EKEvent *)event span:(EKSpan)span error:(NSError **)error NS_AVAILABLE(10_14, 4_0) __WATCHOS_PROHIBITED;
 
 // These variants of the above allow you to batch changes by passing NO to commit. You can commit
 // all changes later with [EKEventStore commit:]
-- (BOOL)saveEvent:(EKEvent *)event span:(EKSpan)span commit:(BOOL)commit error:(NSError **)error API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
-- (BOOL)removeEvent:(EKEvent *)event span:(EKSpan)span commit:(BOOL)commit error:(NSError **)error API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
+- (BOOL)saveEvent:(EKEvent *)event span:(EKSpan)span commit:(BOOL)commit error:(NSError **)error NS_AVAILABLE(10_8, 5_0) __WATCHOS_PROHIBITED;
+- (BOOL)removeEvent:(EKEvent *)event span:(EKSpan)span commit:(BOOL)commit error:(NSError **)error NS_AVAILABLE(10_8, 5_0) __WATCHOS_PROHIBITED;
 
 /*!
     @method     eventWithIdentifier:
@@ -357,7 +357,7 @@
                             commit with [EKEventStore commit:].
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)saveReminder:(EKReminder *)reminder commit:(BOOL)commit error:(NSError **)error API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
+- (BOOL)saveReminder:(EKReminder *)reminder commit:(BOOL)commit error:(NSError **)error NS_AVAILABLE(10_8, 6_0) __WATCHOS_PROHIBITED;
 
 /*!
     @method     removeReminder:commit:error:
@@ -373,7 +373,7 @@
                             commit with [EKEventStore commit:].
     @param      error       If an error occurs, this will contain a valid NSError object on exit.
 */
-- (BOOL)removeReminder:(EKReminder *)reminder commit:(BOOL)commit error:(NSError **)error API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
+- (BOOL)removeReminder:(EKReminder *)reminder commit:(BOOL)commit error:(NSError **)error NS_AVAILABLE(10_8, 6_0) __WATCHOS_PROHIBITED;
 
 /*!
     @method     fetchRemindersMatchingPredicate:completion:
@@ -384,7 +384,7 @@
                 This only includes reminders which have been committed (e.g. those saved using 
                 saveReminder:commit:NO are not included until commit: is called.)
 */
-- (id)fetchRemindersMatchingPredicate:(NSPredicate *)predicate completion:(void (^)(NSArray<EKReminder *> * __nullable reminders))completion API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (id)fetchRemindersMatchingPredicate:(NSPredicate *)predicate completion:(void (^)(NSArray<EKReminder *> * __nullable reminders))completion NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @method     cancelFetchRequest:
@@ -392,14 +392,14 @@
                 cancel the request. Once called, the completion block specified in fetchReminders... will
                 not be called.
 */
-- (void)cancelFetchRequest:(id)fetchIdentifier API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)cancelFetchRequest:(id)fetchIdentifier NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @method     predicateForRemindersInCalendars:
     @abstract   Fetch all reminders in a set of calendars.
     @discussion You can pass nil for calendars to fetch from all available calendars.
 */
-- (NSPredicate *)predicateForRemindersInCalendars:(nullable NSArray<EKCalendar *> *)calendars API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (NSPredicate *)predicateForRemindersInCalendars:(nullable NSArray<EKCalendar *> *)calendars NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @method     predicateForIncompleteRemindersWithDueDateStarting:ending:calendars:
@@ -410,7 +410,7 @@
                 in the specified calendars.
                 You can pass nil for calendars to fetch from all available calendars.
 */
-- (NSPredicate *)predicateForIncompleteRemindersWithDueDateStarting:(nullable NSDate *)startDate ending:(nullable NSDate *)endDate calendars:(nullable NSArray<EKCalendar *> *)calendars API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (NSPredicate *)predicateForIncompleteRemindersWithDueDateStarting:(nullable NSDate *)startDate ending:(nullable NSDate *)endDate calendars:(nullable NSArray<EKCalendar *> *)calendars NS_AVAILABLE(10_8, 6_0);
 
 
 /*!
@@ -422,7 +422,7 @@
                 in the specified calendars.
                 You can pass nil for calendars to fetch from all available calendars.
 */
-- (NSPredicate *)predicateForCompletedRemindersWithCompletionDateStarting:(nullable NSDate *)startDate ending:(nullable NSDate *)endDate calendars:(nullable NSArray<EKCalendar *> *)calendars API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (NSPredicate *)predicateForCompletedRemindersWithCompletionDateStarting:(nullable NSDate *)startDate ending:(nullable NSDate *)endDate calendars:(nullable NSArray<EKCalendar *> *)calendars NS_AVAILABLE(10_8, 6_0);
 
 //----------------------------------------------------
 // COMMIT, RESET, ROLLBACK
@@ -441,7 +441,7 @@
  
                 On WatchOS, modifying the database is not supported.
 */
-- (BOOL)commit:(NSError **)error API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
+- (BOOL)commit:(NSError **)error NS_AVAILABLE(10_8, 5_0) __WATCHOS_PROHIBITED;
 
 /*!
     @method     reset
@@ -451,7 +451,7 @@
                 new one. It brings it back to its initial state. All objects ever created/fetched, etc.
                 using this store are no longer connected to it and are considered invalid.
 */
-- (void)reset API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (void)reset NS_AVAILABLE(10_8, 5_0);
 
 /*!
     @method     refreshSourcesIfNecessary
@@ -463,7 +463,7 @@
                 On OS X, this will occur regardless of necessity, but may change in a future release to match the iOS behavior.
                 On WatchOS, initiating sync is not available. Sync will occur automatically with the paired iOS device.
  */
-- (void)refreshSourcesIfNecessary API_AVAILABLE(mac(10.8), ios(mac(10.8))) __WATCHOS_PROHIBITED;
+- (void)refreshSourcesIfNecessary NS_AVAILABLE(10_8, 5_0) __WATCHOS_PROHIBITED;
 
 @end
 
@@ -481,6 +481,6 @@
                 controllers provided by EventKitUI automatically deal with this for you.
                 This notification will also be posted if access to events or reminders is changed by the user.
 */
-EVENTKIT_EXTERN NSString *const EKEventStoreChangedNotification API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+EVENTKIT_EXTERN NSString *const EKEventStoreChangedNotification NS_AVAILABLE(10_8, 4_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKParticipant.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKParticipant.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h	2019-06-01 13:44:18.000000000 -0700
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
@@ -69,7 +70,7 @@
     @abstract   A boolean indicating whether this participant represents the
                 owner of this account.
  */
-@property(nonatomic, readonly, getter=isCurrentUser) BOOL currentUser API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+@property(nonatomic, readonly, getter=isCurrentUser) BOOL currentUser NS_AVAILABLE(10_9, 6_0);
 
 /*!
     @method     contactPredicate
@@ -78,30 +79,31 @@
     @discussion This method returns a predicate that can be used with a CNContactStore to fetch
                 a CNContact instance for this participant, if one exists.
  */
-@property(nonatomic, readonly) NSPredicate *contactPredicate API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property(nonatomic, readonly) NSPredicate *contactPredicate NS_AVAILABLE(10_11, 9_0);
 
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
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKSource.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKSource.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKSource.h	2019-06-01 13:43:04.000000000 -0700
@@ -31,7 +31,7 @@
  @abstract    Returns the calendars that belong to this source that 
               support a given entity type (reminders, events)
  */
-- (NSSet<EKCalendar *> *)calendarsForEntityType:(EKEntityType)entityType API_AVAILABLE(mac(10.8), ios(mac(10.8)));
+- (NSSet<EKCalendar *> *)calendarsForEntityType:(EKEntityType)entityType NS_AVAILABLE(10_8, 6_0);
 
 @end
 
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKStructuredLocation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKStructuredLocation.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKStructuredLocation.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKStructuredLocation.h	2019-06-01 13:43:04.000000000 -0700
@@ -17,7 +17,7 @@
 @interface EKStructuredLocation : EKObject <NSCopying>
 
 + (instancetype)locationWithTitle:(NSString *)title;
-+ (instancetype)locationWithMapItem:(MKMapItem *)mapItem API_AVAILABLE(mac(10.11), ios(mac(10.11)));
++ (instancetype)locationWithMapItem:(MKMapItem *)mapItem NS_AVAILABLE(10_11, 9_0);
 
 @property(nullable, nonatomic, strong) NSString     *title;
 @property(nonatomic, strong, nullable) CLLocation   *geoLocation;
diff -ruN /tmp/56682-11169/EventKit.framework/Headers/EKTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKTypes.h
--- /tmp/56682-11169/EventKit.framework/Headers/EKTypes.h	2019-06-05 16:01:41.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKTypes.h	2019-05-18 18:38:37.000000000 -0700
@@ -26,7 +26,7 @@
     EKAuthorizationStatusRestricted,
     EKAuthorizationStatusDenied,
     EKAuthorizationStatusAuthorized,
-} API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+} NS_AVAILABLE(10_9, 6_0);
 
 
 typedef NS_ENUM(NSInteger, EKWeekday) {

```