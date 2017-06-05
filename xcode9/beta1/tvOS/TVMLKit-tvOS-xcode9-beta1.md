#TVMLKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.apinotes	2017-05-18 22:57:59.000000000 -0400
@@ -0,0 +1,87 @@
+---
+Name: TVMLKit
+Classes:
+- Name: TVElementFactory
+  Methods:
+  - Selector: 'registerViewElementClass:forElementName:'
+    SwiftName: 'registerViewElementClass(_:elementName:)'
+    MethodKind: Class
+- Name: TVInterfaceFactory
+  Methods:
+  - Selector: 'imageForResource:'
+    SwiftName: 'resourceImage(name:)'
+    MethodKind: Instance
+  - Selector: 'viewForElement:existingView:'
+    SwiftName: 'makeView(element:existingView:)'
+    MethodKind: Instance
+  - Selector: 'viewControllerForElement:existingViewController:'
+    SwiftName: 'makeViewController(element:existingViewController:)'
+    MethodKind: Instance
+  - Selector: 'URLForResource:'
+    SwiftName: 'resourceURL(name:)'
+    MethodKind: Instance
+- Name: TVStyleFactory
+  Methods:
+  - Selector: 'registerStyle:withType:inherited:'
+    SwiftName: 'registerStyleName(_:type:inherited:)'
+    MethodKind: Class
+- Name: TVTextElement
+  Properties:
+  - Name: attributedText
+    SwiftName: attributedString
+  Methods:
+  - Selector: 'attributedStringWithFont:'
+    SwiftName: 'makeAttributedString(font:)'
+    MethodKind: Instance
+  - Selector: 'attributedStringWithFont:foregroundColor:textAlignment:'
+    SwiftName: 'makeAttributedString(font:foregroundColor:textAlignment:)'
+    MethodKind: Instance
+- Name: TVViewElement
+  Properties:
+  - Name: elementIdentifier
+    SwiftName: identifier
+  - Name: elementName
+    SwiftName: name
+  - Name: childViewElements
+    SwiftName: children
+  Methods:
+  - Selector: 'dispatchEventOfType:canBubble:cancellable:extraInfo:completion:'
+    SwiftName: 'dispatchEvent(type:canBubble:cancellable:extraInfo:completion:)'
+    MethodKind: Instance
+  - Selector: 'dispatchEventWithName:canBubble:cancellable:extraInfo:completion:'
+    SwiftName: 'dispatchEvent(name:canBubble:cancellable:extraInfo:completion:)'
+    MethodKind: Instance
+- Name: TVViewElementStyle
+  Methods:
+  - Selector: 'valueForStyleProperty:'
+    SwiftName: 'value(propertyName:)'
+    MethodKind: Instance
+Protocols:
+- Name: TVApplicationControllerDelegate
+  Methods:
+  - Selector: 'appController:didFinishLaunchingWithOptions:'
+    SwiftName: 'appController(_:didFinishLaunching:)'
+    MethodKind: Instance
+  - Selector: 'appController:didFailWithError:'
+    SwiftName: 'appController(_:didFail:)'
+    MethodKind: Instance
+  - Selector: 'appController:didStopWithOptions:'
+    SwiftName: 'appController(_:didStop:)'
+    MethodKind: Instance
+- Name: TVInterfaceCreating
+  Methods:
+  - Selector: 'imageForResource:'
+    SwiftName: 'resourceImage(name:)'
+    MethodKind: Instance
+  - Selector: 'viewForElement:existingView:'
+    SwiftName: 'makeView(element:existingView:)'
+    MethodKind: Instance
+  - Selector: 'viewControllerForElement:existingViewController:'
+    SwiftName: 'makeViewController(element:existingViewController:)'
+    MethodKind: Instance
+  - Selector: 'URLForResource:'
+    SwiftName: 'resourceURL(name:)'
+    MethodKind: Instance
+Enumerators:
+- Name: TVElementUpdateTypeSelf
+  SwiftName: node
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElementStyle.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElementStyle.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElementStyle.h	2016-08-12 01:08:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElementStyle.h	2017-05-18 22:57:59.000000000 -0400
@@ -18,7 +18,10 @@
     
     TVElementAlignmentLeft,
     TVElementAlignmentCenter,
-    TVElementAlignmentRight
+    TVElementAlignmentRight,
+    
+    TVElementAlignmentLeading,
+    TVElementAlignmentTrailing,
 } NS_ENUM_AVAILABLE_IOS(9_0);
 
 typedef NS_ENUM(NSInteger, TVElementContentAlignment) {
@@ -42,7 +45,14 @@
     TVElementPositionBottomLeft,
     TVElementPositionBottomRight,
     TVElementPositionHeader,
-    TVElementPositionFooter
+    TVElementPositionFooter,
+
+    TVElementPositionLeading,
+    TVElementPositionTrailing,
+    TVElementPositionTopLeading,
+    TVElementPositionTopTrailing,
+    TVElementPositionBottomLeading,
+    TVElementPositionBottomTrailing,
 } NS_ENUM_AVAILABLE_IOS(9_0);
 
 /*!

```