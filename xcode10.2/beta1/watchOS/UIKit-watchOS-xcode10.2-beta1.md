#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/5475
``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode101.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-10-08 13:54:09.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-01-12 22:58:22.000000000 -0500
@@ -869,6 +869,8 @@
   SwiftName: UIAccessibility.HearingDeviceEar
 - Name: UIGuidedAccessRestrictionState
   SwiftName: UIAccessibility.GuidedAccessRestrictionState
+- Name: UIGuidedAccessErrorCode
+  SwiftName: UIAccessibility.GuidedAccessError
 Typedefs:
 - Name: NSAttributedStringDocumentAttributeKey
   SwiftName: NSAttributedString.DocumentAttributeKey
@@ -1471,6 +1473,8 @@
   SwiftName: tabBar
 - Name: UITrackingRunLoopMode
   SwiftName: tracking
+- Name: UIGuidedAccessErrorDomain
+  SwiftName: UIAccessibility.guidedAccessErrorDomain
 Functions:
 - Name: UIInterfaceOrientationIsPortrait
   SwiftName: "getter:UIInterfaceOrientation.isPortrait(self:)"
@@ -1592,6 +1596,8 @@
   SwiftName: "getter:UIAccessibility.isSpeakSelectionEnabled()"
 - Name: UIGuidedAccessRestrictionStateForIdentifier
   SwiftName: "UIAccessibility.guidedAccessRestrictionState(forIdentifier:)"
+- Name: UIGuidedAccessConfigureAccessibilityFeatures
+  SwiftName: "UIAccessibility.configureForGuidedAccess(features:enabled:completionHandler:)"
 SwiftVersions:
 #
 # Swift 4 and below specific conversions

```