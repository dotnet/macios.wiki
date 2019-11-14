#AppKit.framework

https://github.com/xamarin/xamarin-macios/pull/7295

``` diff
diff -ruN /tmp/20144-16294/AppKit.framework/Headers/NSButtonTouchBarItem.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonTouchBarItem.h
--- /tmp/20144-16294/AppKit.framework/Headers/NSButtonTouchBarItem.h	2019-07-17 15:21:54.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonTouchBarItem.h	2019-07-10 23:57:25.000000000 -0400
@@ -45,6 +45,8 @@
 @property (nullable, weak) id target;
 @property (nullable ) SEL action;
 
+@property (getter=isEnabled) BOOL enabled;
+
 /// The localized string labelling this item during user customization. The default value is empty string.
 @property (readwrite, copy, null_resettable) NSString *customizationLabel;
 
diff -ruN /tmp/20144-16294/AppKit.framework/Headers/NSDataAsset.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h
--- /tmp/20144-16294/AppKit.framework/Headers/NSDataAsset.h	2019-07-17 15:21:54.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h	2019-07-10 23:57:23.000000000 -0400
@@ -10,12 +10,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSDataAssetName NS_SWIFT_BRIDGED_TYPEDEF;
+#if !__NSDATAASSET_SHARED_SECTION__
+#define __NSDATAASSET_SHARED_SECTION__ 1
+
+typedef NSString * NSDataAssetName NS_SWIFT_BRIDGED_TYPEDEF API_AVAILABLE(ios(9.0), macos(10.11), tvos(9.0), watchos(2.0));
 
diff -ruN /tmp/20144-16294/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /tmp/20144-16294/AppKit.framework/Headers/NSLayoutConstraint.h	2019-07-17 15:21:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2019-07-10 23:57:23.000000000 -0400
@@ -340,6 +340,13 @@
 
 - (NSLayoutPriority)contentCompressionResistancePriorityForOrientation:(NSLayoutConstraintOrientation)orientation API_AVAILABLE(macos(10.7));
 - (void)setContentCompressionResistancePriority:(NSLayoutPriority)priority forOrientation:(NSLayoutConstraintOrientation)orientation API_AVAILABLE(macos(10.7));
+
+// A boolean value that controls whether the receiver's horizontal content size constraint is active.  As an optimization, if the constraint is inactive, Auto Layout may avoid measuring the view's intrinsic content size.  Defaults to YES.
+@property (getter=isHorizontalContentSizeConstraintActive) BOOL horizontalContentSizeConstraintActive API_AVAILABLE(macos(10.15));
+
+// A boolean value that controls whether the receiver's vertical content size constraint is active.  As an optimization, if the constraint is inactive, Auto Layout may avoid measuring the view's intrinsic content size.  Defaults to YES.
+@property (getter=isVerticalContentSizeConstraintActive) BOOL verticalContentSizeConstraintActive API_AVAILABLE(macos(10.15));
+
 @end
 
 @interface NSControl (NSConstraintBasedLayoutLayering)
diff -ruN /tmp/20144-16294/AppKit.framework/Headers/NSPickerTouchBarItem.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPickerTouchBarItem.h
--- /tmp/20144-16294/AppKit.framework/Headers/NSPickerTouchBarItem.h	2019-07-17 15:21:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPickerTouchBarItem.h	2019-07-10 23:57:25.000000000 -0400
+@property (getter=isEnabled) BOOL enabled;
+
+- (void)setEnabled:(BOOL)enabled atIndex:(NSInteger)index;
+- (BOOL)isEnabledAtIndex:(NSInteger)index;
+
 /// The localized string labelling this item during user customization. The default value is empty string.
 @property (readwrite, copy, null_resettable) NSString *customizationLabel;
 
diff -ruN /tmp/20144-16294/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h
--- /tmp/20144-16294/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2019-07-17 15:21:52.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	1969-12-31 19:00:00.000000000 -0500
-#warning NSSimpleHorizontalTypesetter is deprecated starting from Mac OS X 10.4 Tiger.
-#warning Developers are recommended to adopt NSATSTypesetter, the default concrete subclass from Mac OS X 10.3 Panther.

diff -ruN /tmp/20144-16294/AppKit.framework/Headers/NSToolbarItem.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h
--- /tmp/20144-16294/AppKit.framework/Headers/NSToolbarItem.h	2019-07-17 15:21:52.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2019-07-10 23:57:22.000000000 -0400
@@ -99,11 +99,11 @@
 // ----- Validation of the items -----
 
 /* Typically you should not invoke this method.  This method is called by its toolbar during validation.  Standard items validate themselves by sending the validateToolbarItem: validate message to the current validator.  Since items with custom views don't always have meaningful target/actions, they do nothing.  So for your custom items it may be useful to override this method and invent your own validation. */
-- (void)validate API_UNAVAILABLE(ios);
+- (void)validate API_AVAILABLE(ios(13.0));
 
 
 /* By default NSToolbar automatically invokes its items validate method on a regular basis.  To be in complete control of when the -validate method is invoked, you can disable automatic validation on a per-item basis.  In particular, if your validation code is slow, you may want to do this for performance reasons. */
-@property BOOL autovalidates API_UNAVAILABLE(ios);
+@property BOOL autovalidates API_AVAILABLE(ios(13.0));
 
```
