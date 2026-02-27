#AddressBook.framework

``` diff
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABActionsC.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABActionsC.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABActionsC.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABActionsC.h	2026-02-16 07:39:26
@@ -8,12 +8,12 @@
 #ifndef __ABACTIONSC__
 #define __ABACTIONSC__
 
+#include <AddressBook/ABAddressBookC.h>
+#include <CoreFoundation/CoreFoundation.h>
+
 #if defined(__cplusplus)
 extern "C" {
 #endif
-
-#include <AddressBook/ABAddressBookC.h>
-#include <CoreFoundation/CoreFoundation.h>
 
 // --------------------------------------------------------------------------------
 //      Action Support
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h	2026-02-16 07:39:26
@@ -11,6 +11,10 @@
 #import <AddressBook/ABTypedefs.h>
 #import <AddressBook/ABGlobals.h>
 
+#if defined(__cplusplus)
+extern "C" {
+#endif
+
 enum {
 	ABAddRecordsError = 1001,
 	ABRemoveRecordsError = 1002,
@@ -21,6 +25,10 @@
 
 extern NSString *ABAddressBookErrorDomain AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
 extern NSString *ABMultiValueIdentifiersErrorKey AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+
+#if defined(__cplusplus)
+}
+#endif
 
 @class ABRecord;
 @class ABPerson;
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBookC.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBookC.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBookC.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBookC.h	2026-02-16 07:39:26
@@ -8,13 +8,13 @@
 #ifndef __ADDRESSBOOKC__
 #define __ADDRESSBOOKC__
 
-#if defined(__cplusplus)
-extern "C" {
-#endif
-
 #include <CoreFoundation/CoreFoundation.h>
 #include <AddressBook/ABTypedefs.h>
 #include <AddressBook/ABGlobalsC.h>
+
+#if defined(__cplusplus)
+extern "C" {
+#endif
 
 typedef void                            *ABRecordRef;
 typedef struct __ABPerson               *ABPersonRef;
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobals.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobals.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobals.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobals.h	2026-02-16 07:39:26
@@ -11,6 +11,10 @@
 
 #import <Foundation/Foundation.h>
 
+#if defined(__cplusplus)
+extern "C" {
+#endif
+
 // ================================================================
 //      Global Table properties
 // ================================================================
@@ -285,6 +289,10 @@
     // Returns the localized version of built in properties, labels or keys
     // Returns propertyOrLabel if not found (e.g. if not built in)
 NSString *ABLocalizedPropertyOrLabel(NSString *propertyOrLabel);
+
+#if defined(__cplusplus)
+}
+#endif
 
 #endif // __ABGLOBALS__
 
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobalsC.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobalsC.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobalsC.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGlobalsC.h	2026-02-16 07:39:26
@@ -13,6 +13,10 @@
 
 #include <CoreFoundation/CoreFoundation.h>
 
+#if defined(__cplusplus)
+extern "C" {
+#endif
+
 // NOTE: This header is for C programmers. For Objective-C use ABGlobals.h
 
 // ================================================================
@@ -264,6 +268,10 @@
 extern CFStringRef const kABInsertedRecords         AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
 extern CFStringRef const kABUpdatedRecords          AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
 extern CFStringRef const kABDeletedRecords          AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+
+#if defined(__cplusplus)
+}
+#endif
 
 #endif
 #endif
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerC.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerC.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerC.h	2025-11-09 05:35:30
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerC.h	2026-02-16 07:39:26
@@ -8,12 +8,12 @@
 #ifndef __PEOPLEPICKERC__
 #define __PEOPLEPICKERC__
 
+#include <CoreFoundation/CoreFoundation.h>
+#include <AddressBook/ABAddressBookC.h>
+
 #if defined(__cplusplus)
 extern "C" {
 #endif
-
-#include <CoreFoundation/CoreFoundation.h>
-#include <AddressBook/ABAddressBookC.h>
 
 #if TARGET_OS_OSX
 #include <Carbon/Carbon.h>
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABTypedefs.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABTypedefs.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABTypedefs.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABTypedefs.h	2026-02-16 07:39:26
@@ -11,6 +11,10 @@
 
 #include <CoreFoundation/CoreFoundation.h>
 
+#if defined(__cplusplus)
+extern "C" {
+#endif
+
 // These typedefs are CFIndexes rather then NSIntegers because
 // they're used in the C API as well as the Obj-C one.
 
@@ -89,5 +93,8 @@
 };
 typedef CFIndex ABSearchConjunction;
 
+#if defined(__cplusplus)
+}
+#endif
 
 #endif
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h	2026-02-16 07:39:26
@@ -6,11 +6,6 @@
 //
 
 #if __OBJC__
-
-#if defined(__cplusplus)
-extern "C" {
-#endif
-
     #import <AddressBook/ABTypedefs.h>
     #import <AddressBook/ABGlobals.h>
     #import <AddressBook/ABAddressBook.h>
@@ -20,9 +15,6 @@
     #import <AddressBook/ABImageLoading.h>
     #import <AddressBook/ABSearchElement.h>
     #import <AddressBook/ABMultiValue.h>
-#if defined(__cplusplus)
-}
-#endif
 #else
     #include <AddressBook/ABTypedefs.h>
     #include <AddressBook/ABGlobalsC.h>
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBookUI.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBookUI.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBookUI.h	2025-11-09 05:35:29
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBookUI.h	2026-02-16 07:39:26
@@ -6,17 +6,13 @@
 //
 
 #if __OBJC__
-#if defined(__cplusplus)
-extern "C" {
-#endif
-    #import <AddressBook/ABPeoplePickerView.h>
+
+#import <AddressBook/ABPeoplePickerView.h>
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_7
-    #import <AddressBook/ABPersonView.h>
+#import <AddressBook/ABPersonView.h>
 #endif
-    #import <AddressBook/ABActions.h>
-#if defined(__cplusplus)
-}
-#endif
+#import <AddressBook/ABActions.h>
+
 #else
     #include <AddressBook/ABPeoplePickerC.h>
     #include <AddressBook/ABActionsC.h>

```