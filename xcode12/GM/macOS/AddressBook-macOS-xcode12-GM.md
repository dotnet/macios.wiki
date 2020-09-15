#AddressBook.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2020-08-13 13:18:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2020-08-10 13:41:07.000000000 -0400
@@ -20,8 +20,7 @@
 
 @class ABRecord, ABPerson, ABGroup;
 
-API_AVAILABLE(macos(10.3))
-API_UNAVAILABLE(macCatalyst)
+API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(macCatalyst)
 @interface ABPeoplePickerView : NSView {
 @private
     id _reserved1 __unused;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h	2020-08-13 13:18:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPicker.h	2020-08-10 13:41:07.000000000 -0400
@@ -4,14 +4,15 @@
 
 #import <Cocoa/Cocoa.h>
 
+#ifdef __x86_64__
+
 @protocol ABPersonPickerDelegate;
 
 /*!
  * @abstract ABPersonPicker is a popover-based person picker for choosing an ABPerson or ABPerson's value, such as a phone number or email address.
  */
 OBJC_GC_UNAVAILABLE
-API_AVAILABLE(macos(10.9))
-API_UNAVAILABLE(macCatalyst)
+API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(macCatalyst)
 @interface ABPersonPicker : NSObject
 
 /*!
@@ -36,3 +37,5 @@
 - (void)close;
 
 @end
+
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h	2020-08-13 13:18:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonPickerDelegate.h	2020-08-10 13:41:07.000000000 -0400
@@ -8,8 +8,7 @@
 @class ABPerson;
 
 OBJC_GC_UNAVAILABLE
-API_AVAILABLE(macos(10.9))
-API_UNAVAILABLE(macCatalyst)
+API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(macCatalyst)
 @protocol ABPersonPickerDelegate <NSObject>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h	2020-08-13 13:18:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h	2020-08-10 13:41:07.000000000 -0400
@@ -20,8 +20,7 @@
 // ABPersonView provides a view for displaying and editing ABPerson objects in your
 // user interface.
 
-API_AVAILABLE(macos(10.7))
-API_UNAVAILABLE(macCatalyst)
+API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(macCatalyst)
 @interface ABPersonView : NSView {
 @private
 	ABAddressBook *_addressBook;

```