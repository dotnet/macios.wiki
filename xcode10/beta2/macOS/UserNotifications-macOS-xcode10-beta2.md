#UserNotifications.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UserNotifications.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UserNotifications.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UserNotifications.apinotes	2018-05-15 15:30:07.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UserNotifications.apinotes	2018-06-10 00:49:51.000000000 -0400
@@ -8,6 +8,9 @@
     - Name: defaultSound
       PropertyKind: Class
       SwiftImportAsAccessors: true
+  Typedefs:
+  - Name: UNNotificationSoundName
+    SwiftWrapper: none
 Tags:
 - Name: UNErrorCode
   NSErrorDomain: UNErrorDomain

```