#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/5475
``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2018-10-16 01:39:47.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2019-01-22 13:13:40.000000000 -0500
@@ -20,7 +20,7 @@
 #import <UIKit/UIAccessibilityElement.h>
 #import <UIKit/UIAccessibilityIdentification.h>
 #import <UIKit/UIAccessibilityZoom.h>
-#import <UIKit/UIGuidedAccessRestrictions.h>
+#import <UIKit/UIGuidedAccess.h>
 #import <UIKit/UIAccessibilityLocationDescriptor.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h	2019-01-22 12:26:42.000000000 -0500
@@ -0,0 +1,99 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGuidedAccess.h>)
+//
+//  UIGuidedAccess.h
+//  UIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN NSErrorDomain const UIGuidedAccessErrorDomain API_AVAILABLE(ios(12.2));
+
+typedef NS_ERROR_ENUM(UIGuidedAccessErrorDomain, UIGuidedAccessErrorCode) {
+    // The application is not authorized to perform the requested action. For example, it may have requested a configuration change but is not locked into Single App Mode via a configuration profile.
+    UIGuidedAccessErrorPermissionDenied,
+    // Generic failure.
+    UIGuidedAccessErrorFailed = NSIntegerMax
+} API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(watchos, tvos);
+
+/*
+ UIGuidedAccessRestrictions
+ 
+ Guided Access is a feature that restricts iOS to running only one app, while disabling the use of hardware buttons.
+ 
+ The UIGuidedAccessRestrictions protocol allows an app to specify additional features that can be disabled by users when in Guided Access mode.
+ 
+ For example, a Photos-based app could disallow photo deletion.
+ If the user disabled photo deletion, guidedAccessRestrictionWithIdentifier:willChangeState: will be called.
+ The app should then completely remove the ability to delete photos through any user interface mechanism.
+ 
+ The app should provide the list of semantic features that are desirable to be disabled while running in Guided Access mode.
+ */
+
+typedef NS_ENUM(NSInteger, UIGuidedAccessRestrictionState) {
+    UIGuidedAccessRestrictionStateAllow,
+    UIGuidedAccessRestrictionStateDeny
+};
+
+/*
+ UIGuidedAccessRestrictionDelegate
+ 
+ Implement on the application delegate to present the user with additional Guided Access restrictions.
+ 
+ The initial state of all Guided Access restrictions is UIGuidedAccessRestrictionStateAllow.
+ */
+NS_CLASS_AVAILABLE_IOS(7_0) @protocol UIGuidedAccessRestrictionDelegate <NSObject>
+
+@required
+
+/*
+ Returns a list of restriction identifiers in the order they will be presented to the user.
+ Each restriction identifier must be unique string.
+ For example: com.MyCompany.MyApp.SomeRestrictionIdentifier
+ */
+#if UIKIT_DEFINE_AS_PROPERTIES
+@property(nonatomic, readonly, nullable) NSArray<NSString *> *guidedAccessRestrictionIdentifiers;
+#else
+- (nullable NSArray<NSString *> *)guidedAccessRestrictionIdentifiers;
+#endif
+
+// Called each time the restriction associated with the identifier changes state.
+- (void)guidedAccessRestrictionWithIdentifier:(NSString *)restrictionIdentifier didChangeState:(UIGuidedAccessRestrictionState)newRestrictionState;
+
+// Returns a localized string that describes the restriction associated with the identifier.
+- (nullable NSString *)textForGuidedAccessRestrictionWithIdentifier:(NSString *)restrictionIdentifier;
+
+@optional
+
+// Returns a localized string that gives additional detail about the restriction associated with the identifier.
+- (nullable NSString *)detailTextForGuidedAccessRestrictionWithIdentifier:(NSString *)restrictionIdentifier;
+
+@end
+
+// Returns the state of the restriction associated with the identifier.
+UIKIT_EXTERN UIGuidedAccessRestrictionState UIGuidedAccessRestrictionStateForIdentifier(NSString *restrictionIdentifier) NS_AVAILABLE_IOS(7_0);
+
+/*
+ * Applications that are locked into Guided Access via a Single App Mode profile are granted the ability to configure certain accessibility features,
+ * to support kiosk deployments. If your app is locked into Single App Mode, you can use the UIGuidedAccessConfigureAccessibilityFeatures function
+ * to configure what accessibility features are enabled.
+ */
+typedef NS_OPTIONS(NSUInteger, UIGuidedAccessAccessibilityFeature) {
+    UIGuidedAccessAccessibilityFeatureVoiceOver        = 1 << 0,
+    UIGuidedAccessAccessibilityFeatureZoom             = 1 << 1,
+    UIGuidedAccessAccessibilityFeatureAssistiveTouch   = 1 << 2,
+    UIGuidedAccessAccessibilityFeatureInvertColors     = 1 << 3,
+    UIGuidedAccessAccessibilityFeatureGrayscaleDisplay = 1 << 4,
+} API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(watchos, tvos);
+
+UIKIT_EXTERN void UIGuidedAccessConfigureAccessibilityFeatures(UIGuidedAccessAccessibilityFeature features, BOOL enabled, void (^completion)(BOOL success, NSError *error)) API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(watchos, tvos);
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGuidedAccess.h>
+#endif
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h	2018-10-16 01:39:20.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h	2019-01-22 13:13:41.000000000 -0500
@@ -6,69 +6,8 @@
 //  Copyright (c) 2012-2018 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
