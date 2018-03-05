#Contacts.framework
##Alex
``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2018-02-11 00:12:42.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2018-02-25 01:04:15.000000000 -0500
@@ -16,7 +16,8 @@
     CNErrorCodeDataAccessError = 2,
     
     CNErrorCodeAuthorizationDenied = 100,
-    
+    CNErrorCodeNoAccessableWritableContainers NS_ENUM_AVAILABLE(10_13_3, 11_3) = 101,
+
     CNErrorCodeRecordDoesNotExist = 200,
     CNErrorCodeInsertedRecordAlreadyExists = 201,
     CNErrorCodeContainmentCycle = 202,

```