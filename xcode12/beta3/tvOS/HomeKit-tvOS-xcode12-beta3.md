#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes	2020-07-01 03:41:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes	2020-07-16 18:13:56.000000000 -0400
@@ -34,23 +34,6 @@
   - Selector: 'servicesWithTypes:'
     SwiftName: 'servicesWithTypes(_:)'
     MethodKind: Instance
-  - Selector: 'addRoomWithName:completionHandler:'
-    SwiftName: 'addRoom(name:completionHandler:)'
-    MethodKind: Instance
-  - Selector: 'addZoneWithName:completionHandler:'
-    SwiftName: 'addZone(name:completionHandler:)'
-    MethodKind: Instance
-  - Selector: 'addServiceGroupWithName:completionHandler:'
-    SwiftName: 'addServiceGroup(name:completionHandler:)'
-    MethodKind: Instance
-  - Selector: 'addActionSetWithName:completionHandler:'
-    SwiftName: 'addActionSet(name:completionHandler:)'
-    MethodKind: Instance
-- Name: HMHomeManager
-  Methods:
-  - Selector: 'addHomeWithName:completionHandler:'
-    SwiftName: 'addHome(name:completionHandler:)'
-    MethodKind: Instance
 - Name: HMTimerTrigger
   Methods:
   - Selector: 'initWithName:fireDate:timeZone:recurrence:recurrenceCalendar:'

```