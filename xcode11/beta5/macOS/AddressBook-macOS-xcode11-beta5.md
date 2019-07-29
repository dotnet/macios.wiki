#AddressBook.framework

``` diff
diff -ruN /tmp/16603-10181/AddressBook.framework/Headers/ABPeoplePickerView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h
--- /tmp/16603-10181/AddressBook.framework/Headers/ABPeoplePickerView.h	2019-07-29 14:47:27.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2019-07-25 17:55:34.000000000 -0400
@@ -20,7 +20,7 @@
 
 @class ABRecord, ABPerson, ABGroup;
 
-API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(uikitformac)
+API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(macCatalyst)
 @interface ABPeoplePickerView : NSView {
 @private
     id _reserved1 __unused;
diff -ruN /tmp/16603-10181/AddressBook.framework/Headers/ABPersonPicker.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h
--- /tmp/16603-10181/AddressBook.framework/Headers/ABPersonPicker.h	2019-07-29 14:47:27.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h	2019-07-25 17:55:34.000000000 -0400
@@ -12,7 +12,7 @@
  * @abstract ABPersonPicker is a popover-based person picker for choosing an ABPerson or ABPerson's value, such as a phone number or email address.
  */
 OBJC_GC_UNAVAILABLE
-API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(uikitformac)
+API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(macCatalyst)
 @interface ABPersonPicker : NSObject
 
 /*!
diff -ruN /tmp/16603-10181/AddressBook.framework/Headers/ABPersonPickerDelegate.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h
--- /tmp/16603-10181/AddressBook.framework/Headers/ABPersonPickerDelegate.h	2019-07-29 14:47:27.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h	2019-07-25 17:55:34.000000000 -0400
@@ -8,7 +8,7 @@
 @class ABPerson;
 
 OBJC_GC_UNAVAILABLE
-API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(uikitformac)
+API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(macCatalyst)
 @protocol ABPersonPickerDelegate <NSObject>
 
 /*!
diff -ruN /tmp/16603-10181/AddressBook.framework/Headers/ABPersonView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h
--- /tmp/16603-10181/AddressBook.framework/Headers/ABPersonView.h	2019-07-29 14:47:27.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h	2019-07-25 17:55:34.000000000 -0400
@@ -20,7 +20,7 @@
 // ABPersonView provides a view for displaying and editing ABPerson objects in your
 // user interface.
 
-API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(uikitformac)
+API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(macCatalyst)
 @interface ABPersonView : NSView {
 @private
 	ABAddressBook *_addressBook;

```