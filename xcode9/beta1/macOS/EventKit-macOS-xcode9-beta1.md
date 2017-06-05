#EventKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h	2016-05-03 18:21:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendar.h	2017-05-20 02:31:43.000000000 -0400
@@ -42,8 +42,9 @@
                 This is only settable when initially creating a calendar and then
                 effectively read-only after that. That is, you can create a calendar, 
                 but you cannot move it to another source.
+    @discussion This will be nil for new calendars until you set it.
 */
-@property(nonatomic, strong) EKSource        *source;
+@property(null_unspecified, nonatomic, strong) EKSource        *source;
 
 /*!
     @property   calendarIdentifier
@@ -92,14 +93,16 @@
 /*!
     @property   color
     @abstract   Returns the calendar color as a CGColorRef.
+    @discussion This will be nil for new calendars until you set it.
 */
-@property(nonatomic) CGColorRef CGColor;
+@property(null_unspecified, nonatomic) CGColorRef CGColor;
 #else
 /*!
     @property   color
     @abstract   Returns the calendar color as a NSColor.
+    @discussion This will be nil for new calendars until you set it.
 */
-@property(nonatomic, copy) NSColor *color;
+@property(null_unspecified, nonatomic, copy) NSColor *color;
 #endif
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendarItem.h	2016-09-13 00:13:40.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKCalendarItem.h	2017-05-25 06:53:49.000000000 -0400
@@ -21,7 +21,12 @@
  */
 @property(nonatomic, readonly) NSString *UUID NS_DEPRECATED(NA, NA, 5_0, 6_0);
 
-@property(nonatomic, strong) EKCalendar *calendar;
+/*!
+    @property calendar
+    @abstract The calendar that this calendar item belongs to.
+    @discussion This will be nil for new calendar items until you set it.
+ */
+@property(nonatomic, strong, null_unspecified) EKCalendar *calendar;
 
 /*!
     @property   calendarItemIdentifier
@@ -52,13 +57,20 @@
                 This identifier is the same for all occurrences of a recurring event. If you wish to differentiate
                 between occurrences, you may want to use the start date.
  
+                This may be nil for new calendar items that do not yet belong to a calendar.
+ 
                 In addition, there are two caveats for Exchange-based calendars:
                 - This identifier will be different between EventKit on iOS versus OS X
                 - This identifier will be different between devices for EKReminders
 */
-@property(nonatomic, readonly) NSString *calendarItemExternalIdentifier NS_AVAILABLE(10_8, 6_0);
+@property(nonatomic, readonly, null_unspecified) NSString *calendarItemExternalIdentifier NS_AVAILABLE(10_8, 6_0);
 
-@property(nonatomic, copy) NSString *title;
+/*!
+    @property title
+    @abstract The title of this calendar item.
+    @discussion This will be nill for new calendar items until you set it.
+ */
+@property(nonatomic, copy, null_unspecified) NSString *title;
 @property(nonatomic, copy, nullable) NSString *location;
 @property(nonatomic, copy, nullable) NSString *notes;
 @property(nonatomic, copy, nullable) NSURL *URL NS_AVAILABLE(10_8, 5_0);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEvent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEvent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEvent.h	2016-09-12 23:46:25.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEvent.h	2017-05-18 22:35:40.000000000 -0400
@@ -34,8 +34,7 @@
     @abstract   The EKEvent class represents an occurrence of an event.
 */
 NS_CLASS_AVAILABLE(10_8, 4_0)
-@interface EKEvent : EKCalendarItem {
-}
+@interface EKEvent : EKCalendarItem
 
 /*!
     @method     eventWithEventStore:
@@ -56,8 +55,10 @@
                 currently also possible for the ID to change due to a sync operation. For example, if
                 a user moved an event on a different client to another calendar, we'd see it as a 
                 completely new event here.
+ 
+                This may be nil for events that have not been saved.
 */
-@property(nonatomic, readonly) NSString *eventIdentifier;
+@property(null_unspecified, nonatomic, readonly) NSString *eventIdentifier;
 
 /*!
     @property   allDay
@@ -71,14 +72,17 @@
      @discussion This property represents the start date for this event. Floating events (such
                  as all-day events) are currently always returned in the default time zone.
                  ([NSTimeZone defaultTimeZone])
+
+                 This will be nil for new events until you set it.
  */
-@property(nonatomic, copy) NSDate *startDate;
+@property(null_unspecified, nonatomic, copy) NSDate *startDate;
 
 /*!
     @property   endDate
     @abstract   The end date for the event.
+    @discussion This will be nil for new events until you set it.
 */
-@property(nonatomic, copy) NSDate *endDate;
+@property(null_unspecified, nonatomic, copy) NSDate *endDate;
 
 /*!
     @property   structuredLocation
@@ -140,8 +144,10 @@
                 This value will remain the same even if the event has been detached and its start 
                 date has changed. Floating events (such as all-day events) are currently returned
                 in the default time zone. ([NSTimeZone defaultTimeZone])
+ 
+                This will be nil for new events until you set startDate.
  */
