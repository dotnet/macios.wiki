#AddressBook.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h	2021-08-04 00:40:36.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h	2021-03-16 04:44:08.000000000 -0400
@@ -48,6 +48,39 @@
 // ================================================================
 
 @interface ABAddressBook : NSObject
+{
+@private
+    id                   _reserved8;
+    
+    void                *_reserved2;
+    void                *_reserved3 __unused;
+    id                   _reserved4;
+    NSMutableDictionary *_tableSchemas;
+    NSMutableDictionary *_reserved5 __unused;
+    void                *_converterPort __unused;
+    NSTimer             *_inactivityTimer;
+    id                   _reserved;
+
+    id                   _reserved1;
+	
+    void                *_reserved6 __unused;
+    void                *_reserved7 __unused;
+
+    struct __ABBookflags {
+        unsigned int     hasUnsavedChanges:1;
+        unsigned int     readOnly:1;
+        unsigned int     importMe:1;
+        unsigned int     needConversion:1; // only used for puma conversion
+        unsigned int     cleanedUp:1;
+        unsigned int     importTips:1;
+        unsigned int     restoreFromMetaData:1;
+        unsigned int     prefsNeedSync:1;
+        unsigned int     waitingForReset:1;
+        unsigned int     enforcesConstraints:1;
+        unsigned int     tracksAllSources:1;
+        unsigned int     _reserved:21;
+    } _flags;
+}
 
 + (ABAddressBook *)sharedAddressBook;
     // Returns the unique shared instance of ABAddressBook
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGroup.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGroup.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGroup.h	2021-08-04 00:40:36.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABGroup.h	2021-03-16 04:44:08.000000000 -0400
@@ -21,6 +21,11 @@
 // No recursions allowed
 
 @interface ABGroup : ABRecord
+{
+@private
+    id _groupReserved1 __unused;
+    id _groupReserved2 __unused;
+}
 
 - (NSArray *)members;
     // Returns an array of ABPerson.
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABMultiValue.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABMultiValue.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABMultiValue.h	2021-08-04 00:40:36.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABMultiValue.h	2021-03-16 04:44:08.000000000 -0400
@@ -24,6 +24,13 @@
 //
 
 @interface ABMultiValue : NSObject <NSCopying, NSMutableCopying, NSFastEnumeration>
+{
+@protected
+    NSMutableArray      *_identifiers;
+    NSMutableArray      *_labels;
+    NSMutableArray      *_values;
+    NSString            *_primaryIdentifier;
+}
 
 - (NSUInteger)count;
     // Returns the number of value/label pairs
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2021-08-07 05:22:37.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2021-08-03 21:52:11.000000000 -0400
@@ -22,7 +22,19 @@
 
 API_AVAILABLE(macos(10.3))
 API_UNAVAILABLE(macCatalyst)
-@interface ABPeoplePickerView : NSView
+@interface ABPeoplePickerView : NSView {
+@private
+    id _reserved1 __unused;
+    id _reserved2 __unused;
+    id _reserved3 __unused;
+    id _reserved4 __unused;
+    id _reserved5 __unused;
+    SEL    _reserved6 __unused;
+    SEL    _reserved7 __unused;
+    id _reserved8 __unused;
+    id _reserved9 __unused;
+    id _reserved10 __unused;
+}
 
 /*
  * Look and Feel
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h	2021-08-07 05:22:37.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPersonView.h	2021-08-03 21:52:11.000000000 -0400
@@ -22,7 +22,17 @@
 
 API_AVAILABLE(macos(10.7))
 API_UNAVAILABLE(macCatalyst)
-@interface ABPersonView : NSView
+@interface ABPersonView : NSView {
+@private
+	ABAddressBook *_addressBook;
+    id _styleProvider;
+    id _adapter;
+    id _remoteView;
+	id _reserved1 __unused;
+    id _reserved2 __unused;
+    id _reserved3 __unused;
+    id _reserved4 __unused;
+}
 
 @property (assign) BOOL editing;
 // A Boolean value that determines whether the receiver is in editing mode.
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABRecord.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABRecord.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABRecord.h	2021-08-04 00:40:37.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABRecord.h	2021-03-16 04:44:08.000000000 -0400
@@ -19,6 +19,20 @@
 // ABRecord represents a row in the AddressBook database
 
 @interface ABRecord : NSObject
+{
+@private
+	id		_databaseImpl;
+	id   _reserved1;
+	id   _reserved2;
+	id   _reserved3;
+// pre leopard:
+/*
+    NSString            *_UIDString;
+    NSMutableDictionary *_changedProperties;
+    NSMutableDictionary *_temporaryCache;
+    unsigned int         _hash;
+*/
+}
 
 - (id)init;
 	// on Mac OS X 10.5 and later equivalent to initWithAddressBook:[ABAddressBook addressBook]
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h	2021-08-04 00:40:36.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/AddressBook.h	2021-03-16 04:44:08.000000000 -0400
@@ -27,6 +27,5 @@
     #include <AddressBook/ABTypedefs.h>
     #include <AddressBook/ABGlobalsC.h>
     #include <AddressBook/ABAddressBookC.h>
-    #include <AddressBook/ABActionsC.h>
 #endif
 

```