#AddressBook.framework

## pramit

``` diff
diff -ruN /tmp/62023-8627/AddressBook.framework/Headers/ABPeoplePickerC.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerC.h
--- /tmp/62023-8627/AddressBook.framework/Headers/ABPeoplePickerC.h	2019-06-17 14:07:46.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerC.h	2019-06-11 00:58:43.000000000 -0400
@@ -14,6 +14,8 @@
 
 #include <CoreFoundation/CoreFoundation.h>
 #include <AddressBook/ABAddressBookC.h>
+
+#if TARGET_OS_OSX
 #include <Carbon/Carbon.h>
 
 typedef struct OpaqueABPicker*  ABPickerRef;
@@ -154,6 +156,8 @@
 extern void ABPickerEditInAddressBook(ABPickerRef inPicker) AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
 extern void ABPickerSelectInAddressBook(ABPickerRef inPicker) AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
 
+#endif // TARGET_OS_OSX
+
 #if defined(__cplusplus)
 }
 #endif
diff -ruN /tmp/62023-8627/AddressBook.framework/Headers/ABPeoplePickerView.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h
--- /tmp/62023-8627/AddressBook.framework/Headers/ABPeoplePickerView.h	2019-06-17 14:07:46.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2019-06-13 05:46:58.000000000 -0400
@@ -20,7 +20,7 @@
 
 @class ABRecord, ABPerson, ABGroup;
 
-
+API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(uikitformac)
 @interface ABPeoplePickerView : NSView {
 @private
     id _reserved1 __unused;
diff -ruN /tmp/62023-8627/AddressBook.framework/Headers/ABPersonPicker.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h
--- /tmp/62023-8627/AddressBook.framework/Headers/ABPersonPicker.h	2019-06-17 14:07:46.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h	2019-06-13 05:46:58.000000000 -0400
@@ -12,6 +12,7 @@
  * @abstract ABPersonPicker is a popover-based person picker for choosing an ABPerson or ABPerson's value, such as a phone number or email address.
  */
 OBJC_GC_UNAVAILABLE
+API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(uikitformac)
 @interface ABPersonPicker : NSObject
 
 /*!
diff -ruN /tmp/62023-8627/AddressBook.framework/Headers/ABPersonPickerDelegate.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h
--- /tmp/62023-8627/AddressBook.framework/Headers/ABPersonPickerDelegate.h	2019-06-17 14:07:46.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h	2019-06-13 05:46:58.000000000 -0400
@@ -8,6 +8,7 @@
 @class ABPerson;
 
 OBJC_GC_UNAVAILABLE
+API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(uikitformac)
 @protocol ABPersonPickerDelegate <NSObject>
 
 /*!
diff -ruN /tmp/62023-8627/AddressBook.framework/Headers/ABPersonView.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h
--- /tmp/62023-8627/AddressBook.framework/Headers/ABPersonView.h	2019-06-17 14:07:46.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h	2019-06-13 05:46:58.000000000 -0400
@@ -20,7 +20,7 @@
 // ABPersonView provides a view for displaying and editing ABPerson objects in your
 // user interface.
 
-
+API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(uikitformac)
 @interface ABPersonView : NSView {
 @private
 	ABAddressBook *_addressBook;

```
