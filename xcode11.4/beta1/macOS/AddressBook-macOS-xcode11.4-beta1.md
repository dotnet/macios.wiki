#AddressBook.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h	2019-10-08 02:32:46.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABAddressBook.h	2020-01-29 02:43:37.000000000 -0500
@@ -53,7 +53,7 @@
     id                   _reserved8;
     
     void                *_reserved2;
-    void                *_reserved3;
+    void                *_reserved3 __unused;
     id                   _reserved4;
     NSMutableDictionary *_tableSchemas;
     NSMutableDictionary *_reserved5 __unused;
@@ -63,7 +63,7 @@
 
     id                   _reserved1;
 	
-    void                *_reserved6;
+    void                *_reserved6 __unused;
     void                *_reserved7 __unused;
 
     struct __ABBookflags {

```