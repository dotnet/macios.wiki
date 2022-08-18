#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/15694

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2022-06-28 23:19:15.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2022-07-19 01:07:25.000000000 -0400
@@ -30,6 +30,15 @@
     SwiftName: textLayoutFragment(for:)
 - Name: NSTextListElement
   Methods:
+  - Selector: "initWithParentElement:textList:contents:markerAttributes:childElements:"
+    MethodKind: Instance
+    SwiftName: init(parent:textList:contents:markerAttributes:children:)
+  - Selector: "textListElementWithContents:markerAttributes:textList:childElements:"
+    MethodKind: Class
+    SwiftName: init(contents:markerAttributes:textList:children:)
+  - Selector: "textListElementWithChildElements:textList:nestingLevel:"
+    MethodKind: Class
+    SwiftName: init(children:textList:nestingLevel:)
   - Selector: "childElements"
     MethodKind: Instance
     SwiftName: children
@@ -562,6 +571,15 @@
   - Selector: 'creatingOptionalGroupWithCustomizationIdentifier:inDefaultCustomization:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'initWithPrimaryAction:menu:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'initWithBarButtonSystemItem:primaryAction:menu:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'initWithTitle:image:target:action:menu:'
+    MethodKind: Instance
+    SwiftPrivate: true
 - Name: UIBarButtonItemGroup
   Methods:
   - Selector: 'fixedGroupWithRepresentativeItem:items:'
@@ -1216,6 +1234,30 @@
   - Selector: 'tabBarController:interactionControllerForAnimationController:'
     SwiftName: tabBarController(_:interactionControllerFor:)
     MethodKind: Instance
+- Name: UITextInput
+  Methods:
+  - Selector: 'willPresentEditMenuWithAnimator:'
+    SwiftName: willPresentEditMenu(animator:)
+    MethodKind: Instance
+  - Selector: 'willDismissEditMenuWithAnimator:'
+    SwiftName: willDismissEditMenu(animator:)
+    MethodKind: Instance
+- Name: UITextViewDelegate
+  Methods:
+  - Selector: 'textView:willPresentEditMenuWithAnimator:'
+    SwiftName: textView(_:willPresentEditMenuWith:)
+    MethodKind: Instance
+  - Selector: 'textView:willDismissEditMenuWithAnimator:'
+    SwiftName: textView(_:willDismissEditMenuWith:)
+    MethodKind: Instance
+- Name: UITextFieldDelegate
+  Methods:
+  - Selector: 'textField:willPresentEditMenuWithAnimator:'
+    SwiftName: textField(_:willPresentEditMenuWith:)
+    MethodKind: Instance
+  - Selector: 'textField:willDismissEditMenuWithAnimator:'
+    SwiftName: textField(_:willDismissEditMenuWith:)
+    MethodKind: Instance
 - Name: UITextPasteItem
   Methods:
   - Selector: 'setStringResult:'

```
