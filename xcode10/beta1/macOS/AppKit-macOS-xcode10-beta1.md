#AppKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2018-05-28 18:39:29.000000000 -0700
@@ -23,7 +23,7 @@
 
 /* Standard attributes
  */
-typedef NSString * NSAccessibilityAttributeName NS_STRING_ENUM;
+typedef NSString * NSAccessibilityAttributeName NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRoleAttribute;		//(NSAccessibilityRole) - type, non-localized (e.g. radioButton)
 APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRoleDescriptionAttribute;	//(NSString *) - user readable role (e.g. "radio button")
 APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySubroleAttribute;		//(NSAccessibilitySubrole) - type, non-localized (e.g. closeButton)
@@ -112,7 +112,7 @@
 
 /* Parameterized text-specific attributes
  */
-typedef NSString * NSAccessibilityParameterizedAttributeName NS_STRING_ENUM;
+typedef NSString * NSAccessibilityParameterizedAttributeName NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityLineForIndexParameterizedAttribute;		//(NSNumber *) - line# for char index; param:(NSNumber *)
 APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityRangeForLineParameterizedAttribute;		//(NSValue *)  - (rangeValue) range of line; param:(NSNumber *)
 APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityStringForRangeParameterizedAttribute;	//(NSString *) - substring; param:(NSValue * - rangeValue)
@@ -171,7 +171,7 @@
  */
 APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityAnnotationTextAttribute NS_AVAILABLE_MAC(10_13);   //(NSArray *) - (NSDictionary<NSAccessibilityAnnotationAttributeKey, id> *)
 
-typedef NSString * NSAccessibilityAnnotationAttributeKey NS_STRING_ENUM;
+typedef NSString * NSAccessibilityAnnotationAttributeKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityAnnotationAttributeKey const NSAccessibilityAnnotationLabel; // required (NSString *)
 APPKIT_EXTERN NSAccessibilityAnnotationAttributeKey const NSAccessibilityAnnotationElement; // optional (id) - UIElement for the annotation object
 APPKIT_EXTERN NSAccessibilityAnnotationAttributeKey const NSAccessibilityAnnotationLocation; // optional (NSNumber *) - (NSAccessibilityAnnotationPosition)
@@ -182,7 +182,7 @@
     NSAccessibilityAnnotationPositionEnd,
 } NS_ENUM_AVAILABLE_MAC(10_13);
 
-typedef NSString * NSAccessibilityFontAttributeKey NS_STRING_ENUM;
+typedef NSString * NSAccessibilityFontAttributeKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityFontAttributeKey const NSAccessibilityFontNameKey;	// required
 APPKIT_EXTERN NSAccessibilityFontAttributeKey const NSAccessibilityFontFamilyKey;	// optional
 APPKIT_EXTERN NSAccessibilityFontAttributeKey const NSAccessibilityVisibleNameKey;	// optional
@@ -222,7 +222,7 @@
 } NS_ENUM_AVAILABLE_MAC(10_10);
 
 APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityOrientationAttribute;	//(NSAccessibilityOrientationValue)
-typedef NSString * NSAccessibilityOrientationValue NS_STRING_ENUM;
+typedef NSString * NSAccessibilityOrientationValue NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityOrientationValue const NSAccessibilityVerticalOrientationValue;
 APPKIT_EXTERN NSAccessibilityOrientationValue const NSAccessibilityHorizontalOrientationValue;
 APPKIT_EXTERN NSAccessibilityOrientationValue const NSAccessibilityUnknownOrientationValue;
@@ -281,7 +281,7 @@
 
 /* Sort direction values
  */
-typedef NSString * NSAccessibilitySortDirectionValue NS_STRING_ENUM;
+typedef NSString * NSAccessibilitySortDirectionValue NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilitySortDirectionValue const NSAccessibilityAscendingSortDirectionValue;
 APPKIT_EXTERN NSAccessibilitySortDirectionValue const NSAccessibilityDescendingSortDirectionValue;
 APPKIT_EXTERN NSAccessibilitySortDirectionValue const NSAccessibilityUnknownSortDirectionValue;
@@ -328,7 +328,7 @@
 
 /* Ruler marker type values
  */
-typedef NSString * NSAccessibilityRulerMarkerTypeValue NS_STRING_ENUM;
+typedef NSString * NSAccessibilityRulerMarkerTypeValue NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityLeftTabStopMarkerTypeValue;
 APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityRightTabStopMarkerTypeValue;
 APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityCenterTabStopMarkerTypeValue;
@@ -351,7 +351,7 @@
 
 /* Ruler unit values
  */
-typedef NSString * NSAccessibilityRulerUnitValue NS_STRING_ENUM;
+typedef NSString * NSAccessibilityRulerUnitValue NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityInchesUnitValue;
 APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityCentimetersUnitValue;
 APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityPointsUnitValue;
@@ -368,7 +368,7 @@
 
 /* Actions
  */
-typedef NSString * NSAccessibilityActionName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAccessibilityActionName NS_TYPED_EXTENSIBLE_ENUM;
 APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityPressAction;
 APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityIncrementAction;
 APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityDecrementAction;
@@ -386,7 +386,7 @@
 
 /* Notifications
  */
-typedef NSString * NSAccessibilityNotificationName NS_STRING_ENUM;
+typedef NSString * NSAccessibilityNotificationName NS_TYPED_ENUM;
 
 /* Focus notifications
  */
@@ -455,7 +455,7 @@
 
 /* Roles
  */
-typedef NSString * NSAccessibilityRole NS_STRING_ENUM;
+typedef NSString * NSAccessibilityRole NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityUnknownRole;
 APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityButtonRole;
 APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityRadioButtonRole;
@@ -518,7 +518,7 @@
 
 /* Subroles
  */
-typedef NSString * NSAccessibilitySubrole NS_STRING_ENUM;
+typedef NSString * NSAccessibilitySubrole NS_TYPED_ENUM;
 APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityUnknownSubrole;
 APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityCloseButtonSubrole;
 APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityZoomButtonSubrole;
@@ -553,7 +553,7 @@
 APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySectionListSubrole NS_AVAILABLE_MAC(10_13);
 
 /* Below are keys used for the user info dictionary of the NSAccessibilityPostNotificationWithUserInfo API */
-typedef NSString * NSAccessibilityNotificationUserInfoKey NS_STRING_ENUM;
+typedef NSString * NSAccessibilityNotificationUserInfoKey NS_TYPED_ENUM;
 /* Key used in the user info dictionary for notifications.  The value is an array of elements that is associated with the notification.  For example, a NSAccessibilityLayoutChangedNotification should include an array of elements that have been added/changed using this key.
  */
 APPKIT_EXTERN NSAccessibilityNotificationUserInfoKey const NSAccessibilityUIElementsKey NS_AVAILABLE_MAC(10_9);

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h	2018-05-28 18:39:29.000000000 -0700
@@ -155,8 +155,7 @@
 - (nullable NSArray *)accessibilityVisibleColumns;
 - (nullable NSArray *)accessibilitySelectedColumns;
 
-// Using this API is discouraged.  This API will be deprecated in the next release.  Instead, use accessibilityHeader.
-- (nullable NSString *)accessibilityHeaderGroup;
+- (nullable NSString *)accessibilityHeaderGroup NS_DEPRECATED_WITH_REPLACEMENT_MAC("accessibilityHeader", 10_9, 10_14);
 
 - (nullable NSArray *)accessibilitySelectedCells;
 - (nullable NSArray *)accessibilityVisibleCells;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2018-05-28 18:39:29.000000000 -0700

@@ -115,32 +115,32 @@
 
 /*-----------------------------------------------------------------------------------------*/
 
-typedef NSString * NSViewAnimationKey NS_STRING_ENUM;
+typedef NSString * NSViewAnimationKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSViewAnimationKey NSViewAnimationTargetKey;       // NSWindow* or NSView* (required)
 APPKIT_EXTERN NSViewAnimationKey NSViewAnimationStartFrameKey;   // NSValue*(NSRect) (optional)
 APPKIT_EXTERN NSViewAnimationKey NSViewAnimationEndFrameKey;     // NSValue*(NSRect) (optional)
 APPKIT_EXTERN NSViewAnimationKey NSViewAnimationEffectKey;       // NSViewAnimationEffectName (optional)
 
-typedef NSString * NSViewAnimationEffectName NS_STRING_ENUM;
+typedef NSString * NSViewAnimationEffectName NS_TYPED_ENUM;
 APPKIT_EXTERN NSViewAnimationEffectName NSViewAnimationFadeInEffect;
 APPKIT_EXTERN NSViewAnimationEffectName NSViewAnimationFadeOutEffect;
 
 @interface NSViewAnimation : NSAnimation {
   @private

@@ -150,7 +150,7 @@
 
 @end
 
-typedef NSString * NSAnimatablePropertyKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAnimatablePropertyKey NS_SWIFT_BRIDGED_TYPEDEF;
 
 @protocol NSAnimatablePropertyContainer
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h	2018-05-28 18:39:29.000000000 -0700
++ (void)runAnimationGroup:(void (NS_NOESCAPE ^)(NSAnimationContext * context))changes NS_AVAILABLE_MAC(10_12);
+
 + (void)beginGrouping;
 + (void)endGrouping;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2018-05-28 18:39:29.000000000 -0700

 NS_CLASS_AVAILABLE_MAC(10_9)
-@interface NSAppearance : NSObject <NSCoding> {
+@interface NSAppearance : NSObject <NSSecureCoding> {
@@ -48,12 +49,18 @@
  */
 @property (readonly) BOOL allowsVibrancy NS_AVAILABLE_MAC(10_10);
 
+/* Given a list of appearance names, returns the one that best matches the receiver
+ */
+- (nullable NSAppearanceName)bestMatchFromAppearancesWithNames:(NSArray<NSAppearanceName> *)appearances NS_AVAILABLE_MAC(10_14);
+
 @end
 
 #pragma mark -
 #pragma mark Standard Appearances
 
 APPKIT_EXTERN NSAppearanceName const NSAppearanceNameAqua NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameDarkAqua NS_AVAILABLE_MAC(10_14);
+
 APPKIT_EXTERN NSAppearanceName const NSAppearanceNameLightContent NS_DEPRECATED_MAC(10_9, 10_10, "Light content should use the default Aqua apppearance.");
 
 /* The following two Vibrant appearances should only be set on an NSVisualEffectView, or one of its container subviews.
@@ -61,6 +68,14 @@
 APPKIT_EXTERN NSAppearanceName const NSAppearanceNameVibrantDark NS_AVAILABLE_MAC(10_10);
 APPKIT_EXTERN NSAppearanceName const NSAppearanceNameVibrantLight NS_AVAILABLE_MAC(10_10);
 
+/* The following appearance names are for matching using bestMatchFromAppearancesWithNames:
+   Passing any of them to appearanceNamed: will return NULL
+ */
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameAccessibilityHighContrastAqua NS_AVAILABLE_MAC(10_14);
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameAccessibilityHighContrastDarkAqua NS_AVAILABLE_MAC(10_14);
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameAccessibilityHighContrastVibrantLight NS_AVAILABLE_MAC(10_14);
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameAccessibilityHighContrastVibrantDark NS_AVAILABLE_MAC(10_14);
+
 #pragma mark -
 
 @protocol NSAppearanceCustomization <NSObject>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2018-05-28 18:39:29.000000000 -0700

-@interface NSApplication : NSResponder <NSUserInterfaceValidations, NSAccessibilityElement, NSAccessibility>
+@interface NSApplication : NSResponder <NSUserInterfaceValidations, NSMenuItemValidation, NSAccessibilityElement, NSAccessibility>

+@interface NSApplication (NSAppearanceCustomization) <NSAppearanceCustomization>
+@property (nullable, strong) NSAppearance *appearance NS_AVAILABLE_MAC(10_14);
+@property (readonly, strong) NSAppearance *effectiveAppearance NS_AVAILABLE_MAC(10_14);
+@end
+
 @interface NSApplication(NSEvent)
 - (void)sendEvent:(NSEvent *)event;
 - (void)postEvent:(NSEvent *)event atStart:(BOOL)flag;
@@ -399,6 +415,13 @@
 */
 - (void)application:(NSApplication *)application userDidAcceptCloudKitShareWithMetadata:(CKShareMetadata *)metadata NS_AVAILABLE_MAC(10_12);
 
+/* Key Value Coding support:
+ */
+
+/* Return YES if the receiving delegate object can respond to key value coding messages for a specific keyed attribute, to-one relationship, or to-many relationship.  Return NO otherwise.
+*/
+- (BOOL)application:(NSApplication *)sender delegateHandlesKey:(NSString *)key;
+
 /* Notifications:
  */
 - (void)applicationWillFinishLaunching:(NSNotification *)notification;
@@ -435,7 +458,7 @@
 @end
 

 
 @interface NSApplication (NSRemoteNotifications)
-- (void)registerForRemoteNotificationTypes:(NSRemoteNotificationType)types NS_AVAILABLE_MAC(10_7);
+- (void)registerForRemoteNotifications NS_AVAILABLE_MAC(10_14);
 - (void)unregisterForRemoteNotifications NS_AVAILABLE_MAC(10_7);
 
+/* Returns YES if the application is currently registered for remote notifications, taking into account any systemwide settings; doesn't relate to connectivity.
+*/
+@property(readonly, getter=isRegisteredForRemoteNotifications) BOOL registeredForRemoteNotifications NS_AVAILABLE_MAC(10_14);
+
+/* The following are soft deprecated. Please use the registerForRemoteNotifications above and requestAuthorizationWithOptions: from UserNotifications.framework
+*/
+- (void)registerForRemoteNotificationTypes:(NSRemoteNotificationType)types NS_AVAILABLE_MAC(10_7);
 @property (readonly) NSRemoteNotificationType enabledRemoteNotificationTypes NS_AVAILABLE_MAC(10_7);
 @end

@@ -560,22 +591,19 @@
  */
 - (void)application:(null_unspecified NSApplication *)sender printFiles:(null_unspecified NSArray<NSString *> *)filenames NS_DEPRECATED_MAC(10_3, 10_4);
 
-/* These constants were informally deprecated in OS X 10.9. */
 enum {
     NSRunStoppedResponse NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseStop instead") = (-1000),
     NSRunAbortedResponse NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseAbort instead") = (-1001),
     NSRunContinuesResponse NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseContinue instead") = (-1002)
 };
 
-/* These methods were informally deprecated in OS X 10.9.  NSWindow's -beginSheet:completionHandler: and -endSheet:returnCode: should be used instead.  NSApplication's -beginSheet:modalForWindow:modalDelegate:didEndSelector:contextInfo: will continue to work as it previously did, leaking contextInfo and failing when there is already an existing sheet.
+/* NSWindow's -beginSheet:completionHandler: and -endSheet:returnCode: should be used instead.  NSApplication's -beginSheet:modalForWindow:modalDelegate:didEndSelector:contextInfo: will continue to work as it previously did, leaking contextInfo and failing when there is already an existing sheet.
  */
 - (void)beginSheet:(NSWindow *)sheet modalForWindow:(NSWindow *)docWindow modalDelegate:(nullable id)modalDelegate didEndSelector:(nullable SEL)didEndSelector contextInfo:(null_unspecified void *)contextInfo NS_DEPRECATED_MAC(10_0, 10_10, "Use -[NSWindow beginSheet:completionHandler:] instead");
 - (void)endSheet:(NSWindow *)sheet NS_DEPRECATED_MAC(10_0, 10_10, "Use -[NSWindow endSheet:] instead");
 - (void)endSheet:(NSWindow *)sheet returnCode:(NSInteger)returnCode NS_DEPRECATED_MAC(10_0, 10_10, "Use -[NSWindow endSheet:returnCode:] instead");
 
-/* This method is soft deprecated starting with macOS 10.12. It will be officially deprecated in a future release. Use -enumerateWindowsWithOptions:usingBlock: instead.
- */
-- (nullable NSWindow *)makeWindowsPerform:(SEL)selector inOrder:(BOOL)flag;
+- (nullable NSWindow *)makeWindowsPerform:(SEL)selector inOrder:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_14, "Use -enumerateWindowsWithOptions:usingBlock: instead");
 
 /* This method is deprecated as of macOS 10.12. Beginning in OS X 10.11 it would always return nil. Prior to this it would return an undefined graphics context that was not generally suitable for drawing.
  */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-05-28 18:39:29.000000000 -0700
-// This defines currently supported values for NSUnderlineStyleAttributeName and NSStrikethroughStyleAttributeName. NSUnderlineStyle*, NSUnderlinePattern*, and NSUnderlineByWord are or'ed together to produce an underline style.
-typedef NS_ENUM(NSInteger, NSUnderlineStyle) {
+// This defines currently supported values for NSUnderlineStyleAttributeName and NSStrikethroughStyleAttributeName. These values are or'ed together to produce an underline style.
+// Underlines will be drawn with a solid pattern by default, so NSUnderlineStylePatternSolid does not need to be specified.
+typedef NS_OPTIONS(NSInteger, NSUnderlineStyle) {
     NSUnderlineStyleNone                                    = 0x00,
     NSUnderlineStyleSingle                                  = 0x01,
     NSUnderlineStyleThick NS_ENUM_AVAILABLE(10_0, 7_0)      = 0x02,
     NSUnderlineStyleDouble NS_ENUM_AVAILABLE(10_0, 7_0)     = 0x09,
 
-    NSUnderlinePatternSolid NS_ENUM_AVAILABLE(10_0, 7_0)      = 0x0000,
-    NSUnderlinePatternDot NS_ENUM_AVAILABLE(10_0, 7_0)        = 0x0100,
-    NSUnderlinePatternDash NS_ENUM_AVAILABLE(10_0, 7_0)       = 0x0200,
-    NSUnderlinePatternDashDot NS_ENUM_AVAILABLE(10_0, 7_0)    = 0x0300,
-    NSUnderlinePatternDashDotDot NS_ENUM_AVAILABLE(10_0, 7_0) = 0x0400,
+    NSUnderlineStylePatternSolid NS_ENUM_AVAILABLE(10_0, 7_0)      = 0x0000,
+    NSUnderlineStylePatternDot NS_ENUM_AVAILABLE(10_0, 7_0)        = 0x0100,
+    NSUnderlineStylePatternDash NS_ENUM_AVAILABLE(10_0, 7_0)       = 0x0200,
+    NSUnderlineStylePatternDashDot NS_ENUM_AVAILABLE(10_0, 7_0)    = 0x0300,
+    NSUnderlineStylePatternDashDotDot NS_ENUM_AVAILABLE(10_0, 7_0) = 0x0400,
 
-    NSUnderlineByWord NS_ENUM_AVAILABLE(10_0, 7_0)            = 0x8000
+    NSUnderlineStyleByWord NS_ENUM_AVAILABLE(10_0, 7_0)            = 0x8000
 } NS_ENUM_AVAILABLE(10_0, 6_0);
 


 /************************ Deprecated ************************/
+// NSUnderlineByWord and the NSUnderlinePattern* values are soft deprecated starting with macOS 10.14/iOS 12 and will be officially deprecated in a future release.  Please use the NSUnderlineStyle* equivalents instead.
+// Underlines will be drawn with a solid pattern by default, so NSUnderlinePatternSolid does not need to be specified.
+static const NSUnderlineStyle NSUnderlinePatternSolid = NSUnderlineStylePatternSolid;
+static const NSUnderlineStyle NSUnderlinePatternDot = NSUnderlineStylePatternDot;
+static const NSUnderlineStyle NSUnderlinePatternDash = NSUnderlineStylePatternDash;
+static const NSUnderlineStyle NSUnderlinePatternDashDot = NSUnderlineStylePatternDashDot;
+static const NSUnderlineStyle NSUnderlinePatternDashDotDot = NSUnderlineStylePatternDashDotDot;
+static const NSUnderlineStyle NSUnderlineByWord = NSUnderlineStyleByWord;
+
 APPKIT_EXTERN NSAttributedStringKey NSCharacterShapeAttributeName NS_DEPRECATED_MAC(10_0, 10_11, "This attribute is bound to a specific implementation of ATS feature and not generically supported by wide range of fonts. The majority of characters accessed through this API are now encoded in the Unicode standard. Use the CTFont feature API for fine control over character shape choices.");
 APPKIT_EXTERN NSAttributedStringKey NSUsesScreenFontsDocumentAttribute NS_DEPRECATED_MAC(10_8, 10_11);
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2018-05-28 18:39:29.000000000 -0700
@@ -14,56 +14,56 @@
 @class NSAffineTransform;
 
 typedef NS_ENUM(NSUInteger, NSLineCapStyle) {
-    NSButtLineCapStyle = 0,
-    NSRoundLineCapStyle = 1,
-    NSSquareLineCapStyle = 2
+    NSLineCapStyleButt = 0,
+    NSLineCapStyleRound = 1,
+    NSLineCapStyleSquare = 2
 };
 
 typedef NS_ENUM(NSUInteger, NSLineJoinStyle) {
-    NSMiterLineJoinStyle = 0,
-    NSRoundLineJoinStyle = 1,
-    NSBevelLineJoinStyle = 2
+    NSLineJoinStyleMiter = 0,
+    NSLineJoinStyleRound = 1,
+    NSLineJoinStyleBevel = 2
 };
 
 typedef NS_ENUM(NSUInteger, NSWindingRule) {
-    NSNonZeroWindingRule = 0,
-    NSEvenOddWindingRule = 1
+    NSWindingRuleNonZero = 0,
+    NSWindingRuleEvenOdd = 1
 };
 
 typedef NS_ENUM(NSUInteger, NSBezierPathElement) {
-    NSMoveToBezierPathElement,
-    NSLineToBezierPathElement,
-    NSCurveToBezierPathElement,
-    NSClosePathBezierPathElement
+    NSBezierPathElementMoveTo,
+    NSBezierPathElementLineTo,
+    NSBezierPathElementCurveTo,
+    NSBezierPathElementClosePath
@@ -149,7 +149,7 @@
 @property (readonly) NSInteger elementCount;
 
 // `points' should contain space for at least three points.  `points'
-// may be NULL.  In the case of NSCurveToBezierPathElement, the order
+// may be NULL.  In the case of NSBezierPathElementCurveTo, the order
 // of the points is controlPoint1 (points[0]), controlPoint2 (points[1]),
 // endPoint (points[2]).
 - (NSBezierPathElement)elementAtIndex:(NSInteger)index
@@ -191,10 +191,33 @@
 - (void)setCachesBezierPath:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_0);
 
 // The following NSGlyph-related methods are deprecated. Use corresponding CGGlyph-based methods instead
-- (void)appendBezierPathWithGlyph:(NSGlyph)glyph inFont:(NSFont *)font; // Deprecated. Use -appendBezierPathWithCGGlyph:inFont: instead
-- (void)appendBezierPathWithGlyphs:(NSGlyph *)glyphs count:(NSInteger)count inFont:(NSFont *)font; // Deprecated. Use -appendBezierPathWithCGGlyphs:count:inFont: instead
-- (void)appendBezierPathWithPackedGlyphs:(const char *)packedGlyphs; // Deprecated. Use -appendBezierPathWithCGGlyphs:count:inFont: instead
+- (void)appendBezierPathWithGlyph:(NSGlyph)glyph inFont:(NSFont *)font NS_DEPRECATED_MAC(10_0, 10_14, "Use -appendBezierPathWithCGGlyph:inFont: instead");
+- (void)appendBezierPathWithGlyphs:(NSGlyph *)glyphs count:(NSInteger)count inFont:(NSFont *)font NS_DEPRECATED_MAC(10_0, 10_14, "Use -appendBezierPathWithCGGlyphs:count:inFont: instead");
+- (void)appendBezierPathWithPackedGlyphs:(const char *)packedGlyphs NS_DEPRECATED_MAC(10_0, 10_14, "Use -appendBezierPathWithCGGlyphs:count:inFont: instead");
 @end
 
 NS_ASSUME_NONNULL_END
 
+/* Deprecated legacy line cap style constants. Prefer to use NSLineCapStyle values instead.
+*/
+static const NSLineCapStyle NSButtLineCapStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLineCapStyleButt", 10_0, API_TO_BE_DEPRECATED) = NSLineCapStyleButt;
+static const NSLineCapStyle NSRoundLineCapStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLineCapStyleRound", 10_0, API_TO_BE_DEPRECATED) = NSLineCapStyleRound;
+static const NSLineCapStyle NSSquareLineCapStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLineCapStyleSquare", 10_0, API_TO_BE_DEPRECATED) = NSLineCapStyleSquare;
+
+/* Deprecated legacy line join style constants. Prefer to use NSLineJoinStyle values instead.
+*/
+static const NSLineJoinStyle NSMiterLineJoinStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLineJoinStyleMiter", 10_0, API_TO_BE_DEPRECATED) = NSLineJoinStyleMiter;
+static const NSLineJoinStyle NSRoundLineJoinStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLineJoinStyleRound", 10_0, API_TO_BE_DEPRECATED) = NSLineJoinStyleRound;
+static const NSLineJoinStyle NSBevelLineJoinStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLineJoinStyleBevel", 10_0, API_TO_BE_DEPRECATED) = NSLineJoinStyleBevel;
+
+/* Deprecated legacy winding rule constants. Prefer to use NSWindingRule values instead.
+*/
+static const NSWindingRule NSNonZeroWindingRule NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindingRuleNonZero", 10_0, API_TO_BE_DEPRECATED) = NSWindingRuleNonZero;
+static const NSWindingRule NSEvenOddWindingRule NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindingRuleEvenOdd", 10_0, API_TO_BE_DEPRECATED) = NSWindingRuleEvenOdd;
+
+/* Deprecated legacy Bezier path element constants. Prefer to use NSBezierPathElement values instead.
+*/
+static const NSBezierPathElement NSMoveToBezierPathElement NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezierPathElementMoveTo", 10_0, API_TO_BE_DEPRECATED) = NSBezierPathElementMoveTo;
+static const NSBezierPathElement NSLineToBezierPathElement NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezierPathElementLineTo", 10_0, API_TO_BE_DEPRECATED) = NSBezierPathElementLineTo;
+static const NSBezierPathElement NSCurveToBezierPathElement NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezierPathElementCurveTo", 10_0, API_TO_BE_DEPRECATED) = NSBezierPathElementCurveTo;
+static const NSBezierPathElement NSClosePathBezierPathElement NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezierPathElementClosePath", 10_0, API_TO_BE_DEPRECATED) = NSBezierPathElementClosePath;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h	2018-05-28 18:39:29.000000000 -0700
@@ -56,7 +56,7 @@
     NSBitmapFormatThirtyTwoBitBigEndian NS_ENUM_AVAILABLE_MAC(10_10) = (1 << 11)
 };
 
-typedef NSString * NSBitmapImageRepPropertyKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSBitmapImageRepPropertyKey NS_TYPED_EXTENSIBLE_ENUM;
 
 APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageCompressionMethod;       // TIFF input/output (NSTIFFCompression in NSNumber)
 APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageCompressionFactor;	// TIFF/JPEG input/output (float in NSNumber)
@@ -75,6 +75,9 @@
-- (nullable instancetype)initWithFocusedViewRect:(NSRect)rect;
+- (nullable instancetype)initWithFocusedViewRect:(NSRect)rect NS_DEPRECATED_MAC(10_0, 10_14, "Use -[NSView cacheDisplayInRect:toBitmapImageRep:] to snapshot a view.");
 
 - (nullable instancetype)initWithBitmapDataPlanes:(unsigned char *__nullable *__nullable)planes pixelsWide:(NSInteger)width pixelsHigh:(NSInteger)height bitsPerSample:(NSInteger)bps samplesPerPixel:(NSInteger)spp hasAlpha:(BOOL)alpha isPlanar:(BOOL)isPlanar colorSpaceName:(NSColorSpaceName)colorSpaceName bytesPerRow:(NSInteger)rBytes bitsPerPixel:(NSInteger)pBits;
 - (nullable instancetype)initWithBitmapDataPlanes:(unsigned char *__nullable *__nullable)planes pixelsWide:(NSInteger)width pixelsHigh:(NSInteger)height bitsPerSample:(NSInteger)bps samplesPerPixel:(NSInteger)spp hasAlpha:(BOOL)alpha isPlanar:(BOOL)isPlanar colorSpaceName:(NSColorSpaceName)colorSpaceName  bitmapFormat:(NSBitmapFormat)bitmapFormat bytesPerRow:(NSInteger)rBytes bitsPerPixel:(NSInteger)pBits;
@@ -170,20 +175,20 @@
 @end
 
 
-static const NSBitmapImageFileType NSTIFFFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeTIFF", 10.0, 10.12)*/ = NSBitmapImageFileTypeTIFF;
-static const NSBitmapImageFileType NSBMPFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeBMP", 10.0, 10.12)*/ = NSBitmapImageFileTypeBMP;
-static const NSBitmapImageFileType NSGIFFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeGIF", 10.0, 10.12)*/ = NSBitmapImageFileTypeGIF;
-static const NSBitmapImageFileType NSJPEGFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeJPEG", 10.0, 10.12)*/ = NSBitmapImageFileTypeJPEG;
-static const NSBitmapImageFileType NSPNGFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypePNG", 10.0, 10.12)*/ = NSBitmapImageFileTypePNG;
-static const NSBitmapImageFileType NSJPEG2000FileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeJPEG2000", 10.0, 10.12)*/ = NSBitmapImageFileTypeJPEG2000;
-
-static const NSBitmapFormat NSAlphaFirstBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatAlphaFirst", 10.5, 10.12)*/ = NSBitmapFormatAlphaFirst;
-static const NSBitmapFormat NSAlphaNonpremultipliedBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatAlphaNonpremultiplied", 10.0, 10.12)*/ = NSBitmapFormatAlphaNonpremultiplied;
-static const NSBitmapFormat NSFloatingPointSamplesBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatFloatingPointSamples", 10.0, 10.12)*/ = NSBitmapFormatFloatingPointSamples;
-static const NSBitmapFormat NS16BitLittleEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatSixteenBitLittleEndian", 10.5, 10.12)*/ = NSBitmapFormatSixteenBitLittleEndian;
-static const NSBitmapFormat NS32BitLittleEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatThirtyTwoBitLittleEndian", 10.0, 10.12)*/ = NSBitmapFormatThirtyTwoBitLittleEndian;
-static const NSBitmapFormat NS16BitBigEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatSixteenBitBigEndian", 10.0, 10.12)*/ = NSBitmapFormatSixteenBitBigEndian;
-static const NSBitmapFormat NS32BitBigEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatThirtyTwoBitBigEndian", 10.0, 10.12)*/ = NSBitmapFormatThirtyTwoBitBigEndian;
+static const NSBitmapImageFileType NSTIFFFileType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeTIFF", 10_0, 10_14) = NSBitmapImageFileTypeTIFF;
+static const NSBitmapImageFileType NSBMPFileType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeBMP", 10_0, 10_14) = NSBitmapImageFileTypeBMP;
+static const NSBitmapImageFileType NSGIFFileType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeGIF", 10_0, 10_14) = NSBitmapImageFileTypeGIF;
+static const NSBitmapImageFileType NSJPEGFileType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeJPEG", 10_0, 10_14) = NSBitmapImageFileTypeJPEG;
+static const NSBitmapImageFileType NSPNGFileType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypePNG", 10_0, 10_14) = NSBitmapImageFileTypePNG;
+static const NSBitmapImageFileType NSJPEG2000FileType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeJPEG2000", 10_0, 10_14) = NSBitmapImageFileTypeJPEG2000;
+
+static const NSBitmapFormat NSAlphaFirstBitmapFormat NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatAlphaFirst", 10_5, 10_14) = NSBitmapFormatAlphaFirst;
+static const NSBitmapFormat NSAlphaNonpremultipliedBitmapFormat NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatAlphaNonpremultiplied", 10_0, 10_14) = NSBitmapFormatAlphaNonpremultiplied;
+static const NSBitmapFormat NSFloatingPointSamplesBitmapFormat NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatFloatingPointSamples", 10_0, 10_14) = NSBitmapFormatFloatingPointSamples;
+static const NSBitmapFormat NS16BitLittleEndianBitmapFormat NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatSixteenBitLittleEndian", 10_5, 10_14) = NSBitmapFormatSixteenBitLittleEndian;
+static const NSBitmapFormat NS32BitLittleEndianBitmapFormat NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatThirtyTwoBitLittleEndian", 10_0, 10_14) = NSBitmapFormatThirtyTwoBitLittleEndian;
+static const NSBitmapFormat NS16BitBigEndianBitmapFormat NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatSixteenBitBigEndian", 10_0, 10_14) = NSBitmapFormatSixteenBitBigEndian;
+static const NSBitmapFormat NS32BitBigEndianBitmapFormat NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatThirtyTwoBitBigEndian", 10_0, 10_14) = NSBitmapFormatThirtyTwoBitBigEndian;
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h	2018-05-28 18:39:29.000000000 -0700
@@ -12,31 +12,33 @@
 @class NSFont;
 
 typedef NS_ENUM(NSUInteger, NSTitlePosition) {
-    NSNoTitle				= 0,
-    NSAboveTop				= 1,
-    NSAtTop				= 2,
-    NSBelowTop				= 3,
-    NSAboveBottom			= 4,
-    NSAtBottom				= 5,
-    NSBelowBottom			= 6
+    NSNoTitle     = 0,
+    NSAboveTop    = 1,
+    NSAtTop       = 2,
+    NSBelowTop    = 3,
+    NSAboveBottom = 4,
+    NSAtBottom    = 5,
+    NSBelowBottom = 6,
 };
 
 typedef NS_ENUM(NSUInteger, NSBoxType) {
-    NSBoxPrimary	= 0,	// group subviews with a standard look. default
-    NSBoxSecondary	= 1,    // same as primary since 10.3
-    NSBoxSeparator	= 2,    // vertical or horizontal separtor line.  Not used with subviews.
-    NSBoxOldStyle	= 3,    // 10.2 and earlier style boxes
-    NSBoxCustom	NS_ENUM_AVAILABLE_MAC(10_5)	= 4     // draw based entirely on user parameters, not human interface guidelines
+    /* Group subviews with a standard look. This is the default style. */
+    NSBoxPrimary = 0,
+
+    /* Vertical or horizontal separtor line.  Not used with subviews. */
+    NSBoxSeparator = 2,
+
+    /* Custom boxes draw based entirely on user parameters; see the fillColor, borderColor, borderWidth, and cornerRadius properties for more information. */
+    NSBoxCustom NS_ENUM_AVAILABLE_MAC(10_5) = 4,
 };
 
-@property NSBorderType borderType;
-@property NSTitlePosition titlePosition;
 @property NSBoxType boxType;
+@property NSTitlePosition titlePosition;
 @property (copy) NSString *title;
 @property (strong) NSFont *titleFont;
 @property (readonly) NSRect borderRect;
 @property (readonly) NSRect titleRect;
 @property (readonly, strong) id titleCell;
-- (void)sizeToFit;
 @property NSSize contentViewMargins;
+- (void)sizeToFit;
 - (void)setFrameFromContentFrame:(NSRect)contentFrame;
 
-/* Get and set the content view for the box. Note that subviews added to the NSBox will be really added as subviews of the contentView.
- */
+/* Get and set the content view for the box. Note that subviews added to the NSBox will be really added as subviews of the contentView. */
 @property (nullable, strong) __kindof NSView *contentView;
 
-/* Transparent boxes do not draw anything.  Subview drawing is unaffected.  The 'transparent' property corresponds to the binding 'NSTransparentBinding'.
- */
+/* Transparent boxes do not draw anything.  Subview drawing is unaffected.  The 'transparent' property corresponds to the binding 'NSTransparentBinding'. */
 @property (getter=isTransparent) BOOL transparent NS_AVAILABLE_MAC(10_5);
 
-/* For boxType == NSBoxCustom: Get and set the border width of the box. The default value is 1.0.
- */
+/* For boxType == NSBoxCustom: Get and set the border width of the box. The default value is 1.0. */
 @property CGFloat borderWidth NS_AVAILABLE_MAC(10_5);
 
-/* For boxType == NSBoxCustom: Get and set the corner radius of the box. The default value is 0.0 (no corner radius).
- */
+/* For boxType == NSBoxCustom: Get and set the corner radius of the box. The default value is 0.0 (no corner radius). */
 @property CGFloat cornerRadius NS_AVAILABLE_MAC(10_5);
 
-/* For boxType == NSBoxCustom: Get and set the border color the box. The default value is black with some alpha, and may vary release-to-release.
- */
+/* For boxType == NSBoxCustom: Get and set the border color the box. The default value is black with some alpha, and may vary release-to-release. */
 @property (copy) NSColor *borderColor NS_AVAILABLE_MAC(10_5);
 
-/* For boxType == NSBoxCustom: Get and set the fill (background) color the box. The default value is NSColor.clearColor.
- */
+/* For boxType == NSBoxCustom: Get and set the fill (background) color the box. The default value is NSColor.clearColor. */
 @property (copy) NSColor *fillColor NS_AVAILABLE_MAC(10_5);
 
 @end
 
-@interface NSBox(NSDeprecated)
+/* Deprecated Interfaces */
 
-/* Mnemonics are deprecated in 10.8. Historically they have not done anything. For compatability, this method still calls setTitle: with the ampersand stripped from it.
- */
-- (void)setTitleWithMnemonic:(null_unspecified NSString *)stringWithAmpersand NS_DEPRECATED_MAC(10_0, 10_8);
+@interface NSBox (NSDeprecated)
+
+@property NSBorderType borderType NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "borderType is only applicable to NSBoxOldStyle, which is deprecated. To replace a borderType of NSNoBorder, use the `transparent` property.");
 
+/* Mnemonics are deprecated in 10.8. Historically they have not done anything. For compatability, this method still calls setTitle: with the ampersand stripped from it. */
+- (void)setTitleWithMnemonic:(null_unspecified NSString *)stringWithAmpersand NS_DEPRECATED_MAC(10_0, 10_8);
 @end
 
-NS_ASSUME_NONNULL_END
+/* The Secondary box type has been identical to Primary since Mac OS X 10.3. Use NSBoxPrimary instead. */
+static const NSBoxType NSBoxSecondary NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBoxPrimary", 10_0, API_TO_BE_DEPRECATED) = (NSBoxType)1;
+
+/* Draws a border in the style of Mac OS X 10.2 and earlier. This style is not recommended. */
+static const NSBoxType NSBoxOldStyle NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "NSBoxOldStyle is discouraged in modern application design. It should be replaced with either NSBoxPrimary or NSBoxCustom.") = (NSBoxType)3;
 
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h	2018-05-28 18:39:29.000000000 -0700
@@ -16,41 +16,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSBrowserColumnsAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSBrowserColumnsAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSMatrix, NSScroller, NSIndexSet;
 @protocol NSBrowserDelegate;
 
 typedef struct __Brflags {
-#ifdef __BIG_ENDIAN__
-    unsigned int        allowsMultipleSelection:1;
-    unsigned int        allowsBranchSelection:1;
-    unsigned int        reuseColumns:1;
-    unsigned int        isTitled:1;
-    unsigned int        titleFromPrevious:1;
-    unsigned int        separateColumns:1;
-    unsigned int        delegateImplementsWillDisplayCell:1;
-    unsigned int        delegateSetsTitles:1;
-    unsigned int        delegateSelectsCellsByString:1;
-    unsigned int        delegateDoesNotCreateRowsInMatrix:1;
-    unsigned int        delegateValidatesColumns:1;
-    unsigned int        acceptArrowKeys:1;
-    unsigned int        dontDrawTitles:1;
-    unsigned int        sendActionOnArrowKeys:1;
-    unsigned int        prohibitEmptySel:1;
-    unsigned int        hasHorizontalScroller:1;
-    unsigned int        time:1;
-    unsigned int        allowsIncrementalSearching:1;
-    unsigned int        delegateSelectsCellsByRow:1;
-    unsigned int        disableCompositing:6;
-    unsigned int        refusesFirstResponder:1;
-    unsigned int	acceptsFirstMouse:1;
-    unsigned int	actionNeedsToBeSent:1;
-    unsigned int        usesSmallSizeTitleFont:1;
-    unsigned int	usesSmallScrollers:1;
-    unsigned int	prefersAllColumnUserResizing:1;
-    unsigned int        firstVisibleCalculationDisabled:1;
-#else
     unsigned int        firstVisibleCalculationDisabled:1;
     unsigned int 	prefersAllColumnUserResizing:1;
     unsigned int	usesSmallScrollers:1;
@@ -78,7 +49,6 @@
     unsigned int        reuseColumns:1;
     unsigned int        allowsBranchSelection:1;
     unsigned int        allowsMultipleSelection:1;
-#endif
 } _Brflags;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h	2018-05-28 18:39:29.000000000 -0700
@@ -38,7 +38,11 @@
 @property (getter=isSpringLoaded) BOOL springLoaded NS_AVAILABLE_MAC(10_10_3); // sends action on deep-press or extended hover while dragging. Defaults to NO.
 @property NSInteger maxAcceleratorLevel NS_AVAILABLE_MAC(10_10_3);	// Configures the maximum allowed level for an NSMultiLevelAcceleratorButton, allowed values range from [1,5]. Defaults to 2.
 
-@property (nullable, copy) NSColor *bezelColor NS_AVAILABLE_MAC(10_12_2); // The color of the button's bevel, in appearances that support it
+/*! Applies a custom color to the button's bezel, in appearances that support it. A nil value indicates an unmodified button appearance. The default value is nil. */
+@property (nullable, copy) NSColor *bezelColor NS_AVAILABLE_MAC(10_12_2);
+
+/*! Applies a tint color to template image and text content, in combination with other theme-appropriate effects. Only applicable to borderless buttons. A nil value indicates the standard set of effects without color modification. The default value is nil. Non-template images and attributed string values are not affected by the contentTintColor. */
+@property (nullable, copy) NSColor *contentTintColor NS_AVAILABLE_MAC(10_14);
 
 - (void)compressWithPrioritizedCompressionOptions:(NSArray<NSUserInterfaceCompressionOptions *> *)prioritizedOptions NS_AVAILABLE_MAC(10_13);
 - (NSSize)minimumSizeWithPrioritizedCompressionOptions:(NSArray<NSUserInterfaceCompressionOptions *> *)prioritizedOptions NS_AVAILABLE_MAC(10_13);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h	2018-05-28 18:39:29.000000000 -0700
@@ -207,40 +163,38 @@
     NSGradientConvexStrong  = 4
 } NS_DEPRECATED_MAC(10_0, 10_12);
 
-// The following NSButtonType constants will be deprecated in a future release. Please migrate to the modern equivalents.
-static const NSButtonType NSMomentaryLightButton = NSButtonTypeMomentaryLight;
-static const NSButtonType NSPushOnPushOffButton = NSButtonTypePushOnPushOff;
-static const NSButtonType NSToggleButton = NSButtonTypeToggle;
-static const NSButtonType NSSwitchButton = NSButtonTypeSwitch;
-static const NSButtonType NSRadioButton = NSButtonTypeRadio;
-static const NSButtonType NSMomentaryChangeButton = NSButtonTypeMomentaryChange;
-static const NSButtonType NSOnOffButton = NSButtonTypeOnOff;
-static const NSButtonType NSMomentaryPushInButton = NSButtonTypeMomentaryPushIn;
-static const NSButtonType NSAcceleratorButton = NSButtonTypeAccelerator;
-static const NSButtonType NSMultiLevelAcceleratorButton = NSButtonTypeMultiLevelAccelerator;
+static const NSButtonType NSMomentaryLightButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeMomentaryLight", 10_0, 10_14) = NSButtonTypeMomentaryLight;
+static const NSButtonType NSPushOnPushOffButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypePushOnPushOff", 10_0, 10_14) = NSButtonTypePushOnPushOff;
+static const NSButtonType NSToggleButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeToggle", 10_0, 10_14) = NSButtonTypeToggle;
+static const NSButtonType NSSwitchButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeSwitch", 10_0, 10_14) = NSButtonTypeSwitch;
+static const NSButtonType NSRadioButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeRadio", 10_0, 10_14) = NSButtonTypeRadio;
+static const NSButtonType NSMomentaryChangeButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeMomentaryChange", 10_0, 10_14) = NSButtonTypeMomentaryChange;
+static const NSButtonType NSOnOffButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeOnOff", 10_0, 10_14) = NSButtonTypeOnOff;
+static const NSButtonType NSMomentaryPushInButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeMomentaryPushIn", 10_0, 10_14) = NSButtonTypeMomentaryPushIn;
+static const NSButtonType NSAcceleratorButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeAccelerator", 10_10_3, 10_14) = NSButtonTypeAccelerator;
+static const NSButtonType NSMultiLevelAcceleratorButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSButtonTypeMultiLevelAccelerator", 10_10_3, 10_14) = NSButtonTypeMultiLevelAccelerator;
 
 /* These constants were accidentally reversed so that NSMomentaryPushButton lit and NSMomentaryLight pushed. These names are now deprecated */
 static const NSButtonType NSMomentaryPushButton NS_ENUM_DEPRECATED_MAC(10_0, 10_9, "This constant is misnamed and has the same effect as NSButtonTypeMomentaryLight. Use that name instead, or switch to NSButtonTypeMomentaryPushIn.") = NSButtonTypeMomentaryLight;
 static const NSButtonType NSMomentaryLight NS_ENUM_DEPRECATED_MAC(10_0, 10_9, "This constant is misnamed and has the same effect as NSButtonTypeMomentaryPushIn. Use that name instead, or switch to NSButtonTypeMomentaryLight.") = NSButtonTypeMomentaryPushIn;
 
-// The following NSBezelStyle constants will be deprecated in a future release. Please migrate to the modern equivalents.
-static const NSBezelStyle NSRoundedBezelStyle = NSBezelStyleRounded;
-static const NSBezelStyle NSRegularSquareBezelStyle = NSBezelStyleRegularSquare;
-static const NSBezelStyle NSDisclosureBezelStyle = NSBezelStyleDisclosure;
-static const NSBezelStyle NSShadowlessSquareBezelStyle = NSBezelStyleShadowlessSquare;
-static const NSBezelStyle NSCircularBezelStyle = NSBezelStyleCircular;
-static const NSBezelStyle NSTexturedSquareBezelStyle = NSBezelStyleTexturedSquare;
-static const NSBezelStyle NSHelpButtonBezelStyle = NSBezelStyleHelpButton;
-static const NSBezelStyle NSSmallSquareBezelStyle = NSBezelStyleSmallSquare;
-static const NSBezelStyle NSTexturedRoundedBezelStyle = NSBezelStyleTexturedRounded;
-static const NSBezelStyle NSRoundRectBezelStyle = NSBezelStyleRoundRect;
-static const NSBezelStyle NSRecessedBezelStyle = NSBezelStyleRecessed;
-static const NSBezelStyle NSRoundedDisclosureBezelStyle = NSBezelStyleRoundedDisclosure;
-static const NSBezelStyle NSInlineBezelStyle = NSBezelStyleInline;
+static const NSBezelStyle NSRoundedBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRounded", 10_0, 10_14) = NSBezelStyleRounded;
+static const NSBezelStyle NSRegularSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRegularSquare", 10_0, 10_14) = NSBezelStyleRegularSquare;
+static const NSBezelStyle NSDisclosureBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleDisclosure", 10_0, 10_14) = NSBezelStyleDisclosure;
+static const NSBezelStyle NSShadowlessSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleShadowlessSquare", 10_0, 10_14) = NSBezelStyleShadowlessSquare;
+static const NSBezelStyle NSCircularBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleCircular", 10_0, 10_14) = NSBezelStyleCircular;
+static const NSBezelStyle NSTexturedSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleTexturedSquare", 10_0, 10_14) = NSBezelStyleTexturedSquare;
+static const NSBezelStyle NSHelpButtonBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleHelpButton", 10_0, 10_14) = NSBezelStyleHelpButton;
+static const NSBezelStyle NSSmallSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleSmallSquare", 10_0, 10_14) = NSBezelStyleSmallSquare;
+static const NSBezelStyle NSTexturedRoundedBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleTexturedRounded", 10_0, 10_14) = NSBezelStyleTexturedRounded;
+static const NSBezelStyle NSRoundRectBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRoundRect", 10_0, 10_14) = NSBezelStyleRoundRect;
+static const NSBezelStyle NSRecessedBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRecessed", 10_0, 10_14) = NSBezelStyleRecessed;
+static const NSBezelStyle NSRoundedDisclosureBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRoundedDisclosure", 10_0, 10_14) = NSBezelStyleRoundedDisclosure;
+static const NSBezelStyle NSInlineBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleInline", 10_0, 10_14) = NSBezelStyleInline;
 
 static const NSBezelStyle NSSmallIconButtonBezelStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "This bezel style is obsolete and should not be used.") = (NSBezelStyle)2;
-static const NSBezelStyle NSThickSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRegularSquare", 10.0, 10.12) = (NSBezelStyle)3;
-static const NSBezelStyle NSThickerSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRegularSquare", 10.0, 10.12) = (NSBezelStyle)4;
+static const NSBezelStyle NSThickSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRegularSquare", 10_0, 10_12) = (NSBezelStyle)3;
+static const NSBezelStyle NSThickerSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRegularSquare", 10_0, 10_12) = (NSBezelStyle)4;
 
 @interface NSButtonCell(NSDeprecated)
 

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2018-05-28 18:39:29.000000000 -0700
@@ -10,7 +10,6 @@
 #import <Foundation/NSGeometry.h>
 #import <AppKit/NSText.h>
 #import <AppKit/NSParagraphStyle.h>
-#import <AppKit/NSApplication.h>
 #import <AppKit/NSUserInterfaceItemIdentification.h>
 #import <AppKit/NSAccessibilityProtocols.h>
 
@@ -75,10 +74,10 @@
 static const NSControlStateValue NSControlStateValueOff = 0;
 static const NSControlStateValue NSControlStateValueOn = 1;
 
-typedef NSControlStateValue NSCellStateValue /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValue", 10_0, 10_13)*/;
-static const NSControlStateValue NSMixedState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueMixed", 10_0, 10_13)*/ = NSControlStateValueMixed;
-static const NSControlStateValue NSOffState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOff", 10_0, 10_13)*/ = NSControlStateValueOff;
-static const NSControlStateValue NSOnState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOn", 10_0, 10_13)*/ = NSControlStateValueOn;
+typedef NSControlStateValue NSCellStateValue NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValue", 10_0, 10_14);
+static const NSControlStateValue NSMixedState NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueMixed", 10_0, 10_14) = NSControlStateValueMixed;
+static const NSControlStateValue NSOffState NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOff", 10_0, 10_14) = NSControlStateValueOff;
+static const NSControlStateValue NSOnState NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOn", 10_0, 10_14) = NSControlStateValueOn;
 
 /* NSButtonCell highlightsBy and showsStateBy mask */
 typedef NS_OPTIONS(NSUInteger, NSCellStyleMask) {
@@ -96,15 +95,14 @@
     NSClearControlTint    = 7
 };
 
-
 typedef NS_ENUM(NSUInteger, NSControlSize) {
     NSControlSizeRegular,
     NSControlSizeSmall,
     NSControlSizeMini,
 };
-static const NSControlSize NSRegularControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeRegular", 10.0, 10.12) = NSControlSizeRegular;
-static const NSControlSize NSSmallControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeSmall", 10.0, 10.12) = NSControlSizeSmall;
-static const NSControlSize NSMiniControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeMini", 10.0, 10.12) = NSControlSizeMini;
+static const NSControlSize NSRegularControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeRegular", 10_0, 10_12) = NSControlSizeRegular;
+static const NSControlSize NSSmallControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeSmall", 10_0, 10_12) = NSControlSizeSmall;
+static const NSControlSize NSMiniControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeMini", 10_0, 10_12) = NSControlSizeMini;
 
 typedef struct __CFlags {
     unsigned int        state:1;
@@ -221,7 +219,6 @@
 - (void)takeStringValueFrom:(nullable id)sender;
 - (void)takeObjectValueFrom:(nullable id)sender;
 @property (nullable, strong) NSImage *image;
-@property NSControlTint controlTint;
 @property NSControlSize controlSize;
 @property (nullable, strong) id representedObject;
 - (NSInteger)cellAttribute:(NSCellAttribute)parameter;
@@ -314,8 +311,6 @@
 - (void)setNextState;			/* toggle/cycle through states */
 @end
 
-APPKIT_EXTERN NSNotificationName NSControlTintDidChangeNotification; /* sent after user changes control tint preference */
-
 /* Cell Hit testing support */
 
 typedef NS_OPTIONS(NSUInteger, NSCellHitResult) {
@@ -361,15 +356,22 @@
 @end
 
 typedef NS_ENUM(NSInteger, NSBackgroundStyle) {
-    NSBackgroundStyleLight = 0,	// The background is a light color. Dark content contrasts well with this background.
-    NSBackgroundStyleDark,	// The background is a dark color. Light content contrasts well with this background.
-    NSBackgroundStyleRaised,	// The background is intended to appear higher than the content drawn on it. Content might need to be inset.
-    NSBackgroundStyleLowered	// The background is intended to appear lower than the content drawn on it. Content might need to be embossed.
-} NS_ENUM_AVAILABLE_MAC(10_5);
+    /* The background reflects the predominant color scheme of the view's appearance. */
+    NSBackgroundStyleNormal = 0,
+
+    /* The background is indicating emphasis (e.g. selection state) using an alternate color or visual effect. Content may alter its appearance to reflect this emphasis. */
+    NSBackgroundStyleEmphasized,
+
+    /* The background is intended to appear higher than the content drawn on it. Content might need to be inset. */
+    NSBackgroundStyleRaised,
+
+    /* The background is intended to appear lower than the content drawn on it. Content might need to be embossed. */
+    NSBackgroundStyleLowered,
+} NS_AVAILABLE_MAC(10_5);
 
 @interface NSCell (NSCellBackgroundStyle)
 
-/* Describes the surface the cell is drawn onto in -[NSCell drawWithFrame:inView:]. A control typically sets this before it asks the cell to draw. A cell may draw differently based on background characteristics. For example, a tableview drawing a cell in a selected row might call [cell setBackgroundStyle:NSBackgroundStyleDark]. A text cell might decide to render its text white as a result. A rating-style level indicator might draw its stars white instead of gray.
+/* Describes the surface the cell is drawn onto in -[NSCell drawWithFrame:inView:]. A control typically sets this before it asks the cell to draw. A cell may draw differently based on background characteristics. For example, a tableview drawing a cell in a selected row might call [cell setBackgroundStyle:NSBackgroundStyleEmphasized]. A text cell might decide to render its text using alternateSelectedControlTextColor as a result.
  */
 @property NSBackgroundStyle backgroundStyle NS_AVAILABLE_MAC(10_5);
 
@@ -385,6 +387,8 @@
 
 @interface NSCell (NSDeprecated)
 
+@property NSControlTint controlTint NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "The controlTint property is not respected on 10.14 and later. For custom cells, use +[NSColor controlAccentColor] to respect the user's preferred accent color when drawing.");
+
 // Use formatters instead.  See -[NSCell formatter] and -[NSCell setFormatter:].
 - (NSInteger)entryType NS_DEPRECATED_MAC(10_0, 10_0);
 - (void)setEntryType:(NSInteger)type NS_DEPRECATED_MAC(10_0, 10_0);
@@ -400,6 +404,13 @@
 
 @end
 
+/* In some appearances, NSBackgroundStyleLight may refer to a state where the background is actually a dark color. Use NSBackgroundStyleNormal instead. */
+static const NSBackgroundStyle NSBackgroundStyleLight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackgroundStyleNormal", 10_5, API_TO_BE_DEPRECATED) = NSBackgroundStyleNormal;
+
+/* NSBackgroundStyleDark is not a reliable indicator of background states with visually dark or saturated colors. Use NSBackgroundStyleEmphasized instead. */
+static const NSBackgroundStyle NSBackgroundStyleDark NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackgroundStyleEmphasized", 10_5, API_TO_BE_DEPRECATED) = NSBackgroundStyleEmphasized;
+
+APPKIT_EXTERN NSNotificationName NSControlTintDidChangeNotification NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Changes to the accent color can be manually observed by implementing -viewDidChangeEffectiveAppearance in a NSView subclass, or by Key-Value Observing the -effectiveAppearance property on NSApplication. Views are automatically redisplayed when the accent color changes.");
 
 /* Draw an image from two end caps and a fill.  The end caps are scaled proportionally to match the thickness of the destination frame.  In the horizontal case, the startCap is drawn into the left part of the destination, the endCap is drawn into the right part of the destination, and the fill is tiled over the remaining area.  The caps and the fill should all be the same height.  The vertical case is similar.  
  
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2018-05-28 18:39:29.000000000 -0700
@@ -82,14 +78,14 @@
 
 @end
 
-@interface NSClipView(NSDeprecated)
-// -[NSClipView constrainScrollPoint:] will be formally deprecated in an upcoming release. -[NSClipView constrainBoundsRect:] should be used instead.
-- (NSPoint)constrainScrollPoint:(NSPoint)newOrigin NS_DEPRECATED_MAC(10_0, 10_10, "Use -constrainBoundsRect: instead");
-@end
-
 @interface NSView(NSClipViewSuperview)
 - (void)reflectScrolledClipView:(NSClipView *)clipView;
 - (void)scrollClipView:(NSClipView *)clipView toPoint:(NSPoint)point;
 @end
 
+
+@interface NSClipView(NSDeprecated)
+- (NSPoint)constrainScrollPoint:(NSPoint)newOrigin NS_DEPRECATED_MAC(10_0, 10_10, "Use -constrainBoundsRect: instead");
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h	2018-05-28 18:39:29.000000000 -0700
@@ -44,7 +44,7 @@
     NSCollectionViewScrollPositionNearestVerticalEdge  = 1 << 8, /* Nearer of Leading,Trailing */
 };
 
-typedef NSString * NSCollectionViewSupplementaryElementKind NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSCollectionViewSupplementaryElementKind NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSButton, NSCollectionView, NSCollectionViewLayout, NSCollectionViewLayoutAttributes, NSCollectionViewTransitionLayout, NSDraggingImageComponent, NSImageView, NSIndexSet, NSMutableIndexSet, NSNib, NSTextField;
 @protocol NSCollectionViewDataSource, NSCollectionViewDelegate, NSCollectionViewPrefetching;
 
 /* Non-retained backlink to the containing CollectionView.
@@ -272,14 +271,9 @@
 */
 - (NSRect)frameForItemAtIndex:(NSUInteger)index withNumberOfItems:(NSUInteger)numberOfItems NS_AVAILABLE_MAC(10_7);
 
-/* The following properties pertain only to NSCollectionViewGridLayout, and will be deprecated in a future release.  When you set collectionViewLayout to point to an instance of this class (or a subclass), these NSCollectionView properties take on the corresponding property values of the NSCollectionViewGridLayout.  When collectionViewLayout points to any other kind of layout object, these properties remember the values they are given, but they don't affect item layout or display.  When targeting OS X 10.11 and later, it's recommended that you reference the corresponding NSCollectionViewGridLayout properties instead.
+/* The first background color in the array is used as the background of the entire collection view. Passing nil resets the background colors back to the default.
 */
-@property NSUInteger maxNumberOfRows;       // default: 0, which means no limit
-@property NSUInteger maxNumberOfColumns;    // default: 0, which means no limit
-@property NSSize minItemSize;               // default: (0; 0)
-@property NSSize maxItemSize;               // default: (0; 0), which means no limit
-@property (null_resettable, copy) NSArray<NSColor *> *backgroundColors; // passing nil resets the background colors back to the default
-
+@property (null_resettable, copy) NSArray<NSColor *> *backgroundColors;
 
 #pragma mark *** Section and Item Counts ***
 
@@ -360,23 +354,10 @@
  */
 - (__kindof NSView *)makeSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)elementKind withIdentifier:(NSUserInterfaceItemIdentifier)identifier forIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
-/* (Soft-Deprecated)  Invoked by a dataSource-less NSCollectionView when it needs a new item to represent the given model "object" (which is presumed to be a member of the CollectionView's "content" array).  Instantiates and returns a non-autoreleased item whose "representedObject" has been set to point to the given "object".  NSCollectionView's implementation of this method makes a copy of the CollectionView's itemPrototype (raising an exception if itemPrototype is nil).  You can override this method to customize the returned item or its view subtree however you wish, calling up to super first to obtain it.  Or, you can replace super's implementation entirely, to instantiate whatever kind of item you wish, potentially based on the type or properties of the given model "object".  The item returned from this factory method should NOT be autoreleased.
- 
- It is considered a programming error to send this message to an NSCollectionView that has a dataSource; an exception will be raised.  Use -makeItemWithIdentifier:forIndexPath: instead, from the dataSource's -collectionView:itemForRepresentedObjectAtIndexPath: method.
- */
-- (NSCollectionViewItem *)newItemForRepresentedObject:(id)object;
-
-/* (Soft-Deprecated)  A prototype NSCollectionViewItem that a dataSource-less NSCollectionView should clone to produce new items.  When not using a dataSource, you must either specify an itemPrototype, or override -newItemForRepresentedObject:, for the CollectionView to be able to create and display items.
- 
- It is considered a programming error to send this message to an NSCollectionView that has a dataSource; an exception will be raised.  Use -registerNib:forItemWithIdentifier: or -registerClass:forItemWithIdentifier: instead.
- */
-@property (nullable, strong) NSCollectionViewItem *itemPrototype;
-
-
 #pragma mark *** Finding Items ***
 
 /* (Soft-Deprecated)  Returns the NSCollectionViewItem associated with the represented object at the given index.  Sending this to a CollectionView that has more than one section raises an exception.  Use -itemAtIndexPath: instead.
-*/
+ */
 - (nullable NSCollectionViewItem *)itemAtIndex:(NSUInteger)index NS_AVAILABLE_MAC(10_6);
 
 /* Returns the NSCollectionViewItem (if any) associated with the represented object at the given indexPath.  This method returns nil if the CollectionView isn't currently maintaining an NSCollectionViewItem instance for the given indexPath, as may be the case if the specified item is outside the CollectionView's visibleRect.
@@ -605,9 +586,9 @@
 - (BOOL)collectionView:(NSCollectionView *)collectionView writeItemsAtIndexes:(NSIndexSet *)indexes toPasteboard:(NSPasteboard *)pasteboard NS_AVAILABLE_MAC(10_6);
 
 /* This is a legacy method for file promise dragging, that's invoked when the delegate has placed NSFilesPromisePboardType data on the dragging pasteboard (typically in -collectionView:writeItemsAtIndexPaths:toPasteboard:). When using file promises and targeting macOS 10.12 and later, you should instead implement -collectionView:pasteboardWriterForItemAtIndexPath: to return a fully configured NSFilePromiseProvider, whose delegate provides the file name resolution functionality that was previously delegated to this method.
- 
-NSCollectionView implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this delegate method. This method should return an array of filenames (not full paths) for the created files. `dropURL` specifies the drop location. You do not need to implement this method for your collection view to be a drag source.
-*/
+
+ NSCollectionView implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this delegate method. This method should return an array of filenames (not full paths) for the created files. `dropURL` specifies the drop location. You do not need to implement this method for your collection view to be a drag source.
+ */
 - (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexPaths:(NSSet<NSIndexPath *> *)indexPaths NS_DEPRECATED_MAC(10_11, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* Old Form (Single Section Only) */
@@ -742,4 +723,27 @@
 
 @end
 
+@interface NSCollectionView (NSDeprecated)
+
+/* Invoked by a dataSource-less NSCollectionView when it needs a new item to represent the given model "object" (which is presumed to be a member of the CollectionView's "content" array).  Instantiates and returns a non-autoreleased item whose "representedObject" has been set to point to the given "object".  NSCollectionView's implementation of this method makes a copy of the CollectionView's itemPrototype (raising an exception if itemPrototype is nil).  You can override this method to customize the returned item or its view subtree however you wish, calling up to super first to obtain it.  Or, you can replace super's implementation entirely, to instantiate whatever kind of item you wish, potentially based on the type or properties of the given model "object".  The item returned from this factory method should NOT be autoreleased.
+
+   It is considered a programming error to send this message to an NSCollectionView that has a dataSource; an exception will be raised.  Use -makeItemWithIdentifier:forIndexPath: instead, from the dataSource's -collectionView:itemForRepresentedObjectAtIndexPath: method.
+ */
+- (NSCollectionViewItem *)newItemForRepresentedObject:(id)object NS_DEPRECATED_MAC(10_5, 10_14, "Use -[NSCollectionViewDataSource collectionView:itemForRepresentedObjectAtIndexPath:] instead");
+
+/* A prototype NSCollectionViewItem that a dataSource-less NSCollectionView should clone to produce new items.  When not using a dataSource, you must either specify an itemPrototype, or override -newItemForRepresentedObject:, for the CollectionView to be able to create and display items.
+
+   It is considered a programming error to send this message to an NSCollectionView that has a dataSource; an exception will be raised.
+ */
+@property (nullable, strong) NSCollectionViewItem *itemPrototype NS_DEPRECATED_MAC(10_5, 10_14, "Use -registerNib:forItemWithIdentifier: or -registerClass:forItemWithIdentifier: instead.");
+
+/* The following properties pertain only to NSCollectionViewGridLayout.  When you set collectionViewLayout to point to an instance of this class (or a subclass), these NSCollectionView properties take on the corresponding property values of the NSCollectionViewGridLayout.  When collectionViewLayout points to any other kind of layout object, these properties remember the values they are given, but they don't affect item layout or display.  When targeting OS X 10.11 and later, it's recommended that you reference the corresponding NSCollectionViewGridLayout properties instead.
+ */
+@property NSUInteger maxNumberOfRows NS_DEPRECATED_MAC(10_5, 10_14, "Use NSCollectionViewGridLayout as the receiver's collectionViewLayout, setting its maximumNumberOfRows instead"); // default: 0, which means no limit
+@property NSUInteger maxNumberOfColumns NS_DEPRECATED_MAC(10_5, 10_14, "Use NSCollectionViewGridLayout as the receiver's collectionViewLayout, setting its maximumNumberOfColumns instead"); // default: 0, which means no limit
+@property NSSize minItemSize NS_DEPRECATED_MAC(10_5, 10_14, "Use NSCollectionViewGridLayout as the receiver's collectionViewLayout, setting its minimumItemSize instead"); // default: (0; 0)
+@property NSSize maxItemSize NS_DEPRECATED_MAC(10_5, 10_14, "Use NSCollectionViewGridLayout as the receiver's collectionViewLayout, setting its maximumItemSize instead"); // default: (0; 0), which means no limit
+
+@end
+
 NS_ASSUME_NONNULL_END

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h	2018-05-28 18:39:29.000000000 -0700
@@ -25,7 +25,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSCollectionViewDecorationElementKind NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSCollectionViewDecorationElementKind NS_SWIFT_BRIDGED_TYPEDEF;
 
 /* The elementKind that NSCollectionView uses to identify an inter-item gap, when the proposedDropOperation is NSCollectionViewDropBefore.  A client can customize the default look of the inter-item gap drop target indicator by registering a supplementary view nib or class for this elementKind.  If your -collectionView:validateDrop:proposedIndexPath:dropOperation: method disallows NSCollectionViewDropBefore operations, the CollectionView won't show this indicator.
 */


diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h	2018-05-28 18:39:29.000000000 -0700
@@ -9,32 +9,32 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSCollectionViewTransitionLayoutAnimatedKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSCollectionViewTransitionLayoutAnimatedKey NS_SWIFT_BRIDGED_TYPEDEF;
 
 NS_CLASS_AVAILABLE_MAC(10_11)
 @interface NSCollectionViewTransitionLayout : NSCollectionViewLayout
 #ifndef __OBJC2__
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h	2018-05-28 18:39:29.000000000 -0700
@@ -63,6 +63,13 @@
     NSColorTypeCatalog          // Colors with catalogNameComponent and colorNameComponent; these colors may have device and appearance specific representations
 };
 
+typedef NS_ENUM(NSInteger, NSColorSystemEffect) {
+    NSColorSystemEffectNone,
+    NSColorSystemEffectPressed,
+    NSColorSystemEffectDeepPressed,
+    NSColorSystemEffectDisabled,
+    NSColorSystemEffectRollover,
+} NS_AVAILABLE_MAC(10_14);
 
 @interface NSColor : NSObject <NSCopying, NSSecureCoding, NSPasteboardReading, NSPasteboardWriting>
 
@@ -145,7 +152,7 @@
 
 
 
-/* Some convenience methods to create standard colors. Do not make any assumptions about the actual color spaces used: For applications built against the 10.13 SDK these return colors in the sRGB or genericGamma22GrayColorSpace color spaces, while in older apps they use calibrated color spaces.
+/* Some convenience methods to create standard colors, typically should not be used for display in user interface elements. Do not make any assumptions about the actual color spaces used: For applications built against the 10.13 SDK these return colors in the sRGB or genericGamma22GrayColorSpace color spaces, while in older apps they use calibrated color spaces.
  */
 @property (class, strong, readonly) NSColor *blackColor;        /* 0.0 white */
 @property (class, strong, readonly) NSColor *darkGrayColor;     /* 0.333 white */
@@ -164,60 +171,58 @@
 @property (class, strong, readonly) NSColor *clearColor;        /* 0.0 white, 0.0 alpha */
 
 
-/* The following are system "meta" colors that are used for drawing user interface elements. Many of these colors are implemented as dynamic catalog colors whose values may vary between releases, and even between different appearances in an app (for instance when used in a light or dark appearance in a window, or when used in a Touch Bar).  Do not make assumptions about the color spaces or actual colors used.
+/* The following are semantic system colors that are used for drawing user interface elements. These colors are implemented as dynamic named colors whose values may vary between releases and between different appearances (such as Aqua vs DarkAqua vs TouchBar). Do not make assumptions about the color spaces or actual colors used.
  
  If you do need to extract a CGColor (to use with a layer, say), always do it as lazily/late as possible, and update it whenever needed.  If you do need to extract color components, always convert to the desired color space first as described at the top of this file.
  */
-@property (class, strong, readonly) NSColor *controlShadowColor;            // Dark border for controls
-@property (class, strong, readonly) NSColor *controlDarkShadowColor;        // Darker border for controls
-@property (class, strong, readonly) NSColor *controlColor;                  // Control face and old window background color
-@property (class, strong, readonly) NSColor *controlHighlightColor;         // Light border for controls
-@property (class, strong, readonly) NSColor *controlLightHighlightColor;    // Lighter border for controls
-@property (class, strong, readonly) NSColor *controlTextColor;              // Text on controls
-@property (class, strong, readonly) NSColor *controlBackgroundColor;        // Background of large controls (browser, tableview, clipview, ...)
-@property (class, strong, readonly) NSColor *selectedControlColor;          // Control face for selected controls
-@property (class, strong, readonly) NSColor *secondarySelectedControlColor; // Color for selected controls when control is not active (that is, not focused)
-@property (class, strong, readonly) NSColor *selectedControlTextColor;      // Text on selected controls
-@property (class, strong, readonly) NSColor *disabledControlTextColor;      // Text on disabled controls
-@property (class, strong, readonly) NSColor *textColor;                     // Document text
-@property (class, strong, readonly) NSColor *textBackgroundColor;           // Document text background
-@property (class, strong, readonly) NSColor *selectedTextColor;             // Selected document text
-@property (class, strong, readonly) NSColor *selectedTextBackgroundColor;   // Selected document text background
-@property (class, strong, readonly) NSColor *gridColor;                     // Grids in controls
-@property (class, strong, readonly) NSColor *keyboardFocusIndicatorColor;   // Keyboard focus ring around controls
-@property (class, strong, readonly) NSColor *windowBackgroundColor;         // Background fill for window contents
-@property (class, strong, readonly) NSColor *underPageBackgroundColor NS_AVAILABLE_MAC(10_8); // Background areas revealed behind views
-
-@property (class, strong, readonly) NSColor *labelColor NS_AVAILABLE_MAC(10_10);              // Text color for static text and related elements
-@property (class, strong, readonly) NSColor *secondaryLabelColor NS_AVAILABLE_MAC(10_10);     // Text color for secondary static text and related elements
-@property (class, strong, readonly) NSColor *tertiaryLabelColor NS_AVAILABLE_MAC(10_10);      // Text color for disabled static text and related elements
-@property (class, strong, readonly) NSColor *quaternaryLabelColor NS_AVAILABLE_MAC(10_10);    // Text color for large secondary or disabled static text, separators, large glyphs/icons, etc
-
-@property (class, strong, readonly) NSColor *scrollBarColor;                // Scroll bar slot color
-@property (class, strong, readonly) NSColor *knobColor;                     // Knob face color for controls
-@property (class, strong, readonly) NSColor *selectedKnobColor;             // Knob face color for selected controls
-
-@property (class, strong, readonly) NSColor *windowFrameColor;              // Window frames
-@property (class, strong, readonly) NSColor *windowFrameTextColor;          // Text on window frames
-
-@property (class, strong, readonly) NSColor *selectedMenuItemColor;         // Highlight color for menus
-@property (class, strong, readonly) NSColor *selectedMenuItemTextColor;     // Highlight color for menu text
 
-@property (class, strong, readonly) NSColor *highlightColor;                // Highlight color for UI elements (this is abstract and defines the color all highlights tend toward)
-@property (class, strong, readonly) NSColor *shadowColor;                   // Shadow color for UI elements (this is abstract and defines the color all shadows tend toward)
-
-@property (class, strong, readonly) NSColor *headerColor;                   // Background color for header cells in Table/OutlineView
-@property (class, strong, readonly) NSColor *headerTextColor;               // Text color for header cells in Table/OutlineView
-
-@property (class, strong, readonly) NSColor *alternateSelectedControlColor;      // Similar to selectedControlColor; for use in lists and tables
-@property (class, strong, readonly) NSColor *alternateSelectedControlTextColor;  // Similar to selectedControlTextColor; see alternateSelectedControlColor
+/* Foreground Colors */
+@property (class, strong, readonly) NSColor *labelColor NS_AVAILABLE_MAC(10_10);           // Foreground color for static text and related elements
+@property (class, strong, readonly) NSColor *secondaryLabelColor NS_AVAILABLE_MAC(10_10);  // Foreground color for secondary static text and related elements
+@property (class, strong, readonly) NSColor *tertiaryLabelColor NS_AVAILABLE_MAC(10_10);   // Foreground color for disabled static text and related elements
+@property (class, strong, readonly) NSColor *quaternaryLabelColor NS_AVAILABLE_MAC(10_10); // Foreground color for large secondary or disabled static text, separators, large glyphs/icons, etc
+
+@property (class, strong, readonly) NSColor *linkColor NS_AVAILABLE_MAC(10_10);            // Foreground color for standard system links
+@property (class, strong, readonly) NSColor *placeholderTextColor NS_AVAILABLE_MAC(10_10); // Foreground color for placeholder text in controls or text views
+@property (class, strong, readonly) NSColor *windowFrameTextColor;                         // Foreground color on window chrome
+@property (class, strong, readonly) NSColor *selectedMenuItemTextColor;                    // Foreground color inside selected menu items. Equivalent to +labelColor in a NSBackgroundStyleEmphasized context.
+@property (class, strong, readonly) NSColor *alternateSelectedControlTextColor;            // Foreground color inside emphasized and selected content: table views rows, collection views, etc. Equivalent to +labelColor in a NSBackgroundStyleEmphasized context.
+@property (class, strong, readonly) NSColor *headerTextColor;                              // Foreground color for header cells in Table/OutlineView
+@property (class, strong, readonly) NSColor *separatorColor NS_AVAILABLE_MAC(10_14);       // Foreground used for separators between sections of content. Not appropriate for use as split view or window chrome dividers.
+@property (class, strong, readonly) NSColor *gridColor;                                    // Grids in controls
+
+
+/* Background Colors */
+@property (class, strong, readonly) NSColor *windowBackgroundColor;                        // Background for windows. This should not be used for drawing, and NSVisualEffectMaterialWindowBackground should be used instead.
+@property (class, strong, readonly) NSColor *underPageBackgroundColor NS_AVAILABLE_MAC(10_8); // Background areas revealed behind documents. This should not be used for drawing, and NSVisualEffectMaterialUnderPageBackground should be used instead.
+@property (class, strong, readonly) NSColor *controlBackgroundColor;                       // Background for content areas: scroll views, table views, collection views. This should not be used for drawing, and NSVisualEffectMaterialContentBackground should be used instead.
+@property (class, strong, readonly) NSColor *selectedContentBackgroundColor NS_AVAILABLE_MAC(10_14); // The background color of selected and emphasized (focused) content: table views rows, collection views, etc. Alias for +alternateSelectedControlColor
+@property (class, strong, readonly) NSColor *unemphasizedSelectedContentBackgroundColor NS_AVAILABLE_MAC(10_14); // The background color of selected and unemphasized content: table views rows, collection views, etc. Alias for +secondarySelectedControlColor
+@property (class, strong, readonly) NSArray<NSColor *> *alternatingContentBackgroundColors NS_AVAILABLE_MAC(10_14); // The background colors for alternating content items: such as table view rows, collection view items. Alias for +controlAlternatingRowBackgroundColors
+@property (class, strong, readonly) NSColor *findHighlightColor NS_AVAILABLE_MAC(10_13);   // Background color of find indicators: the bubbles that show inline search result hits
+
+
+/* Text Colors */
+@property (class, strong, readonly) NSColor *textColor;                                    // Document text
+@property (class, strong, readonly) NSColor *textBackgroundColor;                          // Document text background
+
+@property (class, strong, readonly) NSColor *selectedTextColor;                            // Selected document text
+@property (class, strong, readonly) NSColor *selectedTextBackgroundColor;                  // Selected document text background
+@property (class, strong, readonly) NSColor *unemphasizedSelectedTextBackgroundColor NS_AVAILABLE_MAC(10_14); // The background for unemphasized text selection (e.g. when the associated control/view/window is not key)
+@property (class, strong, readonly) NSColor *unemphasizedSelectedTextColor NS_AVAILABLE_MAC(10_14); // The foreground for unemphasized text selection (e.g. when the associated control/view/window is not key)
+
+/* Control Colors */
+@property (class, strong, readonly) NSColor *controlColor;                                 // Approximate background for the color of control faces (such as buttons).
+@property (class, strong, readonly) NSColor *controlTextColor;                             // Text on controls
+@property (class, strong, readonly) NSColor *selectedControlColor;                         // Control face for selected controls
+@property (class, strong, readonly) NSColor *selectedControlTextColor;                     // Text on selected controls
+@property (class, strong, readonly) NSColor *disabledControlTextColor;                     // Text on disabled controls
+@property (class, strong, readonly) NSColor *keyboardFocusIndicatorColor;                  // Keyboard focus ring around controls
 
 @property (class, strong, readonly) NSColor *scrubberTexturedBackgroundColor NS_AVAILABLE_MAC(10_12_2); // Patterned background color for use in NSScrubber
 
-@property (class, strong, readonly) NSArray<NSColor *> *controlAlternatingRowBackgroundColors;  // Standard colors for alternating colored rows in tables and lists (for instance, light blue/white; don't assume just two colors)
 
-
-/* Some colors that are used by system elements and applications. Like the above dynamic system colors, these return catalog colors whose values may vary between different appearances and releases.  Do not make assumptions about the color spaces or actual colors used.
+/* Some colors that are used by system elements and applications. Like the above dynamic system colors, these return named colors whose values may vary between different appearances and releases.  Do not make assumptions about the color spaces or actual colors used.
  */
 @property (class, strong, readonly) NSColor *systemRedColor NS_AVAILABLE_MAC(10_10);
 @property (class, strong, readonly) NSColor *systemGreenColor NS_AVAILABLE_MAC(10_10);
@@ -229,15 +234,19 @@
 @property (class, strong, readonly) NSColor *systemPurpleColor NS_AVAILABLE_MAC(10_10);
 @property (class, strong, readonly) NSColor *systemGrayColor NS_AVAILABLE_MAC(10_10);
 
-
+/*! A dynamic color that reflects the user's current preferred accent color. This color automatically updates when the accent color preference changes. Do not make assumptions about the color space of this color, which may change across releases. */
+@property (class, strong, readonly) NSColor *controlAccentColor NS_AVAILABLE_MAC(10_14);
 
 @property (class, readonly) NSControlTint currentControlTint;   // returns current system control tint
++ (NSColor *)colorForControlTint:(NSControlTint)controlTint NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "NSControlTint does not describe the full range of available control accent colors. Use +[NSColor controlAccentColor] instead.");
 
-+ (NSColor *)colorForControlTint:(NSControlTint)controlTint;	// pass in valid tint to get rough color matching. returns default if invalid tint
-
-- (nullable NSColor *)highlightWithLevel:(CGFloat)val;	// val = 0 => receiver, val = 1 => highlightColor
-- (nullable NSColor *)shadowWithLevel:(CGFloat)val;	// val = 0 => receiver, val = 1 => shadowColor
+@property (class, strong, readonly) NSColor *highlightColor; // Highlight color for UI elements (this is abstract and defines the color all highlights tend toward)
+@property (class, strong, readonly) NSColor *shadowColor;    // Shadow color for UI elements (this is abstract and defines the color all shadows tend toward)
+- (nullable NSColor *)highlightWithLevel:(CGFloat)val;       // val = 0 => receiver, val = 1 => highlightColor
+- (nullable NSColor *)shadowWithLevel:(CGFloat)val;          // val = 0 => receiver, val = 1 => shadowColor
 
+/// Returns a color representing the base color with a system defined effect applied to it. This color is safe to create before draw time, as the resolution of the final color only happens when being `-set`, retrieving its `CGColor`, resolving with `-colorWithType:`, etc. The return color type is `.named`.
+- (NSColor *)colorWithSystemEffect:(NSColorSystemEffect)systemEffect NS_AVAILABLE_MAC(10_14);
 
 
 /* Set the color: Sets the fill and stroke colors in the current drawing context. If the color doesn't know about alpha, it's set to 1.0. Should be implemented by subclassers.
@@ -322,7 +331,6 @@
 */
 @property (readonly) CGFloat alphaComponent;
 
-
 /* Pasteboard methods
 */
 + (nullable NSColor *)colorFromPasteboard:(NSPasteboard *)pasteBoard;
@@ -346,24 +354,55 @@
 */
 @property (class) BOOL ignoresAlpha;
 
+@end
+
+@interface NSColor (NSDeprecated)
 
-/* Get the color space name of the color. Note that here "color space name" doesn't refer to the name of an NSColorSpace, but rather an older way to distinguish the color type of different types of colors, as described at the top of this file. Should be implemented by subclassers for code destined to run on 10.12 or earlier. Newer code can choose to implement type instead.  This method will be deprecated in the near future.
+/// Historically used as the inner border highlight color for beveled buttons. No longer used.
+@property (class, strong, readonly) NSColor *controlHighlightColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use a color that matches the semantics being used, such as `separatorColor`");
+/// Historically used as the outer border highlight color for beveled buttons. No longer used.
+@property (class, strong, readonly) NSColor *controlLightHighlightColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use a color that matches the semantics being used, such as `separatorColor`");
+/// Historically used as the inner border shadow color for beveled buttons. No longer used.
+@property (class, strong, readonly) NSColor *controlShadowColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use a color that matches the semantics being used, such as `separatorColor`");
+/// Historically used as the outer border shadow color for beveled buttons. No longer used.
+@property (class, strong, readonly) NSColor *controlDarkShadowColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use a color that matches the semantics being used, such as `separatorColor`");
+
+/// Historically used as the color of scroll bars. No longer used.
+@property (class, strong, readonly) NSColor *scrollBarColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use NSScroller instead");
+/// Historically used as the color of scroll bar knobs. No longer used.
+@property (class, strong, readonly) NSColor *knobColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use NSScroller instead");
+/// Historically used as the color of scroll bar knobs being dragged. No longer used.
+@property (class, strong, readonly) NSColor *selectedKnobColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use NSScroller instead");
+
+/// Historically used as the color of the window chrome, which is no longer able to be represented by a color. No longer used.
+@property (class, strong, readonly) NSColor *windowFrameColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use NSVisualEffectMaterialTitlebar");
+/// Historically used as the color of selected menu items, which is no longer a color but a tinted blur effect. No longer used.
+@property (class, strong, readonly) NSColor *selectedMenuItemColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use NSVisualEffectMaterialSelection");
+/// Historically used as the color of table headers, which is no longer a color but a tinted blur effect.
+@property (class, strong, readonly) NSColor *headerColor NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use NSVisualEffectMaterialHeaderView");
+
+/// The background color of selected content or text that is unemphasized. Older alias for +unemphasizedSelectedContentBackgroundColor and +unemphasizedSelectedTextBackgroundColor
+@property (class, strong, readonly) NSColor *secondarySelectedControlColor NS_DEPRECATED_WITH_REPLACEMENT_MAC("unemphasizedSelectedContentBackgroundColor", 10_1, API_TO_BE_DEPRECATED);
+/// The background color of selected and emphasized (focused) content: table views rows, collection views, etc. Older alias for +selectedContentBackgroundColor
+@property (class, strong, readonly) NSColor *alternateSelectedControlColor NS_DEPRECATED_WITH_REPLACEMENT_MAC("selectedContentBackgroundColor", 10_2, API_TO_BE_DEPRECATED);
+/// The background colors for alternating content items: such as table view rows, collection view items. Older alias for +alternatingContentBackgroundColors
+@property (class, strong, readonly) NSArray<NSColor *> *controlAlternatingRowBackgroundColors NS_DEPRECATED_WITH_REPLACEMENT_MAC("alternatingContentBackgroundColors", 10_3, API_TO_BE_DEPRECATED);
+
+/* Get the color space name of the color. Note that here "color space name" doesn't refer to the name of an NSColorSpace, but rather an older way to distinguish the color type of different types of colors, as described at the top of this file. Should be implemented by subclassers for code destined to run on 10.12 or earlier. Newer code can choose to implement type instead.
  */
-@property (readonly, copy) NSColorSpaceName colorSpaceName;
+@property (readonly, copy) NSColorSpaceName colorSpaceName NS_DEPRECATED_MAC(10_0, 10_14, "Use -type and NSColorType instead");
 
 
 /* Convert the color to a color of another color space name. This may return nil if the specified conversion cannot be done. The abstract implementation of this method returns the receiver if the specified name matches that of the receiver; otherwise it returns nil. Subclassers who can convert themselves to other color space names override this method to do something better.
- 
+
  The device description argument allows the color to specialize itself for the given device.  Device descriptions can be obtained from windows, screens, and printers with the "deviceDescription" method.
- 
+
  If device is nil then the current device (as obtained from the currently lockFocus'ed view's window or, if printing, the current printer) is used. The method without the device: argument passes nil for the device.
- 
+
  If colorSpaceName is nil, then the most appropriate color space is used.
- 
- These methods will be deprecated in the near future. colorUsingType: and colorUsingColorSpace: are the preferred ways to convert colors into other types or color spaces.
  */
-- (nullable NSColor *)colorUsingColorSpaceName:(nullable NSColorSpaceName)name device:(nullable NSDictionary<NSDeviceDescriptionKey, id> *)deviceDescription;
-- (nullable NSColor *)colorUsingColorSpaceName:(NSColorSpaceName)name;
+- (nullable NSColor *)colorUsingColorSpaceName:(nullable NSColorSpaceName)name device:(nullable NSDictionary<NSDeviceDescriptionKey, id> *)deviceDescription NS_DEPRECATED_MAC(10_0, 10_14, "Use -colorUsingType: or -colorUsingColorSpace: instead");
+- (nullable NSColor *)colorUsingColorSpaceName:(NSColorSpaceName)name NS_DEPRECATED_MAC(10_0, 10_14, "Use -colorUsingType: or -colorUsingColorSpace: instead");
 
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h	2018-05-28 18:39:29.000000000 -0700
@@ -20,19 +20,19 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSColorListName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSColorName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSColorListName NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSColorName NS_SWIFT_BRIDGED_TYPEDEF;

@@ -99,7 +99,7 @@
  
    Use of the unkeyed archive format (and hence this API) is discouraged since it cannot represent some colors (including custom colorspace based ones) without loss. Use writeToURL:error: instead.
 */
-- (BOOL)writeToFile:(nullable NSString *)path;	
+- (BOOL)writeToFile:(nullable NSString *)path NS_DEPRECATED_MAC(10_0, 10_14, "Use -writeToURL:error: instead");
 
 /* If the color list is in the user's private colorlists directory, removes the corresponding file and the color list from availableColorLists. If there are no outstanding references to the color list this might deallocate the object as well.
 */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h	2018-05-28 18:39:29.000000000 -0700

@@ -100,6 +100,10 @@
 - (void)orderFrontColorPanel:(nullable id)sender;
 @end
 
+@protocol NSColorChanging <NSObject>
+- (void)changeColor:(nullable NSColorPanel *)sender;
+@end
+
 @interface NSObject(NSColorPanelResponderMethod)
 - (void)changeColor:(nullable id)sender;
 @end
@@ -108,15 +112,15 @@
 APPKIT_EXTERN NSNotificationName NSColorPanelColorDidChangeNotification;
 
 
-static const NSColorPanelMode NSNoModeColorPanel NS_AVAILABLE_MAC(10_5) /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeNone", 10.5, 10.12)*/ = NSColorPanelModeNone;
-static const NSColorPanelMode NSGrayModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeGray", 10.0, 10.12)*/ = NSColorPanelModeGray;
-static const NSColorPanelMode NSRGBModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeRGB", 10.0, 10.12)*/ = NSColorPanelModeRGB;
-static const NSColorPanelMode NSCMYKModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCMYK", 10.0, 10.12)*/ = NSColorPanelModeCMYK;
-static const NSColorPanelMode NSHSBModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeHSB", 10.0, 10.12)*/ = NSColorPanelModeHSB;
-static const NSColorPanelMode NSCustomPaletteModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCustomPalette", 10.0, 10.12)*/ = NSColorPanelModeCustomPalette;
-static const NSColorPanelMode NSColorListModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeColorList", 10.0, 10.12)*/ = NSColorPanelModeColorList;
-static const NSColorPanelMode NSWheelModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeWheel", 10.0, 10.12)*/ = NSColorPanelModeWheel;
-static const NSColorPanelMode NSCrayonModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCrayon", 10.0, 10.12)*/ = NSColorPanelModeCrayon;
+static const NSColorPanelMode NSNoModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeNone", 10_5, 10_14) = NSColorPanelModeNone;
+static const NSColorPanelMode NSGrayModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeGray", 10_0, 10_14) = NSColorPanelModeGray;
+static const NSColorPanelMode NSRGBModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeRGB", 10_0, 10_14) = NSColorPanelModeRGB;
+static const NSColorPanelMode NSCMYKModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCMYK", 10_0, 10_14) = NSColorPanelModeCMYK;
+static const NSColorPanelMode NSHSBModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeHSB", 10_0, 10_14) = NSColorPanelModeHSB;
+static const NSColorPanelMode NSCustomPaletteModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCustomPalette", 10_0, 10_14) = NSColorPanelModeCustomPalette;
+static const NSColorPanelMode NSColorListModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeColorList", 10_0, 10_14) = NSColorPanelModeColorList;
+static const NSColorPanelMode NSWheelModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeWheel", 10_0, 10_14) = NSColorPanelModeWheel;
+static const NSColorPanelMode NSCrayonModeColorPanel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCrayon", 10_0, 10_14) = NSColorPanelModeCrayon;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h	2018-05-28 18:39:29.000000000 -0700
@@ -87,15 +87,14 @@
 @end
 
 
-static const NSColorSpaceModel NSUnknownColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelUnknown", 10.0, 10.12)*/ = NSColorSpaceModelUnknown;
-static const NSColorSpaceModel NSGrayColorSpaceModel    /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelGray", 10.0, 10.12)*/ = NSColorSpaceModelGray;
-static const NSColorSpaceModel NSRGBColorSpaceModel     /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelRGB", 10.0, 10.12)*/ = NSColorSpaceModelRGB;
-static const NSColorSpaceModel NSCMYKColorSpaceModel    /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelCMYK", 10.0, 10.12)*/ = NSColorSpaceModelCMYK;
-static const NSColorSpaceModel NSLABColorSpaceModel     /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelLAB", 10.0, 10.12)*/ = NSColorSpaceModelLAB;
-static const NSColorSpaceModel NSDeviceNColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelDeviceN", 10.0, 10.12)*/ = NSColorSpaceModelDeviceN;
-static const NSColorSpaceModel NSIndexedColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelIndexed", 10.0, 10.12)*/ = NSColorSpaceModelIndexed;
-static const NSColorSpaceModel NSPatternColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelPatterned", 10.0, 10.12)*/ = NSColorSpaceModelPatterned;
-
+static const NSColorSpaceModel NSUnknownColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelUnknown", 10_0, 10_14) = NSColorSpaceModelUnknown;
+static const NSColorSpaceModel NSGrayColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelGray", 10_0, 10_14) = NSColorSpaceModelGray;
+static const NSColorSpaceModel NSRGBColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelRGB", 10_0, 10_14) = NSColorSpaceModelRGB;
+static const NSColorSpaceModel NSCMYKColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelCMYK", 10_0, 10_14) = NSColorSpaceModelCMYK;
+static const NSColorSpaceModel NSLABColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelLAB", 10_0, 10_14) = NSColorSpaceModelLAB;
+static const NSColorSpaceModel NSDeviceNColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelDeviceN", 10_0, 10_14) = NSColorSpaceModelDeviceN;
+static const NSColorSpaceModel NSIndexedColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelIndexed", 10_0, 10_14) = NSColorSpaceModelIndexed;
+static const NSColorSpaceModel NSPatternColorSpaceModel NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelPatterned", 10_0, 10_14) = NSColorSpaceModelPatterned;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h	2018-05-28 18:39:29.000000000 -0700
@@ -128,10 +128,13 @@
 - (void)controlTextDidChange:(NSNotification *)obj;
 @end
 
-
 @protocol NSControlTextEditingDelegate <NSObject>
 @optional
 
+- (void)controlTextDidBeginEditing:(NSNotification *)obj;
+- (void)controlTextDidEndEditing:(NSNotification *)obj;
+- (void)controlTextDidChange:(NSNotification *)obj;
+
 // These delegate and notification methods are sent from NSControl subclasses that allow text editing such as NSTextField and NSMatrix.  The classes that need to send these have delegates.  NSControl does not.
 - (BOOL)control:(NSControl *)control textShouldBeginEditing:(NSText *)fieldEditor;
 - (BOOL)control:(NSControl *)control textShouldEndEditing:(NSText *)fieldEditor;
@@ -161,8 +164,8 @@
 - (nullable __kindof NSCell *)selectedCell;
 - (NSInteger)selectedTag;
 
-- (void)setNeedsDisplay;    // Use setNeedsDisplay:YES instead.
-- (void)calcSize;
+- (void)setNeedsDisplay NS_DEPRECATED_MAC(10_0, 10_14, "Use setNeedsDisplay:YES instead");
+- (void)calcSize NS_DEPRECATED_MAC(10_0, 10_14, "Override -layout instead. This method should never be called");
 
 - (void)updateCell:(NSCell *)cell;
 - (void)updateCellInside:(NSCell *)cell;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h	2018-05-28 18:39:29.000000000 -0700
@@ -13,40 +13,40 @@
 
 @class NSMutableArray, NSMutableDictionary, NSMutableSet;
 
-@interface NSController : NSObject <NSCoding> {
+@interface NSController : NSObject <NSCoding, NSEditor, NSEditorRegistration> {
 @private
 #if !__LP64__

-- (void)objectDidBeginEditing:(id)editor;
-- (void)objectDidEndEditing:(id)editor;
+- (void)objectDidBeginEditing:(id<NSEditor>)editor;
+- (void)objectDidEndEditing:(id<NSEditor>)editor;
 - (void)discardEditing;
 - (BOOL)commitEditing;
 - (void)commitEditingWithDelegate:(nullable id)delegate didCommitSelector:(nullable SEL)didCommitSelector contextInfo:(nullable void *)contextInfo;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h	2018-05-28 18:39:29.000000000 -0700
@@ -6,16 +6,17 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSDataAssetName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSDataAssetName NS_SWIFT_BRIDGED_TYPEDEF;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h	2018-05-28 18:39:29.000000000 -0700
@@ -12,26 +12,26 @@
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NS_ENUM(NSUInteger, NSDatePickerStyle) {
-    NSTextFieldAndStepperDatePickerStyle    = 0,
-    NSClockAndCalendarDatePickerStyle       = 1,
-    NSTextFieldDatePickerStyle              = 2
+    NSDatePickerStyleTextFieldAndStepper    = 0,
+    NSDatePickerStyleClockAndCalendar       = 1,
+    NSDatePickerStyleTextField              = 2
 };
 
 typedef NS_ENUM(NSUInteger, NSDatePickerMode) {
-    NSSingleDateMode = 0,
-    NSRangeDateMode = 1
+    NSDatePickerModeSingle = 0,
+    NSDatePickerModeRange = 1
 };
 
 typedef NS_OPTIONS(NSUInteger, NSDatePickerElementFlags) {
     /* Time Elements */
-    NSHourMinuteDatePickerElementFlag       = 0x000c,
-    NSHourMinuteSecondDatePickerElementFlag = 0x000e,
-    NSTimeZoneDatePickerElementFlag	    = 0x0010,
+    NSDatePickerElementFlagHourMinute       = 0x000c,
+    NSDatePickerElementFlagHourMinuteSecond = 0x000e,
+    NSDatePickerElementFlagTimeZone	    = 0x0010,
 
     /* Date Elements */
-    NSYearMonthDatePickerElementFlag	    = 0x00c0,
-    NSYearMonthDayDatePickerElementFlag	    = 0x00e0,
-    NSEraDatePickerElementFlag		    = 0x0100,
+    NSDatePickerElementFlagYearMonth	    = 0x00c0,
+    NSDatePickerElementFlagYearMonthDay	    = 0x00e0,
+    NSDatePickerElementFlagEra		    = 0x0100,
 };
 
 @class NSCalendar, NSLocale, NSTimeZone;
@@ -119,5 +119,25 @@
 - (void)datePickerCell:(NSDatePickerCell *)datePickerCell validateProposedDateValue:(NSDate * __nonnull *__nonnull)proposedDateValue timeInterval:(nullable NSTimeInterval *)proposedTimeInterval;
 @end
 
+/* Deprecated legacy date picker style constants. Prefer to use NSDatePickerStyle values instead.
+*/
+static const NSDatePickerStyle NSTextFieldAndStepperDatePickerStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerStyleTextFieldAndStepper", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerStyleTextFieldAndStepper;
+static const NSDatePickerStyle NSClockAndCalendarDatePickerStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerStyleClockAndCalendar", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerStyleClockAndCalendar;
+static const NSDatePickerStyle NSTextFieldDatePickerStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerStyleTextField", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerStyleTextField;
+
+/* Deprecated legacy date picker mode constants. Prefer to use NSDatePickerMode values instead.
+*/
+static const NSDatePickerMode NSSingleDateMode NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerModeSingle", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerModeSingle;
+static const NSDatePickerMode NSRangeDateMode NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerModeRange", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerModeRange;
+
+/* Deprecated legacy date picker element flag constants. Prefer to use NSDatePickerElementFlags values instead.
+*/
+static const NSDatePickerElementFlags NSHourMinuteDatePickerElementFlag NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerElementFlagHourMinute", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerElementFlagHourMinute;
+static const NSDatePickerElementFlags NSHourMinuteSecondDatePickerElementFlag NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerElementFlagHourMinuteSecond", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerElementFlagHourMinuteSecond;
+static const NSDatePickerElementFlags NSTimeZoneDatePickerElementFlag NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerElementFlagTimeZone", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerElementFlagTimeZone;
+static const NSDatePickerElementFlags NSYearMonthDatePickerElementFlag NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerElementFlagYearMonth", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerElementFlagYearMonth;
+static const NSDatePickerElementFlags NSYearMonthDayDatePickerElementFlag NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerElementFlagYearMonthDay", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerElementFlagYearMonthDay;
+static const NSDatePickerElementFlags NSEraDatePickerElementFlag NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSDatePickerElementFlagEra", 10_0, API_TO_BE_DEPRECATED) = NSDatePickerElementFlagEra;
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h	2018-05-28 18:39:29.000000000 -0700
@@ -11,7 +11,9 @@
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSFilePresenter.h>
+#import <AppKit/NSMenu.h>
 #import <AppKit/NSPrintInfo.h>
+#import <AppKit/NSKeyValueBinding.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -81,18 +83,18 @@
     
 };
 
-@interface NSDocument : NSObject<NSFilePresenter, NSUserInterfaceValidations> {
+@interface NSDocument : NSObject<NSEditorRegistration, NSFilePresenter, NSMenuItemValidation, NSUserInterfaceValidations> {
@@ -234,7 +236,7 @@
 
 #pragma mark *** Reverting ***
 
-/* The action of the File menu's Revert to Saved item in a document-based application. The default implementation of this method presents a panel giving the user the opportunity to cancel the operation and, and if the user chooses to continue, makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has discarded its changes and then invokes [self revertToContentsOfURL:[self url] ofType:[self fileType] error:outError]. If that returns NO, it presents the error to the user in an document-modal alert panel.
+/* The action of the File menu's Revert to Saved item in a document-based application. The default implementation of this method presents a panel giving the user the opportunity to cancel the operation and, and if the user chooses to continue, makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has discarded its changes and then invokes [self revertToContentsOfURL:[self url] ofType:[self fileType] error:outError]. If that returns NO, it presents the error to the user in an document-modal alert panel.
 
 If +autosavesInPlace returns YES and +preservesVersions returns NO, this method throws an exception.
 */
@@ -366,7 +368,7 @@
 
     - (void)document:(NSDocument *)document didSave:(BOOL)didSaveSuccessfully contextInfo:(void *)contextInfo;
 
-The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has committed its changes, then invokes [self runModalSavePanelForSaveOperation:NSSaveAsOperation delegate:delegate didSaveSelector:didSaveSelector contextInfo:inContextInfo] right away if a save panel must be presented. Otherwise, it may present a panel asking the user to make a decision for any of the following situations:
+The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has committed its changes, then invokes [self runModalSavePanelForSaveOperation:NSSaveAsOperation delegate:delegate didSaveSelector:didSaveSelector contextInfo:inContextInfo] right away if a save panel must be presented. Otherwise, it may present a panel asking the user to make a decision for any of the following situations:
     1) The document's file or file package was modified by something other than the current application since it was opened or most recently saved.
     2) The document's file or file package was moved or renamed since it was opened or most recently saved.
     3) The document's file or file package was deleted or trashed since it was opened or most recently saved.
@@ -378,7 +380,7 @@
 
     - (void)document:(NSDocument *)document didSave:(BOOL)didSaveSuccessfully contextInfo:(void *)contextInfo;
 
-The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has committed its changes, then creates a save panel, adds a standard "file format" accessory view if there is more than one file type for the user to choose from and [self shouldRunSavePanelWithAccessoryView] returns YES, sets various attributes of the panel, invokes [self prepareSavePanel:theSavePanel] to provide an opportunity for customization, then presents the panel. If the user OKs the panel -saveToURL:ofType:forSaveOperation:delegate:didSaveSelector:contextInfo: is invoked.
+The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has committed its changes, then creates a save panel, adds a standard "file format" accessory view if there is more than one file type for the user to choose from and [self shouldRunSavePanelWithAccessoryView] returns YES, sets various attributes of the panel, invokes [self prepareSavePanel:theSavePanel] to provide an opportunity for customization, then presents the panel. If the user OKs the panel -saveToURL:ofType:forSaveOperation:delegate:didSaveSelector:contextInfo: is invoked.
 
 For backward binary compatibility with Mac OS 10.3 and earlier, the default implementation of this method instead invokes [self saveToFile:nil saveOperation:saveOperation delegate:delegate didSaveSelector:contextInfo:] if -saveToFile:saveOperation:delegate:didSaveSelector:contextInfo: is overridden, even if the user cancels the panel (because that's what 10.3 did).
 */
@@ -404,7 +406,7 @@
 
     - (void)document:(NSDocument *)document didSave:(BOOL)didSaveSuccessfully contextInfo:(void *)contextInfo;
 
-The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has committed its changes (except for autosave operations), then invokes [self saveToURL:url ofType:typeName forSaveOperation:saveOperation completionHandler:aCompletionHandler] and, if that completion handler is passed an NSError when it is invoked, presents the error to the user in a document-modal panel before messaging the delegate.
+The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has committed its changes (except for autosave operations), then invokes [self saveToURL:url ofType:typeName forSaveOperation:saveOperation completionHandler:aCompletionHandler] and, if that completion handler is passed an NSError when it is invoked, presents the error to the user in a document-modal panel before messaging the delegate.
 */
 - (void)saveToURL:(NSURL *)url ofType:(NSString *)typeName forSaveOperation:(NSSaveOperationType)saveOperation delegate:(nullable id)delegate didSaveSelector:(nullable SEL)didSaveSelector contextInfo:(nullable void *)contextInfo;
 
@@ -502,11 +504,11 @@
 
     - (void)document:(NSDocument *)document shouldClose:(BOOL)shouldClose contextInfo:(void *)contextInfo;
 
-The default implementation of this method has two rather different behaviors. If [[self class] autosavesInPlace] returns YES and [self fileURL] returns non-nil then it simply invokes [self autosaveWithImplicitCancellability:NO completionHandler:aCompletionHandler] if [self hasUnautosavedChanges] returns YES after making sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has committed its changes. Otherwise it presents a panel giving the user the choice of canceling, discarding changes, or saving. In that case the shouldClose value passed to the delegate will be YES if the document was not modified in the first place, or the user chose to discard modifications, or chose to save and the saving was successful. NO will be passed if the user chose to cancel the operation or saving was unsuccessful. Because -saveDocumentWithDelegate:didSaveSelector:contextInfo: is used, an alert panel will be presented before the delegate is messaged if saving is attempted but does not succeed.
+The default implementation of this method has two rather different behaviors. If [[self class] autosavesInPlace] returns YES and [self fileURL] returns non-nil then it simply invokes [self autosaveWithImplicitCancellability:NO completionHandler:aCompletionHandler] if [self hasUnautosavedChanges] returns YES after making sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has committed its changes. Otherwise it presents a panel giving the user the choice of canceling, discarding changes, or saving. In that case the shouldClose value passed to the delegate will be YES if the document was not modified in the first place, or the user chose to discard modifications, or chose to save and the saving was successful. NO will be passed if the user chose to cancel the operation or saving was unsuccessful. Because -saveDocumentWithDelegate:didSaveSelector:contextInfo: is used, an alert panel will be presented before the delegate is messaged if saving is attempted but does not succeed.
 */
 - (void)canCloseDocumentWithDelegate:(id)delegate shouldCloseSelector:(nullable SEL)shouldCloseSelector contextInfo:(nullable void *)contextInfo;
 
-/* Close the document, discarding any as-yet-unsaved modifications. The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has discarded its changes, sends each of the document's window controllers a -close message, invokes [[NSDocumentController sharedDocumentController] removeDocument:self], and then invokes [NSFileCoordinator removeFilePresenter:self]. This is typically the method to use to close open documents (instead of just causing them to be deallocated by some other means). It's usually correct to use -canCloseDocumentWithDelegate:shouldCloseSelector:contextInfo: first to make sure that the user's changes have been saved if appropriate.
+/* Close the document, discarding any as-yet-unsaved modifications. The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has discarded its changes, sends each of the document's window controllers a -close message, invokes [[NSDocumentController sharedDocumentController] removeDocument:self], and then invokes [NSFileCoordinator removeFilePresenter:self]. This is typically the method to use to close open documents (instead of just causing them to be deallocated by some other means). It's usually correct to use -canCloseDocumentWithDelegate:shouldCloseSelector:contextInfo: first to make sure that the user's changes have been saved if appropriate.
 */
 - (void)close;
 
@@ -520,7 +522,7 @@
  
  - (void)document:(NSDocument *)document didDuplicate:(BOOL)didDuplicate contextInfo:(void *)contextInfo;
 
-The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has committed its changes, then checks to see if there are recent changes that might have been inadvertent and, if so, presents a panel giving the user the choice of canceling, duplicating, or duplicating then also discarding recent changes. Unless the user cancels duplicating, or if no panel was presented, it then invokes -duplicateAndReturnError:. If the user chose duplicating and discarding it also discards recent changes after duplicating.
+The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has committed its changes, then checks to see if there are recent changes that might have been inadvertent and, if so, presents a panel giving the user the choice of canceling, duplicating, or duplicating then also discarding recent changes. Unless the user cancels duplicating, or if no panel was presented, it then invokes -duplicateAndReturnError:. If the user chose duplicating and discarding it also discards recent changes after duplicating.
 */
 - (void)duplicateDocumentWithDelegate:(nullable id)delegate didDuplicateSelector:(nullable SEL)didDuplicateSelector contextInfo:(nullable void *)contextInfo NS_AVAILABLE_MAC(10_7);
 
@@ -550,7 +552,7 @@
 
 /* Present a move panel to the user, then try to save the document if the user OKs the panel. When moving is completed, regardless of success, failure, or cancellation, invoke the given block.
 
-The default implementation of this method first makes sure that any editor registered using Cocoa Binding's NSEditorRegistration informal protocol has committed its changes if necessary. Then, if [self fileURL] is non-nil, it creates and presents a move panel. If the user OKs the panel, -moveToURL:completionHandler: is invoked. If a file already exists at the location the user chooses, the user will be asked to choose between replacing that file, renaming the current document, or canceling. If [self fileURL] is nil, then this method will instead invoke [self runModalSavePanelForSaveOperation:NSSaveAsOperation delegate:didSaveSelector:contextInfo:].
+The default implementation of this method first makes sure that any editor registered using Cocoa Binding's NSEditorRegistration protocol has committed its changes if necessary. Then, if [self fileURL] is non-nil, it creates and presents a move panel. If the user OKs the panel, -moveToURL:completionHandler: is invoked. If a file already exists at the location the user chooses, the user will be asked to choose between replacing that file, renaming the current document, or canceling. If [self fileURL] is nil, then this method will instead invoke [self runModalSavePanelForSaveOperation:NSSaveAsOperation delegate:didSaveSelector:contextInfo:].
 */
 - (void)moveDocumentWithCompletionHandler:(void (^ __nullable)(BOOL didMove))completionHandler NS_AVAILABLE_MAC(10_8);
 
@@ -569,7 +571,7 @@
 
 /* Lock the document to prevent the user from making further modifications. When locking is completed, regardless of success or failure, invoke the given block.
 
-The default implementation of this method first makes sure that any editor registered using Cocoa Binding's NSEditorRegistration informal protocol has committed its changes and immediately autosaves the document. If the autosave completes successfully or isn't necessary, this method invokes [self lockWithCompletionHandler:]. When locking succeeds, -isLocked will begin returning YES. Documents that return nil from [self fileURL] cannot be locked.
+The default implementation of this method first makes sure that any editor registered using Cocoa Binding's NSEditorRegistration protocol has committed its changes and immediately autosaves the document. If the autosave completes successfully or isn't necessary, this method invokes [self lockWithCompletionHandler:]. When locking succeeds, -isLocked will begin returning YES. Documents that return nil from [self fileURL] cannot be locked.
 */
 - (void)lockDocumentWithCompletionHandler:(void (^ __nullable)(BOOL didLock))completionHandler NS_AVAILABLE_MAC(10_8);
 
@@ -629,7 +631,7 @@
 
     - (void)document:(NSDocument *)document didPrint:(BOOL)didPrintSuccessfully contextInfo:(void *)contextInfo;
 
-The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration informal protocol has committed its changes, then invokes [self printOperationWithSettings:printSettings error:&anError]. If nil is returned it presents the error to the user in a document-modal panel before messaging the delegate. Otherwise it invokes [thePrintOperation setShowsPrintPanel:showPrintPanel] then [self runModalPrintOperation:thePrintOperation delegate:delegate didRunSelector:didPrintSelector contextInfo:contextInfo].
+The default implementation of this method first makes sure that any editor registered using Cocoa Bindings' NSEditorRegistration protocol has committed its changes, then invokes [self printOperationWithSettings:printSettings error:&anError]. If nil is returned it presents the error to the user in a document-modal panel before messaging the delegate. Otherwise it invokes [thePrintOperation setShowsPrintPanel:showPrintPanel] then [self runModalPrintOperation:thePrintOperation delegate:delegate didRunSelector:didPrintSelector contextInfo:contextInfo].
 
 Starting in OS X 10.6, if the printSettings dictionary has an NSPrintJobDisposition entry whose value is NSPrintSaveJob, while lacking an NSPrintJobSavingURL or NSPrintSavePath entry indicating where the PDF file should be written, then the default implementation of this method will present a save panel asking the user where the PDF file should be saved. Additionally, starting in OS X 10.9, the default implementation of this method will invoke -PDFPrintOperation instead of -printOperationWithSettings:error: in this scenario.
 
@@ -681,7 +683,7 @@
 
 #pragma mark *** Change Management ***
 
-/* Return YES if the document has changes that have not been saved, NO otherwise, primarily determined by the history of previous invocations of -updateChangeCount:. The default implementation of this method returns NO immediately after invocation of -updateChangeCount:NSChangeCleared. It will then return YES if subsequent invocations of -updateChangeCount: have recorded a situation in which the document has changes that have not been saved. Also, it will always return YES after invocation of -updateChangeCount:NSChangeReadOtherContents, until the next invocation of -updateChangeCount:NSChangeCleared. (-updateChangeCount:NSChangeAutosaved has no effect on what the default implementation of this method returns.) Lastly, because NSDocument implements Cocoa Bindings' NSEditorRegistration informal protocol, the default implementation will return YES whenever there are registered key-value binding editors.
+/* Return YES if the document has changes that have not been saved, NO otherwise, primarily determined by the history of previous invocations of -updateChangeCount:. The default implementation of this method returns NO immediately after invocation of -updateChangeCount:NSChangeCleared. It will then return YES if subsequent invocations of -updateChangeCount: have recorded a situation in which the document has changes that have not been saved. Also, it will always return YES after invocation of -updateChangeCount:NSChangeReadOtherContents, until the next invocation of -updateChangeCount:NSChangeCleared. (-updateChangeCount:NSChangeAutosaved has no effect on what the default implementation of this method returns.) Lastly, because NSDocument implements Cocoa Bindings' NSEditorRegistration protocol, the default implementation will return YES whenever there are registered key-value binding editors.
 */
 @property (getter=isDocumentEdited, readonly) BOOL documentEdited;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h	2018-05-28 18:39:29.000000000 -0700
@@ -6,6 +6,7 @@
 */
 
 #import <AppKit/NSNibDeclarations.h>
+#import <AppKit/NSMenu.h>
 #import <AppKit/NSUserInterfaceValidation.h>
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDate.h>
@@ -14,13 +15,13 @@
 
 @class NSDocument, NSError, NSMenuItem, NSMutableDictionary, NSOpenPanel, NSURL, NSWindow;
 
-@interface NSDocumentController : NSObject<NSCoding, NSUserInterfaceValidations> {
+@interface NSDocumentController : NSObject<NSCoding, NSMenuItemValidation, NSUserInterfaceValidations> {

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2018-05-28 18:39:29.000000000 -0700
@@ -67,17 +67,17 @@
  */
 @protocol NSDraggingInfo <NSObject>
 @required
-- (nullable NSWindow *)draggingDestinationWindow;
-- (NSDragOperation)draggingSourceOperationMask;
-- (NSPoint)draggingLocation;
+@property (nullable, readonly) NSWindow *draggingDestinationWindow;
+@property (readonly) NSDragOperation draggingSourceOperationMask;
+@property (readonly) NSPoint draggingLocation;
 
 /* Returns the current location of the current composited dragging image’s origin in NSDraggingFormationNone translated to the base coordinate system of the destination object’s window
 */
-- (NSPoint)draggedImageLocation;
-- (nullable NSImage *)draggedImage;
-- (NSPasteboard *)draggingPasteboard;
-- (nullable id)draggingSource;
-- (NSInteger)draggingSequenceNumber;
+@property (readonly) NSPoint draggedImageLocation;
+@property (nullable, readonly) NSImage *draggedImage NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "Use NSDraggingItem objects instead");
+@property (readonly) NSPasteboard *draggingPasteboard;
+@property (nullable, readonly) id draggingSource;
+@property (readonly) NSInteger draggingSequenceNumber;
 - (void)slideDraggedImageTo:(NSPoint)screenPoint;
 - (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h	2018-05-28 18:39:29.000000000 -0700
@@ -16,16 +16,16 @@
 @protocol NSPasteboardWriting;
 
 
-typedef NSString * NSDraggingImageComponentKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSDraggingImageComponentKey NS_TYPED_EXTENSIBLE_ENUM;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2018-05-28 18:39:29.000000000 -0700
@@ -62,29 +62,29 @@
 #endif
 };
 
-static const NSEventType NSLeftMouseDown 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseDown", 10.0, 10.12) = NSEventTypeLeftMouseDown;
-static const NSEventType NSLeftMouseUp 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseUp", 10.0, 10.12) = NSEventTypeLeftMouseUp;
-static const NSEventType NSRightMouseDown 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseDown", 10.0, 10.12) = NSEventTypeRightMouseDown;
-static const NSEventType NSRightMouseUp		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseUp", 10.0, 10.12) = NSEventTypeRightMouseUp;
-static const NSEventType NSMouseMoved 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseMoved", 10.0, 10.12) = NSEventTypeMouseMoved;
-static const NSEventType NSLeftMouseDragged	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseDragged", 10.0, 10.12) = NSEventTypeLeftMouseDragged;
-static const NSEventType NSRightMouseDragged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseDragged", 10.0, 10.12) = NSEventTypeRightMouseDragged;
-static const NSEventType NSMouseEntered 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseEntered", 10.0, 10.12) = NSEventTypeMouseEntered;
-static const NSEventType NSMouseExited 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseExited", 10.0, 10.12) = NSEventTypeMouseExited;
-static const NSEventType NSKeyDown 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeKeyDown", 10.0, 10.12) = NSEventTypeKeyDown;
-static const NSEventType NSKeyUp 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeKeyUp", 10.0, 10.12) = NSEventTypeKeyUp;
-static const NSEventType NSFlagsChanged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeFlagsChanged", 10.0, 10.12) = NSEventTypeFlagsChanged;
-static const NSEventType NSAppKitDefined 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeAppKitDefined", 10.0, 10.12) = NSEventTypeAppKitDefined;
-static const NSEventType NSSystemDefined 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeSystemDefined", 10.0, 10.12) = NSEventTypeSystemDefined;
-static const NSEventType NSApplicationDefined	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeApplicationDefined", 10.0, 10.12) = NSEventTypeApplicationDefined;
-static const NSEventType NSPeriodic 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypePeriodic", 10.0, 10.12) = NSEventTypePeriodic;
-static const NSEventType NSCursorUpdate 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeCursorUpdate", 10.0, 10.12) = NSEventTypeCursorUpdate;
-static const NSEventType NSScrollWheel 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeScrollWheel", 10.0, 10.12) = NSEventTypeScrollWheel;
-static const NSEventType NSTabletPoint 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeTabletPoint", 10.0, 10.12) = NSEventTypeTabletPoint;
-static const NSEventType NSTabletProximity 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeTabletProximity", 10.0, 10.12) = NSEventTypeTabletProximity;
-static const NSEventType NSOtherMouseDown	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseDown", 10.0, 10.12) = NSEventTypeOtherMouseDown;
-static const NSEventType NSOtherMouseUp 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseUp", 10.0, 10.12) = NSEventTypeOtherMouseUp;
-static const NSEventType NSOtherMouseDragged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseDragged", 10.0, 10.12) = NSEventTypeOtherMouseDragged;
+static const NSEventType NSLeftMouseDown 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseDown", 10_0, 10_12) = NSEventTypeLeftMouseDown;
+static const NSEventType NSLeftMouseUp 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseUp", 10_0, 10_12) = NSEventTypeLeftMouseUp;
+static const NSEventType NSRightMouseDown 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseDown", 10_0, 10_12) = NSEventTypeRightMouseDown;
+static const NSEventType NSRightMouseUp		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseUp", 10_0, 10_12) = NSEventTypeRightMouseUp;
+static const NSEventType NSMouseMoved 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseMoved", 10_0, 10_12) = NSEventTypeMouseMoved;
+static const NSEventType NSLeftMouseDragged	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseDragged", 10_0, 10_12) = NSEventTypeLeftMouseDragged;
+static const NSEventType NSRightMouseDragged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseDragged", 10_0, 10_12) = NSEventTypeRightMouseDragged;
+static const NSEventType NSMouseEntered 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseEntered", 10_0, 10_12) = NSEventTypeMouseEntered;
+static const NSEventType NSMouseExited 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseExited", 10_0, 10_12) = NSEventTypeMouseExited;
+static const NSEventType NSKeyDown 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeKeyDown", 10_0, 10_12) = NSEventTypeKeyDown;
+static const NSEventType NSKeyUp 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeKeyUp", 10_0, 10_12) = NSEventTypeKeyUp;
+static const NSEventType NSFlagsChanged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeFlagsChanged", 10_0, 10_12) = NSEventTypeFlagsChanged;
+static const NSEventType NSAppKitDefined 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeAppKitDefined", 10_0, 10_12) = NSEventTypeAppKitDefined;
+static const NSEventType NSSystemDefined 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeSystemDefined", 10_0, 10_12) = NSEventTypeSystemDefined;
+static const NSEventType NSApplicationDefined	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeApplicationDefined", 10_0, 10_12) = NSEventTypeApplicationDefined;
+static const NSEventType NSPeriodic 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypePeriodic", 10_0, 10_12) = NSEventTypePeriodic;
+static const NSEventType NSCursorUpdate 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeCursorUpdate", 10_0, 10_12) = NSEventTypeCursorUpdate;
+static const NSEventType NSScrollWheel 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeScrollWheel", 10_0, 10_12) = NSEventTypeScrollWheel;
+static const NSEventType NSTabletPoint 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeTabletPoint", 10_0, 10_12) = NSEventTypeTabletPoint;
+static const NSEventType NSTabletProximity 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeTabletProximity", 10_0, 10_12) = NSEventTypeTabletProximity;
+static const NSEventType NSOtherMouseDown	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseDown", 10_0, 10_12) = NSEventTypeOtherMouseDown;
+static const NSEventType NSOtherMouseUp 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseUp", 10_0, 10_12) = NSEventTypeOtherMouseUp;
+static const NSEventType NSOtherMouseDragged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseDragged", 10_0, 10_12) = NSEventTypeOtherMouseDragged;
 
 
 // For APIs introduced in Mac OS X 10.6 and later, this type is used with NS*Mask constants to indicate the events of interest.
@@ -132,30 +132,30 @@
     
 };
 
-static const NSEventMask NSLeftMouseDownMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseDown", 10.0, 10.12) = NSEventMaskLeftMouseDown;
-static const NSEventMask NSLeftMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseUp", 10.0, 10.12) = NSEventMaskLeftMouseUp;
-static const NSEventMask NSRightMouseDownMask	 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseDown", 10.0, 10.12) = NSEventMaskRightMouseDown;
-static const NSEventMask NSRightMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseUp", 10.0, 10.12) = NSEventMaskRightMouseUp;
-static const NSEventMask NSMouseMovedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseMoved", 10.0, 10.12) = NSEventMaskMouseMoved;
-static const NSEventMask NSLeftMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseDragged", 10.0, 10.12) = NSEventMaskLeftMouseDragged;
-static const NSEventMask NSRightMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseDragged", 10.0, 10.12) = NSEventMaskRightMouseDragged;
-static const NSEventMask NSMouseEnteredMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseEntered", 10.0, 10.12) = NSEventMaskMouseEntered;
-static const NSEventMask NSMouseExitedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseExited", 10.0, 10.12) = NSEventMaskMouseExited;
-static const NSEventMask NSKeyDownMask 			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskKeyDown", 10.0, 10.12) = NSEventMaskKeyDown;
-static const NSEventMask NSKeyUpMask 			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskKeyUp", 10.0, 10.12) = NSEventMaskKeyUp;
-static const NSEventMask NSFlagsChangedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskFlagsChanged", 10.0, 10.12) = NSEventMaskFlagsChanged;
-static const NSEventMask NSAppKitDefinedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskAppKitDefined", 10.0, 10.12) = NSEventMaskAppKitDefined;
-static const NSEventMask NSSystemDefinedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskSystemDefined", 10.0, 10.12) = NSEventMaskSystemDefined;
-static const NSEventMask NSApplicationDefinedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskApplicationDefined", 10.0, 10.12) = NSEventMaskApplicationDefined;
-static const NSEventMask NSPeriodicMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskPeriodic", 10.0, 10.12) = NSEventMaskPeriodic;
-static const NSEventMask NSCursorUpdateMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskCursorUpdate", 10.0, 10.12) = NSEventMaskCursorUpdate;
-static const NSEventMask NSScrollWheelMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskScrollWheel", 10.0, 10.12) = NSEventMaskScrollWheel;
-static const NSEventMask NSTabletPointMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskTabletPoint", 10.0, 10.12) = NSEventMaskTabletPoint;
-static const NSEventMask NSTabletProximityMask	 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskTabletProximity", 10.0, 10.12) = NSEventMaskTabletProximity;
-static const NSEventMask NSOtherMouseDownMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseDown", 10.0, 10.12) = NSEventMaskOtherMouseDown;
-static const NSEventMask NSOtherMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseUp", 10.0, 10.12) = NSEventMaskOtherMouseUp;
-static const NSEventMask NSOtherMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseDragged", 10.0, 10.12) = NSEventMaskOtherMouseDragged;
-static const NSEventMask NSAnyEventMask			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskAny", 10.0, 10.12) = NSUIntegerMax;
+static const NSEventMask NSLeftMouseDownMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseDown", 10_0, 10_12) = NSEventMaskLeftMouseDown;
+static const NSEventMask NSLeftMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseUp", 10_0, 10_12) = NSEventMaskLeftMouseUp;
+static const NSEventMask NSRightMouseDownMask	 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseDown", 10_0, 10_12) = NSEventMaskRightMouseDown;
+static const NSEventMask NSRightMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseUp", 10_0, 10_12) = NSEventMaskRightMouseUp;
+static const NSEventMask NSMouseMovedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseMoved", 10_0, 10_12) = NSEventMaskMouseMoved;
+static const NSEventMask NSLeftMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseDragged", 10_0, 10_12) = NSEventMaskLeftMouseDragged;
+static const NSEventMask NSRightMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseDragged", 10_0, 10_12) = NSEventMaskRightMouseDragged;
+static const NSEventMask NSMouseEnteredMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseEntered", 10_0, 10_12) = NSEventMaskMouseEntered;
+static const NSEventMask NSMouseExitedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseExited", 10_0, 10_12) = NSEventMaskMouseExited;
+static const NSEventMask NSKeyDownMask 			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskKeyDown", 10_0, 10_12) = NSEventMaskKeyDown;
+static const NSEventMask NSKeyUpMask 			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskKeyUp", 10_0, 10_12) = NSEventMaskKeyUp;
+static const NSEventMask NSFlagsChangedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskFlagsChanged", 10_0, 10_12) = NSEventMaskFlagsChanged;
+static const NSEventMask NSAppKitDefinedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskAppKitDefined", 10_0, 10_12) = NSEventMaskAppKitDefined;
+static const NSEventMask NSSystemDefinedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskSystemDefined", 10_0, 10_12) = NSEventMaskSystemDefined;
+static const NSEventMask NSApplicationDefinedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskApplicationDefined", 10_0, 10_12) = NSEventMaskApplicationDefined;
+static const NSEventMask NSPeriodicMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskPeriodic", 10_0, 10_12) = NSEventMaskPeriodic;
+static const NSEventMask NSCursorUpdateMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskCursorUpdate", 10_0, 10_12) = NSEventMaskCursorUpdate;
+static const NSEventMask NSScrollWheelMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskScrollWheel", 10_0, 10_12) = NSEventMaskScrollWheel;
+static const NSEventMask NSTabletPointMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskTabletPoint", 10_0, 10_12) = NSEventMaskTabletPoint;
+static const NSEventMask NSTabletProximityMask	 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskTabletProximity", 10_0, 10_12) = NSEventMaskTabletProximity;
+static const NSEventMask NSOtherMouseDownMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseDown", 10_0, 10_12) = NSEventMaskOtherMouseDown;
+static const NSEventMask NSOtherMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseUp", 10_0, 10_12) = NSEventMaskOtherMouseUp;
+static const NSEventMask NSOtherMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseDragged", 10_0, 10_12) = NSEventMaskOtherMouseDragged;
+static const NSEventMask NSAnyEventMask			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskAny", 10_0, 10_12) = NSUIntegerMax;
 
 #if __LP64__
 NS_INLINE NSEventMask NSEventMaskFromType(NSEventType type) { return (1UL << type); }
@@ -178,15 +178,15 @@
     NSEventModifierFlagDeviceIndependentFlagsMask    = 0xffff0000UL
 };
 
-static const NSEventModifierFlags NSAlphaShiftKeyMask         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagCapsLock", 10.0, 10.12) = NSEventModifierFlagCapsLock;
-static const NSEventModifierFlags NSShiftKeyMask              NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagShift", 10.0, 10.12) = NSEventModifierFlagShift;
-static const NSEventModifierFlags NSControlKeyMask            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagControl", 10.0, 10.12) = NSEventModifierFlagControl;
-static const NSEventModifierFlags NSAlternateKeyMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagOption", 10.0, 10.12) = NSEventModifierFlagOption;
-static const NSEventModifierFlags NSCommandKeyMask            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagCommand", 10.0, 10.12) = NSEventModifierFlagCommand;
-static const NSEventModifierFlags NSNumericPadKeyMask         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagNumericPad", 10.0, 10.12) = NSEventModifierFlagNumericPad;
-static const NSEventModifierFlags NSHelpKeyMask               NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagHelp", 10.0, 10.12) = NSEventModifierFlagHelp;
-static const NSEventModifierFlags NSFunctionKeyMask           NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagFunction", 10.0, 10.12) = NSEventModifierFlagFunction;
-static const NSEventModifierFlags NSDeviceIndependentModifierFlagsMask    NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagDeviceIndependentFlagsMask", 10.0, 10.12) = NSEventModifierFlagDeviceIndependentFlagsMask;
+static const NSEventModifierFlags NSAlphaShiftKeyMask         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagCapsLock", 10_0, 10_12) = NSEventModifierFlagCapsLock;
+static const NSEventModifierFlags NSShiftKeyMask              NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagShift", 10_0, 10_12) = NSEventModifierFlagShift;
+static const NSEventModifierFlags NSControlKeyMask            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagControl", 10_0, 10_12) = NSEventModifierFlagControl;
+static const NSEventModifierFlags NSAlternateKeyMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagOption", 10_0, 10_12) = NSEventModifierFlagOption;
+static const NSEventModifierFlags NSCommandKeyMask            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagCommand", 10_0, 10_12) = NSEventModifierFlagCommand;
+static const NSEventModifierFlags NSNumericPadKeyMask         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagNumericPad", 10_0, 10_12) = NSEventModifierFlagNumericPad;
+static const NSEventModifierFlags NSHelpKeyMask               NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagHelp", 10_0, 10_12) = NSEventModifierFlagHelp;
+static const NSEventModifierFlags NSFunctionKeyMask           NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagFunction", 10_0, 10_12) = NSEventModifierFlagFunction;
+static const NSEventModifierFlags NSDeviceIndependentModifierFlagsMask    NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagDeviceIndependentFlagsMask", 10_0, 10_12) = NSEventModifierFlagDeviceIndependentFlagsMask;
 
 /* pointer types for NSEventTypeTabletProximity events or mouse events with subtype NSEventSubtypeTabletProximity*/
 typedef NS_ENUM(NSUInteger, NSPointingDeviceType) {        
@@ -196,10 +196,10 @@
     NSPointingDeviceTypeEraser      = NX_TABLET_POINTER_ERASER
 };
 
-static const NSPointingDeviceType NSUnknownPointingDevice     NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeUnknown", 10.0, 10.12) = NSPointingDeviceTypeUnknown;
-static const NSPointingDeviceType NSPenPointingDevice         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypePen", 10.0, 10.12) = NSPointingDeviceTypePen;
-static const NSPointingDeviceType NSCursorPointingDevice      NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeCursor", 10.0, 10.12) = NSPointingDeviceTypeCursor;
-static const NSPointingDeviceType NSEraserPointingDevice      NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeEraser", 10.0, 10.12) = NSPointingDeviceTypeEraser;
+static const NSPointingDeviceType NSUnknownPointingDevice     NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeUnknown", 10_0, 10_12) = NSPointingDeviceTypeUnknown;
+static const NSPointingDeviceType NSPenPointingDevice         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypePen", 10_0, 10_12) = NSPointingDeviceTypePen;
+static const NSPointingDeviceType NSCursorPointingDevice      NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeCursor", 10_0, 10_12) = NSPointingDeviceTypeCursor;
+static const NSPointingDeviceType NSEraserPointingDevice      NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeEraser", 10_0, 10_12) = NSPointingDeviceTypeEraser;
 
 /* button masks for NSEventTypeTabletPoint events or mouse events with subtype NSEventSubtypeTabletPoint */
 typedef NS_OPTIONS(NSUInteger, NSEventButtonMask) {
@@ -208,9 +208,9 @@
     NSEventButtonMaskPenUpperSide          = NX_TABLET_BUTTON_PENUPPERSIDEMASK
 };
 
-static const NSEventButtonMask NSPenTipMask                NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenTip", 10.0, 10.12) = NSEventButtonMaskPenTip;
-static const NSEventButtonMask NSPenLowerSideMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenLowerSide", 10.0, 10.12) = NSEventButtonMaskPenLowerSide;
-static const NSEventButtonMask NSPenUpperSideMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenUpperSide", 10.0, 10.12) = NSEventButtonMaskPenUpperSide;
+static const NSEventButtonMask NSPenTipMask                NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenTip", 10_0, 10_12) = NSEventButtonMaskPenTip;
+static const NSEventButtonMask NSPenLowerSideMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenLowerSide", 10_0, 10_12) = NSEventButtonMaskPenLowerSide;
+static const NSEventButtonMask NSPenUpperSideMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenUpperSide", 10_0, 10_12) = NSEventButtonMaskPenUpperSide;
 
 typedef NS_OPTIONS(NSUInteger, NSEventPhase) {
     NSEventPhaseNone        = 0, // event not associated with a phase.
@@ -251,17 +251,17 @@
     NSEventSubtypeTouch  NS_ENUM_AVAILABLE_MAC(10_6)             = NX_SUBTYPE_MOUSE_TOUCH
 };
 
-static const NSEventSubtype NSWindowExposedEventType            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeWindowExposed", 10.0, 10.12) = NSEventSubtypeWindowExposed;
-static const NSEventSubtype NSApplicationActivatedEventType     NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeApplicationActivated", 10.0, 10.12) = NSEventSubtypeApplicationActivated;
-static const NSEventSubtype NSApplicationDeactivatedEventType   NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeApplicationDeactivated", 10.0, 10.12) = NSEventSubtypeApplicationDeactivated;
-static const NSEventSubtype NSWindowMovedEventType              NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeWindowMoved", 10.0, 10.12) = NSEventSubtypeWindowMoved;
-static const NSEventSubtype NSScreenChangedEventType            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeScreenChanged", 10.0, 10.12) = NSEventSubtypeScreenChanged;
+static const NSEventSubtype NSWindowExposedEventType            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeWindowExposed", 10_0, 10_12) = NSEventSubtypeWindowExposed;
+static const NSEventSubtype NSApplicationActivatedEventType     NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeApplicationActivated", 10_0, 10_12) = NSEventSubtypeApplicationActivated;
+static const NSEventSubtype NSApplicationDeactivatedEventType   NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeApplicationDeactivated", 10_0, 10_12) = NSEventSubtypeApplicationDeactivated;
+static const NSEventSubtype NSWindowMovedEventType              NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeWindowMoved", 10_0, 10_12) = NSEventSubtypeWindowMoved;
+static const NSEventSubtype NSScreenChangedEventType            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeScreenChanged", 10_0, 10_12) = NSEventSubtypeScreenChanged;
 static const NSEventSubtype NSAWTEventType                      NS_ENUM_DEPRECATED_MAC(10_10, 10_12, "This subtype no longer exists") = (NSEventSubtype)16;
-static const NSEventSubtype NSPowerOffEventType             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypePowerOff", 10.0, 10.12) = NSEventSubtypePowerOff;
-static const NSEventSubtype NSMouseEventSubtype             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeMouseEvent", 10.0, 10.12) = NSEventSubtypeMouseEvent;
-static const NSEventSubtype NSTabletPointEventSubtype       NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTabletPoint", 10.0, 10.12) = NSEventSubtypeTabletPoint;
-static const NSEventSubtype NSTabletProximityEventSubtype   NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTabletProximity", 10.0, 10.12) = NSEventSubtypeTabletProximity;
-static const NSEventSubtype NSTouchEventSubtype             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTouch", 10.0, 10.12) = NSEventSubtypeTouch;
+static const NSEventSubtype NSPowerOffEventType             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypePowerOff", 10_0, 10_12) = NSEventSubtypePowerOff;
+static const NSEventSubtype NSMouseEventSubtype             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeMouseEvent", 10_0, 10_12) = NSEventSubtypeMouseEvent;
+static const NSEventSubtype NSTabletPointEventSubtype       NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTabletPoint", 10_0, 10_12) = NSEventSubtypeTabletPoint;
+static const NSEventSubtype NSTabletProximityEventSubtype   NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTabletProximity", 10_0, 10_12) = NSEventSubtypeTabletProximity;
+static const NSEventSubtype NSTouchEventSubtype             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTouch", 10_0, 10_12) = NSEventSubtypeTouch;
 
 
 // NSPressureBehavior - The pressure gesture behavior that describes how a pressure gesture behaves and progresses
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h	2018-05-28 18:39:30.000000000 -0700
@@ -35,7 +35,7 @@
 /*
  Matching options
  */
-typedef NSString * NSFontCollectionMatchingOptionKey NS_STRING_ENUM;
+typedef NSString * NSFontCollectionMatchingOptionKey NS_TYPED_ENUM;
 // NSNumber BOOL specifying whether disabled fonts should be included in the list of matching descriptors (YES) or not (NO). When unspecified, CoreText assumes NO. This option is intended only for font management applications. This option will make descriptor matching slower.
 APPKIT_EXTERN NSFontCollectionMatchingOptionKey const NSFontCollectionIncludeDisabledFontsOption NS_AVAILABLE_MAC(10_7);
 
@@ -46,7 +46,7 @@
 APPKIT_EXTERN NSFontCollectionMatchingOptionKey const NSFontCollectionDisallowAutoActivationOption NS_AVAILABLE_MAC(10_7);
 
 
-typedef NSString * NSFontCollectionName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSFontCollectionName NS_TYPED_EXTENSIBLE_ENUM;
 
 /*
  NSFontCollection - immutable font list
@@ -160,14 +160,14 @@
 APPKIT_EXTERN NSNotificationName const NSFontCollectionDidChangeNotification NS_AVAILABLE_MAC(10_7);
 
 // Notification user info dictionary keys
-typedef NSString * NSFontCollectionUserInfoKey NS_STRING_ENUM;
+typedef NSString * NSFontCollectionUserInfoKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionActionKey NS_AVAILABLE_MAC(10_7);			// NSString: action taken
 APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionNameKey NS_AVAILABLE_MAC(10_7);			// NSString: current name of affected collection
 APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionOldNameKey NS_AVAILABLE_MAC(10_7);		// NSString: for NSFontCollectionWasRenamed, previous name of affected collection
 APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionVisibilityKey NS_AVAILABLE_MAC(10_7);		// NSNumber: visibility of affected collection
 
 // Values for NSFontCollectionAction
-typedef NSString * NSFontCollectionActionTypeKey NS_STRING_ENUM;
+typedef NSString * NSFontCollectionActionTypeKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSFontCollectionActionTypeKey const NSFontCollectionWasShown NS_AVAILABLE_MAC(10_7);
 APPKIT_EXTERN NSFontCollectionActionTypeKey const NSFontCollectionWasHidden NS_AVAILABLE_MAC(10_7);
 APPKIT_EXTERN NSFontCollectionActionTypeKey const NSFontCollectionWasRenamed NS_AVAILABLE_MAC(10_7);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2018-05-28 18:39:30.000000000 -0700
@@ -46,20 +46,20 @@
 
 @class NSAffineTransform;
 
-typedef NSString * NSFontDescriptorAttributeName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSFontDescriptorTraitKey NS_STRING_ENUM;
-typedef NSString * NSFontDescriptorVariationKey NS_STRING_ENUM;
-typedef NSString * NSFontDescriptorFeatureKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSFontDescriptorAttributeName NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSFontDescriptorTraitKey NS_TYPED_ENUM;
+typedef NSString * NSFontDescriptorVariationKey NS_TYPED_ENUM;
+typedef NSString * NSFontDescriptorFeatureKey NS_TYPED_EXTENSIBLE_ENUM;
 typedef CGFloat NSFontWeight NS_TYPED_EXTENSIBLE_ENUM;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h	2018-05-28 18:39:30.000000000 -0700
@@ -9,6 +9,8 @@
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
+#import <AppKit/NSMenu.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -56,32 +58,32 @@
 };
 
 NS_AUTOMATED_REFCOUNT_WEAK_UNAVAILABLE
-@interface NSFontManager : NSObject
+@interface NSFontManager : NSObject <NSMenuItemValidation>

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -26,6 +26,15 @@
     NSFontPanelModesMaskAllModes = 0xFFFFFFFF
 };
 
+@protocol NSFontChanging <NSObject>
+@optional
+
+/* This is the message that's propagated up the responder chain.
+ */
+- (void)changeFont:(nullable NSFontManager *)sender;
+- (NSFontPanelModeMask)validModesForFontPanel:(NSFontPanel *)fontPanel;
+@end
+
 @interface NSObject (NSFontPanelValidationAdditions)
 - (NSFontPanelModeMask)validModesForFontPanel:(NSFontPanel *)fontPanel;
 @end

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2018-05-28 18:39:30.000000000 -0700
@@ -54,36 +54,36 @@
 };
 
 
-static const NSCompositingOperation NSCompositeClear NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationClear", 10.0, 10.12) = NSCompositingOperationClear;
-static const NSCompositingOperation NSCompositeCopy NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationCopy", 10.0, 10.12) = NSCompositingOperationCopy;
-static const NSCompositingOperation NSCompositeSourceOver NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOver", 10.0, 10.12) = NSCompositingOperationSourceOver;
-static const NSCompositingOperation NSCompositeSourceIn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceIn", 10.0, 10.12) = NSCompositingOperationSourceIn;
-static const NSCompositingOperation NSCompositeSourceOut NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOut", 10.0, 10.12) = NSCompositingOperationSourceOut;
-static const NSCompositingOperation NSCompositeSourceAtop NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceAtop", 10.0, 10.12) = NSCompositingOperationSourceAtop;
-static const NSCompositingOperation NSCompositeDestinationOver NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationOver", 10.0, 10.12) = NSCompositingOperationDestinationOver;
-static const NSCompositingOperation NSCompositeDestinationIn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationIn", 10.0, 10.12) = NSCompositingOperationDestinationIn;
-static const NSCompositingOperation NSCompositeDestinationOut NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationOut", 10.0, 10.12) = NSCompositingOperationDestinationOut;
-static const NSCompositingOperation NSCompositeDestinationAtop NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationAtop", 10.0, 10.12) = NSCompositingOperationDestinationAtop;
-static const NSCompositingOperation NSCompositeXOR NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationXOR", 10.0, 10.12) = NSCompositingOperationXOR;
-static const NSCompositingOperation NSCompositePlusDarker NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationPlusDarker", 10.0, 10.12) = NSCompositingOperationPlusDarker;
-static const NSCompositingOperation NSCompositeHighlight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOver", 10.0, 10.0) = NSCompositingOperationHighlight;
-static const NSCompositingOperation NSCompositePlusLighter NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationPlusLighter", 10.0, 10.12) = NSCompositingOperationPlusLighter;
-static const NSCompositingOperation NSCompositeMultiply	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationMultiply", 10.0, 10.12) = NSCompositingOperationMultiply;
-static const NSCompositingOperation NSCompositeScreen NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationScreen", 10.0, 10.12) = NSCompositingOperationScreen;
-static const NSCompositingOperation NSCompositeOverlay NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationOverlay", 10.0, 10.12) = NSCompositingOperationOverlay;
-static const NSCompositingOperation NSCompositeDarken NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDarken", 10.0, 10.12) = NSCompositingOperationDarken;
-static const NSCompositingOperation NSCompositeLighten NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationLighten", 10.0, 10.12) = NSCompositingOperationLighten;
-static const NSCompositingOperation NSCompositeColorDodge NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColorDodge", 10.0, 10.12) = NSCompositingOperationColorDodge;
-static const NSCompositingOperation NSCompositeColorBurn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColorBurn", 10.0, 10.12) = NSCompositingOperationColorBurn;
-static const NSCompositingOperation NSCompositeSoftLight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSoftLight", 10.0, 10.12) = NSCompositingOperationSoftLight;
-static const NSCompositingOperation NSCompositeHardLight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationHardLight", 10.0, 10.12) = NSCompositingOperationHardLight;
-static const NSCompositingOperation NSCompositeDifference NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDifference", 10.0, 10.12) = NSCompositingOperationDifference;
-static const NSCompositingOperation NSCompositeExclusion NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationExclusion", 10.0, 10.12) = NSCompositingOperationExclusion;
-
-static const NSCompositingOperation NSCompositeHue NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationHue", 10.0, 10.12) = NSCompositingOperationHue;
-static const NSCompositingOperation NSCompositeSaturation NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSaturation", 10.0, 10.12) = NSCompositingOperationSaturation;
-static const NSCompositingOperation NSCompositeColor NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColor", 10.0, 10.12) = NSCompositingOperationColor;
-static const NSCompositingOperation NSCompositeLuminosity NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationLuminosity", 10.0, 10.12) = NSCompositingOperationLuminosity;
+static const NSCompositingOperation NSCompositeClear NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationClear", 10_0, 10_12) = NSCompositingOperationClear;
+static const NSCompositingOperation NSCompositeCopy NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationCopy", 10_0, 10_12) = NSCompositingOperationCopy;
+static const NSCompositingOperation NSCompositeSourceOver NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOver", 10_0, 10_12) = NSCompositingOperationSourceOver;
+static const NSCompositingOperation NSCompositeSourceIn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceIn", 10_0, 10_12) = NSCompositingOperationSourceIn;
+static const NSCompositingOperation NSCompositeSourceOut NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOut", 10_0, 10_12) = NSCompositingOperationSourceOut;
+static const NSCompositingOperation NSCompositeSourceAtop NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceAtop", 10_0, 10_12) = NSCompositingOperationSourceAtop;
+static const NSCompositingOperation NSCompositeDestinationOver NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationOver", 10_0, 10_12) = NSCompositingOperationDestinationOver;
+static const NSCompositingOperation NSCompositeDestinationIn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationIn", 10_0, 10_12) = NSCompositingOperationDestinationIn;
+static const NSCompositingOperation NSCompositeDestinationOut NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationOut", 10_0, 10_12) = NSCompositingOperationDestinationOut;
+static const NSCompositingOperation NSCompositeDestinationAtop NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationAtop", 10_0, 10_12) = NSCompositingOperationDestinationAtop;
+static const NSCompositingOperation NSCompositeXOR NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationXOR", 10_0, 10_12) = NSCompositingOperationXOR;
+static const NSCompositingOperation NSCompositePlusDarker NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationPlusDarker", 10_0, 10_12) = NSCompositingOperationPlusDarker;
+static const NSCompositingOperation NSCompositeHighlight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOver", 10_0, 10_0) = NSCompositingOperationHighlight;
+static const NSCompositingOperation NSCompositePlusLighter NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationPlusLighter", 10_0, 10_12) = NSCompositingOperationPlusLighter;
+static const NSCompositingOperation NSCompositeMultiply	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationMultiply", 10_0, 10_12) = NSCompositingOperationMultiply;
+static const NSCompositingOperation NSCompositeScreen NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationScreen", 10_0, 10_12) = NSCompositingOperationScreen;
+static const NSCompositingOperation NSCompositeOverlay NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationOverlay", 10_0, 10_12) = NSCompositingOperationOverlay;
+static const NSCompositingOperation NSCompositeDarken NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDarken", 10_0, 10_12) = NSCompositingOperationDarken;
+static const NSCompositingOperation NSCompositeLighten NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationLighten", 10_0, 10_12) = NSCompositingOperationLighten;
+static const NSCompositingOperation NSCompositeColorDodge NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColorDodge", 10_0, 10_12) = NSCompositingOperationColorDodge;
+static const NSCompositingOperation NSCompositeColorBurn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColorBurn", 10_0, 10_12) = NSCompositingOperationColorBurn;
+static const NSCompositingOperation NSCompositeSoftLight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSoftLight", 10_0, 10_12) = NSCompositingOperationSoftLight;
+static const NSCompositingOperation NSCompositeHardLight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationHardLight", 10_0, 10_12) = NSCompositingOperationHardLight;
+static const NSCompositingOperation NSCompositeDifference NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDifference", 10_0, 10_12) = NSCompositingOperationDifference;
+static const NSCompositingOperation NSCompositeExclusion NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationExclusion", 10_0, 10_12) = NSCompositingOperationExclusion;
+
+static const NSCompositingOperation NSCompositeHue NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationHue", 10_0, 10_12) = NSCompositingOperationHue;
+static const NSCompositingOperation NSCompositeSaturation NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSaturation", 10_0, 10_12) = NSCompositingOperationSaturation;
+static const NSCompositingOperation NSCompositeColor NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColor", 10_0, 10_12) = NSCompositingOperationColor;
+static const NSCompositingOperation NSCompositeLuminosity NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationLuminosity", 10_0, 10_12) = NSCompositingOperationLuminosity;
 
 
 
@@ -93,8 +93,8 @@
 typedef NS_ENUM(NSUInteger, NSBackingStoreType) {
     /* NSBackingStoreRetained and NSBackingStoreNonretained have effectively been synonyms of NSBackingStoreBuffered since OS X Mountain Lion.  Please switch to the equivalent NSBackingStoreBuffered.
      */
-    NSBackingStoreRetained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10.0, 10.13) = 0,
-    NSBackingStoreNonretained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10.0, 10.13) = 1,
+    NSBackingStoreRetained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10_0, 10_13) = 0,
+    NSBackingStoreNonretained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10_0, 10_13) = 1,
     NSBackingStoreBuffered = 2,
 };
 
@@ -130,7 +130,7 @@
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
 
-typedef NSString * NSColorSpaceName NS_STRING_ENUM;
+typedef NSString * NSColorSpaceName NS_TYPED_ENUM;
 /* Predefined colorspace names.
 */
 APPKIT_EXTERN NSColorSpaceName NSCalibratedWhiteColorSpace;	/* 1.0 == white */
@@ -185,7 +185,7 @@
 
 /* Keys for deviceDescription dictionaries.
 */
-typedef NSString * NSDeviceDescriptionKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSDeviceDescriptionKey NS_TYPED_EXTENSIBLE_ENUM;
 APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceResolution;		/* NSValue containing NSSize, basically dpi */
 APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceColorSpaceName;	/* NSString */
 APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceBitsPerSample;		/* NSValue containing int */
@@ -214,14 +214,14 @@
 APPKIT_EXTERN void NSDrawWhiteBezel(NSRect rect, NSRect clipRect);
 APPKIT_EXTERN void NSDrawButton(NSRect rect, NSRect clipRect);
 APPKIT_EXTERN void NSEraseRect(NSRect rect);
-APPKIT_EXTERN NSColor * __nullable NSReadPixel(NSPoint passedPoint);
+APPKIT_EXTERN NSColor * __nullable NSReadPixel(NSPoint passedPoint) NS_DEPRECATED_MAC(10_0, 10_14, "Use -[NSBitmapImageRep colorAtX:y:] to interrogate pixel values.  If necessary, use -[NSView cacheDisplayInRect:toBitmapImageRep:] to snapshot a view hierarchy into an NSBitmapImageRep.");
 APPKIT_EXTERN void NSDrawBitmap(NSRect rect, NSInteger width, NSInteger height, NSInteger bps, NSInteger spp, NSInteger bpp, NSInteger bpr, BOOL isPlanar, BOOL hasAlpha, NSColorSpaceName colorSpaceName, const unsigned char *const __nullable data[__nonnull 5]);
 
 APPKIT_EXTERN void NSHighlightRect(NSRect rect) NS_DEPRECATED_MAC(10_0, 10_0);
 APPKIT_EXTERN void NSBeep(void);
 
 /* gets performance stats about window server memory usage */
-APPKIT_EXTERN NSInteger NSGetWindowServerMemory(NSInteger context, NSInteger *virtualMemory, NSInteger *windowBackingMemory,   NSString * __nonnull * __nonnull windowDumpString); // Deprecated; doesn't return anything useful (as of 10.0)
+APPKIT_EXTERN NSInteger NSGetWindowServerMemory(NSInteger context, NSInteger *virtualMemory, NSInteger *windowBackingMemory, NSString * __nonnull * __nonnull windowDumpString) NS_DEPRECATED_MAC(10_0, 10_14, "Doesn't return anything useful since 10.0");
 
 APPKIT_EXTERN NSRect NSDrawColorTiledRects(NSRect boundsRect, NSRect clipRect, const NSRectEdge *sides, NSColor * __nonnull * __nonnull colors, NSInteger count);
 APPKIT_EXTERN void NSDrawDarkBezel(NSRect rect, NSRect clipRect);
@@ -231,19 +231,9 @@
 APPKIT_EXTERN void NSDrawWindowBackground(NSRect rect);
 APPKIT_EXTERN void NSSetFocusRingStyle(NSFocusRingPlacement placement);
 
-/* Disable and reenable screen updates.  
-** NSDisableScreenUpdates prevents drawing for all windows belonging to the calling  
-** process from being flushed to the screen.  This function permits operations on 
-** multiple windows to appear atomic to the user, and is particularly useful for parent
-** and child windows.  Note that this function should be used with care for short 
-** operations only as the system will only allow updates to be disabled for a short 
-** time (currently one second) before automatically reenabling updates.
-** NSEnableScreenUpdates reenables drawing that was previously disabled by 
-** NSDisableScreenUpdates.  Multiple calls stack.
-*/
-APPKIT_EXTERN void NSDisableScreenUpdates(void);
-APPKIT_EXTERN void NSEnableScreenUpdates(void);
+APPKIT_EXTERN void NSDisableScreenUpdates(void) NS_DEPRECATED_MAC(10_0, 10_11, "As of 10.11 it is not generally necessary to take explicit action to achieve visual atomicity. +[NSAnimationContext runAnimationGroup:] and other similar methods can be used when a stronger than normal need for visual atomicity is required. The NSAnimationContext methods do not suffer from the same performance problems as NSDisableScreenUpdates.");
 
+APPKIT_EXTERN void NSEnableScreenUpdates(void) NS_DEPRECATED_MAC(10_0, 10_11, "As of 10.11 it is not generally necessary to take explicit action to achieve visual atomicity. +[NSAnimationContext runAnimationGroup:] and other similar methods can be used when a stronger than normal need for visual atomicity is required. The NSAnimationContext methods do not suffer from the same performance problems as NSEnableScreenUpdates.");
 
 /* Runs one of the standard system animation effects (display and sound).
 ** 'centerLocation' represents the center, in screen coordinates, to show the effect.
@@ -266,12 +256,10 @@
 
 APPKIT_EXTERN void NSShowAnimationEffect(NSAnimationEffect animationEffect, NSPoint centerLocation, NSSize size, __nullable id animationDelegate, __nullable SEL didEndSelector, void * __nullable contextInfo);
 
-/* NSCountWindows, NSWindowList, NSCountWindowsForContext, and NSWindowListForContext are deprecated on Mac OS 10.6 and later.  Use +[NSWindow windowNumbersWithOptions:] instead */
 APPKIT_EXTERN void NSCountWindows(NSInteger *count) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
 APPKIT_EXTERN void NSWindowList(NSInteger size, NSInteger list[__nonnull]) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
 APPKIT_EXTERN void NSCountWindowsForContext(NSInteger context, NSInteger *count) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
 APPKIT_EXTERN void NSWindowListForContext(NSInteger context, NSInteger size, NSInteger list[__nonnull]) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
-/* This method does nothing, and is deprecated */
 APPKIT_EXTERN void NSCopyBits(NSInteger srcGState, NSRect srcRect, NSPoint destPoint) NS_DEPRECATED_MAC(10_0, 10_10);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h	2018-05-28 18:39:30.000000000 -0700
@@ -20,12 +20,12 @@
 @class NSBitmapImageRep;
 
 /* Attributes that can be passed to graphicsContextWithAttributes: method */
-typedef NSString * NSGraphicsContextAttributeKey NS_STRING_ENUM;
+typedef NSString * NSGraphicsContextAttributeKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSGraphicsContextAttributeKey NSGraphicsContextDestinationAttributeName; // Can be an instance of NSWindow, NSMutableData, NSBitmapImageRep, or NSURL.
 APPKIT_EXTERN NSGraphicsContextAttributeKey NSGraphicsContextRepresentationFormatAttributeName; // Specifies destination file format. Used only for NSMutableData or NSURL destinations
 
 // Supported file format
-typedef NSString * NSGraphicsContextRepresentationFormatName NS_STRING_ENUM;
+typedef NSString * NSGraphicsContextRepresentationFormatName NS_TYPED_ENUM;
 APPKIT_EXTERN NSGraphicsContextRepresentationFormatName NSGraphicsContextPSFormat;
 APPKIT_EXTERN NSGraphicsContextRepresentationFormatName NSGraphicsContextPDFFormat;
 
@@ -102,16 +102,13 @@
 
 @interface NSGraphicsContext (NSGraphicsContextDeprecated)
 
-/* This method does nothing and is deprecated
- */
-+ (void)setGraphicsState:(NSInteger)gState NS_DEPRECATED_MAC(10_0, 10_10);
++ (void)setGraphicsState:(NSInteger)gState NS_DEPRECATED_MAC(10_0, 10_10, "This method has no effect");
 
 - (null_unspecified id)focusStack NS_DEPRECATED_MAC(10_0, 10_6);
 - (void)setFocusStack:(null_unspecified id)stack NS_DEPRECATED_MAC(10_0, 10_6);
 
-// Platform specific graphics ports (usually CGContextRef.) Use +graphicsContextWithCGContext:flipped: and -CGContext instead.
-+ (NSGraphicsContext *)graphicsContextWithGraphicsPort:(void *)graphicsPort flipped:(BOOL)initialFlippedState;
-@property (readonly) void *graphicsPort NS_RETURNS_INNER_POINTER;
++ (NSGraphicsContext *)graphicsContextWithGraphicsPort:(void *)graphicsPort flipped:(BOOL)initialFlippedState NS_DEPRECATED_WITH_REPLACEMENT_MAC("graphicsContextWithCGContext:flipped:", 10_0, 10_14);
+@property (readonly) void *graphicsPort NS_RETURNS_INNER_POINTER NS_DEPRECATED_WITH_REPLACEMENT_MAC("CGContext", 10_0, 10_14);
 
 @end
 

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h	2018-05-28 18:39:30.000000000 -0700
@@ -16,20 +16,20 @@
 
 @class NSAttributedString, NSWindow;
 
-typedef NSString * NSHelpBookName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSHelpAnchorName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSHelpManagerContextHelpKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSHelpBookName NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSHelpAnchorName NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSHelpManagerContextHelpKey NS_SWIFT_BRIDGED_TYPEDEF;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2018-05-28 18:39:30.000000000 -0700
@@ -21,7 +21,7 @@
 @class NSColor, NSImageRep, NSGraphicsContext, NSURL;
 @protocol NSImageDelegate;
 
-typedef NSString * NSImageName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSImageName NS_SWIFT_BRIDGED_TYPEDEF;
 
 APPKIT_EXTERN NSImageHintKey const NSImageHintCTM NS_AVAILABLE_MAC(10_6); // value is NSAffineTransform
 APPKIT_EXTERN NSImageHintKey const NSImageHintInterpolation NS_AVAILABLE_MAC(10_6); // value is NSNumber with NSImageInterpolation enum value
@@ -50,11 +50,11 @@
 
 @class _NSImageAuxiliary;
 
-@interface NSImage : NSObject <NSCopying, NSCoding, NSSecureCoding, NSPasteboardReading, NSPasteboardWriting>
+@interface NSImage : NSObject <NSCopying, NSSecureCoding, NSPasteboardReading, NSPasteboardWriting>

@@ -100,7 +100,7 @@
 - (nullable instancetype)initWithDataIgnoringOrientation:(NSData *)data NS_AVAILABLE_MAC(10_6);
 
 // Note that the block passed to the below method may be invoked whenever and on whatever thread the image itself is drawn on. Care should be taken to ensure that all state accessed within the drawingHandler block is done so in a thread safe manner.
-+ (NSImage *)imageWithSize:(NSSize)size flipped:(BOOL)drawingHandlerShouldBeCalledWithFlippedContext drawingHandler:(BOOL (^)(NSRect dstRect))drawingHandler NS_AVAILABLE_MAC(10_8);
++ (instancetype)imageWithSize:(NSSize)size flipped:(BOOL)drawingHandlerShouldBeCalledWithFlippedContext drawingHandler:(BOOL (^)(NSRect dstRect))drawingHandler NS_AVAILABLE_MAC(10_8);
 
 @property NSSize size;
 - (BOOL)setName:(nullable NSImageName)string;
@@ -173,7 +173,7 @@
 - (BOOL)isTemplate NS_AVAILABLE_MAC(10_5);
 - (void)setTemplate:(BOOL)isTemplate NS_AVAILABLE_MAC(10_5);
 #else
-@property (getter = isTemplate) BOOL template;
+@property (getter=isTemplate) BOOL template NS_AVAILABLE_MAC(10_5);
 #endif
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2018-05-28 18:39:30.000000000 -0700
@@ -21,7 +21,7 @@
 
 @class NSPasteboard, NSGraphicsContext, NSURL;
 
-typedef NSString * NSImageHintKey NS_STRING_ENUM;
+typedef NSString * NSImageHintKey NS_TYPED_ENUM;
 
 /* NSImageRepMatchesDevice indicates the value is variable, depending on the output device. It can be passed in (or received back) as the value of bitsPerSample, pixelsWide, and pixelsHigh.
 */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2018-05-28 18:39:30.000000000 -0700
@@ -7,24 +7,27 @@
 
 #import <AppKit/NSControl.h>
 #import <AppKit/NSImageCell.h>
+#import <AppKit/NSMenu.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@interface NSImageView : NSControl <NSAccessibilityImage> {
+@interface NSImageView : NSControl <NSAccessibilityImage, NSMenuItemValidation> {

@@ -32,8 +35,12 @@
 @property NSImageAlignment imageAlignment;
 @property NSImageScaling imageScaling;
 @property NSImageFrameStyle imageFrameStyle;
+
 @property (getter=isEditable) BOOL editable;
 
+/*! A tint color to be used when rendering template image content. This color may be combined with other effects to produce a theme-appropriate rendition of the template image. A nil value indicates the standard set of effects without color modification. The default value is nil. */
+@property (nullable, copy) NSColor *contentTintColor NS_AVAILABLE_MAC(10_14);
+
 @property BOOL animates;
 
 @property BOOL allowsCutCopyPaste;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2018-05-28 18:39:30.000000000 -0700
@@ -21,11 +21,11 @@
 
 APPKIT_EXTERN BOOL NSIsControllerMarker(__nullable id object);
 
-typedef NSString * NSBindingName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSBindingOption NS_STRING_ENUM;
+typedef NSString * NSBindingName NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSBindingOption NS_TYPED_ENUM;
 
 // keys for the returned dictionary of -infoForBinding:
-typedef NSString * NSBindingInfoKey NS_STRING_ENUM;
+typedef NSString * NSBindingInfoKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSBindingInfoKey NSObservedObjectKey;
 APPKIT_EXTERN NSBindingInfoKey NSObservedKeyPathKey;
 APPKIT_EXTERN NSBindingInfoKey NSOptionsKey;
@@ -66,16 +66,8 @@
 
 @end
 
-// methods implemented by controllers, CoreData's managed object contexts (and potentially documents)
-@interface NSObject (NSEditorRegistration)
-
-- (void)objectDidBeginEditing:(id)editor;
-- (void)objectDidEndEditing:(id)editor;
-
-@end
-
 // methods implemented by controllers, CoreData's managed object contexts, and user interface elements
-@interface NSObject (NSEditor)
+@protocol NSEditor <NSObject>
 
 - (void)discardEditing;    // forces changing to end (reverts back to the original value)
 - (BOOL)commitEditing;    // returns whether end editing was successful (while trying to apply changes to a model object, there might be validation problems or so that prevent the operation from being successful
@@ -98,6 +90,25 @@
 
 @end
 
+// methods implemented by controllers, CoreData's managed object contexts (and potentially documents)
+@protocol NSEditorRegistration <NSObject>
+@optional
+- (void)objectDidBeginEditing:(id<NSEditor>)editor;
+- (void)objectDidEndEditing:(id<NSEditor>)editor;
+@end
+
+@interface NSObject (NSEditor)
+- (void)discardEditing;
+- (BOOL)commitEditing;
+- (void)commitEditingWithDelegate:(nullable id)delegate didCommitSelector:(nullable SEL)didCommitSelector contextInfo:(nullable void *)contextInfo;
+- (BOOL)commitEditingAndReturnError:(NSError **)error   NS_AVAILABLE_MAC(10_7);
+@end
+
+@interface NSObject (NSEditorRegistration)
+- (void)objectDidBeginEditing:(id<NSEditor>)editor;
+- (void)objectDidEndEditing:(id<NSEditor>)editor;
+@end
+
 // constants for binding names
 APPKIT_EXTERN NSBindingName NSAlignmentBinding;
 APPKIT_EXTERN NSBindingName NSAlternateImageBinding;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2018-05-28 18:39:30.000000000 -0700
@@ -73,25 +73,6 @@
     NSLayoutConstraintOrientationVertical = 1
 };
 
-#ifndef NSEDGEINSETS_DEFINED
-typedef struct {
-    CGFloat top; 
-    CGFloat left; 
-    CGFloat bottom;
-    CGFloat right;
-} NSEdgeInsets;
-
-NS_INLINE NSEdgeInsets NSEdgeInsetsMake(CGFloat top, CGFloat left, CGFloat bottom, CGFloat right) {
-    NSEdgeInsets e;
-    e.top = top;
-    e.left = left;
-    e.bottom = bottom;
-    e.right = right;
-    return e;
-}
-
-#endif
-
 /* Where AppKit's use of priority levels interacts with the user's use, we must define the priority levels involved.  Note that most of the time there is no interaction.  The use of priority levels is likely to be local to one sub-area of the window that is under the control of one author.  
  */
 typedef float NSLayoutPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_7);
@@ -321,7 +302,7 @@
  
  Note that not all views have an intrinsicContentSize.  A horizontal slider has an intrinsic height, but no intrinsic width - the slider artwork has no intrinsic best width.  A horizontal NSSlider returns (NSViewNoIntrinsicMetric, <slider height>) for intrinsicContentSize.  An NSBox returns (NSViewNoIntrinsicMetric, NSViewNoIntrinsicMetric).  The _intrinsic_ content size is concerned only with data that is in the view itself, not in other views.
  */
-APPKIT_EXTERN const CGFloat NSViewNoInstrinsicMetric; // Deprecated. Use NSViewNoIntrinsicMetric.
+APPKIT_EXTERN const CGFloat NSViewNoInstrinsicMetric NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSViewNoIntrinsicMetric", 10_7, 10_14);
 APPKIT_EXTERN const CGFloat NSViewNoIntrinsicMetric NS_AVAILABLE_MAC(10_11); // -1
 
 @property (readonly) NSSize intrinsicContentSize NS_AVAILABLE_MAC(10_7);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2018-05-28 18:39:30.000000000 -0700
@@ -33,14 +33,14 @@
     NSTextLayoutOrientationVertical = 1, // Lines rendered vertically, grow right to left
 } NS_ENUM_AVAILABLE(10_7, 7_0);
 
-typedef NS_ENUM(NSInteger, NSGlyphProperty) {
+typedef NS_OPTIONS(NSInteger, NSGlyphProperty) {
     NSGlyphPropertyNull = (1 << 0), // null glyph ignored for layout and display
     NSGlyphPropertyControlCharacter = (1 << 1), // control character such as tab, attachment, etc that has special behavior associated with
     NSGlyphPropertyElastic = (1 << 2), // glyphs with elastic glyph width behavior such as white spaces
     NSGlyphPropertyNonBaseCharacter = (1 << 3) // glyphs with combining properties. typically characters in Unicode Mn class.
 } NS_ENUM_AVAILABLE(10_11, 7_0);
 
-typedef NS_ENUM(NSInteger, NSControlCharacterAction) {
+typedef NS_OPTIONS(NSInteger, NSControlCharacterAction) {
     NSControlCharacterActionZeroAdvancement = (1 << 0), // glyphs with this action are filtered out from layout (notShownAttribute == YES)
     NSControlCharacterActionWhitespace = (1 << 1), // the width for glyphs with this action are determined by -layoutManager:boundingBoxForControlGlyphAtIndex:forTextContainer:proposedLineFragment:glyphPosition:characterIndex: if the method is implemented; otherwise, same as NSControlCharacterZeroAdvancementAction
     NSControlCharacterActionHorizontalTab = (1 << 2), // Treated as tab character

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -65,11 +65,10 @@
 
 @end
 
-/* Legacy style names. These constants will be deprecated in a future release. */
-static const NSLevelIndicatorStyle NSRelevancyLevelIndicatorStyle = NSLevelIndicatorStyleRelevancy;
-static const NSLevelIndicatorStyle NSContinuousCapacityLevelIndicatorStyle = NSLevelIndicatorStyleContinuousCapacity;
-static const NSLevelIndicatorStyle NSDiscreteCapacityLevelIndicatorStyle = NSLevelIndicatorStyleDiscreteCapacity;
-static const NSLevelIndicatorStyle NSRatingLevelIndicatorStyle = NSLevelIndicatorStyleRating;
+static const NSLevelIndicatorStyle NSRelevancyLevelIndicatorStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLevelIndicatorStyleRelevancy", 10_0, 10_14) = NSLevelIndicatorStyleRelevancy;
+static const NSLevelIndicatorStyle NSContinuousCapacityLevelIndicatorStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLevelIndicatorStyleContinuousCapacity", 10_0, 10_14) = NSLevelIndicatorStyleContinuousCapacity;
+static const NSLevelIndicatorStyle NSDiscreteCapacityLevelIndicatorStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLevelIndicatorStyleDiscreteCapacity", 10_0, 10_14) = NSLevelIndicatorStyleDiscreteCapacity;
+static const NSLevelIndicatorStyle NSRatingLevelIndicatorStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSLevelIndicatorStyleRating", 10_0, 10_14) = NSLevelIndicatorStyleRating;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h	2018-05-28 18:39:30.000000000 -0700
@@ -24,37 +24,6 @@
 };
 
 typedef struct __MFlags {
-#ifdef __BIG_ENDIAN__
-    unsigned int	highlightMode:1;
-    unsigned int	radioMode:1;
-    unsigned int	listMode:1;
-    unsigned int	allowEmptySel:1;
-    unsigned int	autoscroll:1;
-    unsigned int	selectionByRect:1;
-    unsigned int	drawsCellBackground:1;
-    unsigned int	drawsBackground:1;
-    unsigned int	autosizeCells:1;
-    unsigned int	drawingAncestor:1;
-    unsigned int	tabKeyTraversesCells:1;
-    unsigned int	tabKeyTraversesCellsExplicitlySet:1;
-    unsigned int	allowsIncrementalSearching:1;
-    unsigned int	currentlySelectingCell:1;
-    unsigned int	onlySetKeyCell:1;
-    unsigned int	changingSelectionWithKeyboard:1;
-    unsigned int	dontScroll:1;
-    unsigned int	refusesFirstResponder:1;
-    unsigned int	useSimpleTrackingMode:1;
-    unsigned int	checkForSimpleTrackingMode:1;
-    unsigned int	reservedMatrix2:3;
-    unsigned int	tmpAllowNonVisibleCellsToBecomeFirstResponder:1;
-    unsigned int	reservedMatrix3:1;
-    unsigned int	browserOptimizationsEnabled:1;
-    unsigned int	drawingContextMenuHighlight:1;
-    unsigned int	drawingContextMenuHighlightOnAllSelectedRows:1;
-    unsigned int	autorecalculatesCellSize:1;
-    unsigned int	cellSizeNeedsAutorecalc:1;
-    unsigned int	reservedMatrix:2;
-#else
     unsigned int	reservedMatrix:2;
     unsigned int	cellSizeNeedsAutorecalc:1;
     unsigned int	autorecalculatesCellSize:1;
@@ -84,34 +53,33 @@
     unsigned int	listMode:1;
     unsigned int	radioMode:1;
     unsigned int	highlightMode:1;
-#endif
 } _MFlags;
 
 /*
     NSMatrix is deprecated and will be unsupported in future releases.  For radio button grouping, sibling radio buttons that share the same action will operate in an exclusive mode.
  */
-@interface NSMatrix : NSControl <NSUserInterfaceValidations>
+@interface NSMatrix : NSControl <NSUserInterfaceValidations, NSViewToolTipOwner>
 {
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2018-05-28 18:39:30.000000000 -0700

@@ -107,8 +107,8 @@
 */
 - (void)removeAllItems NS_AVAILABLE_MAC(10_6);
 
-/* Returns an array containing the receiver's menu items. */
-@property (readonly, copy) NSArray<NSMenuItem *> *itemArray;
+/* Returns an array containing the receiver's menu items. This property is settable in macOS 10.14 and later. */
+@property (copy) NSArray<NSMenuItem *> *itemArray;
 
 /* Returns the number of menu items in the menu. */
 @property (readonly) NSInteger numberOfItems;
@@ -192,6 +192,10 @@
 - (void)submenuAction:(nullable id)sender;
 @end
 
+@protocol NSMenuItemValidation <NSObject>
+- (BOOL)validateMenuItem:(NSMenuItem *)menuItem;
+@end
+
 @interface NSObject (NSMenuValidation)
 - (BOOL)validateMenuItem:(NSMenuItem *)menuItem;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h	2018-05-28 18:39:30.000000000 -0700

@@ -42,8 +42,8 @@
 @property (nullable, strong) NSMenuItem *menuItem;
 
 #if ! __LP64__
-- (void)setMenuView:(NSMenuView *)menuView;
-- (NSMenuView *)menuView;
+- (void)setMenuView:(nullable NSMenuView *)menuView;
+- (nullable NSMenuView *)menuView;
 #endif
 
 @property BOOL needsSizing;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h	2018-05-28 18:39:30.000000000 -0700
@@ -8,6 +8,7 @@
 #if !__LP64__
 
 #import <AppKit/NSView.h>
+#import <AppKit/NSMenu.h>
 #import <AppKit/NSUserInterfaceValidation.h>
 
 @class NSMovie;
@@ -29,18 +30,18 @@
 } _MVFlags;
 
 NS_DEPRECATED_MAC(10_0, 10_5, "Use QTMovieView instead")
-@interface NSMovieView : NSView <NSUserInterfaceValidations>
+@interface NSMovieView : NSView <NSMenuItemValidation, NSUserInterfaceValidations>

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2018-05-28 18:39:30.000000000 -0700
@@ -19,24 +19,24 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSNibName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSNibName NS_SWIFT_BRIDGED_TYPEDEF;
 
@@ -64,13 +64,13 @@
 @end
 
 @interface NSNib (NSDeprecated)
-- (null_unspecified id)initWithContentsOfURL:(null_unspecified NSURL *)nibFileURL NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in Mac OS X 10.8
-- (BOOL)instantiateNibWithExternalNameTable:(null_unspecified NSDictionary *)externalNameTable NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in Mac OS X 10.8
-- (BOOL)instantiateNibWithOwner:(null_unspecified id)owner topLevelObjects:(NSArray * __null_unspecified* __null_unspecified)topLevelObjects NS_DEPRECATED_MAC(10_3, 10_8); // Deprecated in Mac OS X 10.8
+- (null_unspecified id)initWithContentsOfURL:(null_unspecified NSURL *)nibFileURL NS_DEPRECATED_MAC(10_0, 10_8);
+- (BOOL)instantiateNibWithExternalNameTable:(null_unspecified NSDictionary *)externalNameTable NS_DEPRECATED_MAC(10_0, 10_8);
+- (BOOL)instantiateNibWithOwner:(null_unspecified id)owner topLevelObjects:(NSArray * __null_unspecified* __null_unspecified)topLevelObjects NS_DEPRECATED_MAC(10_3, 10_8);
 @end
 
 // ** External Name Table Keys **
-APPKIT_EXTERN NSString * NSNibOwner NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in Mac OS X 10.8
-APPKIT_EXTERN NSString * NSNibTopLevelObjects NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in Mac OS X 10.8
+APPKIT_EXTERN NSString * NSNibOwner NS_DEPRECATED_MAC(10_0, 10_8);
+APPKIT_EXTERN NSString * NSNibTopLevelObjects NS_DEPRECATED_MAC(10_0, 10_8);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2018-05-28 18:39:30.000000000 -0700
@@ -27,9 +27,9 @@
 @end
 
 @interface NSBundle (NSNibLoadingDeprecated)
-+ (BOOL)loadNibFile:(null_unspecified NSString *)fileName externalNameTable:(null_unspecified NSDictionary *)context withZone:(null_unspecified NSZone *)zone NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in Mac OS X 10.8
-+ (BOOL)loadNibNamed:(null_unspecified NSString *)nibName owner:(null_unspecified id)owner NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in Mac OS X 10.8
-- (BOOL)loadNibFile:(null_unspecified NSString *)fileName externalNameTable:(null_unspecified NSDictionary *)context withZone:(null_unspecified NSZone *)zone NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in Mac OS X 10.8
++ (BOOL)loadNibFile:(null_unspecified NSString *)fileName externalNameTable:(null_unspecified NSDictionary *)context withZone:(null_unspecified NSZone *)zone NS_DEPRECATED_MAC(10_0, 10_8);
++ (BOOL)loadNibNamed:(null_unspecified NSString *)nibName owner:(null_unspecified id)owner NS_DEPRECATED_MAC(10_0, 10_8);
+- (BOOL)loadNibFile:(null_unspecified NSString *)fileName externalNameTable:(null_unspecified NSDictionary *)context withZone:(null_unspecified NSZone *)zone NS_DEPRECATED_MAC(10_0, 10_8);
 @end
 
 NS_ASSUME_NONNULL_END
@@ -176,12 +175,11 @@
     NSOpenGLContextParameterHasDrawable            = 314, /* 1 param.   Boolean returned if drawable is attached          */
     NSOpenGLContextParameterMPSwapsInFlight        = 315, /* 1 param.   Max number of swaps queued by the MP GL engine    */
 
-    /* The following parameters are obsolete and deprecated for new development. */
-    NSOpenGLContextParameterSwapRectangle          = 200, /* 4 params.  Set or get the swap rectangle {x, y, w, h}        */
-    NSOpenGLContextParameterSwapRectangleEnable    = 201, /* Enable or disable the swap rectangle                         */
-    NSOpenGLContextParameterRasterizationEnable    = 221, /* Enable or disable all rasterization                          */
-    NSOpenGLContextParameterStateValidation        = 301, /* Validate state for multi-screen functionality                */
-    NSOpenGLContextParameterSurfaceSurfaceVolatile = 306, /* 1 param.   Surface volatile state                            */
+    NSOpenGLContextParameterSwapRectangle NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 200, /* 4 params.  Set or get the swap rectangle {x, y, w, h} */
+    NSOpenGLContextParameterSwapRectangleEnable NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 201, /* Enable or disable the swap rectangle */
+    NSOpenGLContextParameterRasterizationEnable NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 221, /* Enable or disable all rasterization */
+    NSOpenGLContextParameterStateValidation NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 301, /* Validate state for multi-screen functionality */
+    NSOpenGLContextParameterSurfaceSurfaceVolatile NS_ENUM_DEPRECATED_MAC(10_0, 10_14)  = 306, /* 1 param.   Surface volatile state */
 };
 
 
@@ -205,6 +203,7 @@
 
 /* Drawable management */
 @property (nullable, weak) NSView *view;
+- (void)setView:(nullable NSView *)view NS_DEPRECATED_MAC(10_0, 10_14, "Use NSOpenGLView to provide OpenGL content in a Cocoa app.");
 - (void)setFullScreen NS_DEPRECATED_MAC(10_0, 10_7, "Use a fullscreen NSOpenGLView instead");
 
 /* Deprecated in 10.7.  The -setOffScreen:width:height:rowbytes: API forces use of the software rasterizer, which is much slower than GPU rendering.  It is generally much better nowadays to use a normal pixel format with either an off-screen window or an FBO (GL_EXT_framebuffer_object), and then call glReadPixels() to read the rendered result back to CPU memory (if that's where it is needed).
@@ -268,21 +267,21 @@
 @end
 
 
-static const NSOpenGLContextParameter NSOpenGLCPSwapInterval /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapInterval", 10.5, 10.12)*/ = NSOpenGLContextParameterSwapInterval;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceOrder /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceOrder", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceOrder;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceOpacity /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceOpacity", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceOpacity;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceBackingSize /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceBackingSize", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceBackingSize;
-static const NSOpenGLContextParameter NSOpenGLCPReclaimResources /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterReclaimResources", 10.0, 10.12)*/ = NSOpenGLContextParameterReclaimResources;
-static const NSOpenGLContextParameter NSOpenGLCPCurrentRendererID /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterCurrentRendererID", 10.0, 10.12)*/ = NSOpenGLContextParameterCurrentRendererID;
-static const NSOpenGLContextParameter NSOpenGLCPGPUVertexProcessing /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterGPUVertexProcessing", 10.0, 10.12)*/ = NSOpenGLContextParameterGPUVertexProcessing;
-static const NSOpenGLContextParameter NSOpenGLCPGPUFragmentProcessing /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterGPUFragmentProcessing", 10.0, 10.12)*/ = NSOpenGLContextParameterGPUFragmentProcessing;
-static const NSOpenGLContextParameter NSOpenGLCPHasDrawable /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterHasDrawable", 10.0, 10.12)*/ = NSOpenGLContextParameterHasDrawable;
-static const NSOpenGLContextParameter NSOpenGLCPMPSwapsInFlight /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterMPSwapsInFlight", 10.0, 10.12)*/ = NSOpenGLContextParameterMPSwapsInFlight;
-
-static const NSOpenGLContextParameter NSOpenGLCPSwapRectangle /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapRectangle", 10.0, 10.12)*/ = NSOpenGLContextParameterSwapRectangle;
-static const NSOpenGLContextParameter NSOpenGLCPSwapRectangleEnable /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapRectangleEnable", 10.0, 10.12)*/ = NSOpenGLContextParameterSwapRectangleEnable;
-static const NSOpenGLContextParameter NSOpenGLCPRasterizationEnable /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterRasterizationEnable", 10.0, 10.12)*/ = NSOpenGLContextParameterRasterizationEnable;
-static const NSOpenGLContextParameter NSOpenGLCPStateValidation /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterStateValidation", 10.0, 10.12)*/ = NSOpenGLContextParameterStateValidation;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceSurfaceVolatile /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceSurfaceVolatile", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceSurfaceVolatile;
+static const NSOpenGLContextParameter NSOpenGLCPSwapInterval NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapInterval", 10_5, 10_14) = NSOpenGLContextParameterSwapInterval;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceOrder NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceOrder", 10_0, 10_14) = NSOpenGLContextParameterSurfaceOrder;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceOpacity NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceOpacity", 10_0, 10_14) = NSOpenGLContextParameterSurfaceOpacity;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceBackingSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceBackingSize", 10_0, 10_14) = NSOpenGLContextParameterSurfaceBackingSize;
+static const NSOpenGLContextParameter NSOpenGLCPReclaimResources NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterReclaimResources", 10_0, 10_14) = NSOpenGLContextParameterReclaimResources;
+static const NSOpenGLContextParameter NSOpenGLCPCurrentRendererID NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterCurrentRendererID", 10_0, 10_14) = NSOpenGLContextParameterCurrentRendererID;
+static const NSOpenGLContextParameter NSOpenGLCPGPUVertexProcessing NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterGPUVertexProcessing", 10_0, 10_14) = NSOpenGLContextParameterGPUVertexProcessing;
+static const NSOpenGLContextParameter NSOpenGLCPGPUFragmentProcessing NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterGPUFragmentProcessing", 10_0, 10_14) = NSOpenGLContextParameterGPUFragmentProcessing;
+static const NSOpenGLContextParameter NSOpenGLCPHasDrawable NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterHasDrawable", 10_0, 10_14) = NSOpenGLContextParameterHasDrawable;
+static const NSOpenGLContextParameter NSOpenGLCPMPSwapsInFlight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterMPSwapsInFlight", 10_0, 10_14) = NSOpenGLContextParameterMPSwapsInFlight;
+
+static const NSOpenGLContextParameter NSOpenGLCPSwapRectangle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapRectangle", 10_0, 10_14) = NSOpenGLContextParameterSwapRectangle;
+static const NSOpenGLContextParameter NSOpenGLCPSwapRectangleEnable NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapRectangleEnable", 10_0, 10_14) = NSOpenGLContextParameterSwapRectangleEnable;
+static const NSOpenGLContextParameter NSOpenGLCPRasterizationEnable NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterRasterizationEnable", 10_0, 10_14) = NSOpenGLContextParameterRasterizationEnable;
+static const NSOpenGLContextParameter NSOpenGLCPStateValidation NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterStateValidation", 10_0, 10_14) = NSOpenGLContextParameterStateValidation;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceSurfaceVolatile NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceSurfaceVolatile", 10_0, 10_14) = NSOpenGLContextParameterSurfaceSurfaceVolatile;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2018-05-28 18:39:30.000000000 -0700
@@ -387,7 +352,7 @@
 - (NSString *)outlineView:(NSOutlineView *)outlineView toolTipForCell:(NSCell *)cell rect:(NSRectPointer)rect tableColumn:(nullable NSTableColumn *)tableColumn item:(id)item mouseLocation:(NSPoint)mouseLocation;
 
 /* Optional - Variable Row Heights
-    Implement this method to support a table with varying row heights. The height returned by this method should not include intercell spacing and must be greater than zero. Performance Considerations: For large tables in particular, you should make sure that this method is efficient. NSTableView may cache the values this method returns, but this should NOT be depended on, as all values may not be cached. To signal a row height change, call -noteHeightOfRowsWithIndexesChanged:. For a given row, the same row height should always be returned until -noteHeightOfRowsWithIndexesChanged: is called, otherwise unpredicable results will happen. NSTableView automatically invalidates its entire row height cache in -reloadData, and -noteNumberOfRowsChanged.
+    Implement this method to support a table with varying row heights. The height returned by this method should not include intercell spacing. Returning a height of -1 will default to the rowHeight of the tableView for normal rows, and the system defined height for group rows. Performance Considerations: For large tables in particular, you should make sure that this method is efficient. NSTableView may cache the values this method returns, but this should NOT be depended on, as all values may not be cached. To signal a row height change, call -noteHeightOfRowsWithIndexesChanged:. For a given row, the same row height should always be returned until -noteHeightOfRowsWithIndexesChanged: is called, otherwise unpredicable results will happen. NSTableView automatically invalidates its entire row height cache in -reloadData, and -noteNumberOfRowsChanged.
  */
 - (CGFloat)outlineView:(NSOutlineView *)outlineView heightOfRowByItem:(id)item;
 
@@ -439,7 +404,7 @@
 - (BOOL)outlineView:(NSOutlineView *)outlineView shouldCollapseItem:(id)item;
 
 /* Optional - OutlineCell (disclosure triangle button cell)
-    Implement this method to customize the "outline cell" used for the disclosure triangle button. customization of the "outline cell" used for the disclosure triangle button. For instance, you can cause the button cell to always use a "dark" triangle by changing the cell's backgroundStyle with: [cell setBackgroundStyle:NSBackgroundStyleLight]
+    Implement this method to customize the "outline cell" used for the disclosure triangle button. customization of the "outline cell" used for the disclosure triangle button.
 */
 - (void)outlineView:(NSOutlineView *)outlineView willDisplayOutlineCell:(id)cell forTableColumn:(nullable NSTableColumn *)tableColumn item:(id)item;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h	2018-05-28 18:39:30.000000000 -0700
@@ -16,7 +16,7 @@
 @class NSMutableDictionary, NSView;
 @protocol NSPageControllerDelegate;
 
-typedef NSString * NSPageControllerObjectIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSPageControllerObjectIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
 typedef NS_ENUM(NSInteger, NSPageControllerTransitionStyle) {
     NSPageControllerTransitionStyleStackHistory, // Pages are stacked on top of each other. Pages animate out to the right to reveal the previous page. Next pages animate in from the right. (See Safari as an example)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h	2018-05-28 18:39:30.000000000 -0700
@@ -59,13 +57,11 @@
 
 @interface NSPageLayout(NSDeprecated)
 
-/* Methods that were deprecated in Mac OS 10.5. -setAccessoryView: replaces all of the accessory controllers that have been added so far by -addAccessoryController:. -accessoryView merely returns the view of the first accessory controller, or nil.
+/* -setAccessoryView: replaces all of the accessory controllers that have been added so far by -addAccessoryController:. -accessoryView merely returns the view of the first accessory controller, or nil.
 */
 - (void)setAccessoryView:(null_unspecified NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5);
 - (null_unspecified NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5);
 
-/* Methods that were deprecated in Mac OS 10.5.
-*/
 - (void)readPrintInfo NS_DEPRECATED_MAC(10_0, 10_5);
 - (void)writePrintInfo NS_DEPRECATED_MAC(10_0, 10_5);
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -18,62 +16,35 @@
 @end
 
 
+/* Deprecated API */
 
+APPKIT_EXTERN NSInteger NSRunAlertPanelRelativeToWindow(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, ...) NS_DEPRECATED_MAC(10_0, 10_0, "Use NSAlert, and present it with -[NSAlert beginSheetModalForWindow:completionHandler:] instead");
+APPKIT_EXTERN NSInteger NSRunInformationalAlertPanelRelativeToWindow(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, ...) NS_DEPRECATED_MAC(10_0, 10_0, "Use NSAlert with a style of NSAlertStyleInformational, and present it with -[NSAlert beginSheetModalForWindow:completionHandler:] instead");
+APPKIT_EXTERN NSInteger NSRunCriticalAlertPanelRelativeToWindow(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, ...) NS_DEPRECATED_MAC(10_0, 10_0, "Use NSAlert with a style of NSAlertStyleCritical, and present it with -[NSAlert beginSheetModalForWindow:completionHandler:] instead");
 
-
-/*
- ** The NSRunAlertPanelRelativeToWindow variants are deprecated.
- ** Please use the corresponding NSBeginAlertSheet() function instead.
- */
-APPKIT_EXTERN NSInteger NSRunAlertPanelRelativeToWindow(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, ...) NS_DEPRECATED_MAC(10_0, 10_0);
-APPKIT_EXTERN NSInteger NSRunInformationalAlertPanelRelativeToWindow(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, ...) NS_DEPRECATED_MAC(10_0, 10_0);
-APPKIT_EXTERN NSInteger NSRunCriticalAlertPanelRelativeToWindow(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, ...) NS_DEPRECATED_MAC(10_0, 10_0);
-
-
-/*
- These functions are deprecated in 10.9 and will be formally deprecated in the following release
- NSAlert should be used instead
- * In the following three functions, msg may be a printf-like message with
- * the arguments tacked onto the end.  Thus, to get a '%' in your message,
- * you must use '%%'
- */
 APPKIT_EXTERN NSInteger NSRunAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
-APPKIT_EXTERN NSInteger NSRunInformationalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
-APPKIT_EXTERN NSInteger NSRunCriticalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
+APPKIT_EXTERN NSInteger NSRunInformationalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert with a style of NSAlertStyleInformational, and present it with -[NSAlert runModal] instead");
+APPKIT_EXTERN NSInteger NSRunCriticalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert with a style of NSAlertStyleCritical, and present it with -[NSAlert runModal] instead");
 
-/*
- These functions are deprecated in 10.9 and will be formally deprecated in the following release
- NSAlert should be used instead.
- **  Present a sheet alert on the given window.  When the modal session is ended, but before the sheet is dismissed,
- ** the didEndSelector will be invoked in the modalDelegate.  After the sheet
- ** is dismissed, the didDismissSelector will be invoked. Typically, you will want to implement the didEndSelector but you may
- ** pass NULL for the didDismissSelector.
- ** The methods should have the following signatures:
- ** - (void)sheetDidEnd:(NSWindow *)sheet returnCode:(NSInteger)returnCode contextInfo:(void *)contextInfo;
- ** - (void)sheetDidDismiss:(NSWindow *)sheet returnCode:(NSInteger)returnCode contextInfo:(void *)contextInfo;
- **
- */
-APPKIT_EXTERN void NSBeginAlertSheet(NSString *title, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, id modalDelegate, SEL didEndSelector, SEL didDismissSelector, void *contextInfo, NSString *msgFormat, ...) NS_FORMAT_FUNCTION(10,11) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
-APPKIT_EXTERN void NSBeginInformationalAlertSheet(NSString *title, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, id modalDelegate, SEL didEndSelector, SEL didDismissSelector, void *contextInfo, NSString *msgFormat, ...)NS_FORMAT_FUNCTION(10,11) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
-APPKIT_EXTERN void NSBeginCriticalAlertSheet(NSString *title, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, id modalDelegate, SEL didEndSelector, SEL didDismissSelector, void *contextInfo, NSString *msgFormat, ...) NS_FORMAT_FUNCTION(10,11) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
-APPKIT_EXTERN id NSGetAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
-APPKIT_EXTERN id NSGetInformationalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
-APPKIT_EXTERN id NSGetCriticalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
+APPKIT_EXTERN void NSBeginAlertSheet(NSString *title, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, id modalDelegate, SEL didEndSelector, SEL didDismissSelector, void *contextInfo, NSString *msgFormat, ...) NS_FORMAT_FUNCTION(10,11) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert, and present it with -[NSAlert beginSheetModalForWindow:completionHandler:] instead");
+APPKIT_EXTERN void NSBeginInformationalAlertSheet(NSString *title, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, id modalDelegate, SEL didEndSelector, SEL didDismissSelector, void *contextInfo, NSString *msgFormat, ...)NS_FORMAT_FUNCTION(10,11) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert with a style of NSAlertStyleInformational, and present it with -[NSAlert beginSheetModalForWindow:completionHandler:] instead");
+APPKIT_EXTERN void NSBeginCriticalAlertSheet(NSString *title, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, NSWindow *docWindow, id modalDelegate, SEL didEndSelector, SEL didDismissSelector, void *contextInfo, NSString *msgFormat, ...) NS_FORMAT_FUNCTION(10,11) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert with a style of NSAlertStyleCritical, and present it with -[NSAlert beginSheetModalForWindow:completionHandler:] instead");
+APPKIT_EXTERN id NSGetAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert");
+APPKIT_EXTERN id NSGetInformationalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert with a style of NSAlertStyleInformational instead");
+APPKIT_EXTERN id NSGetCriticalAlertPanel(NSString *title, NSString *msgFormat, NSString *defaultButton, NSString *alternateButton, NSString *otherButton, ...) NS_FORMAT_FUNCTION(2,6) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert with a style of NSAlertStyleCritical instead");
 APPKIT_EXTERN void NSReleaseAlertPanel(id panel) NS_DEPRECATED_MAC(10_0, 10_10, "Use NSAlert instead");
 
-
 /*
- These constants are deprecated in 10.9 and will be formally deprecated in the following release
- These constants are used by deprecated NSRunAlertPanel() and NSGetAlertPanel()functions.
+ These constants are used by deprecated NSRunAlertPanel() and NSGetAlertPanel() functions.
  Modern NSAlert API uses NSAlertFirstButtonReturn, etc.
  */
 enum {
-    NSAlertDefaultReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn, etc instead") = 1,
-    NSAlertAlternateReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn, etc instead") = 0,
-    NSAlertOtherReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn, etc instead") = -1,
-    NSAlertErrorReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn, etc instead") = -2
+    NSAlertDefaultReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn with an NSAlert presentation instead") = 1,
+    NSAlertAlternateReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn and other NSModalResponses with an NSAlert presentation instead") = 0,
+    NSAlertOtherReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn and other NSModalResponses with an NSAlert presentation instead") = -1,
+    NSAlertErrorReturn NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSAlertFirstButtonReturn and other NSModalResponses with an NSAlert presentation instead") = -2
 };
 enum {
-    NSOKButton NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseOK instead") = 1, // NSModalResponseOK should be used instead (in NSWindow)
-    NSCancelButton NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseCancel instead") = 0  // NSModalResponseCancel should be used instead (in NSWindow)
+    NSOKButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSModalResponseOK", 10_0, 10_10) = NSModalResponseOK,
+    NSCancelButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSModalResponseCancel", 10_0, 10_10) = NSModalResponseCancel,
 };
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2018-05-28 18:39:30.000000000 -0700
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // NSTextTab
-typedef NSString * NSTextTabOptionKey NS_STRING_ENUM;
+typedef NSString * NSTextTabOptionKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSTextTabOptionKey  NSTabColumnTerminatorsAttributeName NS_AVAILABLE(10_0, 7_0); // An attribute for NSTextTab options.  The value is NSCharacterSet.  The character set is used to determine the tab column terminating character.  The tab and newline characters are implied even if not included in the character set.
 
 NS_CLASS_AVAILABLE(10_0, 7_0) @interface NSTextTab : NSObject <NSCopying, NSCoding, NSSecureCoding>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2018-05-28 18:39:30.000000000 -0700
@@ -19,7 +19,7 @@
 @protocol NSPasteboardWriting;
 /* Standard Pasteboard Types */
 
-typedef NSString * NSPasteboardType NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSPasteboardType NS_TYPED_EXTENSIBLE_ENUM;
 APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeString	 		NS_AVAILABLE_MAC(10_6); // Replaces NSStringPboardType
 APPKIT_EXTERN NSPasteboardType const NSPasteboardTypePDF			NS_AVAILABLE_MAC(10_6); // Replaces NSPDFPboardType
 APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeTIFF	 		NS_AVAILABLE_MAC(10_6); // Replaces NSTIFFPboardType
@@ -40,7 +40,7 @@
 
 /* Standard Pasteboard Names */
 
-typedef NSString * NSPasteboardName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSPasteboardName NS_TYPED_EXTENSIBLE_ENUM;
 APPKIT_EXTERN NSPasteboardName NSPasteboardNameGeneral NS_AVAILABLE_MAC(10_13);
 APPKIT_EXTERN NSPasteboardName NSPasteboardNameFont NS_AVAILABLE_MAC(10_13);
 APPKIT_EXTERN NSPasteboardName NSPasteboardNameRuler NS_AVAILABLE_MAC(10_13);
@@ -57,7 +57,7 @@
 /* Pasteboard Reading Options
  These options can be used for both the -readObjectsForClasses:options: and -canReadObjectForClasses:options: methods, unless otherwise specified.  The currently available options allow for customization of how NSURLs are read from the pasteboard.
  */
-typedef NSString * NSPasteboardReadingOptionKey NS_STRING_ENUM;
+typedef NSString * NSPasteboardReadingOptionKey NS_TYPED_ENUM;
 /* Option for reading NSURLs to restrict the results to file URLs only.  The value for this key is an NSNumber with a boolean value.
  */
 APPKIT_EXTERN NSPasteboardReadingOptionKey const NSPasteboardURLReadingFileURLsOnlyKey NS_AVAILABLE_MAC(10_6);
@@ -177,6 +177,12 @@
 @end
 
 
+@protocol NSPasteboardTypeOwner <NSObject>
+- (void)pasteboard:(NSPasteboard *)sender provideDataForType:(NSPasteboardType)type;
+@optional
+- (void)pasteboardChangedOwner:(NSPasteboard *)sender;
+@end
+
 @interface NSObject(NSPasteboardOwner)
 - (void)pasteboard:(NSPasteboard *)sender provideDataForType:(NSPasteboardType)type;
 - (void)pasteboardChangedOwner:(NSPasteboard *)sender;
@@ -288,33 +294,6 @@
 @end
 
 
-/*** Pboard Types ***/
-
-/* Use of pboard types should be replaced with use of UTIs.  Pboard types will be deprecated in a future release. */
-APPKIT_EXTERN NSPasteboardType NSStringPboardType;	    // Use NSPasteboardTypeString
-APPKIT_EXTERN NSPasteboardType NSFilenamesPboardType;	    // Use NSPasteboardTypeFileURL
-APPKIT_EXTERN NSPasteboardType NSTIFFPboardType;	    // Use NSPasteboardTypeTIFF
-APPKIT_EXTERN NSPasteboardType NSRTFPboardType;	    // Use NSPasteboardTypeRTF
-APPKIT_EXTERN NSPasteboardType NSTabularTextPboardType;    // Use NSPasteboardTypeTabularText
-APPKIT_EXTERN NSPasteboardType NSFontPboardType;	    // Use NSPasteboardTypeFont
-APPKIT_EXTERN NSPasteboardType NSRulerPboardType;        // Use NSPasteboardTypeRuler
-APPKIT_EXTERN NSPasteboardType NSColorPboardType;        // Use NSPasteboardTypeColor
-APPKIT_EXTERN NSPasteboardType NSRTFDPboardType;        // Use NSPasteboardTypeRTFD
-APPKIT_EXTERN NSPasteboardType NSHTMLPboardType;        // Use NSPasteboardTypeHTML
-APPKIT_EXTERN NSPasteboardType NSURLPboardType;        // Use NSPasteboardTypeURL
-APPKIT_EXTERN NSPasteboardType NSPDFPboardType;        // Use NSPasteboardTypePDF
-APPKIT_EXTERN NSPasteboardType NSMultipleTextSelectionPboardType   NS_AVAILABLE_MAC(10_5); // Use NSPasteboardTypeMultipleTextSelection
-
-APPKIT_EXTERN NSPasteboardType NSPostScriptPboardType;        // Use @"com.adobe.encapsulated-postscript"
-APPKIT_EXTERN NSPasteboardType NSVCardPboardType; // Use (NSString *)kUTTypeVCard
-APPKIT_EXTERN NSPasteboardType NSInkTextPboardType; // Use (NSString *)kUTTypeInkText
-
-// HFS Promise type for dragging only
-APPKIT_EXTERN NSPasteboardType NSFilesPromisePboardType; // Use (NSString *)kPasteboardTypeFileURLPromise
-
-/* This UTI constant has been replaced by NSPasteboardTypeTextFinderOptions. */
-APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeFindPanelSearchOptions    NS_AVAILABLE_MAC(10_6);
-
 /*** File Contents ***/
 
 /* The file contents pboard type allowed you to synthesize a pboard type for a file's contents based on the file's extension.  Using the UTI of a file to represent its contents now replaces this functionality.*/
@@ -338,13 +317,34 @@
 
 /*** Deprecated ***/
 
-/*** Everything remaining in this header is deprecated and should not be used ***/
+APPKIT_EXTERN NSPasteboardType NSStringPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeString", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSFilenamesPboardType NS_DEPRECATED_MAC(10_0, 10_14, "Create multiple pasteboard items with NSPasteboardTypeFileURL or kUTTypeFileURL instead");
+APPKIT_EXTERN NSPasteboardType NSTIFFPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeTIFF", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSRTFPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeRTF", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSTabularTextPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeTabularText", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSFontPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeFont", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSRulerPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeRuler", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSColorPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeColor", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSRTFDPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeRTFD", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSHTMLPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeHTML", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSURLPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeURL", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSPDFPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypePDF", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSMultipleTextSelectionPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeMultipleTextSelection", 10_5, 10_14);
+
+APPKIT_EXTERN NSPasteboardType NSPostScriptPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("@\"com.adobe.encapsulated-postscript\"", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSVCardPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("kUTTypeVCard", 10_0, 10_14);
+APPKIT_EXTERN NSPasteboardType NSInkTextPboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("kUTTypeInkText", 10_0, 10_14);
+
+// HFS Promise type for dragging only
+APPKIT_EXTERN NSPasteboardType NSFilesPromisePboardType NS_DEPRECATED_WITH_REPLACEMENT_MAC("kPasteboardTypeFileURLPromise", 10_0, 10_14);
+
+APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeFindPanelSearchOptions NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardTypeTextFinderOptions", 10_6, 10_14);
 
-APPKIT_EXTERN NSPasteboardName NSGeneralPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameGeneral", 10.0, 10.13);
-APPKIT_EXTERN NSPasteboardName NSFontPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFont", 10.0, 10.13);
-APPKIT_EXTERN NSPasteboardName NSRulerPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameRuler", 10.0, 10.13);
-APPKIT_EXTERN NSPasteboardName NSFindPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFind", 10.0, 10.13);
-APPKIT_EXTERN NSPasteboardName NSDragPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameDrag", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSGeneralPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameGeneral", 10_0, 10_13);
+APPKIT_EXTERN NSPasteboardName NSFontPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFont", 10_0, 10_13);
+APPKIT_EXTERN NSPasteboardName NSRulerPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameRuler", 10_0, 10_13);
+APPKIT_EXTERN NSPasteboardName NSFindPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFind", 10_0, 10_13);
+APPKIT_EXTERN NSPasteboardName NSDragPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameDrag", 10_0, 10_13);
 
 /* NSPICTPboardType is deprecated in SnowLeopard.  The PICT format was formally deprecated in Tiger along with QuickDraw.  Applications should not be explicitly providing or looking for PICT data on the pasteboard.
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -7,14 +7,14 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
-
-
 #import <AppKit/NSActionCell.h>
+#import <AppKit/NSSavePanel.h>
+#import <AppKit/NSMenu.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSString, NSImage, NSAnimation, NSPathComponentCell, NSURL, NSPopUpButtonCell, NSNotification, NSOpenPanel;
-@protocol NSPathCellDelegate, NSOpenSavePanelDelegate;
+@protocol NSPathCellDelegate;
 
 /* 
     NSPathCell
@@ -50,25 +50,25 @@
 
 
 NS_CLASS_AVAILABLE(10_5, NA)
-@interface NSPathCell : NSActionCell <NSOpenSavePanelDelegate> {
+@interface NSPathCell : NSActionCell <NSMenuItemValidation, NSOpenSavePanelDelegate> {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h	2018-05-28 18:39:30.000000000 -0700
@@ -133,14 +133,11 @@
 @end
 
 
-
 @interface NSPathControl (NSDeprecated)
 
-/* Access to a control's NSCells is deprecated in Mac OS X 10.10.
- */
-- (nullable NSPathComponentCell *)clickedPathComponentCell;  // Please use -[NSPathControl clickedPathItem] instead.
-- (NSArray<NSPathComponentCell *> *)pathComponentCells;                    // Please use -[NSPathControl pathItems] instead.
-- (void)setPathComponentCells:(NSArray<NSPathComponentCell *> *)cells;     // Please use -[NSPathControl setPathItems:] instead.
+- (nullable NSPathComponentCell *)clickedPathComponentCell NS_DEPRECATED_MAC(10_0, 10_14, "Use -clickedPathItem instead");
+- (NSArray<NSPathComponentCell *> *)pathComponentCells NS_DEPRECATED_MAC(10_0, 10_14, "Use -pathItems instead");
+- (void)setPathComponentCells:(NSArray<NSPathComponentCell *> *)cells NS_DEPRECATED_MAC(10_0, 10_14, "Use -setPathItems: instead");
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h	2018-05-28 18:39:30.000000000 -0700
@@ -199,7 +200,7 @@
 APPKIT_EXTERN NSString * const NSPopoverCloseReasonKey NS_AVAILABLE_MAC(10_7);
 
 /* Possible values for NSPopoverCloseReasonKey */
-typedef NSString * NSPopoverCloseReasonValue NS_STRING_ENUM;
+typedef NSString * NSPopoverCloseReasonValue NS_TYPED_ENUM;
 /* the popover is being closed in a standard way */
 APPKIT_EXTERN NSPopoverCloseReasonValue const NSPopoverCloseReasonStandard NS_AVAILABLE_MAC(10_7);
 /* The popover has been closed because it is being detached to a window */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2018-05-28 18:39:30.000000000 -0700
@@ -26,13 +26,13 @@
 /* Valid values for the NSPrintHorizontalPagination and NSPrintVerticalPagination attributes.
 */
 typedef NS_ENUM(NSUInteger, NSPrintingPaginationMode) {
-    NSAutoPagination = 0,
-    NSFitPagination = 1,
-    NSClipPagination = 2
+    NSPrintingPaginationModeAutomatic = 0,
+    NSPrintingPaginationModeFit = 1,
+    NSPrintingPaginationModeClip = 2
 };
 
 
-typedef NSString * NSPrintInfoAttributeKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSPrintInfoAttributeKey NS_TYPED_EXTENSIBLE_ENUM;
 
 /* Keys for page setup attributes that are recognized by NSPrintInfo.
 */
@@ -49,8 +49,8 @@
 APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintBottomMargin; // an NSNumber containing a measurement in floating-point points
 APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintHorizontallyCentered; // an NSNumber containing a boolean value
 APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintVerticallyCentered; // an NSNumber containing a boolean value
-APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintHorizontalPagination; // an NSNumber containing NSAutoPagination, NSFitPagination, or NSClipPagination
-APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintVerticalPagination; // an NSNumber containing NSAutoPagination, NSFitPagination, or NSClipPagination
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintHorizontalPagination; // an NSNumber containing NSPrintingPaginationModeAutomatic, NSPrintingPaginationModeFit, or NSPrintingPaginationModeClip
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintVerticalPagination; // an NSNumber containing NSPrintingPaginationModeAutomatic, NSPrintingPaginationModeFit, or NSPrintingPaginationModeClip
 
 /* Keys for print job attributes that are recognized by NSPrintInfo.
 */
@@ -79,19 +79,19 @@
 
 /* Valid values for the NSPrintJobDisposition attribute.
  */
-typedef NSString * NSPrintJobDispositionValue NS_STRING_ENUM;
+typedef NSString * NSPrintJobDispositionValue NS_TYPED_ENUM;
 APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintSpoolJob;
 APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintPreviewJob;
 APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintSaveJob;
 APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintCancelJob;
 
 
-typedef NSString *NSPrintInfoSettingKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString *NSPrintInfoSettingKey NS_SWIFT_BRIDGED_TYPEDEF;
 
@@ -184,33 +184,31 @@
 
 @interface NSPrintInfo(NSDeprecated)
 
-/* A method that was deprecated in Mac OS 10.2. +[NSPrintInfo setDefaultPrinter:] does nothing.
-*/
-+ (void)setDefaultPrinter:(nullable NSPrinter *)printer NS_DEPRECATED_MAC(10_0, 10_2);
++ (void)setDefaultPrinter:(nullable NSPrinter *)printer NS_DEPRECATED_MAC(10_0, 10_2, "NSPrintInfo's implementation has no effect");
 
-/* A method that was deprecated in Mac OS 10.2. NSPrintInfo's implementation of this method recognizes only a small fixed set of paper names, and does not take the details of any particular printer into account. You should use -[NSPrinter pageSizeForPaper:] instead.
+/* NSPrintInfo's implementation of this method recognizes only a small fixed set of paper names, and does not take the details of any particular printer into account.
 */
-+ (NSSize)sizeForPaperName:(nullable NSPrinterPaperName)name NS_DEPRECATED_MAC(10_0, 10_2);
++ (NSSize)sizeForPaperName:(nullable NSPrinterPaperName)name NS_DEPRECATED_MAC(10_0, 10_2, "Use -[NSPrinter pageSizeForPaper:] instead");
 
 @end
 
-/* Keys for attributes that were deprecated in Mac OS 10.2. NSPrintInfo does not recognizes these attributes. For backward binary compatibility, -[NSPrintInfo setUpPrintOperationDefaultValues] does however set default values for the NSPrintJobFeatures (an empty dictionary) and NSPrintPagesPerSheet (1) attributes.
-*/
-APPKIT_EXTERN NSString * const NSPrintFormName NS_DEPRECATED_MAC(10_0, 10_2);
-APPKIT_EXTERN NSString * const NSPrintJobFeatures NS_DEPRECATED_MAC(10_0, 10_2);
-APPKIT_EXTERN NSString * const NSPrintManualFeed NS_DEPRECATED_MAC(10_0, 10_2);
-APPKIT_EXTERN NSString * const NSPrintPagesPerSheet NS_DEPRECATED_MAC(10_0, 10_2);
-APPKIT_EXTERN NSString * const NSPrintPaperFeed NS_DEPRECATED_MAC(10_0, 10_2);
+APPKIT_EXTERN NSString * const NSPrintFormName NS_DEPRECATED_MAC(10_0, 10_2, "NSPrintInfo does not recognize this attribute");
+APPKIT_EXTERN NSString * const NSPrintJobFeatures NS_DEPRECATED_MAC(10_0, 10_2, "NSPrintInfo does not recognize this attribute. -[NSPrintInfo setUpPrintOperationDefaultValues] sets a default value of an empty dictionary");
+APPKIT_EXTERN NSString * const NSPrintManualFeed NS_DEPRECATED_MAC(10_0, 10_2, "NSPrintInfo does not recognize this attribute");
+APPKIT_EXTERN NSString * const NSPrintPagesPerSheet NS_DEPRECATED_MAC(10_0, 10_2, "NSPrintInfo does not recognize this attribute. -[NSPrintInfo setUpPrintOperationDefaultValues] sets a default value of 1");
+APPKIT_EXTERN NSString * const NSPrintPaperFeed NS_DEPRECATED_MAC(10_0, 10_2, "NSPrintInfo does not recognize this attribute");
 
-/* A key for an attribute that was deprecated in Mac OS 10.6. You can use NSPrintJobSavingURL instead.
-*/
 APPKIT_EXTERN NSString * const NSPrintSavePath NS_DEPRECATED_MAC(10_0, 10_6, "Use NSPrintJobSavingURL instead");
 
-/* An enum NSPrintOrientation values that was deprecated in OS X 10.9. You can use NSPaperOrientation instead.
-*/
 typedef NS_ENUM(NSUInteger, NSPrintingOrientation) {
-    NSPortraitOrientation = 0,
-    NSLandscapeOrientation = 1
-};
+    NSPortraitOrientation NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPaperOrientationPortrait", 10_0, 10_14) = 0,
+    NSLandscapeOrientation NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPaperOrientationLandscape", 10_0, 10_14) = 1
+} NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPaperOrientation", 10_0, 10_14);
+
+/* Deprecated legacy printing pagination mode constants. Prefer to use NSPrintingPaginationMode values instead.
+*/
+static const NSPrintingPaginationMode NSAutoPagination NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPrintingPaginationModeAutomatic", 10_0, API_TO_BE_DEPRECATED) = NSPrintingPaginationModeAutomatic;
+static const NSPrintingPaginationMode NSFitPagination NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPrintingPaginationModeFit", 10_0, API_TO_BE_DEPRECATED) = NSPrintingPaginationModeFit;
+static const NSPrintingPaginationMode NSClipPagination NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPrintingPaginationModeClip", 10_0, API_TO_BE_DEPRECATED) = NSPrintingPaginationModeClip;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h	2018-05-28 18:39:30.000000000 -0700
@@ -138,18 +138,14 @@
 
 @interface NSPrintOperation(NSDeprecated)
 
-/* Methods that were deprecated in Mac OS 10.5. You can merely get the NSPrintPanel of the operation and invoke these methods on the result instead of invoking them on the operation. In Mac OS 10.5 -setAccessoryView:/-accessoryView are deprecated in NSPageLayout and NSPrintPanel too. You should consider using those class' support for NSViewControllers instead.
-*/
-- (void)setAccessoryView:(nullable NSView *)view NS_DEPRECATED_MAC(10_0, 10_5);
-- (nullable NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5);
+- (void)setAccessoryView:(nullable NSView *)view NS_DEPRECATED_MAC(10_0, 10_5, "Use -[NSPrintPanel addAccessoryController:] and -[NSPrintPanel removeAccessoryController:] instead");
+- (nullable NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5, "Use -[NSPrintPanel accessoryControllers] instead");
 
 - (void)setJobStyleHint:(nullable NSString *)hint NS_DEPRECATED_MAC(10_2, 10_5);
 - (nullable NSString *)jobStyleHint NS_DEPRECATED_MAC(10_2, 10_5);
 
-/* Methods that were deprecated in Mac OS 10.4. Use the new -setShowsPrintPanel:/-showsPrintPanel and -setShowsProgressPanel:/-showsProgressPanel methods instead.
-*/
-- (void)setShowPanels:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_4);
-- (BOOL)showPanels NS_DEPRECATED_MAC(10_0, 10_4);
+- (void)setShowPanels:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_4, "Use -setShowsPrintPanel: and -setShowsProgressPanel: instead");
+- (BOOL)showPanels NS_DEPRECATED_MAC(10_0, 10_4, "Use -showsPrintPanel and -showsProgressPanel instead");
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -44,14 +44,14 @@
 
 /* Valid values for passing into -[NSPrintPanel setJobStyleHint:].
 */
-typedef NSString * NSPrintPanelJobStyleHint NS_STRING_ENUM;
+typedef NSString * NSPrintPanelJobStyleHint NS_TYPED_ENUM;
 APPKIT_EXTERN NSPrintPanelJobStyleHint const NSPrintPhotoJobStyleHint;
 APPKIT_EXTERN NSPrintPanelJobStyleHint const NSPrintAllPresetsJobStyleHint NS_AVAILABLE_MAC(10_6);
 APPKIT_EXTERN NSPrintPanelJobStyleHint const NSPrintNoPresetsJobStyleHint NS_AVAILABLE_MAC(10_6);
 
 /* The keys of the entries that must be in the dictionaries returned by NSPrintPanelAccessorizing's -localizedSummaryItems method.
 */
-typedef NSString * NSPrintPanelAccessorySummaryKey NS_STRING_ENUM;
+typedef NSString * NSPrintPanelAccessorySummaryKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSPrintPanelAccessorySummaryKey const NSPrintPanelAccessorySummaryItemNameKey NS_AVAILABLE_MAC(10_5);
 APPKIT_EXTERN NSPrintPanelAccessorySummaryKey const NSPrintPanelAccessorySummaryItemDescriptionKey NS_AVAILABLE_MAC(10_5);
 
@@ -143,13 +141,9 @@
 
 @interface NSPrintPanel(NSDeprecated)
 
-/* Methods that were deprecated in Mac OS 10.5. -setAccessoryView: replaces all of the accessory controllers that have been added so far by -addAccessoryController:. -accessoryView merely returns the view of the first accessory controller, or nil.
-*/
-- (void)setAccessoryView:(nullable NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5);
-- (nullable NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5);
+- (void)setAccessoryView:(nullable NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5, "Use -addAccessoryController instead");
+- (nullable NSView *)accessoryView NS_DEPRECATED_MAC(10_0, 10_5,  "Use -accessoryControllers instead. For compatibility this returns the view of the first accessory controller, or nil");
 
-/* Methods that were also deprecated in Mac OS 10.5.
-*/
 - (void)updateFromPrintInfo NS_DEPRECATED_MAC(10_0, 10_5);
 - (void)finalWritePrintInfo NS_DEPRECATED_MAC(10_0, 10_5);
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2018-05-28 18:39:30.000000000 -0700
@@ -23,21 +23,19 @@
     NSPrinterTableError = 2
 };
 
-typedef NSString * NSPrinterTypeName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSPrinterPaperName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSPrinterTypeName NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSPrinterPaperName NS_TYPED_EXTENSIBLE_ENUM;
 
@@ -82,11 +80,11 @@
 @interface NSPrinter(NSDeprecated)
 
 
-/* Deprecated in OS X 10.9. PMPrinter API should be used instead. Return the status of the named table in the printer's PostScript Printer Description (PPD) if the PPD is available. NSPrinterTableNotFound is returned for every table name if no PPD is available.
+/* PMPrinter API should be used instead. Return the status of the named table in the printer's PostScript Printer Description (PPD) if the PPD is available. NSPrinterTableNotFound is returned for every table name if no PPD is available.
  */
 - (NSPrinterTableStatus)statusForTable:(NSString *)tableName NS_DEPRECATED_MAC(10_0, 10_9);
 
-/* Deprecated in OS X 10.9. PMPrinter API should be used instead. Methods for accessing the information in the printer's PPD. If no PPD is available for the printer, values such as NO, 0, NSZeroRect, NSZeroSize, and nil are returned.
+/* PMPrinter API should be used instead. Methods for accessing the information in the printer's PPD. If no PPD is available for the printer, values such as NO, 0, NSZeroRect, NSZeroSize, and nil are returned.
  */
 - (BOOL)isKey:(nullable NSString *)key inTable:(NSString *)table NS_DEPRECATED_MAC(10_0, 10_9);
 - (BOOL)booleanForKey:(nullable NSString *)key inTable:(NSString *)table NS_DEPRECATED_MAC(10_0, 10_9);
@@ -98,18 +96,18 @@
 - (nullable NSArray *)stringListForKey:(nullable NSString *)key inTable:(NSString *)table NS_DEPRECATED_MAC(10_0, 10_9);
 
 
-/* A method that was deprecated in Mac OS 10.2. -[NSPrinter imageRectForPaper:] will attempt to determine and return the bounds of the imageable area for a particular paper name, but querying such information by paper name alone is not reliable. Use -[NSPrintInfo imageablePageBounds], which was introduced in Mac OS 10.2, instead.
+/* -[NSPrinter imageRectForPaper:] will attempt to determine and return the bounds of the imageable area for a particular paper name, but querying such information by paper name alone is not reliable. Use -[NSPrintInfo imageablePageBounds], which was introduced in Mac OS 10.2, instead.
 */
 - (NSRect)imageRectForPaper:(nullable NSString *)paperName NS_DEPRECATED_MAC(10_0, 10_2);
 
-/* Methods that were deprecated in Mac OS 10.2. NSPrinter's implementations of these methods return values that are not reliable or meaningful for some printers.
+/* NSPrinter's implementations of these methods return values that are not reliable or meaningful for some printers.
 */
 - (BOOL)acceptsBinary NS_DEPRECATED_MAC(10_0, 10_2);
 - (BOOL)isColor NS_DEPRECATED_MAC(10_0, 10_2);
 - (BOOL)isFontAvailable:(nullable NSString *)faceName NS_DEPRECATED_MAC(10_0, 10_2);
 - (BOOL)isOutputStackInReverseOrder NS_DEPRECATED_MAC(10_0, 10_2);
 
-/* Methods that were deprecated in Mac OS 10.2. NSPrinter's implementation of each of these methods returns nil.
+/* NSPrinter's implementation of each of these methods returns nil.
 */
 + (nullable NSPrinter *)printerWithName:(NSString *)name domain:(nullable NSString *)domain includeUnavailable:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_2);
 - (NSString *)domain NS_DEPRECATED_MAC(10_0, 10_2);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2018-05-28 18:39:30.000000000 -0700
@@ -83,7 +79,7 @@
 
 @property NSProgressIndicatorStyle style;
 
-/* For the spinning style, it will size the spinning arrows to their default size. For the bar style, the height will be set to the recommended height.
+/* For the spinning style, it will size the view to its default size.  For the bar style, the height will be set to the recommended height.
  */
 - (void)sizeToFit;
 
@@ -93,19 +89,19 @@
 
 #pragma mark Deprecated declarations
 
-/* These constants do not accurately represent the geometry of NSProgressIndicator.  Use `controlSize` and `sizeToFit` instead.  These declarations will be formally marked deprecated in a future release.
+/* These constants do not accurately represent the geometry of NSProgressIndicator.  Use `controlSize` and `sizeToFit` instead.
  */
 typedef NS_ENUM(NSUInteger, NSProgressIndicatorThickness) {
     NSProgressIndicatorPreferredThickness      = 14,
     NSProgressIndicatorPreferredSmallThickness = 10,
     NSProgressIndicatorPreferredLargeThickness = 18,
     NSProgressIndicatorPreferredAquaThickness  = 12
-};
+} NS_DEPRECATED_MAC(10_0, 10_14);
 
-/* These declarations will be formally marked deprecated in a future release.
+/* Please instead use the more modern versions of these constants.
  */
-static const NSProgressIndicatorStyle NSProgressIndicatorBarStyle = NSProgressIndicatorStyleBar;
-static const NSProgressIndicatorStyle NSProgressIndicatorSpinningStyle = NSProgressIndicatorStyleSpinning;
+static const NSProgressIndicatorStyle NSProgressIndicatorBarStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSProgressIndicatorStyleBar", 10_2, 10_14) = NSProgressIndicatorStyleBar;
+static const NSProgressIndicatorStyle NSProgressIndicatorSpinningStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSProgressIndicatorStyleSpinning", 10_2, 10_14) = NSProgressIndicatorStyleSpinning;
 
 @interface NSProgressIndicator (NSProgressIndicatorDeprecated)
 - (NSTimeInterval)animationDelay NS_DEPRECATED_MAC(10_0, 10_6);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h	2018-05-28 18:39:30.000000000 -0700
@@ -108,9 +108,10 @@
 - (nullable id)supplementalTargetForAction:(SEL)action sender:(nullable id)sender NS_AVAILABLE_MAC(10_7);
 @end
 
-@interface NSResponder (NSStandardKeyBindingMethods)
-
-// This category contains a large number of methods intended for use as key binding commands.  NSResponder does not implement any of them.  NSTextView implements a certain subset of them (see the NSTextView.h header).  Your responder subclasses can implement any that make sense.  You can make up your own as well, but you should use these if the concepts map.  If your view is key and uses key binding and the user types a key sequence which is bound to a command which is not implemented in your class, it is OK, nothing will happen by default.
+/* This protocol contains a large number of methods intended for use as key binding commands.  NSResponder does not implement any of them.  NSTextView implements a certain subset of them (see the NSTextView.h header).  Your responder subclasses can implement any that make sense.  You can make up your own as well, but you should use these if the concepts map.  If your view is key and uses key binding and the user types a key sequence which is bound to a command which is not implemented in your class, it is OK, nothing will happen by default.
+*/
+@protocol NSStandardKeyBindingResponding <NSObject>
+@optional
 
 /************************* Key binding entry-points *************************/
 
@@ -259,6 +260,9 @@
 
 @end
 
+@interface NSResponder (NSStandardKeyBindingMethods) <NSStandardKeyBindingResponding>
+@end
+
 @interface NSResponder(NSUndoSupport)
 @property (nullable, readonly, strong) NSUndoManager *undoManager;
 @end
@@ -335,9 +339,7 @@
 
 @interface NSResponder(NSDeprecated)
 
-/* This method is deprecated in 10.8 and higher. Historically it has always returned NO and not done anything on MacOS.
- */
-- (BOOL)performMnemonic:(NSString *)string NS_DEPRECATED_MAC(10_0, 10_8);
+- (BOOL)performMnemonic:(NSString *)string NS_DEPRECATED_MAC(10_0, 10_8, "This has always returned NO and had no effect on macOS");
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h	2018-05-28 18:39:30.000000000 -0700
@@ -42,7 +42,7 @@
 @protocol NSRuleEditorDelegate;
 
 /* The following strings are to be used as keys to the dictionary returned from the optional method ruleEditor: predicatePartsForCriterion: withDisplayValue: inRow: .  In order to construct a valid predicate, the union of the dictionaries for each item in the row must contain the required parts as described below: */
-typedef NSString * NSRuleEditorPredicatePartKey NS_STRING_ENUM;
+typedef NSString * NSRuleEditorPredicatePartKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateLeftExpression; /* The value of this key should be an NSExpression representing the left expression in the predicate; this value is required for a non-nil comparison predicate */
 APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateRightExpression; /* The value of this key should be an NSExpression representing the right expression in the predicate; this value is required for a non-nil comparison predicate */
 APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateComparisonModifier; /* NSNumber representing the NSComparisonPredicateModifier of the predicate; this value is optional and, if not specified, NSDirectPredicateModifier is assumed */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2018-05-28 18:39:30.000000000 -0700
@@ -17,7 +17,7 @@
     NSVerticalRuler
 };
 
-typedef NSString * NSRulerViewUnitName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSRulerViewUnitName NS_TYPED_EXTENSIBLE_ENUM;
 APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitInches NS_AVAILABLE_MAC(10_13);
 APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitCentimeters NS_AVAILABLE_MAC(10_13);
 APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitPoints NS_AVAILABLE_MAC(10_13);
@@ -66,12 +65,11 @@
 /**************************** Basic setup ****************************/
 
 @property (nullable, weak) NSScrollView *scrollView;
-    // A ruler uses its scrollView to finds it's document view to see whether it should be flipped.  The set method is generally called only by the scroll view itself.  You should not have to set this.
+    // A ruler uses its scrollView to finds its document view to see whether it should be flipped.  The set method is generally called only by the scroll view itself.  You should not have to set this.
 
 @property NSRulerOrientation orientation;
     // Either NSHorizontalRuler or NSVerticalRuler.  The set method is generally called by the ruler's scroll view.  You should not have to set this.
 
-
 /**************************** Ruler geometry ****************************/
 
 @property (readonly) CGFloat baselineLocation;
@@ -81,7 +79,7 @@
     // The required height for a horizontal ruler or the required width for a vertical ruler.  Used by the scrollview when tiling.  The value is based on the sizes of the various areas of the ruler, some of which can be set below.
 
 @property CGFloat ruleThickness;
-    // The rule size is the height of the area used to draw the ruler hash-marks in a horizontal ruler or the width of that area in a vertical ruler.  This value will be interpretted in the coordinate system of the ruler's superview (like the ruler's frame).
+    // The rule size is the height of the area used to draw the ruler hash marks in a horizontal ruler or the width of that area in a vertical ruler.  This value will be interpretted in the coordinate system of the ruler's superview (like the ruler's frame).
 
 @property CGFloat reservedThicknessForMarkers;
     // This indicates to the ruler how much room it should leave for objects which sit above or to the left of the rule (such as tab stops, margins, etc...).  Default is 15.0.  If you expect that no view in your document view will ever put objects on the ruler, you can set this to 0.0.  If objects are ever set on the ruler, and not enough space was reserved for them, the ruler grows itself and retiles the scroll view.
@@ -95,7 +93,7 @@
     // The units of the ruler start out with the user's preferred measurement.  They can be changed if desired.  The units set must be registered with the ruler factory.  By default Inches, Centimeters, Picas, and Points are supported.
 
 @property CGFloat originOffset;
-    // How far to offset the ruler's zero hashmark (and label) from the document view's bounds origin.
+    // How far to offset the ruler's zero hash mark (and label) from the document view's bounds origin.
 
 /**************************** Client view setup ****************************/
 
@@ -113,7 +111,7 @@
     // A rulers accessory view is drawn below or to the right of the rule.  It can contain arbitrary controls.
 
 - (void)moveRulerlineFromLocation:(CGFloat)oldLocation toLocation:(CGFloat)newLocation;
-// This method can be used to draw temporary lines in the rule.  NSRulerMarkers use this during dragging to draw the part of the line they draw from themselves across the scroll views contents which appears in the rule area.  You can use this method to draw ticks in the ruler (for example) to show the position or extent of an object while it is being dragged in the document.  oldLocation is the last position that the line was at or -1.0 if this is the first time it is being drawn.  newLocation is where the line should be or -1.0 if you are just trying to get an old line erased. 
+    // This method can be used to draw temporary lines in the rule.  NSRulerMarkers use this during dragging to draw the part of the line they draw from themselves across the scroll views contents which appears in the rule area.  You can use this method to draw ticks in the ruler (for example) to show the position or extent of an object while it is being dragged in the document.  oldLocation is the last position that the line was at or -1.0 if this is the first time it is being drawn.  newLocation is where the line should be or -1.0 if you are just trying to get an old line erased. 
 
 /*********************** Drawing and hash invalidation ***********************/
 
@@ -121,7 +119,7 @@
     // Forces recalculation of the hash mark dictionary next time any display is done.  You should not generally have to call this method.
 
 - (void)drawHashMarksAndLabelsInRect:(NSRect)rect;
-    // You should never need to call this, but you might want to override it.  This method is called by -drawRect: to draw the actual hash-marks and labels on the ruler.  If you want to do custom hash-marks and labels you should first look at doing it with a delegate.  You can do whatever kind of custom hash-marks you want through delegation as long as the hash-marks and labels are evenly spaced.  But if you need to do hash-marks or labels that are not evenly spaced you will need to override this.
+    // You should never need to call this, but you might want to override it.  This method is called by -drawRect: to draw the actual hash marks and labels on the ruler.
 
 - (void)drawMarkersInRect:(NSRect)rect;
     // You should never need to call this, but you might want to override it.  This method is called by -drawRect: to draw the ruler objects on the ruler.  If you want to do something different you can override this.
@@ -166,9 +164,10 @@
 - (void)rulerView:(NSRulerView *)ruler willSetClientView:(NSView *)newClient;
     // This is sent to the existing client before it is replaced by the new client.  The existing client can catch this to clean up any cached state it keeps while it is the client of a ruler.
 
-// This additional mapping allows mapping between location and point for clients with rotated coordinate system (e.g. vertical text view)
 - (CGFloat)rulerView:(NSRulerView *)ruler locationForPoint:(NSPoint)point NS_AVAILABLE_MAC(10_7);
 - (NSPoint)rulerView:(NSRulerView *)ruler pointForLocation:(CGFloat)point NS_AVAILABLE_MAC(10_7);
+    // This additional mapping allows mapping between location and point for clients with rotated coordinate system (e.g., vertical text view).
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -260,51 +259,23 @@
 
 @interface NSObject(NSSavePanelDelegateDeprecated)
 
-/* This method is deprecated in 10.6, and will be formally deprecated in a future release. Use panel:validateURL:error: instead. If both methods are implemented, the URL version will be called.
-*/
 - (BOOL)panel:(id)sender isValidFilename:(NSString *)filename NS_DEPRECATED_MAC(10_0, 10_6, "Use -panel:validateURL:error: instead");
-
-/* This method is deprecated in 10.6, and will be formally deprecated in a future release. Use panel:didChangeToDirectoryURL: instead.
-*/
 - (void)panel:(id)sender directoryDidChange:(NSString *)path NS_DEPRECATED_MAC(10_3, 10_6, "Use -panel:didChangeToDirectoryURL: instead");
-
-/* This method is deprecated in 10.6, and will be formally deprecated in a future release. This method should not be used anymore to control sort ordering.
-*/
-- (NSComparisonResult)panel:(id)sender compareFilename:(NSString *)name1 with:(NSString *)name2 caseSensitive:(BOOL)caseSensitive NS_DEPRECATED_MAC(10_0, 10_6);
-
-/* This method is deprecated in 10.6, and will be formally deprecated in a future release. Use panel:shouldEnableURL:  instead
-*/
+- (NSComparisonResult)panel:(id)sender compareFilename:(NSString *)name1 with:(NSString *)name2 caseSensitive:(BOOL)caseSensitive NS_DEPRECATED_MAC(10_0, 10_6, "Filenames in the save panel should not have a custom sort. This method is never called on 10.14, and rarely called after 10.6");
 - (BOOL)panel:(id)sender shouldShowFilename:(NSString *)filename NS_DEPRECATED_MAC(10_0, 10_6, "Use -panel:shouldEnableURL: instead");
 
 @end
 
 @interface NSSavePanel(NSDeprecated)
 
-/* Use -URL instead.
-*/
-- (NSString *)filename NS_DEPRECATED_MAC(10_0, 10_6);
-
-/* Use directoryURL/setDirectoryURL: instead.
-*/
-- (NSString *)directory NS_DEPRECATED_MAC(10_0, 10_6);
-- (void)setDirectory:(nullable NSString *)path NS_DEPRECATED_MAC(10_0, 10_6);
-
-/* Use allowedFileTypes/setAllowedFileTypes: instead. If no extension is given by the user, the first item in the allowedFileTypes will be used as the extension for the save panel.
-*/
-- (nullable NSString *)requiredFileType NS_DEPRECATED_MAC(10_0, 10_6);
-- (void)setRequiredFileType:(nullable NSString *)type NS_DEPRECATED_MAC(10_0, 10_6);
-
-/* Use beginSheetModalForWindow:completionHandler: instead. The following parameters are replaced by properties: 'path' is replaced by 'directoryURL' and 'name' by 'nameFieldStringValue'. 'delegate/didEndSelector/contextInfo' is replaced by the 'completionHandler'.
-*/
-- (void)beginSheetForDirectory:(NSString *)path file:(nullable NSString *)name modalForWindow:(nullable NSWindow *)docWindow modalDelegate:(nullable id)delegate didEndSelector:(nullable SEL)didEndSelector contextInfo:(nullable void *)contextInfo NS_DEPRECATED_MAC(10_0, 10_6);
-
-/* Use -runModal after setting up desired properties. The following parameters are replaced by properties: 'path' is replaced by 'directoryURL' and 'name' by 'nameFieldStringValue'.
-*/
-- (NSInteger)runModalForDirectory:(nullable NSString *)path file:(nullable NSString *)name NS_DEPRECATED_MAC(10_0, 10_6);
-
-/* Deprecated in 10.3. -[NSSavePanel selectText:] does nothing.
-*/
-- (IBAction)selectText:(nullable id)sender NS_DEPRECATED_MAC(10_0, 10_3);
+- (NSString *)filename NS_DEPRECATED_MAC(10_0, 10_6, "Use -URL instead");
+- (NSString *)directory NS_DEPRECATED_MAC(10_0, 10_6, "Use -directoryURL instead");
+- (void)setDirectory:(nullable NSString *)path NS_DEPRECATED_MAC(10_0, 10_6, "Use -setDirectoryURL: instead");
+- (nullable NSString *)requiredFileType NS_DEPRECATED_MAC(10_0, 10_6, "Use -allowedFileTypes instead");
+- (void)setRequiredFileType:(nullable NSString *)type NS_DEPRECATED_MAC(10_0, 10_6, "Use -setAllowedFileTypes: instead");
+- (void)beginSheetForDirectory:(NSString *)path file:(nullable NSString *)name modalForWindow:(nullable NSWindow *)docWindow modalDelegate:(nullable id)delegate didEndSelector:(nullable SEL)didEndSelector contextInfo:(nullable void *)contextInfo NS_DEPRECATED_MAC(10_0, 10_6, "Use beginSheetModalForWindow:completionHandler: instead. The following parameters are replaced by properties: 'path' is replaced by 'directoryURL' and 'name' by 'nameFieldStringValue'.");
+- (NSInteger)runModalForDirectory:(nullable NSString *)path file:(nullable NSString *)name NS_DEPRECATED_MAC(10_0, 10_6, "Use -runModal instead. The following parameters are replaced by properties: 'path' is replaced by 'directoryURL' and 'name' by 'nameFieldStringValue'.");
+- (IBAction)selectText:(nullable id)sender NS_DEPRECATED_MAC(10_0, 10_3, "Default implementation does nothing.");
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h	2018-05-28 18:39:31.000000000 -0700
@@ -8,19 +8,11 @@
 #import <AppKit/NSControl.h>
 #import <AppKit/NSCell.h>
 
-/* deprecated in 10.7; this enum is no longer needed */
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_ENUM(NSUInteger, NSScrollArrowPosition) {
-    NSScrollerArrowsMaxEnd		= 0,	/* previously deprecated */
-    NSScrollerArrowsMinEnd		= 1,	/* previously deprecated */
-    NSScrollerArrowsDefaultSetting	= 0,
-    NSScrollerArrowsNone	       	= 2
-};
-
 typedef NS_ENUM(NSUInteger, NSUsableScrollerParts) {
     NSNoScrollerParts			= 0,
-    NSOnlyScrollerArrows		= 1,    /* deprecated in 10.7 */
+    NSOnlyScrollerArrows NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 1,
     NSAllScrollerParts			= 2
 };
 
@@ -29,17 +21,11 @@
     NSScrollerDecrementPage		= 1,
     NSScrollerKnob			= 2,
     NSScrollerIncrementPage		= 3,
-    NSScrollerDecrementLine    		= 4,    /* deprecated in 10.7 */
-    NSScrollerIncrementLine	 	= 5,    /* deprecated in 10.7 */
+    NSScrollerDecrementLine NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 4,
+    NSScrollerIncrementLine NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 5,
     NSScrollerKnobSlot			= 6
 };
 
-/* deprecated in 10.7; this enum is no longer needed */
-typedef NS_ENUM(NSUInteger, NSScrollerArrow) {
-    NSScrollerIncrementArrow		= 0,
-    NSScrollerDecrementArrow		= 1
-};
-
 typedef NS_ENUM(NSInteger, NSScrollerStyle) {
     NSScrollerStyleLegacy       = 0,
     NSScrollerStyleOverlay      = 1
@@ -113,14 +99,6 @@
 */
 + (CGFloat)scrollerWidthForControlSize:(NSControlSize)controlSize scrollerStyle:(NSScrollerStyle)scrollerStyle NS_AVAILABLE_MAC(10_7);
 
-/* Returns the with for scrollers of the receiving class, given the specified controlSize and assuming a scrollerStyle of NSScrollerStyleLegacy.  This method should be considered deprecated; use +scrollerWidthForControlSize:scrollerStyle: instead.
-*/
-+ (CGFloat)scrollerWidthForControlSize:(NSControlSize)controlSize NS_DEPRECATED_MAC(10_0, 10_7, "Use +scrollerWidthForControlSize:scrollerStyle: instead");
-
-/* Returns the width for scrollers of the receiving class, assuming a controlSize NSRegularControlSize, and a scrollerStyle of NSScrollerStyleLegacy.  This method should be considered deprecated; use +scrollerWidthForControlSize:scrollerStyle: instead.
-*/
-+ (CGFloat)scrollerWidth NS_DEPRECATED_MAC(10_0, 10_7, "Use +scrollerWidthForControlSize:scrollerStyle: instead");
-
 /* Returns the style of scrollers that applications should use wherever possible.  This value is determined by the Appearance preference panel's "Show scroll bars" setting for the current user, and -- when the user's prefernce is set to "Automatically based on input device" -- by the set of built-in and connected pointing devices and the user's scroll capability preference settings for them.  The preferredScrollerStyle will therefore change over time, and applications should be prepared to adapt their user interfaces to the new scroller style if needed.  In most cases, the updating is automatic: When the preferredScrollerStyle changes, AppKit notifies all NSScrollView instances, sending -setScrollerStyle: to each with the new style, which causees each NSScrollView to automatically re-tile (update its layout) to adapt to the new scroller style.  Some NSScrollView instances may refuse the new scroller style setting if they cannot accommodate it for compatibility reasons (presence of accessory views or legacy scroller subclasses prevent use of Overlay scrollers), but most instances will switch to the specified new preferredScrollerStyle.  Clients that wish to be notified of changes to +preferredScrollerStyle's return value can subscribe to NSPreferredScrollerStyleDidChangeNotification (declared below).
 */
 @property (class, readonly) NSScrollerStyle preferredScrollerStyle NS_AVAILABLE_MAC(10_7);
@@ -133,34 +111,60 @@
 */
 @property NSScrollerKnobStyle knobStyle NS_AVAILABLE_MAC(10_7);
 
-- (void)drawParts NS_DEPRECATED_MAC(10_0, 10_7);                    // not invoked on any OS X version
 - (NSRect)rectForPart:(NSScrollerPart)partCode;
 - (void)checkSpaceForParts;
 @property (readonly) NSUsableScrollerParts usableParts;
-@property NSScrollArrowPosition arrowsPosition;                            // has no effect on 10.7
-@property NSControlTint controlTint;                                       // has no effect on 10.7
 @property NSControlSize controlSize;
-- (void)drawArrow:(NSScrollerArrow)whichArrow highlight:(BOOL)flag; // normally not invoked on 10.7, because -rectForPart: is empty for NSScrollerDecrementLine and NSScrollerIncrementLine
 - (void)drawKnob;
 - (void)drawKnobSlotInRect:(NSRect)slotRect highlight:(BOOL)flag;
-- (void)highlight:(BOOL)flag;                                       // has no effect on 10.7
 - (NSScrollerPart)testPart:(NSPoint)point;
 - (void)trackKnob:(NSEvent *)event;
-- (void)trackScrollButtons:(NSEvent *)event;                     // not invoked on 10.7
 @property (readonly) NSScrollerPart hitPart;
 @property CGFloat knobProportion;
 - (void)setKnobProportion:(CGFloat)proportion NS_AVAILABLE_MAC(10_5);
 
 @end
 
+/* Posted when the preferred scroller style changes.  The notification object is private; disregard it.  Consult NSScroller's +preferredScrollerStyle method when this notification is received, or thereafter, to determine the new scroller style to use.
+ */
+APPKIT_EXTERN NSNotificationName const NSPreferredScrollerStyleDidChangeNotification NS_AVAILABLE_MAC(10_7);
+
+
+/* Deprecated API */
+
+typedef NS_ENUM(NSUInteger, NSScrollArrowPosition) {
+    NSScrollerArrowsMaxEnd        = 0,    /* previously deprecated */
+    NSScrollerArrowsMinEnd        = 1,    /* previously deprecated */
+    NSScrollerArrowsDefaultSetting    = 0,
+    NSScrollerArrowsNone               = 2
+} NS_DEPRECATED_MAC(10_0, 10_14);
+
+typedef NS_ENUM(NSUInteger, NSScrollerArrow) {
+    NSScrollerIncrementArrow        = 0,
+    NSScrollerDecrementArrow        = 1
+} NS_DEPRECATED_MAC(10_0, 10_14);
+
 @interface NSScroller(NSDeprecated)
-/* A method that was deprecated in Mac OS 10.5. To maintain binary compatibility, AppKit will continue to invoke overrides of this method. Code that targets Mac OS 10.5 and later should use -setDoubleValue: and -setKnobProportion: instead, and eliminate any overrides of -setFloatValue:knobProportion:. Code that needs to remain compatible with Mac OS 10.4 and earlier should continue to use -setFloatValue:knobProportion:. 
+
+/* Returns the with for scrollers of the receiving class, given the specified controlSize and assuming a scrollerStyle of NSScrollerStyleLegacy.
+ */
++ (CGFloat)scrollerWidthForControlSize:(NSControlSize)controlSize NS_DEPRECATED_MAC(10_0, 10_7, "Use +scrollerWidthForControlSize:scrollerStyle: instead");
+
+/* Returns the width for scrollers of the receiving class, assuming a controlSize NSRegularControlSize, and a scrollerStyle of NSScrollerStyleLegacy.
+ */
++ (CGFloat)scrollerWidth NS_DEPRECATED_MAC(10_0, 10_7, "Use +scrollerWidthForControlSize:scrollerStyle: instead");
+
+/* To maintain binary compatibility, AppKit will continue to invoke overrides of this method. Code that targets Mac OS 10.5 and later should use -setDoubleValue: and -setKnobProportion: instead, and eliminate any overrides of -setFloatValue:knobProportion:. Code that needs to remain compatible with Mac OS 10.4 and earlier should continue to use -setFloatValue:knobProportion:.
 */
 - (void)setFloatValue:(float)value knobProportion:(CGFloat)proportion NS_DEPRECATED_MAC(10_0, 10_5);
-@end
 
-/* Posted when the preferred scroller style changes.  The notification object is private; disregard it.  Consult NSScroller's +preferredScrollerStyle method when this notification is received, or thereafter, to determine the new scroller style to use.
-*/
-APPKIT_EXTERN NSNotificationName const NSPreferredScrollerStyleDidChangeNotification NS_AVAILABLE_MAC(10_7);
+@property NSScrollArrowPosition arrowsPosition NS_DEPRECATED_MAC(10_0, 10_14, "Has had no effect since 10.7");
+@property NSControlTint controlTint NS_DEPRECATED_MAC(10_0, 10_14, "Has had no effect since 10.7");
+- (void)highlight:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_14, "Has had no effect since 10.7");
+- (void)trackScrollButtons:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_14, "Not invoked since 10.7");
+- (void)drawParts NS_DEPRECATED_MAC(10_0, 10_7, "Not invoked on any macOS version");
+- (void)drawArrow:(NSScrollerArrow)whichArrow highlight:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_14,"Scrollers don't have arrows as of 10.7");
+
+@end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h	2018-05-28 18:39:31.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSSearchFieldRecentsAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSSearchFieldRecentsAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSSearchField;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h	2018-05-28 18:39:31.000000000 -0700
@@ -8,7 +8,7 @@
 #import <AppKit/NSTextField.h>
 #import <AppKit/NSTextFieldCell.h>
 
-@interface NSSecureTextField : NSTextField {
+@interface NSSecureTextField : NSTextField <NSViewToolTipOwner> {
 /*All instance variables are private*/
 }
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2018-05-28 18:39:31.000000000 -0700
@@ -21,7 +21,7 @@
 /* NSSharing can be used to share items to different kinds of local and remote services. Items are objects which respond to the NSPasteboardWriting protocol, like NSURL, NSImage or NSString. If an NSURL is a file URL (point to a video for example), then the content of the file will be shared. If the URL is remote, then the URL itself will be shared. 
  */
 
-typedef NSString * NSSharingServiceName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSSharingServiceName NS_TYPED_EXTENSIBLE_ENUM;
 
 /* built-in sharing services
  */

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h	2018-05-28 18:39:31.000000000 -0700
@@ -82,22 +82,20 @@
  */
 + (instancetype)sliderWithValue:(double)value minValue:(double)minValue maxValue:(double)maxValue target:(nullable id)target action:(nullable SEL)action NS_AVAILABLE_MAC(10_12);
 
-
 @end
 
 @interface NSSlider (NSSliderDeprecated)
-/* These methods have never done anything, and are formally deprecated as of 10.9*/
-- (void)setTitleCell:(null_unspecified NSCell *)cell NS_DEPRECATED_MAC(10_0, 10_9);
-- (null_unspecified id)titleCell NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setTitleColor:(null_unspecified NSColor *)newColor NS_DEPRECATED_MAC(10_0, 10_9);
-- (null_unspecified NSColor *)titleColor NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setTitleFont:(null_unspecified NSFont *)fontObj NS_DEPRECATED_MAC(10_0, 10_9);
-- (null_unspecified NSFont *)titleFont NS_DEPRECATED_MAC(10_0, 10_9);
-- (null_unspecified NSString *)title NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setTitle:(null_unspecified NSString *)string NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setKnobThickness:(CGFloat)thickness NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setImage:(null_unspecified NSImage *)backgroundImage NS_DEPRECATED_MAC(10_0, 10_9);
-- (null_unspecified NSImage *)image NS_DEPRECATED_MAC(10_0, 10_9);
+- (void)setTitleCell:(null_unspecified NSCell *)cell NS_DEPRECATED_MAC(10_0, 10_9, "-setTitleCell: had no effect since 10.0");
+- (null_unspecified id)titleCell NS_DEPRECATED_MAC(10_0, 10_9, "-titleCell has returned nil since 10.0");
+- (void)setTitleColor:(null_unspecified NSColor *)newColor NS_DEPRECATED_MAC(10_0, 10_9, "-setTitleColor: had no effect since 10.0");
+- (null_unspecified NSColor *)titleColor NS_DEPRECATED_MAC(10_0, 10_9, "-titleColor has returned nil since 10.0");
+- (void)setTitleFont:(null_unspecified NSFont *)fontObj NS_DEPRECATED_MAC(10_0, 10_9, "-setTitleFont: had no effect since 10.0");
+- (null_unspecified NSFont *)titleFont NS_DEPRECATED_MAC(10_0, 10_9, "-titleFont has returned nil since 10.0");
+- (null_unspecified NSString *)title NS_DEPRECATED_MAC(10_0, 10_9, "-title has returned nil since 10.0");
+- (void)setTitle:(null_unspecified NSString *)string NS_DEPRECATED_MAC(10_0, 10_9, "-setTitle: had no effect since 10.0");
+- (void)setKnobThickness:(CGFloat)thickness NS_DEPRECATED_MAC(10_0, 10_9, "-knobThickness has returned 0 since 10.0");
+- (void)setImage:(null_unspecified NSImage *)backgroundImage NS_DEPRECATED_MAC(10_0, 10_9, "-setImage: had no effect since 10.0");
+- (null_unspecified NSImage *)image NS_DEPRECATED_MAC(10_0, 10_9, "-image has returned nil since 10.0");
 @end
 
 NS_ASSUME_NONNULL_END

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h	2018-05-28 18:39:31.000000000 -0700
@@ -109,23 +109,24 @@
 
 @end
 
-/* These methods have never done anything, and are formally deprecated as of 10.9 */
 @interface NSSliderCell (NSDeprecated)
-- (void)setTitleColor:(NSColor *)newColor NS_DEPRECATED_MAC(10_0, 10_9);
-- (NSColor *)titleColor NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setTitleFont:(NSFont *)fontObj NS_DEPRECATED_MAC(10_0, 10_9);
-- (NSFont *)titleFont NS_DEPRECATED_MAC(10_0, 10_9);
-- (NSString *)title NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setTitle:(NSString *)string NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setTitleCell:(NSCell *)cell NS_DEPRECATED_MAC(10_0, 10_9);
-- (id)titleCell NS_DEPRECATED_MAC(10_0, 10_9);
-- (void)setKnobThickness:(CGFloat)thickness NS_DEPRECATED_MAC(10_0, 10_9);
+- (void)setTitleCell:(null_unspecified NSCell *)cell NS_DEPRECATED_MAC(10_0, 10_9, "-setTitleCell: had no effect since 10.0");
+- (null_unspecified id)titleCell NS_DEPRECATED_MAC(10_0, 10_9, "-titleCell has returned nil since 10.0");
+- (void)setTitleColor:(null_unspecified NSColor *)newColor NS_DEPRECATED_MAC(10_0, 10_9, "-setTitleColor: had no effect since 10.0");
+- (null_unspecified NSColor *)titleColor NS_DEPRECATED_MAC(10_0, 10_9, "-titleColor has returned nil since 10.0");
+- (void)setTitleFont:(null_unspecified NSFont *)fontObj NS_DEPRECATED_MAC(10_0, 10_9, "-setTitleFont: had no effect since 10.0");
+- (null_unspecified NSFont *)titleFont NS_DEPRECATED_MAC(10_0, 10_9, "-titleFont has returned nil since 10.0");
+- (null_unspecified NSString *)title NS_DEPRECATED_MAC(10_0, 10_9, "-title has returned nil since 10.0");
+- (void)setTitle:(null_unspecified NSString *)string NS_DEPRECATED_MAC(10_0, 10_9, "-setTitle: had no effect since 10.0");
+- (void)setKnobThickness:(CGFloat)thickness NS_DEPRECATED_MAC(10_0, 10_9, "-knobThickness has returned 0 since 10.0");
+- (void)setImage:(null_unspecified NSImage *)backgroundImage NS_DEPRECATED_MAC(10_0, 10_9, "-setImage: had no effect since 10.0");
+- (null_unspecified NSImage *)image NS_DEPRECATED_MAC(10_0, 10_9, "-image has returned nil since 10.0");
 @end
 
-static const NSTickMarkPosition NSTickMarkBelow NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionBelow", 10.0, 10.12) = NSTickMarkPositionBelow;
-static const NSTickMarkPosition NSTickMarkAbove NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionAbove", 10.0, 10.12) = NSTickMarkPositionAbove;
-static const NSTickMarkPosition NSTickMarkLeft NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionLeading", 10.0, 10.12) = NSTickMarkPositionLeading;
-static const NSTickMarkPosition NSTickMarkRight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionTrailing", 10.0, 10.12) = NSTickMarkPositionTrailing;
+static const NSTickMarkPosition NSTickMarkBelow NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionBelow", 10_0, 10_12) = NSTickMarkPositionBelow;
+static const NSTickMarkPosition NSTickMarkAbove NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionAbove", 10_0, 10_12) = NSTickMarkPositionAbove;
+static const NSTickMarkPosition NSTickMarkLeft NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionLeading", 10_0, 10_12) = NSTickMarkPositionLeading;
+static const NSTickMarkPosition NSTickMarkRight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionTrailing", 10_0, 10_12) = NSTickMarkPositionTrailing;
 
-static const NSSliderType NSLinearSlider NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSSliderTypeLinear", 10.0, 10.12) = NSSliderTypeLinear;
-static const NSSliderType NSCircularSlider NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSSliderTypeCircular", 10.0, 10.12) = NSSliderTypeCircular;
+static const NSSliderType NSLinearSlider NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSSliderTypeLinear", 10_0, 10_12) = NSSliderTypeLinear;
+static const NSSliderType NSCircularSlider NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSSliderTypeCircular", 10_0, 10_12) = NSSliderTypeCircular;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2018-05-28 18:39:31.000000000 -0700
@@ -18,16 +18,16 @@
 
 APPKIT_EXTERN NSPasteboardType const NSSoundPboardType;
 
-typedef NSString * NSSoundName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSSoundPlaybackDeviceIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSSoundName NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSSoundPlaybackDeviceIdentifier NS_SWIFT_BRIDGED_TYPEDEF;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h	2018-05-28 18:39:31.000000000 -0700
@@ -16,9 +16,9 @@
 @class NSString, NSURL, NSError;
 @protocol NSSpeechSynthesizerDelegate;
 
-typedef NSString * NSSpeechSynthesizerVoiceName NS_STRING_ENUM;
+typedef NSString * NSSpeechSynthesizerVoiceName NS_TYPED_ENUM;
 
-typedef NSString * NSVoiceAttributeKey NS_STRING_ENUM;
+typedef NSString * NSVoiceAttributeKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceName;
 APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceIdentifier;
 APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceAge;
@@ -29,7 +29,7 @@
 APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceIndividuallySpokenCharacters NS_AVAILABLE_MAC(10_5);
 
 // Use with addSpeechDictionary:
-typedef NSString * NSSpeechDictionaryKey NS_STRING_ENUM;
+typedef NSString * NSSpeechDictionaryKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryLocaleIdentifier NS_AVAILABLE_MAC(10_5);  // NSString
 APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryModificationDate NS_AVAILABLE_MAC(10_5);  // NSString
 APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryPronunciations NS_AVAILABLE_MAC(10_5);  // NSArray
@@ -38,13 +38,13 @@
 APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryEntryPhonemes NS_AVAILABLE_MAC(10_5);  // NSString
 
 // Values for NSVoiceGender voice attribute
-typedef NSString * NSVoiceGenderName NS_STRING_ENUM;
+typedef NSString * NSVoiceGenderName NS_TYPED_ENUM;
 APPKIT_EXTERN NSVoiceGenderName const NSVoiceGenderNeuter;
 APPKIT_EXTERN NSVoiceGenderName const NSVoiceGenderMale;
 APPKIT_EXTERN NSVoiceGenderName const NSVoiceGenderFemale;
 
 // Synthesizer Properties (including object type)
-typedef NSString * NSSpeechPropertyKey NS_STRING_ENUM;
+typedef NSString * NSSpeechPropertyKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechStatusProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
 APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechErrorsProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
 APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechInputModeProperty NS_AVAILABLE_MAC(10_5);  // NSString: NSSpeechModeTextProperty or NSSpeechModePhonemeProperty
@@ -119,7 +119,7 @@
 - (void)speechSynthesizer:(NSSpeechSynthesizer *)sender didEncounterSyncMessage:(NSString *)message NS_AVAILABLE_MAC(10_5);
 @end
 
-typedef NSString * NSSpeechMode NS_STRING_ENUM;
+typedef NSString * NSSpeechMode NS_TYPED_ENUM;
 // Speaking Modes for NSSpeechInputModeProperty
 APPKIT_EXTERN NSSpeechMode const NSSpeechModeText NS_AVAILABLE_MAC(10_5);
 APPKIT_EXTERN NSSpeechMode const NSSpeechModePhoneme NS_AVAILABLE_MAC(10_5);
@@ -128,14 +128,14 @@
 APPKIT_EXTERN NSSpeechMode const NSSpeechModeLiteral NS_AVAILABLE_MAC(10_5);
 
 // Dictionary keys returned by NSSpeechStatusProperty
-typedef NSString * NSSpeechStatusKey NS_STRING_ENUM;
+typedef NSString * NSSpeechStatusKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusOutputBusy NS_AVAILABLE_MAC(10_5);  // NSNumber
 APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusOutputPaused NS_AVAILABLE_MAC(10_5);  // NSNumber
 APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusNumberOfCharactersLeft NS_AVAILABLE_MAC(10_5);  // NSNumber
 APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusPhonemeCode NS_AVAILABLE_MAC(10_5);  // NSNumber
 
 // Dictionary keys returned by NSSpeechErrorProperty
-typedef NSString * NSSpeechErrorKey NS_STRING_ENUM;
+typedef NSString * NSSpeechErrorKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorCount NS_AVAILABLE_MAC(10_5);  // NSNumber
 APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorOldestCode NS_AVAILABLE_MAC(10_5);  // NSNumber
 APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorOldestCharacterOffset NS_AVAILABLE_MAC(10_5);  // NSNumber
@@ -143,12 +143,12 @@
 APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorNewestCharacterOffset NS_AVAILABLE_MAC(10_5);  // NSNumber
 
 // Dictionary keys returned by NSSpeechSynthesizerInfoProperty
-typedef NSString * NSSpeechSynthesizerInfoKey NS_STRING_ENUM;
+typedef NSString * NSSpeechSynthesizerInfoKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSSpeechSynthesizerInfoKey const NSSpeechSynthesizerInfoIdentifier NS_AVAILABLE_MAC(10_5);  // NSString
 APPKIT_EXTERN NSSpeechSynthesizerInfoKey const NSSpeechSynthesizerInfoVersion NS_AVAILABLE_MAC(10_5);  // NSString
 
 // Dictionary keys returned by NSSpeechPhonemeSymbolsProperty
-typedef NSString * NSSpeechPhonemeInfoKey NS_STRING_ENUM;
+typedef NSString * NSSpeechPhonemeInfoKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoOpcode NS_AVAILABLE_MAC(10_5);  // NSNumber
 APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoSymbol NS_AVAILABLE_MAC(10_5);  // NSString
 APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoExample NS_AVAILABLE_MAC(10_5);  // NSString
@@ -156,7 +156,7 @@
 APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoHiliteEnd NS_AVAILABLE_MAC(10_5);  // NSNumber
 
 // Dictionary keys returned by NSSpeechCommandDelimiterProperty
-typedef NSString * NSSpeechCommandDelimiterKey NS_STRING_ENUM;
+typedef NSString * NSSpeechCommandDelimiterKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSSpeechCommandDelimiterKey const NSSpeechCommandPrefix NS_AVAILABLE_MAC(10_5);  // NSString
 APPKIT_EXTERN NSSpeechCommandDelimiterKey const NSSpeechCommandSuffix NS_AVAILABLE_MAC(10_5);  // NSString
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h	2018-05-28 18:39:31.000000000 -0700
@@ -18,7 +18,7 @@
 @class NSString, NSOrthography, NSPanel, NSView, NSViewController, NSMenu;
 
 /* Optional keys that may be used in the options dictionary with checkString:range:types:options:inSpellDocumentWithTag:orthography:wordCount:, requestCheckingOfString:range:types:options:inSpellDocumentWithTag:completionHandler:, and menuForResult:string:options:atLocation:inView:. */
-typedef NSString * NSTextCheckingOptionKey NS_STRING_ENUM;
+typedef NSString * NSTextCheckingOptionKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingOrthographyKey        NS_AVAILABLE_MAC(10_6);  // NSOrthography indicating an orthography to be used as a starting point for orthography checking, or as the orthography if orthography checking is not enabled
 APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingQuotesKey             NS_AVAILABLE_MAC(10_6);  // NSArray containing four strings to be used with NSTextCheckingTypeQuote (opening double quote, closing double quote, opening single quote, and closing single quote in that order); if not specified, values will be taken from user's preferences
 APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingReplacementsKey       NS_AVAILABLE_MAC(10_6);  // NSDictionary containing replacements to be used with NSTextCheckingTypeReplacement; if not specified, values will be taken from user's preferences
@@ -231,11 +229,8 @@
 
 @interface NSSpellChecker(NSDeprecated)
 
-/* This is the pre-10.6 equivalent of guessesForWordRange:inString:language:inSpellDocumentWithTag:. */
 - (null_unspecified NSArray *)guessesForWord:(null_unspecified NSString *)word NS_DEPRECATED_MAC(10_0, 10_6, "Use -guessesForWordRange:inString:language:inSpellDocumentWithTag instead");
-
-/* This is the deprecated pre-10.5 equivalent of unlearnWord:. */
-- (void)forgetWord:(null_unspecified NSString *)word NS_DEPRECATED_MAC(10_0, 10_5);
+- (void)forgetWord:(null_unspecified NSString *)word NS_DEPRECATED_WITH_REPLACEMENT_MAC("unlearnWord:", 10_0, 10_5);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h	2018-05-28 18:39:31.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSSplitViewAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSSplitViewAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSNotification;
 @protocol NSSplitViewDelegate;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSStatusItemAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSStatusItemAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSAttributedString;
 @class NSStatusBarButton;
@@ -76,36 +76,31 @@
 
 
 @interface NSStatusItem (NSStatusItemDeprecated)
-
-/* 
- These are softly deprecated methods of NSStatusItem.
- Their past and current behavior is to forward their calls onto the button property.
- They will be formally deprecated in a later release. 
- */
-@property (nullable) SEL action;
-@property (nullable) SEL doubleAction;
-@property (nullable, weak) id target;
-@property (nullable, copy) NSString *title;
-@property (nullable, copy) NSAttributedString *attributedTitle;
-@property (nullable, strong) NSImage *image;
-@property (nullable, strong) NSImage *alternateImage;
-@property (getter=isEnabled) BOOL enabled;
-@property BOOL highlightMode;
-@property (nullable, copy) NSString *toolTip;
+/* These methods simply forward their calls onto the button property. */
+@property (nullable) SEL action NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.action instead");
+@property (nullable) SEL doubleAction NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.doubleAction instead");
+@property (nullable, weak) id target NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.target instead");
+@property (nullable, copy) NSString *title NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.title instead");
+@property (nullable, copy) NSAttributedString *attributedTitle NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.attributedTitle instead");
+@property (nullable, strong) NSImage *image NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.image instead");
+@property (nullable, strong) NSImage *alternateImage NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.alternateImage instead");
+@property (getter=isEnabled) BOOL enabled NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.enabled instead");
+@property BOOL highlightMode NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.cell.highlightsBy instead");
+@property (nullable, copy) NSString *toolTip NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button.toolTip instead");
 
 #if __LP64__
-- (NSInteger)sendActionOn:(NSEventMask)mask;
+- (NSInteger)sendActionOn:(NSEventMask)mask NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button's -sendActionOn: instead");
 #else
-- (NSInteger)sendActionOn:(NSInteger)mask;
+- (NSInteger)sendActionOn:(NSInteger)mask NS_DEPRECATED_MAC(10_0, 10_14, "Use the receiver's button's -sendActionOn: instead");
 #endif
 
 /*
  Custom views should not be set on a status item.
  The button property with a template image will allow proper styling of the status item in various states and contexts and should be used instead.
  */
-@property (nullable, strong) NSView *view;
-- (void)drawStatusBarBackgroundInRect:(NSRect)rect withHighlight:(BOOL)highlight;
-- (void)popUpStatusItemMenu:(NSMenu*)menu;
+@property (nullable, strong) NSView *view NS_DEPRECATED_MAC(10_0, 10_14, "Use the standard button property instead");
+- (void)drawStatusBarBackgroundInRect:(NSRect)rect withHighlight:(BOOL)highlight NS_DEPRECATED_MAC(10_0, 10_14, "Use the standard button instead which handles highlight drawing, making this method obsolete");
+- (void)popUpStatusItemMenu:(NSMenu *)menu NS_DEPRECATED_MAC(10_0, 10_14, "Use the menu property instead");
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h	2018-05-28 18:39:31.000000000 -0700
@@ -6,19 +6,20 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSStoryboardName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSStoryboardSceneIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSStoryboardName NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSStoryboardSceneIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboardSegue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboardSegue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboardSegue.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboardSegue.h	2018-05-28 18:39:31.000000000 -0700
@@ -6,19 +6,20 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSStoryboardSegueIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSStoryboardSegueIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h	2018-05-28 18:39:31.000000000 -0700
@@ -121,11 +121,10 @@
 @property NSTabViewType tabViewType;                                            // Use tabPosition and tabViewBorderType instead. Setting this will also set the tabPosition and tabViewBorderType. Setting tabPosition or tabViewBorderType will affect tabViewType
 @property NSTabPosition tabPosition NS_AVAILABLE_MAC(10_12);
 @property NSTabViewBorderType tabViewBorderType NS_AVAILABLE_MAC(10_12);        // This will only be respected if NSTabPosition is NSTabPositionNone.
-@property (readonly, copy) NSArray<__kindof NSTabViewItem *> *tabViewItems;
+@property (copy) NSArray<__kindof NSTabViewItem *> *tabViewItems;
 @property BOOL allowsTruncatedLabels;
 @property (readonly) NSSize minimumSize;					// returns the minimum size of the tab view
 @property BOOL drawsBackground;  						// only relevant for borderless tab view type
-@property NSControlTint controlTint;
 @property NSControlSize controlSize;
 
 	/* Add/Remove tabs */
@@ -153,6 +152,8 @@
 - (NSTabViewItem *)tabViewItemAtIndex:(NSInteger)index;                         // May raise an NSRangeException	
 - (NSInteger)indexOfTabViewItemWithIdentifier:(id)identifier;			// NSNotFound if not found
 
+@property NSControlTint controlTint NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "The controlTint property is not respected on 10.14 and later.");
+
 @end
 
 //================================================================================
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h	2018-05-28 18:39:31.000000000 -0700
@@ -41,7 +41,7 @@
 @property (nullable, assign) IBOutlet NSTextField *textField;
 @property (nullable, assign) IBOutlet NSImageView *imageView;
 
-/* The backgroundStyle property is automatically set by the enclosing NSTableRowView to let this view know what its background looks like. For instance, when the -backgroundStyle is NSBackgroundStyleDark, the view should use a light text color. Upon setting, the default implementation automatically forwards calls to all subviews that implement -setBackgroundStyle: or are an NSControl (which have NSCells that respond to -setBackgroundStyle:).
+/* The backgroundStyle property is automatically set by the enclosing NSTableRowView to let this view know what its background looks like. For instance, when the -backgroundStyle is NSBackgroundStyleEmphasized, the view should use a contrasting text color. The system label colors (labelColor, secondaryLabelColor, tertiaryLabelColor, and quaternaryLabelColor) automatically adapt when displayed with an emphasized backgroundStyle. Upon setting, the default implementation automatically forwards calls to all subviews that implement -setBackgroundStyle: or are an NSControl (which have NSCells that respond to -setBackgroundStyle:).
  */
 @property NSBackgroundStyle backgroundStyle;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h	2018-05-28 18:39:31.000000000 -0700
@@ -158,39 +136,39 @@
     NSTableRowActionEdgeTrailing, // Action buttons that appear on the trailing (or right) edge of an NSTableRowView
 } NS_ENUM_AVAILABLE_MAC(10_11);
 
-typedef NSString * NSTableViewAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTableViewAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
@@ -254,7 +232,7 @@
 @property (readonly) NSTableViewRowSizeStyle effectiveRowSizeStyle NS_AVAILABLE_MAC(10_7);
 
 
-/* Get and set the rowHeight. The value must be greater than 0. Calling -setRowHeight: with a non-pixel aligning (fractional) value will be forced to a pixel aligning (integral) value. For variable row height tableViews (ones that have the delegate implement -tableView:heightOfRow:), -rowHeight will be used to draw alternating rows past the last row in the tableView. The actual -rectOfRow: is equal to the -rowHeight plus the intercellSpacing.height. The default value is 17.0 for applications linked on 10.5 and higher (the height acceptable for [NSFont systemFontSize]). The default value is 16.0 for 10.4 and lower.
+/* Get and set the rowHeight. The value must be greater than 0. Calling -setRowHeight: with a non-pixel aligning (fractional) value will be forced to a pixel aligning (integral) value. For variable row height tableViews (ones that have the delegate implement -tableView:heightOfRow:), -rowHeight will be used to draw alternating rows past the last row in the tableView. The actual -rectOfRow: is equal to the -rowHeight plus the intercellSpacing.height. The default value is 17.0 for applications linked on 10.5 and higher (the height acceptable for [NSFont systemFontSize]). The default value is 16.0 for 10.4 and lower. Group rows will follow the system defined height.
  */
 @property CGFloat rowHeight;
 
@@ -703,7 +681,7 @@
 - (void)tableView:(NSTableView *)tableView didDragTableColumn:(NSTableColumn *)tableColumn;
 
 /* Optional - Variable Row Heights
-    Implement this method to support a table with varying row heights. The height returned by this method should not include intercell spacing and must be greater than zero. Performance Considerations: For large tables in particular, you should make sure that this method is efficient. NSTableView may cache the values this method returns, but this should NOT be depended on, as all values may not be cached. To signal a row height change, call -noteHeightOfRowsWithIndexesChanged:. For a given row, the same row height should always be returned until -noteHeightOfRowsWithIndexesChanged: is called, otherwise unpredicable results will happen. NSTableView automatically invalidates its entire row height cache in -reloadData, and -noteNumberOfRowsChanged.
+    Implement this method to support a table with varying row heights. The height returned by this method should not include intercell spacing. Returning a height of -1 will default to the rowHeight of the tableView for normal rows, and the system defined height for group rows. Performance Considerations: For large tables in particular, you should make sure that this method is efficient. NSTableView may cache the values this method returns, but this should NOT be depended on, as all values may not be cached. To signal a row height change, call -noteHeightOfRowsWithIndexesChanged:. For a given row, the same row height should always be returned until -noteHeightOfRowsWithIndexesChanged: is called, otherwise unpredicable results will happen. NSTableView automatically invalidates its entire row height cache in -reloadData, and -noteNumberOfRowsChanged.
 */
 - (CGFloat)tableView:(NSTableView *)tableView heightOfRow:(NSInteger)row;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2018-05-28 18:39:31.000000000 -0700
@@ -176,10 +176,10 @@
     NSTextWritingDirectionOverride NS_DEPRECATED_MAC(10_0, 10_11, "Use NSWritingDirectionOverride instead")      = (1 << 1)
 };
 
-static const NSTextAlignment NSLeftTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentLeft", 10.0, 10.12)  = NSTextAlignmentLeft;
-static const NSTextAlignment NSRightTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentRight", 10.0, 10.12)  = NSTextAlignmentRight;
-static const NSTextAlignment NSCenterTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentCenter", 10.0, 10.12)  = NSTextAlignmentCenter;
-static const NSTextAlignment NSJustifiedTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentJustified", 10.0, 10.12)  = NSTextAlignmentJustified;
-static const NSTextAlignment NSNaturalTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentNatural", 10.0, 10.12)  = NSTextAlignmentNatural;
+static const NSTextAlignment NSLeftTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentLeft", 10_0, 10_12)  = NSTextAlignmentLeft;
+static const NSTextAlignment NSRightTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentRight", 10_0, 10_12)  = NSTextAlignmentRight;
+static const NSTextAlignment NSCenterTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentCenter", 10_0, 10_12)  = NSTextAlignmentCenter;
+static const NSTextAlignment NSJustifiedTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentJustified", 10_0, 10_12)  = NSTextAlignmentJustified;
+static const NSTextAlignment NSNaturalTextAlignment NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTextAlignmentNatural", 10_0, 10_12)  = NSTextAlignmentNatural;
 
 NS_ASSUME_NONNULL_END

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h	2018-05-28 18:39:31.000000000 -0700

@@ -116,8 +116,10 @@
+
+- (void)setCellBaselineOffset:(NSPoint)offset;
 @end
 
 NS_ASSUME_NONNULL_END

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFinder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFinder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFinder.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFinder.h	2018-05-28 18:39:31.000000000 -0700
@@ -36,7 +36,7 @@
 
 /* Values for communicating NSTextFinder search options via pasteboard. Use the NSPasteboardTypeTextFinderOptions type.
 */
-typedef NSString * NSPasteboardTypeTextFinderOptionKey NS_STRING_ENUM;
+typedef NSString * NSPasteboardTypeTextFinderOptionKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSPasteboardTypeTextFinderOptionKey const NSTextFinderCaseInsensitiveKey NS_AVAILABLE_MAC(10_7);       // BOOL
 APPKIT_EXTERN NSPasteboardTypeTextFinderOptionKey const NSTextFinderMatchingTypeKey NS_AVAILABLE_MAC(10_7);          // NSNumber containing NSTextFinderMatchingType
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h	2018-05-28 18:39:31.000000000 -0700
@@ -14,25 +14,25 @@
 
 @class NSEvent;
 
-typedef NSString * NSTextInputSourceIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTextInputSourceIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h	2018-05-28 18:39:31.000000000 -0700
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSTextListMarkerFormat NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTextListMarkerFormat NS_TYPED_EXTENSIBLE_ENUM;
 APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerBox NS_AVAILABLE_MAC(10_13);
 APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerCheck NS_AVAILABLE_MAC(10_13);
 APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerCircle NS_AVAILABLE_MAC(10_13);
@@ -36,10 +36,10 @@
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2018-05-28 18:39:31.000000000 -0700
@@ -61,7 +63,7 @@
 #if MAC_OS_X_VERSION_MIN_REQUIRED < MAC_OS_X_VERSION_10_12
 NS_AUTOMATED_REFCOUNT_WEAK_UNAVAILABLE
 #endif
-@interface NSTextView : NSText <NSUserInterfaceValidations, NSTextInputClient, NSTextLayoutOrientationProvider, NSDraggingSource, NSTextInput, NSAccessibilityNavigableStaticText>
+@interface NSTextView : NSText <NSColorChanging, NSMenuItemValidation, NSUserInterfaceValidations, NSTextInputClient, NSTextLayoutOrientationProvider, NSDraggingSource, NSStandardKeyBindingResponding, NSTextInput, NSAccessibilityNavigableStaticText>
 
 /**************************** Initializing ****************************/
 
@@ -198,6 +200,10 @@
 // Returns whether instances of the class operate in the object ownership policy introduced with macOS Sierra and later. When YES, the new object owner policy is used. Under the policy, each text view strongly retains its text storage and its text container weakly references the view. Also, the text views are compatible with __weak storage. The default is YES.
 @property (readonly, class) BOOL stronglyReferencesTextStorage NS_AVAILABLE_MAC(10_12);
 
+/*************************** Document Content Access ***************************/
+#pragma mark Document Content Mutation
+// Replaces the contents at the specified range with attributedString. In addition to invoking -[NSTextStorage replaceCharactersInRange:withAttributedString:], this method ensures that the change is validated with -shouldChangeTextInRange:replacementString:/-didChangeText. Returns YES if the change was validated and performed. When attribute keys inside -typingAttributes are missing from attributedString, they are filled as the default value.
+- (BOOL)performValidatedReplacementInRange:(NSRange)range withAttributedString:(NSAttributedString *)attributedString NS_AVAILABLE_MAC(10_14);
 @end
 
 @interface NSTextView (NSCompletion)
@@ -445,7 +451,7 @@
 - (IBAction)toggleQuickLookPreviewPanel:(nullable id)sender NS_AVAILABLE_MAC(10_7);
 
 // Returns an array of preview items within the specified character ranges.  Each preview item conforms to the QLPreviewItem protocol.  The NSTextView implementation returns an array of NSURL objects, each url referring to the document URL of a text attachment content if available.
-- (nullable NSArray<id<QLPreviewItem>> *)quickLookPreviewableItemsInRanges:(NSArray<NSValue *> *)ranges NS_AVAILABLE_MAC(10_7);
+- (NSArray<id<QLPreviewItem>> *)quickLookPreviewableItemsInRanges:(NSArray<NSValue *> *)ranges NS_AVAILABLE_MAC(10_7);
 
 // Notifies QLPreviewPanel for possible status changes with the data source or controller.  Typically invoked from selection changes.
 - (void)updateQuickLookPreviewPanel NS_AVAILABLE_MAC(10_7);
@@ -486,6 +492,18 @@
 @property (nullable, readonly, strong) NSCandidateListTouchBarItem *candidateListTouchBarItem NS_AVAILABLE_MAC(10_12_2);
 @end
 
+#pragma mark NSTextView Factory Methods
+@interface NSTextView (NSTextView_Factory)
+// Instantiates a new text view enclosed in a scroll view. As with -[NSTextView init*] methods, the objects created with this factory method is configured suitable for UI elements typically used in inspectors. Access the text view via -[NSScrollView documentView].
++ (NSScrollView *)scrollableTextView NS_AVAILABLE_MAC(10_14);
+
+// Instantiates a new text view configured as a field editor.
++ (instancetype)fieldEditor NS_AVAILABLE_MAC(10_14);
+
+// Instantiates a new text view configured for displaying the document contents enclosed in a scroll view. Access the text view via -[NSScrollView documentView].
++ (NSScrollView *)scrollableDocumentContentTextView NS_AVAILABLE_MAC(10_14);
++ (NSScrollView *)scrollablePlainDocumentContentTextView NS_AVAILABLE_MAC(10_14);
+@end
 
 @interface NSTextView (NSDeprecated)
 
@@ -638,7 +656,7 @@
 
 APPKIT_EXTERN NSPasteboardType NSFindPanelSearchOptionsPboardType  NS_AVAILABLE_MAC(10_5);
 
-typedef NSString * NSPasteboardTypeFindPanelSearchOptionKey NS_STRING_ENUM;
+typedef NSString * NSPasteboardTypeFindPanelSearchOptionKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSPasteboardTypeFindPanelSearchOptionKey NSFindPanelCaseInsensitiveSearch NS_AVAILABLE_MAC(10_5);     // BOOL
 APPKIT_EXTERN NSPasteboardTypeFindPanelSearchOptionKey NSFindPanelSubstringMatch NS_AVAILABLE_MAC(10_5);            // NSNumber containing NSFindPanelSubstringMatchType
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h	2018-05-28 18:39:31.000000000 -0700
@@ -23,23 +23,18 @@
     NSTokenStylePlainSquared NS_ENUM_AVAILABLE_MAC(10_10), // A token with squared edges that has no background unless selected or highlighted.
 };
 
-// Deprecated in 10.10. Use the above NSTokenStyles instead.
-static const NSTokenStyle NSDefaultTokenStyle = NSTokenStyleDefault;
-static const NSTokenStyle NSPlainTextTokenStyle = NSTokenStyleNone;
-static const NSTokenStyle NSRoundedTokenStyle = NSTokenStyleRounded;
-

@@ -108,4 +103,8 @@
 
 @end
 
+static const NSTokenStyle NSDefaultTokenStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTokenStyleDefault", 10_0, 10_14) = NSTokenStyleDefault;
+static const NSTokenStyle NSPlainTextTokenStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTokenStyleNone", 10_0, 10_14) = NSTokenStyleNone;
+static const NSTokenStyle NSRoundedTokenStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTokenStyleRounded", 10_0, 10_14) = NSTokenStyleRounded;
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h	2018-05-28 18:39:31.000000000 -0700
@@ -10,8 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSToolbarIdentifier NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSToolbarItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSToolbarIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSToolbarItemIdentifier NS_TYPED_EXTENSIBLE_ENUM;
 
 @class NSToolbarItem, NSWindow, NSView;
 @protocol NSToolbarDelegate;
@@ -138,6 +138,13 @@
 /* Allows you to access the current visible items (non clipped). */
 @property (nullable, readonly, copy) NSArray<__kindof NSToolbarItem *> *visibleItems;
 
+/*
+ The item with the specified identifier will be positioned in the absolute center of the Toolbar relative to the window assuming space allows. When the window shrinks, the highest priority is to have the most items visible. Thus, centering is broken first (it'll be pushed off to the left/right as necessary). Next, items will be shrunk down a little at a time towards their min size, at the same rate. Finally, items will be removed based on their visibility priority.
+ 
+ This property is archived.
+ */
+@property (nullable, copy) NSToolbarItemIdentifier centeredItemIdentifier NS_AVAILABLE_MAC(10_14);
+
 
 // ----- Autosaving The Configuration -----
 
@@ -196,30 +203,22 @@
 APPKIT_EXTERN NSNotificationName NSToolbarDidRemoveItemNotification;
 
 
-
 @interface NSToolbar(NSDeprecated)
 
-
-/* 
- NOTE: this is soft deprecated in 10.10 and hard deprecated in 10.13. Instead NSTitlebarAccessoryViewController should be used with NSWindow.
- 
+/*
  Sets the toolbar full screen accessory view.  When entering full screen, the accessory view is removed from the window if necessary, and attaches underneath the toolbar.  When leaving full screen, the accessory view is returned to the window, if it was in the window previously. To customize this latter behavior, you can implement the NSWindow delegate method windowWillExitFullScreen:.
  */
-@property (nullable, strong) NSView *fullScreenAccessoryView NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
-
-/* 
- NOTE: this is soft deprecated in 10.10 and hard deprecated in 10.13. Instead NSTitlebarAccessoryViewController should be used with NSWindow. NSTitlebarAccessoryViewController has a fullScreenMinHeight property. The fullScreenMaxHeight is implied by the view's height.
+@property (nullable, strong) NSView *fullScreenAccessoryView NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController with NSWindow instead");
 
- 
+/*
  The following properties control the minimum and maximum height of the accessory view. The minimum height is used when the menu bar is hidden, and the max height to a fully revealed menu bar. During the reveal, the accessory view's frame is interpolated between its minimum and maximum height.
  
  If the minimum height is zero (which it is by default), the accessory view is not resized; instead a special transition is used to reveal it with the menu bar. This simplifies the accessory view's task, because it does not have to handle the case of being set to zero height. To create a fixed-height accessory view, set the min and max height to be equal.
  
  By default, the min height is 0 and the max height gets set to the height of the accessory view's frame when it is set.
  */
-@property CGFloat fullScreenAccessoryViewMinHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
-@property CGFloat fullScreenAccessoryViewMaxHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
-
+@property CGFloat fullScreenAccessoryViewMinHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController and its fullScreenMinHeight property with NSWindow instead.");
+@property CGFloat fullScreenAccessoryViewMaxHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController with NSWindow instead. The max height of a titlebar accessory is implied by its view's height.");
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <AppKit/NSText.h>
 #import <AppKit/NSToolbar.h>
+#import <AppKit/NSMenu.h>
 #import <AppKit/NSUserInterfaceValidation.h>
 #import <Foundation/Foundation.h>
 
@@ -20,19 +21,19 @@
 static const NSToolbarItemVisibilityPriority NSToolbarItemVisibilityPriorityHigh  = 1000;
 static const NSToolbarItemVisibilityPriority NSToolbarItemVisibilityPriorityUser  = 2000;
 
-@interface NSToolbarItem : NSObject <NSCopying, NSValidatedUserInterfaceItem> {
+@interface NSToolbarItem : NSObject <NSCopying, NSMenuItemValidation, NSValidatedUserInterfaceItem> {
 @private
@@ -113,10 +116,13 @@
 /* Use setView: if you want your toolbar item to use something other than the standard.  Note that, by default, many of the set/get methods will be implemented by calls forwarded to the view you set, if it responds to it.  Also, your view must be archivable (in order for the toolbar to make copies of your item to hand off to the config palette). */
 @property (nullable, strong) NSView *view;
 
-/* Unless you have already set your own custom view, you should not call this method.  The min size should be small enough to look nice in all display modes. */
+/*
+ Unless you have already set your own custom view, you should not call these methods.
+ The min size should be small enough to look nice in all display modes.
+ If you do not set a min/max size, the view's size properties will be calculated using constraints. Apps linked before 10.14 will use the view's current size.
+ In general, apps should rely on the automatic measurements and constraints to define min/max sizes rather than setting these properties since this will account for localizations.
+ */
 @property NSSize minSize;
-
-/* Unless you have set your own custom view, you should not call this method. */
 @property NSSize maxSize;
 
 /* When a toolbar does not have enough space to fit all its items, it must push some into the overflow menu.  Items with the highest visibility priority level are choosen last for the overflow menu.  The default visibilityPriority value is NSToolbarItemVisibilityPriorityStandard.  To suggest that an item always remain visible, give it a value greater than NSToolbarItemVisibilityPriorityStandard, but less than NSToolbarItemVisibilityPriorityUser.   In 10.7, users can no longer modify the toolbar item visibility priority. */
@@ -142,13 +148,17 @@
 @end
 
 
-@interface NSObject (NSToolbarItemValidation)
+@protocol NSToolbarItemValidation <NSObject>
 
 /* NSToolbarItemValidation extends the standard validation idea by introducing this new method which is sent to validators for each visible standard NSToolbarItem with a valid target/action pair.  Note: This message is sent from NSToolbarItem's validate method, however validate will not send this message for items that have custom views. */
 - (BOOL)validateToolbarItem:(NSToolbarItem *)item;
 
 @end
 
+@interface NSObject (NSToolbarItemValidation)
+- (BOOL)validateToolbarItem:(NSToolbarItem *)item;
+@end
+
 @protocol NSCloudSharingValidation <NSObject>
 
 /* NSToolbarItems created with NSToolbarCloudSharingItemIdentifier use this method for further validation after sending `-validateToolbarItem:` or `-validateUserInterfaceItem:`. The validator for the item's action should return the current CKShare corresponding to the selected item, if any. The state of the item will be changed reflect the state of the CKShare. */

 diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2018-05-28 18:39:31.000000000 -0700
@@ -11,35 +11,35 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSTouchBarCustomizationIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTouchBarCustomizationIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -9,7 +9,7 @@
 
 #import <Foundation/Foundation.h>
 
-typedef NSString * NSTouchBarItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTouchBarItemIdentifier NS_TYPED_EXTENSIBLE_ENUM;
 
 @class NSTouchBar, NSViewController, NSView, NSImage, NSGestureRecognizer;
 @class NSString;

diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h	2018-05-28 18:39:31.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSUserInterfaceItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSUserInterfaceItemIdentifier NS_TYPED_EXTENSIBLE_ENUM;
 
 /* Introduced in Mac OS 10.7 */
 @protocol NSUserInterfaceItemIdentification
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceValidation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceValidation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceValidation.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceValidation.h	2018-05-28 18:39:31.000000000 -0700
@@ -26,7 +26,7 @@
  2) Declare validation method for validators
     You should declare your new selector that takes your object as the argument.
     i.e.
-        @protocol NSToolbarItemValidations
+        @protocol NSToolbarItemValidation
         - (BOOL)validateToolbarItem:(id <NSValidatedToobarItem>)item;
         @end
 
@@ -52,7 +52,7 @@
  4) Implement category methods for standard objects (Optional)
     Now you can implement default validation methods for standard objects like NSTextView or NSDocument.
     i.e.
-        @implementation NSTextView (NSToolbarValidation)
+        @implementation NSTextView (NSToolbarItemValidation)
     
         - (BOOL)validateToolbarItem:(id <NSValidatedToobarItem>)item {
             BOOL returnValue = [self validateUserInterfaceItem:item];
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2018-05-28 18:39:31.000000000 -0700
@@ -13,13 +13,13 @@
 #import <AppKit/AppKitDefines.h>
 #import <AppKit/NSAnimation.h>
 #import <AppKit/NSAppearance.h>
-#import <AppKit/NSApplication.h>
 #import <AppKit/NSDragging.h>
 #import <AppKit/NSGraphics.h>
 #import <AppKit/NSPasteboard.h>
 #import <AppKit/NSResponder.h>
 #import <AppKit/NSTouch.h>
 #import <AppKit/NSUserInterfaceItemIdentification.h>
+#import <AppKit/NSUserInterfaceLayout.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -229,12 +229,12 @@
 
 /* Sets whether AppKit may invoke the view's -drawRect: method on a background thread, where it would otherwise be invoked on the main thread.  Defaults to NO for most kinds of views.  May be set to YES to enable threaded drawing for a particular view instance.  The view's window must also have its "allowsConcurrentViewDrawing" property set to YES (the default) for threading of view drawing to actually take place. */
 
-@property (readonly) BOOL canDraw;
+@property (readonly) BOOL canDraw NS_DEPRECATED_MAC(10_0, 10_14, "If a view needs display, -drawRect: or -updateLayer will be called automatically when the view is able to draw.  To check whether a view is in a window, call -window.  To check whether a view is hidden, call -isHiddenOrHasHiddenAncestor.");
 - (void)setNeedsDisplayInRect:(NSRect)invalidRect;
 @property BOOL needsDisplay;
-- (void)lockFocus;
-- (void)unlockFocus;
-- (BOOL)lockFocusIfCanDraw;
+- (void)lockFocus NS_DEPRECATED_MAC(10_0, 10_14, "To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.");
+- (void)unlockFocus NS_DEPRECATED_MAC(10_0, 10_14, "To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.");
+- (BOOL)lockFocusIfCanDraw NS_DEPRECATED_MAC(10_0, 10_14, "To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.");
 - (BOOL)lockFocusIfCanDrawInContext:(NSGraphicsContext *)context NS_DEPRECATED_MAC(10_4, 10_13, "Use -[NSView displayRectIgnoringOpacity:inContext:] to draw a view subtree into a graphics context.");
 @property (class, readonly, nullable, strong) NSView *focusView;
 @property (readonly) NSRect visibleRect;
@@ -257,7 +257,7 @@
 - (BOOL)scrollRectToVisible:(NSRect)rect;
 - (BOOL)autoscroll:(NSEvent *)event;
 - (NSRect)adjustScroll:(NSRect)newVisible;
-- (void)scrollRect:(NSRect)rect by:(NSSize)delta;
+- (void)scrollRect:(NSRect)rect by:(NSSize)delta NS_DEPRECATED_MAC(10_0, 10_14, "Use NSScrollView to achieve scrolling views.");
 - (void)translateRectsNeedingDisplayInRect:(NSRect)clipRect by:(NSSize)delta NS_AVAILABLE_MAC(10_5);
 
 - (nullable NSView *)hitTest:(NSPoint)point;
@@ -427,16 +427,28 @@
  */
 @property (readonly) BOOL allowsVibrancy NS_AVAILABLE_MAC(10_10);
 
+/// Override point for reacting to the effective appearance of the receiver changing. At this point `effectiveAppearance` property reflects the new appearance.
+- (void)viewDidChangeEffectiveAppearance NS_AVAILABLE_MAC(10_14);
+
 @end
 
-@interface NSObject (NSLayerDelegateContentsScaleUpdating)
+@protocol NSViewLayerContentScaleDelegate <NSObject>
+@optional
 
-/* This method can be implemented as an optional CALayer delegate method, for handling resolution changes.  When a window changes its backing resolution, AppKit attempts to automatically update the contentsScale and contents of all CALayers in the window to match the new resolution.  View backing layers are updated automatically.  Any layer whose "contents" property is set to an NSImage will also be updated automatically.  (Basedon the NSImage's available representations, AppKit will select an appropriate bitmapped representation, or rasterize a resolution-independent representation at the appropriate scale factor.)  For all other layers, AppKit will check whether the layer has a delegate that implements this method.  If so, AppKit will send this message to the layer's delegate to ask whether it should automatically update the contentsScale for that layer to match the backingScaleFactor of the window.  If you return YES for a given layer, AppKit will set the layer's contentsScale as proposed, and you must ensure that the layer's contents and other properties are configured appropriately for that new contentsScale.  (If you expressed the layer's "contents" as a CGImage, you may need to provide a different CGImage that's appropriate for the new contentsScale.) Note this method is only invoked when a window's backingScaleFactor changes. You are responsible for setting the initial contentsScale of your layers.
+/* This method can be implemented as an optional CALayer delegate method, for handling resolution changes.  When a window changes its backing resolution, AppKit attempts to automatically update the contentsScale and contents of all CALayers in the window to match the new resolution.  View backing layers are updated automatically.  Any layer whose "contents" property is set to an NSImage will also be updated automatically.  (Based on the NSImage's available representations, AppKit will select an appropriate bitmapped representation, or rasterize a resolution-independent representation at the appropriate scale factor.)  For all other layers, AppKit will check whether the layer has a delegate that implements this method.  If so, AppKit will send this message to the layer's delegate to ask whether it should automatically update the contentsScale for that layer to match the backingScaleFactor of the window.  If you return YES for a given layer, AppKit will set the layer's contentsScale as proposed, and you must ensure that the layer's contents and other properties are configured appropriately for that new contentsScale.  (If you expressed the layer's "contents" as a CGImage, you may need to provide a different CGImage that's appropriate for the new contentsScale.)  Note that this method is only invoked when a window's backingScaleFactor changes.  You are responsible for setting the initial contentsScale of your layers.
 */
 - (BOOL)layer:(CALayer *)layer shouldInheritContentsScale:(CGFloat)newScale fromWindow:(NSWindow *)window NS_AVAILABLE_MAC(10_7); // added in 10.7.3
 
 @end
 
+@interface NSObject (NSLayerDelegateContentsScaleUpdating)
+- (BOOL)layer:(CALayer *)layer shouldInheritContentsScale:(CGFloat)newScale fromWindow:(NSWindow *)window NS_AVAILABLE_MAC(10_7); // added in 10.7.3
+@end
+
+@protocol NSViewToolTipOwner <NSObject>
+- (NSString *)view:(NSView *)view stringForToolTip:(NSToolTipTag)tag point:(NSPoint)point userData:(nullable void *)data;
+@end
+
 @interface NSObject(NSToolTipOwner)
 - (NSString *)view:(NSView *)view stringForToolTip:(NSToolTipTag)tag point:(NSPoint)point userData:(nullable void *)data;
 @end
@@ -483,7 +495,7 @@
 @property (readonly, copy) NSAttributedString *pageFooter;
 
 /*** This method is obsolete.  It will never be invoked from within AppKit, and NSView's implementation of it does nothing. ***/
-- (void)drawSheetBorderWithSize:(NSSize)borderSize;
+- (void)drawSheetBorderWithSize:(NSSize)borderSize NS_DEPRECATED_MAC(10_0, 10_14, "This is never invoked and the NSView implementation does nothing");
 
 /* Printing */
 /* Returns print job title. Default implementation first tries its window's NSDocument (displayName), then window's title */
@@ -507,7 +519,7 @@
 @end
 
 /* Constants for options when entering and exiting full screen mode */
-typedef NSString * NSViewFullScreenModeOptionKey NS_STRING_ENUM;
+typedef NSString * NSViewFullScreenModeOptionKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeAllScreens NS_AVAILABLE_MAC(10_5);                      // NSNumber numberWithBool:YES/NO
 APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeSetting NS_AVAILABLE_MAC(10_5);                         // NSDictionary (obtained from CGSDisplay based functions)
 APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeWindowLevel NS_AVAILABLE_MAC(10_5);                     // NSNumber numberWithInt:windowLevel
@@ -522,10 +534,10 @@
 
 /* NSDefinitionPresentationTypeKey is an optional key in 'options' that specifies the presentation type of the definition display.  The possible values are NSDefinitionPresentationTypeOverlay that produces a small overlay window at the string location, or NSDefinitionPresentationTypeDictionaryApplication that invokes 'Dictionary' application to display the definition.  Without this option, the definition will be shown in either of those presentation forms depending on the 'Contextual Menu:' setting in Dictionary application preferences.
  */
-typedef NSString * NSDefinitionOptionKey NS_STRING_ENUM;
+typedef NSString * NSDefinitionOptionKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSDefinitionOptionKey const NSDefinitionPresentationTypeKey NS_AVAILABLE_MAC(10_6);
 
-typedef NSString * NSDefinitionPresentationType NS_STRING_ENUM;
+typedef NSString * NSDefinitionPresentationType NS_TYPED_ENUM;
 APPKIT_EXTERN NSDefinitionPresentationType const NSDefinitionPresentationTypeOverlay NS_AVAILABLE_MAC(10_6);
 APPKIT_EXTERN NSDefinitionPresentationType const NSDefinitionPresentationTypeDictionaryApplication NS_AVAILABLE_MAC(10_6);
 
@@ -574,14 +586,11 @@
 
 @interface NSView(NSDeprecated)
 
-/* This drag method as been deprecated in favor of beginDraggingSessionWithItems:event:source:
- */
 - (void)dragImage:(NSImage *)image at:(NSPoint)viewLocation offset:(NSSize)initialOffset event:(NSEvent *)event pasteboard:(NSPasteboard *)pboard source:(id)sourceObj slideBack:(BOOL)slideFlag NS_DEPRECATED_MAC(10_0, 10_7, "Use -beginDraggingSessionWithItems:event:source: instead");
 
 - (BOOL)dragFile:(NSString *)filename fromRect:(NSRect)rect slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: instead");
 - (BOOL)dragPromisedFilesOfTypes:(NSArray<NSString *> *)typeArray fromRect:(NSRect)rect source:(id)sourceObject slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: with an NSFilePromiseProvider instead");
 
-/* These methods are deprecated on 10.7 and later. */
 - (NSPoint)convertPointToBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);
 - (NSPoint)convertPointFromBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);
 - (NSSize)convertSizeToBase:(NSSize)size NS_DEPRECATED_MAC(10_5, 10_7);
@@ -589,15 +598,13 @@
 - (NSRect)convertRectToBase:(NSRect)rect NS_DEPRECATED_MAC(10_5, 10_7);
 - (NSRect)convertRectFromBase:(NSRect)rect NS_DEPRECATED_MAC(10_5, 10_7);
 
-/* This method is deprecated in 10.8 and higher. On MacOS it has historically not done anything.
- */
-- (BOOL)performMnemonic:(NSString *)string NS_DEPRECATED_MAC(10_0, 10_8, "This method does nothing on macOS");
+- (BOOL)performMnemonic:(NSString *)string NS_DEPRECATED_MAC(10_0, 10_8, "This has always returned NO and had no effect on macOS");
 
 /* shouldDrawColor is no longer used by AppKit.
  */
 - (BOOL)shouldDrawColor NS_DEPRECATED_MAC(10_0, 10_10, "This method no longer does anything");
 
-/* The gState class of methods are deprecatd and in many cases did not do anything, or not what one would expect.
+/* The gState class of methods are deprecated and in many cases did not do anything, or not what one would expect.
  */
 - (NSInteger)gState NS_DEPRECATED_MAC(10_0, 10_10);
 - (void)allocateGState NS_DEPRECATED_MAC(10_0, 10_10);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h	2018-05-28 18:39:31.000000000 -0700
@@ -6,6 +6,7 @@
 */
 
 #import <Foundation/NSArray.h>
+#import <AppKit/NSKeyValueBinding.h>
 #import <AppKit/NSNib.h>
 #import <AppKit/NSNibDeclarations.h>
 #import <AppKit/NSResponder.h>
@@ -43,23 +44,23 @@
 } NS_ENUM_AVAILABLE_MAC(10_10);
 
 NS_CLASS_AVAILABLE(10_5, NA)
-@interface NSViewController : NSResponder <NSCoding, NSSeguePerforming, NSUserInterfaceItemIdentification> {
+@interface NSViewController : NSResponder <NSEditor, NSSeguePerforming, NSUserInterfaceItemIdentification> {
@@ -96,7 +97,7 @@
 */
 - (void)loadView;
 
-/* Conformance to KVB's NSEditor informal protocol. The default implementations of these methods pass on the message to each registered editor, which are typically controls in the nib that are bound to the nib file's owner. You can override these methods to customize what is done when your view's presentation to the user is about to end because, for example, the user has selected another of a set of views or hit a panel's OK button (committing time) or because the user has hit a panel's Cancel button (discarding time). This class also conforms to KVB's NSEditorRegistration informal protocol, but you're not encouraged to override those methods.
+/* Conformance to KVB's NSEditor informal protocol. The default implementations of these methods pass on the message to each registered editor, which are typically controls in the nib that are bound to the nib file's owner. You can override these methods to customize what is done when your view's presentation to the user is about to end because, for example, the user has selected another of a set of views or hit a panel's OK button (committing time) or because the user has hit a panel's Cancel button (discarding time). This class also conforms to KVB's NSEditorRegistration protocol, but you're not encouraged to override those methods.
 */
 - (void)commitEditingWithDelegate:(nullable id)delegate didCommitSelector:(nullable SEL)didCommitSelector contextInfo:(nullable void *)contextInfo;
 - (BOOL)commitEditing;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSVisualEffectView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSVisualEffectView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSVisualEffectView.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSVisualEffectView.h	2018-05-28 18:39:31.000000000 -0700
-/* The main material that this view displays.
- */
 NS_ASSUME_NONNULL_BEGIN
 
+/// The main material that this view displays.  Materials are dynamic, and their exact look depends on the view's effectiveAppearance, blendingMode, state, emphasized, and possibly other factors.
 typedef NS_ENUM(NSInteger, NSVisualEffectMaterial) {
-    // These first colors are abstract materials managed by AppKit and should be used when creating UI that needs to mimic these material types
-    // Many of these colors are dynamic and depend on the current NSAppearance set on the view (or its parent view)
-    NSVisualEffectMaterialAppearanceBased = 0, // Maps to Light or Dark, depending on the appearance set on the view
-    NSVisualEffectMaterialTitlebar = 3, // Mainly designed to be used for NSVisualEffectBlendingModeWithinWindow
-    /* A special material for selection. The material will vary depending on the effectiveAppearance, active state, and emphasized state.
-     */
+    /// The material used by window titlebars.
+    NSVisualEffectMaterialTitlebar = 3,
+    
+    /// The material used in some table views, menus, etc., to indicate selection.
     NSVisualEffectMaterialSelection = 4,
+    
+    /// The material used by menus.
     NSVisualEffectMaterialMenu NS_ENUM_AVAILABLE_MAC(10_11) = 5,
+    
+    /// The material used in the background of NSPopover windows.
     NSVisualEffectMaterialPopover NS_ENUM_AVAILABLE_MAC(10_11) = 6,
+    
+    /// The material used in the background of window sidebars.
     NSVisualEffectMaterialSidebar NS_ENUM_AVAILABLE_MAC(10_11) = 7,
+        
+    /// The material used in various in-line header or footer views (e.g., by NSTableView).
+    NSVisualEffectMaterialHeaderView NS_ENUM_AVAILABLE_MAC(10_14) = 10,
+    
+    /// The material used as the background of sheet windows.
+    NSVisualEffectMaterialSheet NS_ENUM_AVAILABLE_MAC(10_14) = 11,
+    
+    /// The material used by opaque window backgrounds.
+    NSVisualEffectMaterialWindowBackground NS_ENUM_AVAILABLE_MAC(10_14) = 12,
+    
+    /// The material used as the background of heads-up display (HUD) windows.
+    NSVisualEffectMaterialHUDWindow NS_ENUM_AVAILABLE_MAC(10_14) = 13,
+    
+    /// The material used as the background of full-screen modal UI.
+    NSVisualEffectMaterialFullScreenUI NS_ENUM_AVAILABLE_MAC(10_14) = 15,
+    
+    /// The material used as the background of tool tips.
+    NSVisualEffectMaterialToolTip NS_ENUM_AVAILABLE_MAC(10_14) = 17,
+    
+    /// The material used as the opaque background of content (e.g., by NSScrollView, NSTableView, NSCollectionView, etc.).
+    NSVisualEffectMaterialContentBackground NS_ENUM_AVAILABLE_MAC(10_14) = 18,
+    
+    /// The material used under window backgrounds.
+    NSVisualEffectMaterialUnderWindowBackground NS_ENUM_AVAILABLE_MAC(10_14) = 21,
+        
+    /// The material used as the background behind document pages.
+    NSVisualEffectMaterialUnderPageBackground NS_ENUM_AVAILABLE_MAC(10_14) = 22,
+    
+    /// A default material appropriate for the view's effectiveAppearance.  You should instead choose an appropriate semantic material.
+    NSVisualEffectMaterialAppearanceBased NS_ENUM_DEPRECATED_MAC(10_10, API_TO_BE_DEPRECATED, "Use a specific semantic material instead.") = 0,
     
-    // These next colors are specific palette colors that can be used to create a specific design or look that doesn’t fit into the above system defined materials
-    NSVisualEffectMaterialLight = 1,
-    NSVisualEffectMaterialDark = 2,
-    NSVisualEffectMaterialMediumLight NS_ENUM_AVAILABLE_MAC(10_11) = 8,
-    NSVisualEffectMaterialUltraDark NS_ENUM_AVAILABLE_MAC(10_11) = 9,
-} NS_ENUM_AVAILABLE_MAC(10_10);
+    // Materials with specific looks.  You should instead choose an appropriate semantic material.
+    NSVisualEffectMaterialLight NS_ENUM_DEPRECATED_MAC(10_10, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 1,
+    NSVisualEffectMaterialDark NS_ENUM_DEPRECATED_MAC(10_10, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 2,
+    NSVisualEffectMaterialMediumLight NS_ENUM_DEPRECATED_MAC(10_11, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 8,
+    NSVisualEffectMaterialUltraDark NS_ENUM_DEPRECATED_MAC(10_11, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 9,
+} NS_AVAILABLE_MAC(10_10);
                 
-/* How the view blends with things behind it.
- */
 typedef NS_ENUM(NSInteger, NSVisualEffectBlendingMode) {
-    NSVisualEffectBlendingModeBehindWindow, // Blends and blurs with the contents behind the window (such as the desktop or other windows). These can overlap, and the view lower in the hierarchy will "win".
-    NSVisualEffectBlendingModeWithinWindow, // Blends and blurs with contents behind the view in the current window only. For now, these cannot overlap each other. This mode REQUIRES layer-backing with view.wantsLayer = YES.
-} NS_ENUM_AVAILABLE_MAC(10_10);
+    /// Blend with the area behind the window (such as the Desktop or other windows).
+    NSVisualEffectBlendingModeBehindWindow,
+    
+    /// Blend with the area behind the view in the window.
+    NSVisualEffectBlendingModeWithinWindow,
+} NS_AVAILABLE_MAC(10_10);
 
-/* The material may look different when it is inactive. 
- */
 typedef NS_ENUM(NSInteger, NSVisualEffectState) {
-    NSVisualEffectStateFollowsWindowActiveState, // The backdrop automatically appears active when the window is active, and inactive when it is not active.
-    NSVisualEffectStateActive, // The backdrop is explicitly active, always
-    NSVisualEffectStateInactive, // The backdrop is explicitly inactive
-} NS_ENUM_AVAILABLE_MAC(10_10);
+    /// Use the active look only when the containing window is active.
+    NSVisualEffectStateFollowsWindowActiveState,
+    
+    /// Use the active look always.
+    NSVisualEffectStateActive,
+    
+    /// Use the inactive look always.
+    NSVisualEffectStateInactive,
+} NS_AVAILABLE_MAC(10_10);
 
-/* The NSVisualEffectView is the basis for all visual effects, including "vibrant" appearances. You can optionally set the appearance to [NSAppearance appearanceNamed:NSAppearanceNameVibrantDark] (or Light) to get the desired light or dark appearance. Combine this with an appropriate light or dark material to get the desired vibrant look. Combining NSAppearanceNameVibrantDark with a light material will look bad, and should not be done.
- */
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSVisualEffectView : NSView {
 @private
-/* The default value is NSVisualEffectMaterialAppearanceBased; the material is updated to be the correct material based on the appearance set on this view.
- */
+/// A value indicating which material is shown by the NSVisualEffectView.  See the comments on NSVisualEffectMaterial.  Defaults to NSVisualEffectMaterialAppearanceBased.  You should instead specify an appropriate semantic material value.  See the comments on NSVisualEffectMaterial.
 @property NSVisualEffectMaterial material;
 
-/*  Returns "Light" or "Dark" depending on the material selected.
-*/
-@property(readonly) NSBackgroundStyle interiorBackgroundStyle;
+/// An NSBackgroundStyle value that most closely matches the look of the material shown by the NSVisualEffectView.
+@property (readonly) NSBackgroundStyle interiorBackgroundStyle;
 
-/* How this backdrop view blurs its contents. It can either blend with the contents behind the window (NSVisualEffectBlendingModeBehindWindow -- the default), or within the current window (NSVisualEffectBlendingModeWithinWindow). The blending mode for the material NSVisualEffectMaterialTitlebar can only be NSVisualEffectBlendingModeWithinWindow.
- 
- The blendingMode NSVisualEffectBlendingModeWithinWindow requires setWantsLayer:YES to be done on the parent view that you desire to blend with.
-*/
+/// A value controlling how the NSVisualEffectView generates its material.  See the comments on NSVisualEffectBlendingMode.  Not all materials support both blending modes, so NSVisualEffectView may fall back to a more appropriate blending mode as needed.  Defaults to NSVisualEffectBlendingModeBehindWindow.
 @property NSVisualEffectBlendingMode blendingMode;
 
-/* The state defaults to NSVisualEffectStateFollowsWindowActiveState.
- */
+/// A value controlling when the NSVisualEffectView takes on the active look.  See the comments on NSVisualEffectState.  Defaults to NSVisualEffectStateFollowsWindowActiveState.
 @property NSVisualEffectState state;
 
-/* The mask image masks this view. It is best to set this to the smallest mask image possible and properly set the image.capInsets to inform the image on how to stretch the contents when it is used as a mask. Setting the maskImage on an NSVisualEffectView that is the window.contentView will correctly set the window's shadow.
- */
-@property(nullable, retain) NSImage *maskImage;
+/// An image whose alpha channel is used to mask the material generated by the NSVisualEffectView.  (It does not also mask subviews.)  Defaults to nil.  It is best to set this to the smallest mask image possible and properly set the image's capInsets property to stretch it.  Setting the maskImage on an NSVisualEffectView that is the contentView of a window will correctly influence the window's shadow.
+@property (nullable, retain) NSImage *maskImage;
 
-/* Some materials (currently only the Selection material) have a different look when the view is emphasized, meaning the view that is showing the selection has firstResponder status. The default value is NO.
- */
+/// When YES, the material takes on the emphasized look.  Defaults to NO.  Some, but not all, materials change their look when emphasized.  This is used to indicate that an associated view has firstResponder status.
 @property (getter=isEmphasized) BOOL emphasized NS_AVAILABLE_MAC(10_12);
 
-/* Some things this class overrides; it is required to call super if you subclass and override these.
- */
+// Some things this class overrides.  It is required to call super if you subclass NSVisualEffectView and override these.
+
 - (void)viewDidMoveToWindow NS_REQUIRES_SUPER;
 - (void)viewWillMoveToWindow:(nullable NSWindow *)newWindow NS_REQUIRES_SUPER;
 
 @end
 
 NS_ASSUME_NONNULL_END
-
-
-
-
-
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-05-28 18:39:31.000000000 -0700
@@ -19,6 +19,7 @@
 #import <AppKit/NSResponder.h>
 #import <AppKit/NSUserInterfaceItemIdentification.h>
 #import <AppKit/NSUserInterfaceValidation.h>
+#import <AppKit/NSMenu.h>
 
 #import <ApplicationServices/ApplicationServices.h>
 
@@ -79,13 +80,6 @@
     NSWindowSharingReadWrite = 2            // Window contents may be read or modified by another process
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
-typedef NS_ENUM(NSUInteger, NSWindowBackingLocation) {
-    NSWindowBackingLocationDefault = 0,		// System determines if window backing store is in VRAM or main memory
-    NSWindowBackingLocationVideoMemory = 1,		// Window backing store is in VRAM
-    NSWindowBackingLocationMainMemory = 2		// Window backing store is in main memory
-} NS_ENUM_AVAILABLE_MAC(10_5);
-
-
 typedef NS_OPTIONS(NSUInteger, NSWindowCollectionBehavior) {
     NSWindowCollectionBehaviorDefault = 0,
     NSWindowCollectionBehaviorCanJoinAllSpaces = 1 << 0,
@@ -141,7 +135,6 @@
 static const NSWindowLevel NSTornOffMenuWindowLevel = kCGTornOffMenuWindowLevel;
 static const NSWindowLevel NSMainMenuWindowLevel = kCGMainMenuWindowLevel;
 static const NSWindowLevel NSStatusWindowLevel = kCGStatusWindowLevel;
-static const NSWindowLevel NSDockWindowLevel NS_DEPRECATED_MAC(10_0, 10_13) = kCGDockWindowLevel;
 static const NSWindowLevel NSModalPanelWindowLevel = kCGModalPanelWindowLevel;
 static const NSWindowLevel NSPopUpMenuWindowLevel = kCGPopUpMenuWindowLevel;
 static const NSWindowLevel NSScreenSaverWindowLevel = kCGScreenSaverWindowLevel;
@@ -160,7 +153,6 @@
     NSWindowToolbarButton,
     NSWindowDocumentIconButton,
     NSWindowDocumentVersionsButton NS_ENUM_AVAILABLE_MAC(10_7) = 6,
-    NSWindowFullScreenButton NS_ENUM_DEPRECATED_MAC(10_7, 10_12, "The standard window button for NSWindowFullScreenButton is always nil; use NSWindowZoomButton instead"),
 };
 
 typedef NS_ENUM(NSInteger, NSWindowTitleVisibility) {
@@ -185,39 +177,40 @@
 }  NS_ENUM_AVAILABLE_MAC(10_12);
 
 
-typedef NSString * NSWindowFrameAutosaveName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSWindowTabbingIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSWindowFrameAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSWindowPersistableFrameDescriptor NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSWindowTabbingIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
-@interface NSWindow : NSResponder <NSAnimatablePropertyContainer, NSUserInterfaceValidations, NSUserInterfaceItemIdentification, NSAppearanceCustomization, NSAccessibilityElement, NSAccessibility>
+@interface NSWindow : NSResponder <NSAnimatablePropertyContainer, NSMenuItemValidation, NSUserInterfaceValidations, NSUserInterfaceItemIdentification, NSAppearanceCustomization, NSAccessibilityElement, NSAccessibility>
 {
@@ -360,24 +353,15 @@
 
 @property (readonly) BOOL inLiveResize    NS_AVAILABLE_MAC(10_6);
 
-// show/hide resize corner (does not affect whether window is resizable)
-@property BOOL showsResizeIndicator;
-
 @property NSSize resizeIncrements;
 @property NSSize aspectRatio;
 
 @property NSSize contentResizeIncrements;
 @property NSSize contentAspectRatio;
 
-- (void)disableFlushWindow;
-- (void)enableFlushWindow;
-@property (getter=isFlushWindowDisabled, readonly) BOOL flushWindowDisabled;
-- (void)flushWindow;
-- (void)flushWindowIfNeeded;
 @property BOOL viewsNeedDisplay;
 - (void)displayIfNeeded;
 - (void)display;
-@property (getter=isAutodisplay) BOOL autodisplay;
 
 @property BOOL preservesContentDuringLiveResize;
 
@@ -449,13 +433,17 @@
 /* Normally, application termination is prohibited when a modal window or sheet is open, without consulting the application delegate.  Some windows like the open panel or toolbar customization sheet should not prevent application termination.  -setPreventsApplicationTerminationWhenModal:NO on a modal window or sheet will override the default behavior and allow application termination to proceed, either through the sudden termination path if enabled, or on to the next step of consulting the application delegate.  By default, -preventsApplicationTerminationWhenModal returns YES */
 @property BOOL preventsApplicationTerminationWhenModal NS_AVAILABLE_MAC(10_6);
 
-/* New methods to convert window coordinates to screen coordinates */
+/* Methods to convert window coordinates to screen coordinates */
 - (NSRect)convertRectToScreen:(NSRect)rect NS_AVAILABLE_MAC(10_7);
 - (NSRect)convertRectFromScreen:(NSRect)rect NS_AVAILABLE_MAC(10_7);
+- (NSPoint)convertPointToScreen:(NSPoint)point NS_AVAILABLE_MAC(10_12);
+- (NSPoint)convertPointFromScreen:(NSPoint)point NS_AVAILABLE_MAC(10_12);
 
-/* New methods to convert to/from a pixel integral backing store space */
+/* Methods to convert to/from a pixel integral backing store space */
 - (NSRect)convertRectToBacking:(NSRect)rect NS_AVAILABLE_MAC(10_7);
 - (NSRect)convertRectFromBacking:(NSRect)rect NS_AVAILABLE_MAC(10_7);
+- (NSPoint)convertPointToBacking:(NSPoint)point NS_AVAILABLE_MAC(10_14);
+- (NSPoint)convertPointFromBacking:(NSPoint)point NS_AVAILABLE_MAC(10_14);
 
 /* Use NSIntegralRectWithOptions() to produce a backing store pixel aligned rectangle from the given input rectangle in window coordinates. */
 - (NSRect)backingAlignedRect:(NSRect)rect options:(NSAlignmentOptions)options NS_AVAILABLE_MAC(10_7);
@@ -466,7 +454,6 @@
 - (void)performClose:(nullable id)sender;
 - (void)performMiniaturize:(nullable id)sender;
 - (void)performZoom:(nullable id)sender;
-@property (getter=isOneShot) BOOL oneShot;
 - (NSData *)dataWithEPSInsideRect:(NSRect)rect;
 - (NSData *)dataWithPDFInsideRect:(NSRect)rect;
 - (void)print:(nullable id)sender;
@@ -498,14 +485,6 @@
 */
 @property NSWindowSharingType sharingType NS_AVAILABLE_MAC(10_5);
 
-/* -setPreferredBackingLocation: sets the preferred location for the window backing store.  In general, you should not use this API unless indicated by performance measurement. -preferredBackingLocation gets the preferred location for the window backing store.  This may be different from the actual location.
-*/
-@property NSWindowBackingLocation preferredBackingLocation NS_AVAILABLE_MAC(10_5);
-/* -backingLocation gets the current location of the window backing store.
-*/
-@property (readonly) NSWindowBackingLocation backingLocation NS_AVAILABLE_MAC(10_5);
-
-
 /* Reports whether threading of view drawing is enabled for this window.  Defaults to YES.
 */
 @property BOOL allowsConcurrentViewDrawing NS_AVAILABLE_MAC(10_6);
@@ -540,8 +519,8 @@
  */
 - (void)toggleFullScreen:(nullable id)sender NS_AVAILABLE_MAC(10_7);
 
-@property (readonly, copy) NSString *stringWithSavedFrame;
-- (void)setFrameFromString:(NSString *)string;
+@property (readonly, copy) NSWindowPersistableFrameDescriptor stringWithSavedFrame;
+- (void)setFrameFromString:(NSWindowPersistableFrameDescriptor)string;
 - (void)saveFrameUsingName:(NSWindowFrameAutosaveName)name;
 // Set force=YES to use setFrameUsingName on a non-resizable window
 - (BOOL)setFrameUsingName:(NSWindowFrameAutosaveName)name force:(BOOL)force;
@@ -583,7 +562,7 @@
 
 @property (getter=isSheet, readonly) BOOL sheet;
 
-/* Returns the window that the sheet is directly attached to. This is based on the logical attachment of the sheet, not appearance.
+/* Returns the window that the sheet is directly attached to. This is based on the logical attachment of the sheet, not visual attachment.
  This relationship exists starting when the sheet is begun (using NSApplication's -beginSheet:modalForWindow:modalDelegate:didEndSelector:contextInfo: or NSWindow's -beginSheet:completionHandler:), and ending once it is ordered out.
  
  Returns nil if the window is not a sheet or has no sheet parent.
@@ -600,9 +579,8 @@
 
 @property (nullable, weak) NSWindow *parentWindow;
 
-/* Returns NSGraphicsContext used to render the receiver's content on the screen for the calling thread.
-*/
-@property (nullable, readonly, strong) NSGraphicsContext *graphicsContext;
+/// If set, the receiver will inherit the appearance of that object, as well as use KVO to observe its effectiveAppearance for changes. Typically this is used for child windows that are shown from a parent window or specific view. Defaults to NSApp.
+@property (weak, null_resettable) NSObject<NSAppearanceCustomization> *appearanceSource NS_AVAILABLE_MAC(10_14);
 
 @property (nullable, strong) NSColorSpace *colorSpace NS_AVAILABLE_MAC(10_6);
 
@@ -723,7 +701,7 @@
 @interface NSWindow(NSEvent)
 /* Tracks events matching the supplied mask with the supplied tracking handler until the tracking handler explicitly terminates tracking. Each event is removed from the event queue then passed to the tracking handler. If a matching event does not exist in the event queue, then the main thread blocks in the specified runloop mode until an event of the requested type is received or the timeout expires. If the timeout expires, the tracking handler is called with a nil event. A negative timeout is interpreted as 0. Use NSEventDurationForever to never timeout. Tracking continues until *stop is set to YES. Calls to -nextEventMatchingMask:… are allowed inside the trackingHandler block. This method returns once tracking is terminated.
  */
-- (void)trackEventsMatchingMask:(NSEventMask)mask timeout:(NSTimeInterval)timeout mode:(NSRunLoopMode)mode handler:(void(NS_NOESCAPE ^)(NSEvent *__nullable event, BOOL *stop))trackingHandler NS_AVAILABLE_MAC(10_10);
+- (void)trackEventsMatchingMask:(NSEventMask)mask timeout:(NSTimeInterval)timeout mode:(NSRunLoopMode)mode handler:(void (NS_NOESCAPE ^)(NSEvent *__nullable event, BOOL *stop))trackingHandler NS_AVAILABLE_MAC(10_10);
 #if __LP64__
 - (nullable NSEvent *)nextEventMatchingMask:(NSEventMask)mask;
 - (nullable NSEvent *)nextEventMatchingMask:(NSEventMask)mask untilDate:(nullable NSDate *)expiration inMode:(NSRunLoopMode)mode dequeue:(BOOL)deqFlag;
@@ -915,12 +893,6 @@
 /* Upon receiving this notification, you can query the NSWindow for its current occlusion state. Note that this only notifies about changes in the state of the occlusion, not when the occlusion region changes. You can use this notification to increase responsiveness and save power, by halting any expensive calculations that the user can not see. */
 APPKIT_EXTERN NSNotificationName const NSWindowDidChangeOcclusionStateNotification NS_AVAILABLE_MAC(10_9);
 
-/* NSUnscaledWindowMask is deprecated and has no effect. The scale factor for a window backing store is dynamic and dependent on the screen it is placed on.
- */
-enum {
-    NSUnscaledWindowMask NS_ENUM_DEPRECATED_MAC(10_0, 10_9) = 1 << 11
-};
-
 @interface NSWindow(NSDeprecated)
 
 - (void)cacheImageInRect:(NSRect)rect NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
@@ -933,9 +905,9 @@
  */
 - (NSInteger)gState NS_DEPRECATED_MAC(10_0, 10_10, "This method is unused and should not be called.");
 
-/* The base/screen conversion methods are deprecated in 10.7 and later. Please use convertRectToScreen: or convertRectFromScreen: instead.  */
-- (NSPoint)convertBaseToScreen:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectToScreen: instead");
-- (NSPoint)convertScreenToBase:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectFromScreen: instead");
+/* The base/screen conversion methods are deprecated in 10.7 and later. Please use one of convertRectToScreen:, convertRectFromScreen:, convertPointToScreen:, or convertPointFromScreen: instead.  */
+- (NSPoint)convertBaseToScreen:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectToScreen: or -convertPointToScreen: instead");
+- (NSPoint)convertScreenToBase:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectFromScreen or -convertPointFromScreen: instead");
 
 /* This method is deprecated and should not be used by applications targeting Mac OS X 10.7 or later.
  The implementation of this method will always return 1.0.  Please use -convertRectToBacking: and -backingScaleFactor instead.
@@ -947,24 +919,57 @@
 /* canStoreColor has not been needed or used in a while and is deprecated. */
 - (BOOL)canStoreColor NS_DEPRECATED_MAC(10_0, 10_10, "This method does not do anything and should not be called.");
 
+- (void)disableFlushWindow NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.");
+- (void)enableFlushWindow NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.");
+@property (getter=isFlushWindowDisabled, readonly) BOOL flushWindowDisabled NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.");
+- (void)flushWindow NS_DEPRECATED_MAC(10_0, 10_14, "Allow AppKit's automatic deferred display mechanism to take care of flushing any graphics contexts as needed.");
+- (void)flushWindowIfNeeded NS_DEPRECATED_MAC(10_0, 10_14, "Allow AppKit's automatic deferred display mechanism to take care of flushing any graphics contexts as needed.");
+@property (getter=isAutodisplay) BOOL autodisplay NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to temporarily prevent AppKit's automatic deferred display mechanism from drawing.");
+
+/* Returns NSGraphicsContext used to render the receiver's content on the screen for the calling thread.
+ */
+@property (nullable, readonly, strong) NSGraphicsContext *graphicsContext NS_DEPRECATED_MAC(10_0, 10_14, "Add instances of NSView to display content in a window.");
+
+@property (getter=isOneShot) BOOL oneShot NS_DEPRECATED_MAC(10_0, 10_14, "This property does not do anything and should not be used");
+
+typedef NS_ENUM(NSUInteger, NSWindowBackingLocation) {
+    NSWindowBackingLocationDefault = 0,        // System determines if window backing store is in VRAM or main memory
+    NSWindowBackingLocationVideoMemory = 1,        // Window backing store is in VRAM
+    NSWindowBackingLocationMainMemory = 2        // Window backing store is in main memory
+} NS_ENUM_DEPRECATED_MAC(10_5, 10_14);
+
+@property NSWindowBackingLocation preferredBackingLocation NS_DEPRECATED_MAC(10_5, 10_14, "This property does not do anything and should not be used");
+@property (readonly) NSWindowBackingLocation backingLocation NS_DEPRECATED_MAC(10_5, 10_14, "This property does not do anything and should not be used");
+
+// showsResizeIndicator is soft-deprecated in 10.14. It is ignored on 10.7 and newer, and should not be used.
+@property BOOL showsResizeIndicator;
+
 @end
 
 /* Deprecated legacy style mask constants. Prefer to use NSWindowStyleMask values instead.
  */
-static const NSWindowStyleMask NSBorderlessWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskBorderless", 10.0, 10.12) = NSWindowStyleMaskBorderless;
-static const NSWindowStyleMask NSTitledWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskTitled", 10.0, 10.12) = NSWindowStyleMaskTitled;
-static const NSWindowStyleMask NSClosableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskClosable", 10.0, 10.12) = NSWindowStyleMaskClosable;
-static const NSWindowStyleMask NSMiniaturizableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskMiniaturizable", 10.0, 10.12) = NSWindowStyleMaskMiniaturizable;
-static const NSWindowStyleMask NSResizableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskResizable", 10.0, 10.12) = NSWindowStyleMaskResizable;
-static const NSWindowStyleMask NSTexturedBackgroundWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskTexturedBackground", 10.0, 10.12) = NSWindowStyleMaskTexturedBackground;
-static const NSWindowStyleMask NSUnifiedTitleAndToolbarWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskUnifiedTitleAndToolbar", 10.0, 10.12) = NSWindowStyleMaskUnifiedTitleAndToolbar;
-static const NSWindowStyleMask NSFullScreenWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskFullScreen", 10.0, 10.12) = NSWindowStyleMaskFullScreen;
-static const NSWindowStyleMask NSFullSizeContentViewWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskFullSizeContentView", 10.0, 10.12) = NSWindowStyleMaskFullSizeContentView;
-static const NSWindowStyleMask NSUtilityWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskUtilityWindow", 10.0, 10.12) = NSWindowStyleMaskUtilityWindow;
-static const NSWindowStyleMask NSDocModalWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskDocModalWindow", 10.0, 10.12) = NSWindowStyleMaskDocModalWindow;
-static const NSWindowStyleMask NSNonactivatingPanelMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskNonactivatingPanel", 10.0, 10.12) = NSWindowStyleMaskNonactivatingPanel;
-static const NSWindowStyleMask NSHUDWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskHUDWindow", 10.0, 10.12) = NSWindowStyleMaskHUDWindow;
+static const NSWindowStyleMask NSBorderlessWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskBorderless", 10_0, 10_12) = NSWindowStyleMaskBorderless;
+static const NSWindowStyleMask NSTitledWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskTitled", 10_0, 10_12) = NSWindowStyleMaskTitled;
+static const NSWindowStyleMask NSClosableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskClosable", 10_0, 10_12) = NSWindowStyleMaskClosable;
+static const NSWindowStyleMask NSMiniaturizableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskMiniaturizable", 10_0, 10_12) = NSWindowStyleMaskMiniaturizable;
+static const NSWindowStyleMask NSResizableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskResizable", 10_0, 10_12) = NSWindowStyleMaskResizable;
+static const NSWindowStyleMask NSTexturedBackgroundWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskTexturedBackground", 10_0, 10_12) = NSWindowStyleMaskTexturedBackground;
+static const NSWindowStyleMask NSUnifiedTitleAndToolbarWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskUnifiedTitleAndToolbar", 10_0, 10_12) = NSWindowStyleMaskUnifiedTitleAndToolbar;
+static const NSWindowStyleMask NSFullScreenWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskFullScreen", 10_0, 10_12) = NSWindowStyleMaskFullScreen;
+static const NSWindowStyleMask NSFullSizeContentViewWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskFullSizeContentView", 10_0, 10_12) = NSWindowStyleMaskFullSizeContentView;
+static const NSWindowStyleMask NSUtilityWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskUtilityWindow", 10_0, 10_12) = NSWindowStyleMaskUtilityWindow;
+static const NSWindowStyleMask NSDocModalWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskDocModalWindow", 10_0, 10_12) = NSWindowStyleMaskDocModalWindow;
+static const NSWindowStyleMask NSNonactivatingPanelMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskNonactivatingPanel", 10_0, 10_12) = NSWindowStyleMaskNonactivatingPanel;
+static const NSWindowStyleMask NSHUDWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskHUDWindow", 10_0, 10_12) = NSWindowStyleMaskHUDWindow;
+static const NSWindowStyleMask NSUnscaledWindowMask NS_DEPRECATED_MAC(10_0, 10_9, "NSUnscaledWindowMask is deprecated and has no effect. The scale factor for a window backing store is dynamic and dependent on the screen it is placed on.") = 1 << 11;
 
+/* Deprecated window button constants
+ */
+static const NSWindowButton NSWindowFullScreenButton NS_DEPRECATED_MAC(10_7, 10_12, "The standard window button for NSWindowFullScreenButton is always nil; use NSWindowZoomButton instead") = (NSWindowButton)7;
+
+/* Deprecated window levels
+ */
+static const NSWindowLevel NSDockWindowLevel NS_DEPRECATED_MAC(10_0, 10_13) = kCGDockWindowLevel;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h	2018-05-28 18:39:31.000000000 -0700
@@ -40,7 +40,7 @@
 
 
 /* The following keys can be used in the configuration dictionary of the launchApplicationAtURL:, openURL:, and openURL:withApplicationAtURL: methods.  Each key is optional, and if omitted, default behavior is applied. */
-typedef NSString * NSWorkspaceLaunchConfigurationKey NS_STRING_ENUM;
+typedef NSString * NSWorkspaceLaunchConfigurationKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationAppleEvent NS_AVAILABLE_MAC(10_6); //the first NSAppleEventDescriptor to send to the new app.  If an instance of the app is already running, this is sent to that app.
 APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArguments NS_AVAILABLE_MAC(10_6); //an NSArray of NSStrings, passed to the new app in the argv parameter.  Ignored if a new instance is not launched.
 APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationEnvironment NS_AVAILABLE_MAC(10_6); //an NSDictionary, mapping NSStrings to NSStrings, containing environment variables to set for the new app.  Ignored if a new instance is not launched.
@@ -223,7 +223,7 @@
 
 
 /* The following keys may be specified or returned in the options dictionary for setDesktopImageURL:forScreen:options:error: and desktopImageURLForScreen:options:. */
-typedef NSString * NSWorkspaceDesktopImageOptionKey NS_STRING_ENUM;
+typedef NSString * NSWorkspaceDesktopImageOptionKey NS_TYPED_ENUM;
 
 /* The value is an NSNumber containing an NSImageScaling.  If this is not specified, NSImageScaleProportionallyUpOrDown is used.  Note: NSImageScaleProportionallyDown is not currently supported.
  */
@@ -318,7 +318,7 @@
 
 
 /* Everything remaining in this header is deprecated and should not be used. */
-typedef NSString * NSWorkspaceFileOperationName NS_DEPRECATED_MAC(10_0, 10_11) NS_STRING_ENUM;
+typedef NSString * NSWorkspaceFileOperationName NS_DEPRECATED_MAC(10_0, 10_11) NS_TYPED_ENUM;
 
 @interface NSWorkspace (NSDeprecated)
 - (BOOL)openTempFile:(NSString *)fullPath NS_DEPRECATED_MAC(10_0, 10_6);

```
