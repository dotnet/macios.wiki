#EventKit.framework

``` diff
diff -ruN /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes
--- /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes	2019-01-12 22:11:12.000000000 -0500
+++ /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes	2019-01-31 00:48:05.000000000 -0500
@@ -3,6 +3,8 @@
 Tags:
 - Name: EKErrorCode
   NSErrorDomain: EKErrorDomain
+- Name: EKWeekday
+  EnumKind: NSClosedEnum
 SwiftVersions:
 - Version: 3
   Classes:

```