-@property(nonatomic, readonly) NSDate *occurrenceDate NS_AVAILABLE(10_8, 9_0);
+@property(null_unspecified, nonatomic, readonly) NSDate *occurrenceDate NS_AVAILABLE(10_8, 9_0);
 
 /*!
      @method     refresh
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h	2016-09-13 00:13:40.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKEventStore.h	2017-05-20 02:31:43.000000000 -0400
@@ -122,7 +122,7 @@
     @method     sourceWithIdentifier:
     @abstract   Returns a source with a specified identifier.
 */
-- (EKSource *)sourceWithIdentifier:(NSString *)identifier NS_AVAILABLE(10_8, 5_0);
+- (nullable EKSource *)sourceWithIdentifier:(NSString *)identifier NS_AVAILABLE(10_8, 5_0);
 
 //----------------------------------------------------
 // CALENDARS
@@ -145,14 +145,16 @@
 /*!
     @property   defaultCalendarForNewEvents
     @abstract   Returns the calendar that events should be added to by default.
+    @discussion This may be nil if there is no default calendar for new events.
 */
-@property(nonatomic, readonly) EKCalendar *defaultCalendarForNewEvents;
+@property(nullable, nonatomic, readonly) EKCalendar *defaultCalendarForNewEvents;
 
 /*!
     @method     defaultCalendarForNewReminders
     @abstract   Returns the calendar that reminders should be added to by default.
+    @discussion This may be nil if there is no default calendar for new reminders.
 */
-- (EKCalendar *)defaultCalendarForNewReminders NS_AVAILABLE(10_8, 6_0);
+- (nullable EKCalendar *)defaultCalendarForNewReminders NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @method     calendarWithIdentifier:
@@ -208,7 +210,7 @@
     @method     calendarItemWithIdentifier:
     @abstract   Returns either a reminder or the first occurrence of an event.
 */
-- (EKCalendarItem *)calendarItemWithIdentifier:(NSString *)identifier NS_AVAILABLE(10_8, 6_0);
+- (nullable EKCalendarItem *)calendarItemWithIdentifier:(NSString *)identifier NS_AVAILABLE(10_8, 6_0);
 
 /*!
     @method     calendarItemsWithExternalIdentifier:
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h	2016-08-18 22:23:45.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h	2017-05-18 22:35:40.000000000 -0400
@@ -9,7 +9,11 @@
 #import <EventKit/EKObject.h>
 #import <EventKit/EKTypes.h>
 
+#if TARGET_OS_IPHONE
 #if !TARGET_OS_WATCH
+#import <AddressBook/ABPerson.h>
+#endif
+#else
 #import <AddressBook/AddressBook.h>
 #endif
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKStructuredLocation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKStructuredLocation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKStructuredLocation.h	2016-08-18 22:23:45.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKStructuredLocation.h	2017-05-18 22:35:40.000000000 -0400
@@ -14,13 +14,12 @@
 @class MKMapItem;
 
 NS_CLASS_AVAILABLE(10_8, 6_0)
-@interface EKStructuredLocation : EKObject <NSCopying> {
-}
+@interface EKStructuredLocation : EKObject <NSCopying>
 
 + (instancetype)locationWithTitle:(NSString *)title;
 + (instancetype)locationWithMapItem:(MKMapItem *)mapItem NS_AVAILABLE(10_11, 9_0);
 
-@property(nonatomic, strong) NSString     *title;
+@property(nullable, nonatomic, strong) NSString     *title;
 @property(nonatomic, strong, nullable) CLLocation   *geoLocation;
 @property(nonatomic) double                radius; // 0 = use default, unit is meters
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes	2017-05-18 22:35:40.000000000 -0400
@@ -0,0 +1,64 @@
+---
+Name: EventKit
+Tags:
+- Name: EKErrorCode
+  NSErrorDomain: EKErrorDomain
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: EKCalendar
+    Properties:
+    - Name:         source
+      PropertyKind: Instance
+      Nullability:  N
+    - Name:         color
+      PropertyKind: Instance
+      Nullability:  N
+    - Name:         CGColor
+      PropertyKind: Instance
+      Nullability:  N
+  - Name: EKCalendarItem
+    Properties:
+    - Name:         calendar
+      PropertyKind: Instance
+      Nullability:  N
+    - Name:         calendarItemExternalIdentifier
+      PropertyKind: Instance
+      Nullability:  N
+    - Name:         title
+      PropertyKind: Instance
+      Nullability:  N
+  - Name: EKEvent
+    Properties:
+    - Name:         eventIdentifier
+      PropertyKind: Instance
+      Nullability:  N
+    - Name:         startDate
+      PropertyKind: Instance
+      Nullability:  N
+    - Name:         endDate
+      PropertyKind: Instance
+      Nullability:  N
+    - Name:         occurrenceDate
+      PropertyKind: Instance
+      Nullability:  N
+  - Name: EKEventStore
+    Methods:
+    - Selector:         'sourceWithIdentifier:'
+      MethodKind:       Instance
+      NullabilityOfRet: N
+    - Selector:         'defaultCalendarForNewReminders'
+      MethodKind:       Instance
+      NullabilityOfRet: N
+    - Selector:         'calendarItemWithIdentifier:'
+      MethodKind:       Instance
+      NullabilityOfRet: N
+    Properties:
+    - Name:         defaultCalendarForNewEvents
+      PropertyKind: Instance
+      Nullability:  N
+  - Name: EKStructuredLocation
+    Properties:
+    - Name:         title
+      PropertyKind: Instance
+      Nullability:  N

```