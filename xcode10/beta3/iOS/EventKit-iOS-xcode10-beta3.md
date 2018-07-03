#EventKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceDayOfWeek.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceDayOfWeek.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceDayOfWeek.h	2018-06-14 08:49:28.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceDayOfWeek.h	2018-06-29 10:30:40.000000000 -0400
@@ -33,7 +33,7 @@
                 recurrence.
 */
 NS_CLASS_AVAILABLE(10_8, 4_0)
-@interface EKRecurrenceDayOfWeek : NSObject <NSCopying> {
+@interface EKRecurrenceDayOfWeek : NSObject <NSCopying, NSSecureCoding> {
 }
 
 /*!
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceEnd.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceEnd.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceEnd.h	2018-06-14 08:49:28.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKRecurrenceEnd.h	2018-06-29 10:30:40.000000000 -0400
@@ -29,7 +29,7 @@
                 One initialized with a number of occurrences will return nil for its endDate.
 */
 NS_CLASS_AVAILABLE(10_8, 4_0)
-@interface EKRecurrenceEnd : NSObject <NSCopying> {
+@interface EKRecurrenceEnd : NSObject <NSCopying, NSSecureCoding> {
 }
 
 /*!

```