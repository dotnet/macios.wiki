#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/15694

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2022-05-28 00:58:39.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2022-06-15 23:36:44.000000000 -0400
@@ -161,21 +161,27 @@
     SwiftName: estimated(_:)
 - Name: NSCollectionLayoutGroup
   Methods:
-  - Selector: "horizontalGroupWithLayoutSize:subitem:count:"
+  - Selector: "horizontalGroupWithLayoutSize:repeatingSubitem:count:"
     MethodKind: Class
-    SwiftName: horizontal(layoutSize:subitem:count:)
+    SwiftName: horizontal(layoutSize:repeatingSubitem:count:)
   - Selector: "horizontalGroupWithLayoutSize:subitems:"
     MethodKind: Class
     SwiftName: horizontal(layoutSize:subitems:)
-  - Selector: "verticalGroupWithLayoutSize:subitem:count:"
+  - Selector: "verticalGroupWithLayoutSize:repeatingSubitem:count:"
     MethodKind: Class
-    SwiftName: vertical(layoutSize:subitem:count:)
+    SwiftName: vertical(layoutSize:repeatingSubitem:count:)
   - Selector: "verticalGroupWithLayoutSize:subitems:"
     MethodKind: Class
     SwiftName: vertical(layoutSize:subitems:)
   - Selector: "customGroupWithLayoutSize:itemProvider:"
     MethodKind: Class
     SwiftName: custom(layoutSize:itemProvider:)
+  - Selector: "horizontalGroupWithLayoutSize:subitem:count:" #deprecated
+    MethodKind: Class
+    SwiftName: horizontal(layoutSize:subitem:count:)
+  - Selector: "verticalGroupWithLayoutSize:subitem:count:" #deprecated
+    MethodKind: Class
+    SwiftName: vertical(layoutSize:subitem:count:)
 - Name: NSCollectionLayoutSection
   Methods:
   - Selector: "sectionWithGroup:"
@@ -1486,6 +1492,8 @@
   SwiftPrivate: true
 - Name: UIButtonConfigurationMacIdiomStyle
   SwiftPrivate: true
+- Name: UIButtonConfigurationIndicator
+  SwiftPrivate: true
 - Name: UIDatePickerMode
   SwiftName: UIDatePicker.Mode
 - Name: UISwitchStyle

```
