#CalendarStore.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAlarm.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAlarm.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAlarm.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAlarm.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,10 +1,12 @@
 //
 //	CalAlarm.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //
 //	Copyright 2006 Apple Inc. All rights reserved.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
+
+#import <Foundation/Foundation.h>
 
 extern NSString * const CalAlarmActionDisplay NS_DEPRECATED_MAC(10_5, 10_8);
 extern NSString * const CalAlarmActionEmail NS_DEPRECATED_MAC(10_5, 10_8);
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAttendee.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAttendee.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAttendee.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalAttendee.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,10 +1,12 @@
 //
 //  CalAttendee.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //
 //  Copyright 2006 Apple Inc. All rights reserved.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
+
+#import <Foundation/Foundation.h>
 
 //  These constants are used to describe the user's confirmation status for an attendee. For now, it is not possible to 
 //  modify an event's attendees or the attendees themselves.
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendar.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendar.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendar.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendar.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,15 +1,16 @@
 //	
 //	CalCalendar.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //	
 //  Copyright 2006 Apple Inc. All rights reserved.
 //	
 //	This class can be used to get attributes of a calendar, but cannot be used to get the list of events or tasks in a calendar. 
 //	Instead use CalCalendarStore's eventsFromPredicate: and tasksFromPredicate: methods.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
 
-@class NSColor;
+#import <Foundation/Foundation.h>
+#import <AppKit/AppKit.h>
 
 extern NSString * const CalCalendarTypeBirthday NS_DEPRECATED_MAC(10_5, 10_8);
 extern NSString * const CalCalendarTypeCalDAV NS_DEPRECATED_MAC(10_5, 10_8);
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarItem.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarItem.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarItem.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarItem.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,13 +1,15 @@
 //
 //  CalCalendarItem.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //
 //  Copyright 2006 Apple Inc. All rights reserved.
 //
 //  This class and its subclasses should be used to get information about CalEvent and CalTasks. Accessors for 
 //  properties common to both of these classes are included here.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
+
+#import <Foundation/Foundation.h>
 
 @class CalAlarm;
 @class CalCalendar;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarStore.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarStore.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarStore.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalCalendarStore.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,15 +1,19 @@
 //	
 //	CalCalendarStore.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //	
 //  Copyright 2006 Apple Inc. All rights reserved.
 //	
 //	Allows the client to access the user's calendars, events, and tasks. Clients can also save changes to an event, task,
 //  or calendar.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead. 
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead. 
 
-@class CalCalendar, CalEvent, CalTask;
+#import <Foundation/Foundation.h>
+
+@class CalCalendar;
+@class CalEvent;
+@class CalTask;
 
 //  CalSpan
 //  This enumerated type is used to indicate the scope of a change being made to a repeating event. CalSpanThisEvent 
@@ -142,7 +146,7 @@
 
 @end
 
-//  The Calendar Store frameworks posts notifications when any application, including yours, makes changes to the user's 
+//  The CalendarStore frameworks posts notifications when any application, including yours, makes changes to the user's 
 //  calendar data. Your application will not receive these notification until you have called defaultCalendarStore at 
 //  least once.
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalEvent.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalEvent.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalEvent.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalEvent.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,12 +1,12 @@
 //	
 //	CalEvent.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //	
 //  Copyright 2006 Apple Inc. All rights reserved.
 //	
 //  This class allows the client to access data about a specific CalTask.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
 
 #import <CalendarStore/CalCalendarItem.h>
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalRecurrenceRule.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalRecurrenceRule.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalRecurrenceRule.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalRecurrenceRule.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  CalRecurrenceRule.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //
 //  Copyright 2006 Apple Inc. All rights reserved.
 //	
@@ -10,7 +10,7 @@
 //  setting an event to use the new rule. When a new recurrence rule is set on an CalEvent, that change is not saved 
 //  until the client has passed the modified event to CalCalendarStore's saveEvent: method.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
 
 /*  Custom classes used by CalRecurrenceRule */
 
@@ -28,6 +28,8 @@
 //  A CalRecurrenceEnd initialized with an end date will return 0 for occurrenceCount. One initialized with a number of
 //  occurrences will return nil for its endDate.
 
+#import <Foundation/Foundation.h>
+
 @interface CalRecurrenceEnd : NSObject <NSCopying> {
     @private
     NSDate *_endDate;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalTask.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalTask.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalTask.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalTask.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,12 +1,12 @@
 //  
 //  CalTask.h
-//	Calendar Store Framework
+//	CalendarStore Framework
 //  
 //  Copyright 2006 Apple Inc. All rights reserved.
 //  
 //  This class allows the client to access data about a specific CalTask.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
 
 
 #import <CalendarStore/CalCalendarItem.h>
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStore.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStore.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStore.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStore.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  CalendarStore.h
-//  Calendar Store Framework
+//  CalendarStore Framework
 //
 //  Copyright (c) 2006 Apple. All rights reserved.
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStoreErrors.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStoreErrors.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStoreErrors.h	2017-06-24 01:09:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CalendarStore.framework/Headers/CalendarStoreErrors.h	2017-07-13 01:34:56.000000000 -0400
@@ -1,10 +1,12 @@
 //
 //  CalendarErrors.h
-//  Calendar Store Framework
+//  CalendarStore Framework
 //
 //  Copyright 2006 Apple Inc. All rights reserved.
 //
-//  The Calendar Store framework is deprecated.  Please use the Event Kit framework instead.
+//  The CalendarStore framework is deprecated.  Please use the EventKit framework instead.
+
+#import <Foundation/Foundation.h>
 
 extern NSString *const CalCalendarStoreErrorDomain NS_DEPRECATED_MAC(10_5, 10_8);
 

```