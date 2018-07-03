#UIKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-06-13 01:12:49.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-06-25 09:44:10.000000000 -0400
@@ -5,6 +5,15 @@
 ---
 Name: UIKit
 Classes:
+- Name: UIActivityIndicatorView
+  Methods:
+  - Selector: "initWithActivityIndicatorStyle:"
+    MethodKind: Instance
+    SwiftName: init(style:)
+  Properties:
+  - Name: activityIndicatorViewStyle
+    PropertyKind: Instance
+    SwiftName: style
 - Name: UIBezierPath
   Methods:
   - Selector: 'reversing'
@@ -1696,6 +1705,17 @@
     Properties:
     - Name: collectionView
       Nullability: O
+  - Name: UIActivityIndicatorView
+    Methods:
+    - Selector: "initWithActivityIndicatorStyle:"
+      MethodKind: Instance
+      SwiftName: init(activityIndicatorStyle:)
+    Properties:
+    - Name: activityIndicatorViewStyle
+      PropertyKind: Instance
+      SwiftName: activityIndicatorViewStyle
+    - Name: color
+      Nullability: O
   - Name: UIApplicationShortcutItem
     Methods:
     - Selector: "initWithType:localizedTitle:localizedSubtitle:icon:userInfo:"
@@ -1703,16 +1723,6 @@
       Parameters:
       - Position: 4
         Type: "NSDictionary * _Nullable"
-  - Name: UIDocument
-    Methods:
-    - Selector: "writeContents:andAttributes:safelyToURL:forSaveOperation:error:"
-      MethodKind: Instance
-      Parameters:
-      - Position: 1
-        Type: "NSDictionary * _Nullable"
-    - Selector: "fileAttributesToWriteToURL:forSaveOperation:error:"
-      MethodKind: Instance
-      ResultType: "NSDictionary * _Nullable"
   - Name: UIPasteboard
     Methods:
     - Selector: "dataForPasteboardType:inItemSet:"

```