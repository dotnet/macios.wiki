#EventKit.framework

``` diff
diff -ruN /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes
--- /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes	2019-01-12 00:22:20.000000000 -0500
+++ /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/EventKit.framework/Headers/EventKit.apinotes	2019-01-29 01:19:43.000000000 -0500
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