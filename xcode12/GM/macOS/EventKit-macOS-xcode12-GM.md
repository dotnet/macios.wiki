#EventKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKParticipant.h	2020-08-10 13:41:02.000000000 -0400
@@ -10,11 +10,9 @@
 #import <EventKit/EKTypes.h>
 
 #if TARGET_OS_IPHONE
-#if !TARGET_OS_WATCH
+#if !TARGET_OS_WATCH && !TARGET_OS_MACCATALYST
 #import <AddressBook/ABPerson.h>
 #endif
-typedef CFTypeRef ABRecordRef;
-typedef CFTypeRef ABAddressBookRef;
 #else
 @class ABPerson, ABAddressBook;
 #endif
@@ -84,7 +82,7 @@
 @property(nonatomic, readonly) NSPredicate *contactPredicate NS_AVAILABLE(10_11, 9_0);
 
 #if TARGET_OS_IPHONE
-#if !TARGET_OS_WATCH
+#if !TARGET_OS_WATCH && !TARGET_OS_MACCATALYST
 /*!
  @method     ABRecordWithAddressBook
  @abstract   Returns the ABRecordRef that represents this participant.
@@ -92,7 +90,7 @@
  if a match can be found based on email address in the address book
  passed. If we cannot find the participant, nil is returned.
  */
-- (nullable ABRecordRef)ABRecordWithAddressBook:(ABAddressBookRef)addressBook API_AVAILABLE(ios(4.0), macCatalyst(14.0)) API_DEPRECATED("Use contactPredicate instead", ios(4.0, 9.0)) CF_RETURNS_NOT_RETAINED;
+- (nullable ABRecordRef)ABRecordWithAddressBook:(ABAddressBookRef)addressBook NS_DEPRECATED_IOS(4_0, 9_0, "Use contactPredicate instead") CF_RETURNS_NOT_RETAINED;
 #endif
 #else
 /*!

```