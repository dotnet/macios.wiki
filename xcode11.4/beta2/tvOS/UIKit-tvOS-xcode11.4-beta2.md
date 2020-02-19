#UIKit.framework

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2020-02-03 05:19:10.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2020-02-13 14:28:00.000000000 -0500
@@ -50,6 +50,7 @@
 @property(nonatomic,readonly) UIButtonType buttonType;
 
 
+
 // you can set the image, title color, title shadow color, and background image to use for each state. you can specify data
 // for a combined state by using the flags added together. in general, you should specify a value for the normal state to be used
 // by other states which don't have a custom value set
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-01-31 23:22:05.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-02-13 02:43:43.000000000 -0500
@@ -1656,6 +1656,30 @@
   SwiftName: UIKeyCommand.inputHome
 - Name: UIKeyInputEnd
   SwiftName: UIKeyCommand.inputEnd
+- Name: UIKeyInputF1
+  SwiftName: UIKeyCommand.f1
+- Name: UIKeyInputF2
+  SwiftName: UIKeyCommand.f2
+- Name: UIKeyInputF3
+  SwiftName: UIKeyCommand.f3
+- Name: UIKeyInputF4
+  SwiftName: UIKeyCommand.f4
+- Name: UIKeyInputF5
+  SwiftName: UIKeyCommand.f5
+- Name: UIKeyInputF6
+  SwiftName: UIKeyCommand.f6
+- Name: UIKeyInputF7
+  SwiftName: UIKeyCommand.f7
+- Name: UIKeyInputF8
+  SwiftName: UIKeyCommand.f8
+- Name: UIKeyInputF9
+  SwiftName: UIKeyCommand.f9
+- Name: UIKeyInputF10
+  SwiftName: UIKeyCommand.f10
+- Name: UIKeyInputF11
+  SwiftName: UIKeyCommand.f11
+- Name: UIKeyInputF12
+  SwiftName: UIKeyCommand.f12
 - Name: NSUserActivityDocumentURLKey
   SwiftName: UIDocument.userActivityURLKey
 - Name: UIViewControllerHierarchyInconsistencyException
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2020-02-03 00:51:23.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2020-02-13 14:28:00.000000000 -0500
@@ -155,6 +155,19 @@
 UIKIT_EXTERN NSString *const UIKeyInputPageDown        API_AVAILABLE(ios(8.0));
 UIKIT_EXTERN NSString *const UIKeyInputHome            API_AVAILABLE(ios(13.0));
 UIKIT_EXTERN NSString *const UIKeyInputEnd             API_AVAILABLE(ios(13.0));
+UIKIT_EXTERN NSString *const UIKeyInputF1              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF1              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF2              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF3              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF4              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF5              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF6              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF7              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF8              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF9              API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF10             API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF11             API_AVAILABLE(ios(13.4));
+UIKIT_EXTERN NSString *const UIKeyInputF12             API_AVAILABLE(ios(13.4));
 
 @interface UIResponder (ActivityContinuation) <UIUserActivityRestoring>
 @property (nullable, nonatomic, strong) NSUserActivity *userActivity API_AVAILABLE(ios(8.0));

```