-#import <UIKit/UIKitDefines.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*
- UIGuidedAccessRestrictions
- 
- Guided Access is a feature that restricts iOS to running only one app, while disabling the use of hardware buttons.
- 
- This protocol allows an app to specify additional features that can be disabled by users when in Guided Access mode.
- 
- For example, a Photos-based app could disallow photo deletion.
- If the user disabled photo deletion, guidedAccessRestrictionWithIdentifier:willChangeState: will be called.
- The app should then completely remove the ability to delete photos through any user interface mechanism.
- 
- The app should provide the list of semantic features that are desirable to be disabled while running in Guided Access mode.
- */
-
-typedef NS_ENUM(NSInteger, UIGuidedAccessRestrictionState) {
-    UIGuidedAccessRestrictionStateAllow,
-    UIGuidedAccessRestrictionStateDeny
-};
-
-/*
- UIGuidedAccessRestrictionDelegate
- 
- Implement on the application delegate to present the user with additional Guided Access restrictions.
- 
- The initial state of all Guided Access restrictions is UIGuidedAccessRestrictionStateAllow.
- */
-NS_CLASS_AVAILABLE_IOS(7_0) @protocol UIGuidedAccessRestrictionDelegate <NSObject>
-
-@required
-
-/*
- Returns a list of restriction identifiers in the order they will be presented to the user.
- Each restriction identifier must be unique string.
- For example: com.MyCompany.MyApp.SomeRestrictionIdentifier
- */
-#if UIKIT_DEFINE_AS_PROPERTIES
-@property(nonatomic, readonly, nullable) NSArray<NSString *> *guidedAccessRestrictionIdentifiers;
-#else
-- (nullable NSArray<NSString *> *)guidedAccessRestrictionIdentifiers;
-#endif
-
-// Called each time the restriction associated with the identifier changes state.
-- (void)guidedAccessRestrictionWithIdentifier:(NSString *)restrictionIdentifier didChangeState:(UIGuidedAccessRestrictionState)newRestrictionState;
-
-// Returns a localized string that describes the restriction associated with the identifier.
-- (nullable NSString *)textForGuidedAccessRestrictionWithIdentifier:(NSString *)restrictionIdentifier;
-
-@optional
-
-// Returns a localized string that gives additional detail about the restriction associated with the identifier.
-- (nullable NSString *)detailTextForGuidedAccessRestrictionWithIdentifier:(NSString *)restrictionIdentifier;
-
-@end
-
-// Returns the state of the restriction associated with the identifier.
-UIKIT_EXTERN UIGuidedAccessRestrictionState UIGuidedAccessRestrictionStateForIdentifier(NSString *restrictionIdentifier) NS_AVAILABLE_IOS(7_0);
-
-NS_ASSUME_NONNULL_END
+// This header exists for backwards compatibility. The relevant declarations have moved into UIGuidedAccess.h
+#import <UIKit/UIGuidedAccess.h>
 
 #else
 #import <UIKitCore/UIGuidedAccessRestrictions.h>
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-10-08 13:54:09.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-01-12 22:58:22.000000000 -0500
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