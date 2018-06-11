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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h	2018-05-28 18:39:29.000000000 -0700
@@ -5,23 +5,24 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 NS_CLASS_AVAILABLE_MAC(10_13) @interface NSAccessibilityCustomAction : NSObject
 {
 @private
-    NSString *_name;
-    __weak id<NSObject> _target;
-    BOOL (^_handler)();
-    SEL _selector;
+    NSString *_name APPKIT_IVAR;
+    __weak id<NSObject> _target APPKIT_IVAR;
+    BOOL (^_handler)(void) APPKIT_IVAR;
+    SEL _selector APPKIT_IVAR;
 }
 
 /* Creates a custom action that performs the action via a block handler.
     The block should return whether the action was executed successfully or not.
     The return status will help accessibility clients know what to communicate back to the user.
 */
-- (instancetype)initWithName:(NSString *)name handler:(BOOL(^ _Nullable)())handler;
+- (instancetype)initWithName:(NSString *)name handler:(BOOL(^ _Nullable)(void))handler;
 
 /* Creates a custom action that performs the action via selector/target.
     The selector should have a signature that returns a BOOL for the success status of the execution.
@@ -32,7 +33,7 @@
 @property (copy) NSString *name;
 
 // The block that handles the execution of the action
-@property (nullable, copy) BOOL (^handler)();
+@property (nullable, copy) BOOL (^handler)(void);
 
 // The object that will perform the action via selector
 @property (nullable, weak) id<NSObject> target;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h	2018-05-28 18:39:29.000000000 -0700
@@ -83,10 +83,10 @@
 API_AVAILABLE(macos(10.13)) @interface NSAccessibilityCustomRotor : NSObject
 {
 @private
-    NSAccessibilityCustomRotorType _type;
-    NSString *_label;
-    __weak id<NSAccessibilityCustomRotorItemSearchDelegate> _itemSearchDelegate;
-    __weak id<NSAccessibilityElementLoading> _itemLoadingDelegate;
+    NSAccessibilityCustomRotorType _type APPKIT_IVAR;
+    NSString *_label APPKIT_IVAR;
+    __weak id<NSAccessibilityCustomRotorItemSearchDelegate> _itemSearchDelegate APPKIT_IVAR;
+    __weak id<NSAccessibilityElementLoading> _itemLoadingDelegate APPKIT_IVAR;
 }
 
 /*!
@@ -146,9 +146,9 @@
 API_AVAILABLE(macos(10.13)) @interface NSAccessibilityCustomRotorSearchParameters : NSObject
 {
 @private
-    NSAccessibilityCustomRotorItemResult *_currentItem;
-    NSAccessibilityCustomRotorSearchDirection _searchDirection;
-    NSString *_filterString;
+    NSAccessibilityCustomRotorItemResult *_currentItem APPKIT_IVAR;
+    NSAccessibilityCustomRotorSearchDirection _searchDirection APPKIT_IVAR;
+    NSString *_filterString APPKIT_IVAR;
 }
 
 /*!
@@ -182,11 +182,11 @@
 API_AVAILABLE(macos(10.13)) @interface NSAccessibilityCustomRotorItemResult : NSObject
 {
 @private
-    __weak id<NSAccessibilityElement> _targetElement;
+    __weak id<NSAccessibilityElement> _targetElement APPKIT_IVAR;
     
-    NSRange _targetRange;
-    NSString *_customLabel;
-    id<NSSecureCoding, NSObject> _itemLoadingToken;
+    NSRange _targetRange APPKIT_IVAR;
+    NSString *_customLabel APPKIT_IVAR;
+    id<NSSecureCoding, NSObject> _itemLoadingToken APPKIT_IVAR;
 }
 
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h	2018-05-28 18:39:29.000000000 -0700
@@ -6,7 +6,8 @@
 */
 
 #import <Foundation/Foundation.h>
-#import <AppKit/NSAccessibility.h>
+#import <AppKit/NSAccessibilityConstants.h>
+#import <AppKit/NSAccessibilityProtocols.h>
 
 /* An NSAccessibilityElement is used to convey information regarding onscreen UI through the  accessibility API for UI that may not already have a single backing object. For example, if a single NSView subclass draws 4 buttons, it would vend 4 NSAccessibilityElements as accessibilityChildren. Note that as long as the UI is around, the vendor of NSAccessibilityElements must maintain ownership of the NSAccessibilityElements. */
 
@@ -15,7 +16,7 @@
 NS_CLASS_AVAILABLE(10_10, NA)
 @interface NSAccessibilityElement : NSObject <NSAccessibility>
 {
-    id _private;
+    id _private APPKIT_IVAR;
 }
 
 + (id)accessibilityElementWithRole:(NSAccessibilityRole)role frame:(NSRect)frame label:(nullable NSString *)label parent:(nullable id)parent;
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSActionCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSActionCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSActionCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSActionCell.h	2018-05-28 18:39:29.000000000 -0700
@@ -12,10 +12,10 @@
 @interface NSActionCell : NSCell
 {
     /*All instance variables are private*/
-    NSInteger	_tag;        
-    id		_target;     
-    SEL		_action;     
-    id		_controlView; // this was always private, but it isn't used for storage of the control view now either.  Please use the accessors -[NSCell controlView] and -[NSCell setControlView:].      
+    NSInteger	_tag APPKIT_IVAR;
+    id		_target APPKIT_IVAR;
+    SEL		_action APPKIT_IVAR;
+    id		_controlView APPKIT_IVAR; // this was always private, but it isn't used for storage of the control view now either.  Please use the accessors -[NSCell controlView] and -[NSCell setControlView:].      
 }
 
 @property (nullable, weak) id target; // Target is weak for zeroing-weak compatible objects in apps linked on 10.10 or later. Otherwise the behavior of this property is 'assign’.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h	2018-05-28 18:39:29.000000000 -0700
@@ -40,42 +40,40 @@
 static const NSModalResponse NSAlertSecondButtonReturn = 1001;
 static const NSModalResponse NSAlertThirdButtonReturn = 1002;
 
-@interface NSAlert : NSObject
-{
-    @private
-    /*All instance variables are private*/
-    NSTextField *_informationField;
-    id  _first;
-    id  _second;
-    id  _third;
-    NSArray *_buttons;
-    NSPanel *_panel;
-    id  _messageField;
-    id  _imageView;
-    NSSize _minButtonSize;
-    CGFloat _buttonSpacing;
-    CGFloat _buttonPadding;
-    CGFloat _messagePadding;
-    CGFloat _buttonSpacingMaxX;
-    CGFloat _buttonSpacingY;
-    id _modalDelegate;
-    NSWindow *_docWindow;
-    SEL _didEndSelector;
-    SEL _didDismissSelector;
-    NSImage *_unbadgedImage;
-    NSSize _defaultPanelSize;
-    id _helpButton;
-    id _delegate;
-    NSAlertStyle _alertStyle;
-    id _helpAnchor;
-    BOOL _layoutDone;
-    BOOL _showsHelp;
-    BOOL _showsSuppressionButton;
+@interface NSAlert : NSObject {
+@private
+    NSTextField *_informationField APPKIT_IVAR;
+    id  _first APPKIT_IVAR;
+    id  _second APPKIT_IVAR;
+    id  _third APPKIT_IVAR;
+    NSArray *_buttons APPKIT_IVAR;
+    NSPanel *_panel APPKIT_IVAR;
+    id  _messageField APPKIT_IVAR;
+    id  _imageView APPKIT_IVAR;
+    NSSize _minButtonSize APPKIT_IVAR;
+    CGFloat _buttonSpacing APPKIT_IVAR;
+    CGFloat _buttonPadding APPKIT_IVAR;
+    CGFloat _messagePadding APPKIT_IVAR;
+    CGFloat _buttonSpacingMaxX APPKIT_IVAR;
+    CGFloat _buttonSpacingY APPKIT_IVAR;
+    id _modalDelegate APPKIT_IVAR;
+    NSWindow *_docWindow APPKIT_IVAR;
+    SEL _didEndSelector APPKIT_IVAR;
+    SEL _didDismissSelector APPKIT_IVAR;
+    NSImage *_unbadgedImage APPKIT_IVAR;
+    NSSize _defaultPanelSize APPKIT_IVAR;
+    id _helpButton APPKIT_IVAR;
+    id _delegate APPKIT_IVAR;
+    NSAlertStyle _alertStyle APPKIT_IVAR;
+    id _helpAnchor APPKIT_IVAR;
+    BOOL _layoutDone APPKIT_IVAR;
+    BOOL _showsHelp APPKIT_IVAR;
+    BOOL _showsSuppressionButton APPKIT_IVAR;
 #ifndef __OBJC2__
-    BOOL reserved;
+    BOOL reserved APPKIT_IVAR;
 #endif
-    id _suppressionButton;
-    id _accessoryView;
+    id _suppressionButton APPKIT_IVAR;
+    id _accessoryView APPKIT_IVAR;
 }
 
 
@@ -164,22 +162,18 @@
 
 @interface NSAlert (NSAlertDeprecated)
 
-/* This method is deprecated in 10.9 and will be formally deprecated in the following release.
- This was intended for use by apps migrating from the C-based API.  This uses alternate return codes that were compatible with this C-based API, but not with modern alerts, see NSAlertDefaultReturn, etc. in NSPanel.h
+/* This was intended for use by apps migrating from the C-based API.  This uses alternate return codes that were compatible with this C-based API, but not with modern alerts, see NSAlertDefaultReturn, etc. in NSPanel.h
  Alerts should be created with the -init method and setting properties.
  */
 + (NSAlert *)alertWithMessageText:(nullable NSString *)message defaultButton:(nullable NSString *)defaultButton alternateButton:(nullable NSString *)alternateButton otherButton:(nullable NSString *)otherButton informativeTextWithFormat:(NSString *)format, ... NS_FORMAT_FUNCTION(5,6) NS_DEPRECATED_MAC(10_3, 10_10, "Use -init instead");
 
-/* This method is deprecated in 10.9 and will be formally deprecated in the following release.
- -beginSheetModalForWindow:completionHandler: should be used instead.
- */
 - (void)beginSheetModalForWindow:(NSWindow *)window modalDelegate:(nullable id)delegate didEndSelector:(nullable SEL)didEndSelector contextInfo:(nullable void *)contextInfo NS_DEPRECATED_MAC(10_3, 10_10, "Use -beginSheetModalForWindow:completionHandler: instead");
 
 @end
 
-static const NSAlertStyle NSWarningAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleWarning", 10.3, 10.12) = NSAlertStyleWarning;
-static const NSAlertStyle NSInformationalAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleInformational", 10.3, 10.12) = NSAlertStyleInformational;
-static const NSAlertStyle NSCriticalAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleCritical", 10.3, 10.12) = NSAlertStyleCritical;
+static const NSAlertStyle NSWarningAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleWarning", 10_3, 10_12) = NSAlertStyleWarning;
+static const NSAlertStyle NSInformationalAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleInformational", 10_3, 10_12) = NSAlertStyleInformational;
+static const NSAlertStyle NSCriticalAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleCritical", 10_3, 10_12) = NSAlertStyleCritical;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2018-05-28 18:39:29.000000000 -0700
@@ -33,16 +33,16 @@
 
 @interface NSAnimation : NSObject <NSCopying, NSCoding> {
   @private
-    NSTimeInterval _duration;
-    NSAnimationProgress _currentProgress;
-    float _framesPerSecond;
-    __weak id<NSAnimationDelegate> _delegate;
-    NSDisplayLink1 *_displayLink;
-    NSTimeInterval _startTime;
-    NSMutableArray *_progressMarks;
-    NSAnimation *_startAnimation;
-    NSAnimation *_stopAnimation;
-    int _nextProgressMark;
+    NSTimeInterval _duration APPKIT_IVAR;
+    NSAnimationProgress _currentProgress APPKIT_IVAR;
+    float _framesPerSecond APPKIT_IVAR;
+    __weak id<NSAnimationDelegate> _delegate APPKIT_IVAR;
+    NSDisplayLink1 *_displayLink APPKIT_IVAR;
+    NSTimeInterval _startTime APPKIT_IVAR;
+    NSMutableArray *_progressMarks APPKIT_IVAR;
+    NSAnimation *_startAnimation APPKIT_IVAR;
+    NSAnimation *_stopAnimation APPKIT_IVAR;
+    int _nextProgressMark APPKIT_IVAR;
     struct __aFlags {
 	unsigned int delegateAnimationShouldStart:1;
 	unsigned int delegateAnimationDidStop:1;
@@ -54,17 +54,17 @@
         unsigned int sendProgressAllTheTime:1;
         unsigned int hasHandler:1;
 	unsigned int reserved:23;
-    } _aFlags;
+    } _aFlags APPKIT_IVAR;
     struct __aSettings {
 	unsigned int animationCurve:8;
 	unsigned int animationBlockingMode:2;
 	unsigned int reserved:22;
-    } _aSettings;
-    NSRunLoop *_scheduledRunLoop;
+    } _aSettings APPKIT_IVAR;
+    NSRunLoop *_scheduledRunLoop APPKIT_IVAR;
 #ifndef __OBJC2__
-    NSInteger _reserved2;
-    NSInteger _reserved3;
-    NSInteger _reserved4;
+    NSInteger _reserved2 APPKIT_IVAR;
+    NSInteger _reserved3 APPKIT_IVAR;
+    NSInteger _reserved4 APPKIT_IVAR;
 #endif
 }
 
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
-    NSArray                *_viewAnimations;
-    id                      _viewAnimationInfo;
-    id                      _windowAnimationInfo;
+    NSArray                *_viewAnimations APPKIT_IVAR;
+    id                      _viewAnimationInfo APPKIT_IVAR;
+    id                      _windowAnimationInfo APPKIT_IVAR;
 #ifndef __OBJC2__
-    NSUInteger                  _reserved4a;
-    NSUInteger                  _reserved4b;
-    NSUInteger                  _reserved4c;
+    NSUInteger                  _reserved4a APPKIT_IVAR;
+    NSUInteger                  _reserved4b APPKIT_IVAR;
+    NSUInteger                  _reserved4c APPKIT_IVAR;
     struct __vaFlags {
 	unsigned int reserved:32;
-    }                       _vaFlags;    
-    NSUInteger                  _reserved5;
-    NSUInteger                  _reserved6;
-    NSUInteger                  _reserved7;
-    NSUInteger                  _reserved8;
+    }                       _vaFlags APPKIT_IVAR;    
+    NSUInteger                  _reserved5 APPKIT_IVAR;
+    NSUInteger                  _reserved6 APPKIT_IVAR;
+    NSUInteger                  _reserved7 APPKIT_IVAR;
+    NSUInteger                  _reserved8 APPKIT_IVAR;
 #endif
 }
 
@@ -150,7 +150,7 @@
 
 @end
 
-typedef NSString * NSAnimatablePropertyKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAnimatablePropertyKey NS_SWIFT_BRIDGED_TYPEDEF;
 
 @protocol NSAnimatablePropertyContainer
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h	2018-05-28 18:39:29.000000000 -0700
@@ -17,16 +17,18 @@
 @interface NSAnimationContext : NSObject {
 @private
 #if !__LP64__
-    NSTimeInterval _duration;
-    id _reserved[4];
-    unsigned int _allowsImplicitAnimation:1;
-    unsigned int _isImplicitContext:1;
-    unsigned int __reserved:30;
+    NSTimeInterval _duration APPKIT_IVAR;
+    id _reserved[4] APPKIT_IVAR;
+    unsigned int _allowsImplicitAnimation:1 APPKIT_IVAR;
+    unsigned int _isImplicitContext:1 APPKIT_IVAR;
+    unsigned int __reserved:30 APPKIT_IVAR;
 #endif
 }
 
 + (void)runAnimationGroup:(void (NS_NOESCAPE ^)(NSAnimationContext * context))changes completionHandler:(nullable void (^)(void))completionHandler NS_AVAILABLE_MAC(10_7);
 
++ (void)runAnimationGroup:(void (NS_NOESCAPE ^)(NSAnimationContext * context))changes NS_AVAILABLE_MAC(10_12);
+
 + (void)beginGrouping;
 + (void)endGrouping;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2018-05-28 18:39:29.000000000 -0700
@@ -7,23 +7,24 @@
 
 #import <AppKit/AppKitDefines.h>
 #import <Foundation/NSObject.h>
+#import <Foundation/NSArray.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSString, NSBundle;
 
-typedef NSString * NSAppearanceName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAppearanceName NS_TYPED_EXTENSIBLE_ENUM;
 
 NS_CLASS_AVAILABLE_MAC(10_9)
-@interface NSAppearance : NSObject <NSCoding> {
+@interface NSAppearance : NSObject <NSSecureCoding> {
 @private
-    NSAppearanceName _name;
-    NSBundle *_bundle;
-    void *_private;
-    id _reserved;
-    id _auxiliary;
+    NSAppearanceName _name APPKIT_IVAR;
+    NSBundle *_bundle APPKIT_IVAR;
+    void *_private APPKIT_IVAR;
+    id _reserved APPKIT_IVAR;
+    id _auxiliary APPKIT_IVAR;
 #if !__LP64__
-    id _extra[2];
+    id _extra[2] APPKIT_IVAR;
 #endif
 }
 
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
@@ -14,6 +14,8 @@
 #import <AppKit/NSUserInterfaceLayout.h>
 #import <AppKit/NSPrintInfo.h>
 #import <AppKit/NSPasteboard.h>
+#import <AppKit/NSAppearance.h>
+#import <AppKit/NSMenu.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -65,6 +67,10 @@
 static const NSAppKitVersion NSAppKitVersionNumber10_12 = 1504;
 static const NSAppKitVersion NSAppKitVersionNumber10_12_1 = 1504.60;
 static const NSAppKitVersion NSAppKitVersionNumber10_12_2 = 1504.76;
+static const NSAppKitVersion NSAppKitVersionNumber10_13 = 1561;
+static const NSAppKitVersion NSAppKitVersionNumber10_13_1 = 1561.1;
+static const NSAppKitVersion NSAppKitVersionNumber10_13_2 = 1561.2;
+static const NSAppKitVersion NSAppKitVersionNumber10_13_4 = 1561.4;
 
 /* Modes passed to NSRunLoop */
 APPKIT_EXTERN NSRunLoopMode NSModalPanelRunLoopMode;
@@ -119,21 +125,21 @@
 // threading information
 typedef struct NSThreadPrivate _NSThreadPrivate;
 
-@interface NSApplication : NSResponder <NSUserInterfaceValidations, NSAccessibilityElement, NSAccessibility>
+@interface NSApplication : NSResponder <NSUserInterfaceValidations, NSMenuItemValidation, NSAccessibilityElement, NSAccessibility>
 {
     /*All instance variables are private*/
-    NSEvent            *_currentEvent;
-    id     		_windowList;
-    __weak id           _keyWindow;
-    __weak id           _mainWindow;
-    __weak id           _delegate;
-    id            	_hiddenList;
-    int                 _hiddenCount __unused;
-    NSInteger               _context;
-    void		*_appleEventSuspensionID;
-    __weak NSWindow            *_previousKeyWindowX;
-    short               _unusedApp;
-    short               _running;
+    NSEvent            *_currentEvent APPKIT_IVAR;
+    id     		_windowList APPKIT_IVAR;
+    __weak id           _keyWindow APPKIT_IVAR;
+    __weak id           _mainWindow APPKIT_IVAR;
+    __weak id           _delegate APPKIT_IVAR;
+    id            	_hiddenList APPKIT_IVAR;
+    int                 _hiddenCount __unused APPKIT_IVAR;
+    NSInteger               _context APPKIT_IVAR;
+    void		*_appleEventSuspensionID APPKIT_IVAR;
+    __weak NSWindow            *_previousKeyWindowX APPKIT_IVAR;
+    short               _unusedApp APPKIT_IVAR;
+    short               _running APPKIT_IVAR;
     struct __appFlags {
 	unsigned int        _hidden:1;
 	unsigned int        _appleEventActivationInProgress:1;
@@ -166,12 +172,14 @@
         unsigned int        _didTryRestoringPersistentState:1;
         unsigned int        _reservedN:1;
         unsigned int        _mightBeSwitching:1;
-    }                   _appFlags;
-    id                  _mainMenu;
-    id                  _openWindows;
-    id                  _unused[1];
-    id                  _eventDelegate;
-    _NSThreadPrivate     *_threadingSupport;
+    }                   _appFlags APPKIT_IVAR;
+    id                  _mainMenu APPKIT_IVAR;
+    id                  _openWindows APPKIT_IVAR;
+@private
+    NSAppearance       *_appearance APPKIT_IVAR;
+@protected
+    id                  _eventDelegate APPKIT_IVAR;
+    _NSThreadPrivate     *_threadingSupport APPKIT_IVAR;
 }
 
 APPKIT_EXTERN __kindof NSApplication * __null_unspecified NSApp;
@@ -217,7 +225,7 @@
 
 /*  Execute a block for each of the app's windows. Set *stop = YES if desired, to halt the enumeration early.
  */
-- (void)enumerateWindowsWithOptions:(NSWindowListOptions)options usingBlock:(void (NS_NOESCAPE ^) (NSWindow *window, BOOL *stop))block NS_AVAILABLE_MAC(10_12);
+- (void)enumerateWindowsWithOptions:(NSWindowListOptions)options usingBlock:(void (NS_NOESCAPE ^)(NSWindow *window, BOOL *stop))block NS_AVAILABLE_MAC(10_12);
 
 - (void)preventWindowOrdering;
 @property (readonly, copy) NSArray<NSWindow *> *windows;
@@ -274,6 +282,14 @@
 
 @end
 
+@interface NSApplication (NSAppearanceCustomization) <NSAppearanceCustomization>
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wavailability"
+@property (nullable, strong) NSAppearance *appearance NS_AVAILABLE_MAC(10_14);
+@property (readonly, strong) NSAppearance *effectiveAppearance NS_AVAILABLE_MAC(10_14);
+#pragma clang diagnostic pop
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
 
 /* Optional keys in -orderFrontStandardAboutPanelWithOptions: optionsDictionary */
-typedef NSString * NSAboutPanelOptionKey NS_STRING_ENUM;
+typedef NSString * NSAboutPanelOptionKey NS_TYPED_ENUM;
 /// NSAttributedString displayed in the info area of the panel. If not specified, contents obtained from "Credits.rtf" in [NSBundle mainBundle]; if not available, blank.
 APPKIT_EXTERN NSAboutPanelOptionKey const NSAboutPanelOptionCredits NS_AVAILABLE_MAC(10_13);
 /// NSString displayed in place of the default app name. If not specified, uses the value of CFBundleName (localizable). Fallback is [[NSProcessInfo processInfo] processName].
@@ -473,6 +496,8 @@
 - (void)enableRelaunchOnLogin NS_AVAILABLE_MAC(10_7);
 @end
 
+/* Soft deprecated. Please use NSApplication's registerForRemoteNotifications along with requestAuthorizationWithOptions: from the UserNotifications.framework to specify allowable notification types.
+*/
 typedef NS_OPTIONS(NSUInteger, NSRemoteNotificationType) {
     NSRemoteNotificationTypeNone NS_ENUM_AVAILABLE_MAC(10_7)    = 0,
     NSRemoteNotificationTypeBadge NS_ENUM_AVAILABLE_MAC(10_7)   = 1 << 0,
@@ -482,13 +507,19 @@
 
 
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
 
-
 /* An Application's startup function */
 
 APPKIT_EXTERN int NSApplicationMain(int argc, const char *__nonnull argv[__nonnull]);
@@ -508,7 +539,7 @@
 APPKIT_EXTERN void NSUpdateDynamicServices(void);
 APPKIT_EXTERN BOOL NSPerformService(NSString *itemName, NSPasteboard * __nullable pboard);
 
-typedef NSString * NSServiceProviderName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSServiceProviderName NS_SWIFT_BRIDGED_TYPEDEF;
 APPKIT_EXTERN void NSRegisterServicesProvider(id __nullable provider, NSServiceProviderName name); // apps should use -setServicesProvider
 APPKIT_EXTERN void NSUnregisterServicesProvider(NSServiceProviderName name);
 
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h	2018-05-28 18:39:29.000000000 -0700
@@ -17,10 +17,10 @@
 @interface NSArrayController : NSObjectController {
 @private
 #ifndef __OBJC2__
-    void *_reserved4;
+    void *_reserved4 APPKIT_IVAR;
 #endif
-    id _rearrangementExtensions;
-    NSMutableArray *_temporaryWorkObjects;
+    id _rearrangementExtensions APPKIT_IVAR;
+    NSMutableArray *_temporaryWorkObjects APPKIT_IVAR;
     struct __arrayControllerFlags {
         unsigned int _avoidsEmptySelection:1;
         unsigned int _preservesSelection:1;
@@ -38,13 +38,13 @@
         unsigned int _skipSortingAfterFetch:1;
         unsigned int _automaticallyRearrangesObjects:1;
         unsigned int _reservedArrayController:17;
-    } _arrayControllerFlags;
-    NSUInteger _observedIndexHint;
-    NSMutableIndexSet *_selectionIndexes;
-    NSMutableArray *_objects;
-    NSIndexSet *_cachedSelectedIndexes;
-    NSArray *_cachedSelectedObjects;
-    NSArray *_arrangedObjects;
+    } _arrayControllerFlags APPKIT_IVAR;
+    NSUInteger _observedIndexHint APPKIT_IVAR;
+    NSMutableIndexSet *_selectionIndexes APPKIT_IVAR;
+    NSMutableArray *_objects APPKIT_IVAR;
+    NSIndexSet *_cachedSelectedIndexes APPKIT_IVAR;
+    NSArray *_cachedSelectedObjects APPKIT_IVAR;
+    NSArray *_arrangedObjects APPKIT_IVAR;
 }
 
 - (void)rearrangeObjects;    // triggers rearranging the content objects for the user interface, including sorting and filtering; subclasses can override and invoke this method if any parameter that affects the arranged objects changes
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-05-28 18:39:29.000000000 -0700
@@ -1,6 +1,6 @@
 /*
         NSAttributedString.h
-        Copyright (c) 1994-2017, Apple Inc.
+        Copyright (c) 1994-2018, Apple Inc.
         All rights reserved.
  
         This file defines Application Kit extensions to NSAttributedString and NSMutableAttributedString.
@@ -51,7 +51,7 @@
 
 APPKIT_EXTERN NSAttributedStringKey NSTextAlternativesAttributeName NS_AVAILABLE_MAC(10_8); // An NSTextAlternatives object.  Used primarily as a temporary attribute, with primaryString equal to the substring for the range to which it is attached, and alternativeStrings representing alternatives for that string that may be presented to the user.
 
-APPKIT_EXTERN NSAttributedStringKey NSSpellingStateAttributeName;  // NSSpellingStateAttributeName is used and recognized only as a temporary attribute (see NSLayoutManager.h).  It indicates that spelling and/or grammar indicators should be shown for the specified characters, default 0: no spelling or grammar indicat
+APPKIT_EXTERN NSAttributedStringKey NSSpellingStateAttributeName;  // NSSpellingStateAttributeName is used and recognized only as a temporary attribute (see NSLayoutManager.h).  It indicates that spelling and/or grammar indicators should be shown for the specified characters, default 0: no spelling or grammar indicator
 
 
 APPKIT_EXTERN NSAttributedStringKey NSSuperscriptAttributeName; // NSNumber containing integer, default 0
@@ -59,20 +59,21 @@
 
 
 /************************ Attribute values ************************/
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
 
 // NSWritingDirectionFormatType values used by NSWritingDirectionAttributeName. It is or'ed with either NSWritingDirectionLeftToRight or NSWritingDirectionRightToLeft. Can specify the formatting controls defined by Unicode Bidirectional Algorithm.
@@ -82,7 +83,7 @@
 } NS_ENUM_AVAILABLE(10_11, 9_0);
 
 // NSTextEffectAttributeName values
-typedef NSString * NSTextEffectStyle NS_STRING_ENUM;
+typedef NSString * NSTextEffectStyle NS_TYPED_ENUM;
 APPKIT_EXTERN NSTextEffectStyle const NSTextEffectLetterpressStyle NS_AVAILABLE(10_10, 7_0);
 
 // Flag values supported for NSSpellingStateAttributeName as of Mac OS X version 10.5.  Prior to 10.5, any non-zero value caused the spelling indicator to be shown.
@@ -105,7 +106,7 @@
 
 /************************ Document formats ************************/
 
-typedef NSString * NSAttributedStringDocumentType NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAttributedStringDocumentType NS_TYPED_EXTENSIBLE_ENUM;
 
 // Supported document types for the NSDocumentTypeDocumentAttribute key in the document attributes dictionary.
 APPKIT_EXTERN NSAttributedStringDocumentType  NSPlainTextDocumentType NS_AVAILABLE(10_0, 7_0);
@@ -119,13 +120,13 @@
 APPKIT_EXTERN NSAttributedStringDocumentType NSOfficeOpenXMLTextDocumentType NS_AVAILABLE_MAC(10_5);
 APPKIT_EXTERN NSAttributedStringDocumentType NSOpenDocumentTextDocumentType NS_AVAILABLE_MAC(10_5);
 
-typedef NSString * NSTextLayoutSectionKey NS_STRING_ENUM;
+typedef NSString * NSTextLayoutSectionKey NS_TYPED_ENUM;
 
 // Keys for NSLayoutOrientationSectionsAttribute.
 APPKIT_EXTERN NSTextLayoutSectionKey  NSTextLayoutSectionOrientation NS_AVAILABLE(10_7, 7_0); // NSNumber containing NSTextLayoutOrientation value. default: NSTextLayoutOrientationHorizontal
 APPKIT_EXTERN NSTextLayoutSectionKey  NSTextLayoutSectionRange NS_AVAILABLE(10_7, 7_0); // NSValue containing NSRange representing a character range. default: a range covering the whole document
 
-typedef NSString * NSAttributedStringDocumentAttributeKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAttributedStringDocumentAttributeKey NS_TYPED_EXTENSIBLE_ENUM;
 
 // Keys for options and document attributes dictionaries.  They are in and out document properties used by both read/write methods.
 
@@ -182,7 +183,7 @@
 
 // The following are keys for various options that can be specified in the options dictionaries for the text import APIs below.  Except for NSTextSizeMultiplierDocumentOption and NSFileTypeDocumentOption, the values have been recognized for some time, but the actual identifier shown below was added in 10.4. If you want your app to run on earlier systems, you need to continue using the actual string value that these identifiers represent. The actual string value is specified in the comments below.
 
-typedef NSString * NSAttributedStringDocumentReadingOptionKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAttributedStringDocumentReadingOptionKey NS_TYPED_EXTENSIBLE_ENUM;
 
 APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSDocumentTypeDocumentOption;  // @"DocumentType", NSString indicating a document type to be forced when loading the document, specified as one of the NSDocumentTypeDocumentAttribute constants listed above
 APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSDefaultAttributesDocumentOption;  // @"DefaultAttributes", for plain text only; NSDictionary containing attributes to be applied to plain files
@@ -272,6 +273,15 @@
 @end
 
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
 };
 
 @interface NSBezierPath : NSObject <NSCopying, NSCoding>
 {
     @private
-    NSInteger _elementCount;
-    NSInteger _elementMax;
-    struct PATHSEGMENT *_head;
-    NSInteger _lastSubpathIndex;
-    void *_extraSegments;
-    CGFloat _lineWidth;
-    NSRect _controlPointBounds;
-    CGFloat _miterLimit;
-    CGFloat _flatness;
-    CGFloat *_dashedLinePattern;
-    NSUInteger _dashedLineCount;
-    CGFloat _dashedLinePhase;
-    void *_path;
-    NSInteger _extraSegmentCount;
-    NSInteger _extraSegmentMax;
+    NSInteger _elementCount APPKIT_IVAR;
+    NSInteger _elementMax APPKIT_IVAR;
+    struct PATHSEGMENT *_head APPKIT_IVAR;
+    NSInteger _lastSubpathIndex APPKIT_IVAR;
+    void *_extraSegments APPKIT_IVAR;
+    CGFloat _lineWidth APPKIT_IVAR;
+    NSRect _controlPointBounds APPKIT_IVAR;
+    CGFloat _miterLimit APPKIT_IVAR;
+    CGFloat _flatness APPKIT_IVAR;
+    CGFloat *_dashedLinePattern APPKIT_IVAR;
+    NSUInteger _dashedLineCount APPKIT_IVAR;
+    CGFloat _dashedLinePhase APPKIT_IVAR;
+    void *_path APPKIT_IVAR;
+    NSInteger _extraSegmentCount APPKIT_IVAR;
+    NSInteger _extraSegmentMax APPKIT_IVAR;
 #if !__LP64__    
-    id _private[2];
+    id _private[2] APPKIT_IVAR;
 #endif
     struct {
         unsigned int _flags:8;
         unsigned int _pathState:2;
 
         unsigned int _unused:22;
-    } _bpFlags;
+    } _bpFlags APPKIT_IVAR;
 }
 
 // Creating common paths.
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
 
 @interface NSBitmapImageRep : NSImageRep <NSSecureCoding> {
     /*All instance variables are private*/
+#if __OBJC2__
+    unsigned int _bytesPerRow;
+#endif /* __OBJC2__ */
     struct __bitmapRepFlags {
         unsigned int bitsPerPixel:8;	
 	unsigned int isPlanar:1;
@@ -89,14 +92,16 @@
         unsigned int bitmapFormat:3;
         unsigned int cgImageIsPrimary:1;
 	unsigned int compression:20;
-    } _moreRepFlags;
-    unsigned int _bytesPerRow;
-    volatile id _dataObj;
-    NSData *_tiffData;
-    id _properties;
+    } _moreRepFlags APPKIT_IVAR;
+#if !__OBJC2__
+    unsigned int _bytesPerRow APPKIT_IVAR;
+#endif /* !__OBJC2__ */
+    volatile id _dataObj APPKIT_IVAR;
+    NSData *_tiffData APPKIT_IVAR;
+    id _properties APPKIT_IVAR;
 }
 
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
 
-@interface NSBox : NSView
-{
+@interface NSBox : NSView {
     /* All instance variables are private */
-    id                  _titleCell;
-    id                  _contentView;
-    NSSize              _offsets;
-    NSRect              _borderRect;
-    NSRect              _titleRect;
+    id                  _titleCell APPKIT_IVAR;
+    id                  _contentView APPKIT_IVAR;
+    NSSize              _offsets APPKIT_IVAR;
+    NSRect              _borderRect APPKIT_IVAR;
+    NSRect              _titleRect APPKIT_IVAR;
     struct __bFlags {
         NSBorderType borderType:2;
         NSTitlePosition titlePosition:3;
@@ -48,55 +50,55 @@
         unsigned int boxType:3;
         unsigned int useSuperAddSubview:1;
         unsigned int _RESERVED:17;
-    } _bFlags;
-    id _unused;
+    } _bFlags APPKIT_IVAR;
+    id _unused APPKIT_IVAR;
 }
 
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
 
 
@@ -109,24 +79,24 @@
 @interface NSBrowser : NSControl
 {
     /* All instance variables are private */
-    id                           _nsreserved2;
-    SEL                          _nsreserved3;
-    __weak id                    _delegate;
-    SEL                          _doubleAction;
-    Class                        _matrixClass;
-    id                           _cellPrototype;
-    NSSize		         _columnSize;
-    short		         _numberOfVisibleColumns;
-    short		         _minColumnWidth;
-    short		         _firstVisibleColumn;
-    short		         _maxVisibleColumns;
-    NSMutableArray	        *_titles;
-    NSString		        *_pathSeparator;
-    NSMutableArray	        *_columns;
-    id                           _brAuxiliaryStorage;
-    NSString		        *_firstColumnTitle;
-    NSScroller		        *_scroller;
-    _Brflags                    _brflags;
+    id                           _nsreserved2 APPKIT_IVAR;
+    SEL                          _nsreserved3 APPKIT_IVAR;
+    __weak id                    _delegate APPKIT_IVAR;
+    SEL                          _doubleAction APPKIT_IVAR;
+    Class                        _matrixClass APPKIT_IVAR;
+    id                           _cellPrototype APPKIT_IVAR;
+    NSSize		         _columnSize APPKIT_IVAR;
+    short		         _numberOfVisibleColumns APPKIT_IVAR;
+    short		         _minColumnWidth APPKIT_IVAR;
+    short		         _firstVisibleColumn APPKIT_IVAR;
+    short		         _maxVisibleColumns APPKIT_IVAR;
+    NSMutableArray	        *_titles APPKIT_IVAR;
+    NSString		        *_pathSeparator APPKIT_IVAR;
+    NSMutableArray	        *_columns APPKIT_IVAR;
+    id                           _brAuxiliaryStorage APPKIT_IVAR;
+    NSString		        *_firstColumnTitle APPKIT_IVAR;
+    NSScroller		        *_scroller APPKIT_IVAR;
+    _Brflags                    _brflags APPKIT_IVAR;
 }
 
 @property (class, readonly) Class cellClass;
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
@@ -41,41 +41,7 @@
 };
 
 typedef struct __BCFlags {
-#ifdef __BIG_ENDIAN__
-    unsigned int        pushIn:1;
-    unsigned int        changeContents:1;
-    unsigned int        changeBackground:1;
-    unsigned int        changeGray:1;
-    unsigned int        lightByContents:1;
-    unsigned int        lightByBackground:1;
-    unsigned int        lightByGray:1;
-    unsigned int        drawing:1;
-    unsigned int        bordered:1;
-    unsigned int        imageOverlaps:1;
-    unsigned int        horizontal:1;
-    unsigned int        bottomOrLeft:1;
-    unsigned int        imageAndText:1;
-    unsigned int        imageSizeDiff:1;
-    unsigned int        hasKeyEquivalentInsteadOfImage:1;
-    unsigned int        inIntermediateDisclosure:1;
-    unsigned int        transparent:1;
-    unsigned int        inset:2;
-    unsigned int        doesNotDimImage:1;
-    unsigned int        suppressAXValueChangeNote:1;
-    unsigned int        isDrawingDisclosure:1;
-    unsigned int        hasTitleTextField:1;
-    unsigned int        useButtonImageSource:1;
-    unsigned int        isDrawingFocus:1;
-    unsigned int        allowTitleTightening:1;
-    unsigned int        imageHugsTitle:1;
-    unsigned int        shouldNotHighlightOnPerformClick:1;
-    unsigned int        leadingOrTrailing:1;
-    unsigned int        alwaysRadioExclusive:1;
-    unsigned int        hasOverlayView:1;
-    unsigned int        __reserved:1;
-#else
-    unsigned int        __reserved:1;
-    unsigned int        hasOverlayView:1;
+    unsigned int        __reserved:2;
     unsigned int        alwaysRadioExclusive:1;
     unsigned int        leadingOrTrailing:1;
     unsigned int        shouldNotHighlightOnPerformClick:1;
@@ -105,38 +71,28 @@
     unsigned int        changeBackground:1;
     unsigned int        changeContents:1;
     unsigned int        pushIn:1;
-#endif
 } _BCFlags;
 
 typedef struct __BCFlags2 {
-#ifdef __BIG_ENDIAN__
-    unsigned int	keyEquivalentModifierMask:24;
-    unsigned int	imageScaling:2;
-    unsigned int	bezelStyle2:1;
-    unsigned int	mouseInside:1;
-    unsigned int	showsBorderOnlyWhileMouseInside:1;
-    unsigned int	bezelStyle:3;
-#else
     unsigned int	bezelStyle:3;
     unsigned int	showsBorderOnlyWhileMouseInside:1;
     unsigned int	mouseInside:1;
     unsigned int	bezelStyle2:1;
     unsigned int	imageScaling:2;
     unsigned int	keyEquivalentModifierMask:24;
-#endif
 } _BCFlags2;
 
 @interface NSButtonCell : NSActionCell {
     /*All instance variables are private*/
-    NSString	       *_altContents;
-    id			_sound;
-    NSString	       *_keyEquivalent;
-    _BCFlags2		_bcFlags2;
-    unsigned short	_periodicDelay;
-    unsigned short	_periodicInterval;
-    _BCFlags            _bcFlags;
-    NSImage            *_normalImage;
-    id                  _alternateImageOrKeyEquivalentFont;
+    NSString	       *_altContents APPKIT_IVAR;
+    id			_sound APPKIT_IVAR;
+    NSString	       *_keyEquivalent APPKIT_IVAR;
+    _BCFlags2		_bcFlags2 APPKIT_IVAR;
+    unsigned short	_periodicDelay APPKIT_IVAR;
+    unsigned short	_periodicInterval APPKIT_IVAR;
+    _BCFlags            _bcFlags APPKIT_IVAR;
+    NSImage            *_normalImage APPKIT_IVAR;
+    id                  _alternateImageOrKeyEquivalentFont APPKIT_IVAR;
 }
 
 - (instancetype)initTextCell:(NSString *)string NS_DESIGNATED_INITIALIZER;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h	2018-05-28 18:39:29.000000000 -0700
@@ -16,7 +16,7 @@
 
 @interface NSCIImageRep : NSImageRep
 {
-    CIImage *_ciImage;
+    CIImage *_ciImage APPKIT_IVAR;
 }
 + (instancetype)imageRepWithCIImage:(CIImage *)image;
 - (instancetype)initWithCIImage:(CIImage *)image;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h	2018-05-28 18:39:29.000000000 -0700
@@ -14,9 +14,9 @@
 NS_CLASS_DEPRECATED_MAC(10_0, 10_6)
 @interface NSCachedImageRep : NSImageRep {
     /*All instance variables are private*/
-    NSPoint _origin;
-    NSWindow *_window;
-    void *_cache;
+    NSPoint _origin APPKIT_IVAR;
+    NSWindow *_window APPKIT_IVAR;
+    void *_cache APPKIT_IVAR;
 }
 
 /* References the specified rect within the window; the window is retained */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h	2018-05-28 18:39:29.000000000 -0700
@@ -23,19 +23,19 @@
 #if !__OBJC2__
 {
 @private
-    id _candidateViewController;
-    NSString *_customizationLabel;
+    id _candidateViewController APPKIT_IVAR;
+    NSString *_customizationLabel APPKIT_IVAR;
     
-    NSViewController *_inputContextViewController;
+    NSViewController *_inputContextViewController APPKIT_IVAR;
     
     struct {
         unsigned int _allowsIM:1;
         unsigned int _collapsed:1;
         unsigned int _isTextCompletionItem:1;
         unsigned int _reserved:29;
-    } _clfbiFlags;
+    } _clfbiFlags APPKIT_IVAR;
     
-    void *_candidateListTouchBarItemReserved[4] __unused;
+    void *_candidateListTouchBarItemReserved[4] __unused APPKIT_IVAR;
 }
 #endif
 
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
@@ -131,7 +129,7 @@
     unsigned int        isLoaded:1;
     unsigned int        truncateLastLine:1;
     unsigned int        dontActOnMouseUp:1;
-    unsigned int        isWhite:1;
+    unsigned int        isWhite:1 __unused;
     unsigned int        useUserKeyEquivalent:1;
     unsigned int        showsFirstResponder:1;
     unsigned int        focusRingType:2;
@@ -163,12 +161,12 @@
 @interface NSCell : NSObject <NSCopying, NSCoding, NSUserInterfaceItemIdentification, NSAccessibilityElement, NSAccessibility>
 {
     /*All instance variables are private*/
-    id _contents;
-    _CFlags _cFlags;
+    id _contents APPKIT_IVAR;
+    _CFlags _cFlags APPKIT_IVAR;
 @private
     // This variable should *only* be accessed through the following methods:
     // setImage:, image, setFont:, and font
-    id _support;
+    id _support APPKIT_IVAR;
 }
 
 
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
  
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h	2018-05-28 18:39:29.000000000 -0700
@@ -13,15 +13,15 @@
 NS_CLASS_AVAILABLE(10_10, NA)
 @interface NSClickGestureRecognizer : NSGestureRecognizer <NSCoding> {
 @private
-    NSInteger _flags;
-    NSPoint _location;
-    NSUInteger _buttonMask;
-    NSInteger _numberOfClicksRequired;
-    NSInteger _currentButtonCount;
-    NSInteger _activeButtonCount;
-    NSInteger _currentClickCount;
-    id _reserved0;
-    id _reserved1;
+    NSInteger _flags APPKIT_IVAR;
+    NSPoint _location APPKIT_IVAR;
+    NSUInteger _buttonMask APPKIT_IVAR;
+    NSInteger _numberOfClicksRequired APPKIT_IVAR;
+    NSInteger _currentButtonCount APPKIT_IVAR;
+    NSInteger _activeButtonCount APPKIT_IVAR;
+    NSInteger _currentClickCount APPKIT_IVAR;
+    id _reserved0 APPKIT_IVAR;
+    id _reserved1 APPKIT_IVAR;
 }
 
 /* bitfield of the button(s) required to recognize this click where bit 0 is the primary button, 1 is the secondary button, etc...
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2018-05-28 18:39:29.000000000 -0700
@@ -7,10 +7,6 @@
 
 #import <AppKit/NSView.h>
 
-#ifndef NSEDGEINSETS_DEFINED
-#import <AppKit/NSLayoutConstraint.h>
-#endif
-
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSColor, NSNotification;
@@ -18,19 +14,19 @@
 @interface NSClipView : NSView
 {
     /*All instance variables are private*/
-    NSColor             *_backgroundColor;
-    NSView              *_docView;
-    NSRect              _docRect;
-    NSRect              _oldDocFrame;
-    NSCursor            *_cursor;
-    id                  _scrollAnimationHelper;
-    struct __cvFlags {
-	unsigned int        __unused:1;
-	unsigned int        onlyUncovered:1;
-	unsigned int        reflectScroll:1;
-	unsigned int        usedByCell:1;
-	unsigned int	    scrollClipTo:1;
-	unsigned int	    noCopyOnScroll:1;
+    NSColor             *_backgroundColor APPKIT_IVAR;
+    NSView              *_docView APPKIT_IVAR;
+    NSRect              _docRect APPKIT_IVAR;
+    NSRect              _oldDocFrame APPKIT_IVAR;
+    NSCursor            *_cursor APPKIT_IVAR;
+    id                  _scrollAnimationHelper APPKIT_IVAR;
+    struct {
+        unsigned int        unused:1;
+        unsigned int        onlyUncovered:1;
+        unsigned int        reflectScroll:1;
+        unsigned int        usedByCell:1;
+        unsigned int	    scrollClipTo:1;
+        unsigned int	    noCopyOnScroll:1;
         unsigned int        drawsBackground:1;
         unsigned int        scrollInProgress:1;
         unsigned int        skipRemoveSuperviewCheck:1;
@@ -50,7 +46,7 @@
         unsigned int        isScrollDueToUserAction:1;
         unsigned int        hasOverlappingViews:1;
         unsigned int        automaticallyCalculateContentSize:1;
-    } _cvFlags;
+    } _cvFlags APPKIT_IVAR;
 }
 
 @property (copy) NSColor *backgroundColor;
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
@@ -92,7 +92,7 @@
 NS_CLASS_AVAILABLE_MAC(10_5)
 @interface NSCollectionViewItem : NSViewController <NSCopying, NSCollectionViewElement> {
 @private
-    __weak NSCollectionView *_collectionView;
+    __weak NSCollectionView *_collectionView APPKIT_IVAR;
     struct {
         unsigned int isSelected:1;
         unsigned int suppressSelectionChangedNotification:1;
@@ -105,9 +105,9 @@
         unsigned int dragging:1;
         unsigned int isTransientAccessibilityElement:1;
         unsigned int reserved:6;
-    } _cviFlags;
-    NSData *_cachedArchive;
-    id _reserved2 __unused;
+    } _cviFlags APPKIT_IVAR;
+    NSData *_cachedArchive APPKIT_IVAR;
+    id _reserved2 __unused APPKIT_IVAR;
 }
 
 /* Non-retained backlink to the containing CollectionView.
@@ -142,16 +142,16 @@
 NS_CLASS_AVAILABLE_MAC(10_5)
 @interface NSCollectionView : NSView <NSDraggingSource, NSDraggingDestination> {
 @private
-    NSArray *_content;
-    NSMutableIndexSet *_selectionIndexes;
-    NSCollectionViewItem *_itemPrototype;
-    NSSize _minItemSize;
-    NSSize _maxItemSize;
-    NSUInteger _maxGridRows;
-    NSUInteger _maxGridColumns;
-    NSArray *_backgroundColors;
-    NSMutableArray *_displayedItems;
-    NSTimeInterval _animationDuration;
+    NSArray *_content APPKIT_IVAR;
+    NSMutableIndexSet *_selectionIndexes APPKIT_IVAR;
+    NSCollectionViewItem *_itemPrototype APPKIT_IVAR;
+    NSSize _minItemSize APPKIT_IVAR;
+    NSSize _maxItemSize APPKIT_IVAR;
+    NSUInteger _maxGridRows APPKIT_IVAR;
+    NSUInteger _maxGridColumns APPKIT_IVAR;
+    NSArray *_backgroundColors APPKIT_IVAR;
+    NSMutableArray *_displayedItems APPKIT_IVAR;
+    NSTimeInterval _animationDuration APPKIT_IVAR;
     struct {
         unsigned int isFirstResponder:1;
         unsigned int invalidateItemViews:1;
@@ -160,7 +160,6 @@
         unsigned int avoidsEmptySelection:1;
         unsigned int superviewIsClipView:1;
         unsigned int needsUpdateGrid:1;
-        unsigned int needsUpdateBackground:1;
         unsigned int gridSettingsNeedUpdate:1;
         unsigned int guardSetFrameSize:1;
         unsigned int canDisplayItems:1;
@@ -176,31 +175,31 @@
         unsigned int visMode:1;
         unsigned int restoringState:1;
         unsigned int needsResize:1;
-        unsigned int reserved:9;
-    } _cvFlags;
-    id _delegate;
-    NSMutableArray *_backgroundLayers;
-    NSSize _storedFrameSize;
-    NSNib *_cachedNib;
-    BOOL *_animTimerCancel;
-    NSArray *_removedItems;
-    NSArray *_addedItems;
-    NSIndexSet *_addedItemIndexes;
-    BOOL *_resizeTimerCancel;
+        unsigned int reserved:10;
+    } _cvFlags APPKIT_IVAR;
+    id _delegate APPKIT_IVAR;
+    NSMutableArray *_backgroundLayers APPKIT_IVAR;
+    NSSize _storedFrameSize APPKIT_IVAR;
+    NSNib *_cachedNib APPKIT_IVAR;
+    BOOL *_animTimerCancel APPKIT_IVAR;
+    NSArray *_removedItems APPKIT_IVAR;
+    NSArray *_addedItems APPKIT_IVAR;
+    NSIndexSet *_addedItemIndexes APPKIT_IVAR;
+    BOOL *_resizeTimerCancel APPKIT_IVAR;
     
-    NSIndexSet *_draggedIndexes;
-    NSDragOperation _draggingSourceOperationMaskForLocal;
-    NSDragOperation _draggingSourceOperationMaskForNonLocal;
-    NSInteger _currentDropIndex;
-    NSInteger _currentDropSpaceIndex;
-    NSInteger _shiftRow;
-    NSDragOperation _currentDragOperation;
-    NSCollectionViewDropOperation _currentDropOperation;
-    id _draggingInfo;
-    BOOL *_dragTimerCancel;
+    NSIndexSet *_draggedIndexes APPKIT_IVAR;
+    NSDragOperation _draggingSourceOperationMaskForLocal APPKIT_IVAR;
+    NSDragOperation _draggingSourceOperationMaskForNonLocal APPKIT_IVAR;
+    NSInteger _currentDropIndex APPKIT_IVAR;
+    NSInteger _currentDropSpaceIndex APPKIT_IVAR;
+    NSInteger _shiftRow APPKIT_IVAR;
+    NSDragOperation _currentDragOperation APPKIT_IVAR;
+    NSCollectionViewDropOperation _currentDropOperation APPKIT_IVAR;
+    id _draggingInfo APPKIT_IVAR;
+    BOOL *_dragTimerCancel APPKIT_IVAR;
     
-    id _private;
-    void *_reserved[13];
+    id _private APPKIT_IVAR;
+    void *_reserved[13] APPKIT_IVAR;
 }
 
 #pragma mark *** Data Source / Model Objects ***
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h	2018-05-28 18:39:29.000000000 -0700
@@ -26,7 +26,7 @@
     struct {
         unsigned int invalidateDelegateMetrics:1;
         unsigned int invalidateAttributes:1;
-    } _flowLayoutInvalidationFlags;
+    } _flowLayoutInvalidationFlags APPKIT_IVAR;
 }
 #endif
 
@@ -67,34 +67,34 @@
         unsigned int sectionFootersFloat:1;
         unsigned int isSingleColumnOrRow:1;
         unsigned int collapsesSectionsToFirstItem:1;
-    } _gridLayoutFlags;
+    } _gridLayoutFlags APPKIT_IVAR;
     
-    CGFloat _interitemSpacing;
-    CGFloat _lineSpacing;
+    CGFloat _interitemSpacing APPKIT_IVAR;
+    CGFloat _lineSpacing APPKIT_IVAR;
     
-    CGSize _itemSize; // for the cases the delegate method is not implemented
-    CGSize _estimatedItemSize;
-    CGSize _headerReferenceSize;
-    CGSize _footerReferenceSize;
-    NSEdgeInsets _sectionInset;
-    
-    id _data;
-    CGSize _currentLayoutSize;
-    
-    NSMutableDictionary* _insertedItemsAttributesDict;
-    NSMutableDictionary* _insertedSectionHeadersAttributesDict;
-    NSMutableDictionary* _insertedSectionFootersAttributesDict;
-    NSMutableDictionary* _deletedItemsAttributesDict;
-    NSMutableDictionary* _deletedSectionHeadersAttributesDict;
-    NSMutableDictionary* _deletedSectionFootersAttributesDict;
+    CGSize _itemSize APPKIT_IVAR; // for the cases the delegate method is not implemented
+    CGSize _estimatedItemSize APPKIT_IVAR;
+    CGSize _headerReferenceSize APPKIT_IVAR;
+    CGSize _footerReferenceSize APPKIT_IVAR;
+    NSEdgeInsets _sectionInset APPKIT_IVAR;
+    
+    id _data APPKIT_IVAR;
+    CGSize _currentLayoutSize APPKIT_IVAR;
+    
+    NSMutableDictionary* _insertedItemsAttributesDict APPKIT_IVAR;
+    NSMutableDictionary* _insertedSectionHeadersAttributesDict APPKIT_IVAR;
+    NSMutableDictionary* _insertedSectionFootersAttributesDict APPKIT_IVAR;
+    NSMutableDictionary* _deletedItemsAttributesDict APPKIT_IVAR;
+    NSMutableDictionary* _deletedSectionHeadersAttributesDict APPKIT_IVAR;
+    NSMutableDictionary* _deletedSectionFootersAttributesDict APPKIT_IVAR;
     
-    NSCollectionViewScrollDirection _scrollDirection;
-    NSDictionary *_rowAlignmentsOptionsDictionary;
+    NSCollectionViewScrollDirection _scrollDirection APPKIT_IVAR;
+    NSDictionary *_rowAlignmentsOptionsDictionary APPKIT_IVAR;
     
-    CGPoint _contentOffsetAdjustment;
-    CGSize _contentSizeAdjustment;
+    CGPoint _contentOffsetAdjustment APPKIT_IVAR;
+    CGSize _contentSizeAdjustment APPKIT_IVAR;
     
-    NSMutableArray* _indexPathsToValidate;
+    NSMutableArray* _indexPathsToValidate APPKIT_IVAR;
 }
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h	2018-05-28 18:39:29.000000000 -0700
@@ -18,15 +18,15 @@
 #ifndef __OBJC2__
 {
 @private
-    NSUInteger _maxGridRows;
-    NSUInteger _maxGridColumns;
-    NSSize _minItemSize;
-    NSSize _maxItemSize;
-    NSEdgeInsets _margins;
-    CGFloat _minimumInteritemSpacing;
-    CGFloat _minimumLineSpacing;
-    NSArray *_backgroundColors;
-    id _glReserved[22];
+    NSUInteger _maxGridRows APPKIT_IVAR;
+    NSUInteger _maxGridColumns APPKIT_IVAR;
+    NSSize _minItemSize APPKIT_IVAR;
+    NSSize _maxItemSize APPKIT_IVAR;
+    NSEdgeInsets _margins APPKIT_IVAR;
+    CGFloat _minimumInteritemSpacing APPKIT_IVAR;
+    CGFloat _minimumLineSpacing APPKIT_IVAR;
+    NSArray *_backgroundColors APPKIT_IVAR;
+    id _glReserved[22] APPKIT_IVAR;
 }
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h	2018-05-28 18:39:29.000000000 -0700
@@ -25,7 +25,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSCollectionViewDecorationElementKind NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSCollectionViewDecorationElementKind NS_SWIFT_BRIDGED_TYPEDEF;
 
 /* The elementKind that NSCollectionView uses to identify an inter-item gap, when the proposedDropOperation is NSCollectionViewDropBefore.  A client can customize the default look of the inter-item gap drop target indicator by registering a supplementary view nib or class for this elementKind.  If your -collectionView:validateDrop:proposedIndexPath:dropOperation: method disallows NSCollectionViewDropBefore operations, the CollectionView won't show this indicator.
 */
@@ -40,15 +40,15 @@
 #ifndef __OBJC2__
 {
 @private
-    NSString* _elementKind;
-    NSString* _reuseIdentifier;
-    NSPoint _center;
-    NSSize _size;
-    NSRect _frame;
-    CGFloat _alpha;
-    CGFloat _reserved2[16];
-    NSIndexPath* _indexPath;
-    NSString *_isCloneString;
+    NSString* _elementKind APPKIT_IVAR;
+    NSString* _reuseIdentifier APPKIT_IVAR;
+    NSPoint _center APPKIT_IVAR;
+    NSSize _size APPKIT_IVAR;
+    NSRect _frame APPKIT_IVAR;
+    CGFloat _alpha APPKIT_IVAR;
+    CGFloat _reserved2[16] APPKIT_IVAR;
+    NSIndexPath* _indexPath APPKIT_IVAR;
+    NSString *_isCloneString APPKIT_IVAR;
     struct {
         unsigned int isCellKind:1;
         unsigned int isDecorationView:1;
@@ -57,9 +57,9 @@
         unsigned int isInterItemGap:1;
         unsigned int isInterSectionGap:1;
         unsigned int reserved:26;
-    } _layoutFlags;
-    NSInteger _zIndex;
-    id _reserved[32];
+    } _layoutFlags APPKIT_IVAR;
+    NSInteger _zIndex APPKIT_IVAR;
+    id _reserved[32] APPKIT_IVAR;
 }
 #endif
 
@@ -93,11 +93,11 @@
 #ifndef __OBJC2__
 {
 @private
-    NSIndexPath* _initialIndexPath;
-    NSIndexPath* _finalIndexPath;
-    NSCollectionUpdateAction _updateAction;
-    id _gap;
-    id _reserved[11];
+    NSIndexPath* _initialIndexPath APPKIT_IVAR;
+    NSIndexPath* _finalIndexPath APPKIT_IVAR;
+    NSCollectionUpdateAction _updateAction APPKIT_IVAR;
+    id _gap APPKIT_IVAR;
+    id _reserved[11] APPKIT_IVAR;
 }
 #endif
 
@@ -112,20 +112,20 @@
 #ifndef __OBJC2__
 {
 @private
-    NSMutableSet* _invalidatedItemIndexPaths;
-    NSMutableDictionary* _invalidatedSupplementaryIndexPaths;
-    NSMutableDictionary* _invalidatedDecorationIndexPaths;
-    NSArray* _updateItems;
+    NSMutableSet* _invalidatedItemIndexPaths APPKIT_IVAR;
+    NSMutableDictionary* _invalidatedSupplementaryIndexPaths APPKIT_IVAR;
+    NSMutableDictionary* _invalidatedDecorationIndexPaths APPKIT_IVAR;
+    NSArray* _updateItems APPKIT_IVAR;
     
-    CGPoint _contentOffsetAdjustment;
-    CGSize _contentSizeAdjustment;
+    CGPoint _contentOffsetAdjustment APPKIT_IVAR;
+    CGSize _contentSizeAdjustment APPKIT_IVAR;
     
     struct {
         unsigned int invalidateDataSource:1;
         unsigned int invalidateEverything:1;
         unsigned int reserved:30;
-    } _invalidationContextFlags;
-    id _reserved[6];
+    } _invalidationContextFlags APPKIT_IVAR;
+    id _reserved[6] APPKIT_IVAR;
 }
 #endif
 
@@ -151,40 +151,40 @@
 #ifndef __OBJC2__
 {
 @package
-    CGSize _collectionViewBoundsSize;
-    NSMutableDictionary* _initialAnimationLayoutAttributesDict;
-    NSMutableDictionary* _finalAnimationLayoutAttributesDict;
-    NSMutableDictionary* _deletedSupplementaryIndexPathsDict;
-    NSMutableDictionary* _insertedSupplementaryIndexPathsDict;
-    NSMutableDictionary* _deletedDecorationIndexPathsDict;
-    NSMutableDictionary* _insertedDecorationIndexPathsDict;
-    NSMutableIndexSet* _deletedSectionsSet;
-    NSMutableIndexSet* _insertedSectionsSet;
-    
-    NSMutableDictionary* _decorationViewClassDict;
-    NSMutableDictionary* _decorationViewNibDict;
-    NSMutableDictionary* _decorationViewExternalObjectsTables;
-    
-    NSCollectionViewLayout* _transitioningFromLayout;
-    NSCollectionViewLayout* _transitioningToLayout;
-    
-    NSCollectionViewLayoutInvalidationContext* _invalidationContext;
-    
-    CGRect _frame;
-    NSIndexSet* _sections;
-    NSIndexSet* _items;
-    NSArray* _elementKinds;
-    NSCollectionViewLayout* _siblingLayout;
-    CGPoint _layoutOffset;
-    NSUInteger _layoutOffsetEdges;
+    CGSize _collectionViewBoundsSize APPKIT_IVAR;
+    NSMutableDictionary* _initialAnimationLayoutAttributesDict APPKIT_IVAR;
+    NSMutableDictionary* _finalAnimationLayoutAttributesDict APPKIT_IVAR;
+    NSMutableDictionary* _deletedSupplementaryIndexPathsDict APPKIT_IVAR;
+    NSMutableDictionary* _insertedSupplementaryIndexPathsDict APPKIT_IVAR;
+    NSMutableDictionary* _deletedDecorationIndexPathsDict APPKIT_IVAR;
+    NSMutableDictionary* _insertedDecorationIndexPathsDict APPKIT_IVAR;
+    NSMutableIndexSet* _deletedSectionsSet APPKIT_IVAR;
+    NSMutableIndexSet* _insertedSectionsSet APPKIT_IVAR;
+    
+    NSMutableDictionary* _decorationViewClassDict APPKIT_IVAR;
+    NSMutableDictionary* _decorationViewNibDict APPKIT_IVAR;
+    NSMutableDictionary* _decorationViewExternalObjectsTables APPKIT_IVAR;
+    
+    NSCollectionViewLayout* _transitioningFromLayout APPKIT_IVAR;
+    NSCollectionViewLayout* _transitioningToLayout APPKIT_IVAR;
+    
+    NSCollectionViewLayoutInvalidationContext* _invalidationContext APPKIT_IVAR;
+    
+    CGRect _frame APPKIT_IVAR;
+    NSIndexSet* _sections APPKIT_IVAR;
+    NSIndexSet* _items APPKIT_IVAR;
+    NSArray* _elementKinds APPKIT_IVAR;
+    NSCollectionViewLayout* _siblingLayout APPKIT_IVAR;
+    CGPoint _layoutOffset APPKIT_IVAR;
+    NSUInteger _layoutOffsetEdges APPKIT_IVAR;
     
     struct {
         unsigned int inTransitionFromTransitionLayout:1;
         unsigned int inTransitionToTransitionLayout:1;
         unsigned int prepared:1;
         unsigned int reserved:29;
-    } _layoutFlags;
-    id _reserved[3];
+    } _layoutFlags APPKIT_IVAR;
+    id _reserved[3] APPKIT_IVAR;
 }
 #endif
 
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
-    NSCollectionViewLayout *_fromLayout;
-    NSCollectionViewLayout *_toLayout;
+    NSCollectionViewLayout *_fromLayout APPKIT_IVAR;
+    NSCollectionViewLayout *_toLayout APPKIT_IVAR;
     
-    CGRect _fromVisibleBounds;
-    CGRect _toVisibleBounds;
-    NSSize _contentSize;
+    CGRect _fromVisibleBounds APPKIT_IVAR;
+    CGRect _toVisibleBounds APPKIT_IVAR;
+    NSSize _contentSize APPKIT_IVAR;
     
-    BOOL _haveValidInfos;
-    CGFloat _transitionProgress;
+    BOOL _haveValidInfos APPKIT_IVAR;
+    CGFloat _transitionProgress APPKIT_IVAR;
     
-    NSMutableDictionary *_transitionInformationsDict;
-    NSMutableDictionary *_currentLayoutInfos;
+    NSMutableDictionary *_transitionInformationsDict APPKIT_IVAR;
+    NSMutableDictionary *_currentLayoutInfos APPKIT_IVAR;
     
-    BOOL _layoutIsValid;
+    BOOL _layoutIsValid APPKIT_IVAR;
     
-    NSMutableArray *_disappearingLayoutAttributes;
-    NSMutableArray *_appearingLayoutAttributes;
+    NSMutableArray *_disappearingLayoutAttributes APPKIT_IVAR;
+    NSMutableArray *_appearingLayoutAttributes APPKIT_IVAR;
     
-    CGFloat _accuracy;
+    CGFloat _accuracy APPKIT_IVAR;
 }
 #endif
 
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
 
 @class NSColor, NSBundle;
 
 @interface NSColorList : NSObject <NSSecureCoding> {
     /*All instance variables are private*/
-    NSMutableArray *_keyArray;
-    NSMutableArray *_colorArray;
-    CFMutableDictionaryRef _keyToIndexTable;
-    NSString *_name;
-    NSString *_printerType;
-    NSString *_fileName;
+    NSMutableArray *_keyArray APPKIT_IVAR;
+    NSMutableArray *_colorArray APPKIT_IVAR;
+    CFMutableDictionaryRef _keyToIndexTable APPKIT_IVAR;
+    NSString *_name APPKIT_IVAR;
+    NSString *_printerType APPKIT_IVAR;
+    NSString *_fileName APPKIT_IVAR;
     struct _colorListFlags {
 	unsigned int colorsLoaded:1;
 	unsigned int editable:1;
@@ -46,8 +46,8 @@
 #if __LP64__
 	unsigned int :32;
 #endif
-    } _flags;
-    id _clAuxiliaryStorage;
+    } _flags APPKIT_IVAR;
+    id _clAuxiliaryStorage APPKIT_IVAR;
 }
 
 /* Returns all color lists in the user's color list path, including those added at runtime. Creating a named color list and saving with writeToFile:nil will add it to this list; removeFile will remove it from this list. (That is what happens as the user creates and destroys color lists in the color panel.)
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
@@ -42,40 +42,40 @@
 @interface NSColorPanel : NSPanel
 {
     /*All instance variables are private*/
-    id			_colorSwatch;
-    id                  _accessoryContainerView;
-    id			_colorWell;
-    NSMutableArray     *_pickersWithLoadedViews;
-    id			_magnifyButton;
-    id			_middleView;
-    id			_opacitySlider;
-    id			_opacityText;
-    id			_opacityView;
-    id                  _modalButtons;
-    id			_pickerView;
-    id			_customViewsList;
-    id			_customPickerList;
-    id			_currViewObject;
-    id			_bottomConstraint;
-    id			_target;
-    id			_accessoryView;
-    SEL			_action;
-    NSSize		_minColorPanelSize;
-    NSSize		_maxColorPanelSize;
-    id                  _accessoryContainerViewHeight;
-    id                  _opacityViewHeight;
-    id                  _reserved1;
-    NSUInteger          _colorSettingSuppressionCount;
-    id			_resizeDimple;
-    BOOL                _reserved3;
-    BOOL		_reserved4;
-    BOOL		_handlingOpacityMoveAction;
-    BOOL		_ignoreConstraints;
-    BOOL		_continuous;
-    BOOL	        _reserved5;
-    BOOL		_stillInitializing;
-    BOOL                _hasModalAppearance;
-    id			_opacityTextController;
+    id			_colorSwatch APPKIT_IVAR;
+    id                  _accessoryContainerView APPKIT_IVAR;
+    id			_colorWell APPKIT_IVAR;
+    NSMutableArray     *_pickersWithLoadedViews APPKIT_IVAR;
+    id			_magnifyButton APPKIT_IVAR;
+    id			_middleView APPKIT_IVAR;
+    id			_opacitySlider APPKIT_IVAR;
+    id			_opacityText APPKIT_IVAR;
+    id			_opacityView APPKIT_IVAR;
+    id                  _modalButtons APPKIT_IVAR;
+    id			_pickerView APPKIT_IVAR;
+    id			_customViewsList APPKIT_IVAR;
+    id			_customPickerList APPKIT_IVAR;
+    id			_currViewObject APPKIT_IVAR;
+    id			_bottomConstraint APPKIT_IVAR;
+    id			_target APPKIT_IVAR;
+    id			_accessoryView APPKIT_IVAR;
+    SEL			_action APPKIT_IVAR;
+    NSSize		_minColorPanelSize APPKIT_IVAR;
+    NSSize		_maxColorPanelSize APPKIT_IVAR;
+    id                  _accessoryContainerViewHeight APPKIT_IVAR;
+    id                  _opacityViewHeight APPKIT_IVAR;
+    id                  _reserved1 APPKIT_IVAR;
+    NSUInteger          _colorSettingSuppressionCount APPKIT_IVAR;
+    id			_resizeDimple APPKIT_IVAR;
+    BOOL                _reserved3 APPKIT_IVAR;
+    BOOL		_reserved4 APPKIT_IVAR;
+    BOOL		_handlingOpacityMoveAction APPKIT_IVAR;
+    BOOL		_ignoreConstraints APPKIT_IVAR;
+    BOOL		_continuous APPKIT_IVAR;
+    BOOL	        _reserved5 APPKIT_IVAR;
+    BOOL		_stillInitializing APPKIT_IVAR;
+    BOOL                _hasModalAppearance APPKIT_IVAR;
+    id			_opacityTextController APPKIT_IVAR;
 }
 
 @property (class, readonly, strong) NSColorPanel *sharedColorPanel;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h	2018-05-28 18:39:29.000000000 -0700
@@ -12,9 +12,9 @@
 @interface NSColorPicker : NSObject <NSColorPickingDefault>
 {
     /*All instance variables are private*/
-    id _imageObject;
-    NSColorPanel *_colorPanel;
-    NSString *_buttonToolTip;
+    id _imageObject APPKIT_IVAR;
+    NSColorPanel *_colorPanel APPKIT_IVAR;
+    NSString *_buttonToolTip APPKIT_IVAR;
 }
 - (nullable instancetype)initWithPickerMask:(NSUInteger)mask colorPanel:(NSColorPanel *)owningColorPanel;
 @property (readonly, strong) NSColorPanel *colorPanel;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h	2018-05-28 18:39:29.000000000 -0700
@@ -14,24 +14,24 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSColorPickerTouchBarItem : NSTouchBarItem {
 @private
-    id _overlay;
-    NSString *_customizationLabel;
-    NSColor *_color;
-    __weak id _target;
-    SEL _action;
-    NSInteger _mode;
-    NSView *_view;
-    NSString *_buttonTitle;
-    NSImage *_buttonImage;
-    NSColorList *_colorList;
-    id _autounbinder;
-    NSArray<NSColorSpace *> *_allowedColorSpaces;
-    signed char _showsAlpha:1;
-    signed char _supportsPressAndHoldVariants:1;
-    signed char _enabled:1;
+    id _overlay APPKIT_IVAR;
+    NSString *_customizationLabel APPKIT_IVAR;
+    NSColor *_color APPKIT_IVAR;
+    __weak id _target APPKIT_IVAR;
+    SEL _action APPKIT_IVAR;
+    NSInteger _mode APPKIT_IVAR;
+    NSView *_view APPKIT_IVAR;
+    NSString *_buttonTitle APPKIT_IVAR;
+    NSImage *_buttonImage APPKIT_IVAR;
+    NSColorList *_colorList APPKIT_IVAR;
+    id _autounbinder APPKIT_IVAR;
+    NSArray<NSColorSpace *> *_allowedColorSpaces APPKIT_IVAR;
+    signed char _showsAlpha:1 APPKIT_IVAR;
+    signed char _supportsPressAndHoldVariants:1 APPKIT_IVAR;
+    signed char _enabled:1 APPKIT_IVAR;
 #if !__OBJC2__
-    unsigned int _colorPickerTouchBarItemReservedFlags:29 __unused;
-    void *_colorPickerTouchBarItemReserved[3] __unused;
+    unsigned int _colorPickerTouchBarItemReservedFlags:29 __unused APPKIT_IVAR;
+    void *_colorPickerTouchBarItemReserved[3] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h	2018-05-28 18:39:29.000000000 -0700
@@ -30,7 +30,7 @@
 
 NS_AUTOMATED_REFCOUNT_WEAK_UNAVAILABLE
 @interface NSColorSpace : NSObject <NSSecureCoding> {
-    id _profile;
+    id _profile APPKIT_IVAR;
     struct {
 	unsigned int colorSpaceID:8;
 	unsigned int storageType:3;
@@ -39,10 +39,10 @@
 #if __LP64__
 	unsigned int :32;
 #endif
-    } _flags;
-    void *__cgColorSpace;
-    void *__cgColorTransform;
-    void *_reserved[4];
+    } _flags APPKIT_IVAR;
+    void *__cgColorSpace APPKIT_IVAR;
+    void *__cgColorTransform APPKIT_IVAR;
+    void *_reserved[4] APPKIT_IVAR;
 }
 
 - (nullable instancetype)initWithICCProfileData:(NSData *)iccData;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h	2018-05-28 18:39:29.000000000 -0700
@@ -12,9 +12,9 @@
 @interface NSColorWell : NSControl
 {
     /*All instance variables are private*/
-    NSColor *_color;
-    id _reserved;
-    SEL _reserved2;
+    NSColor *_color APPKIT_IVAR;
+    id _reserved APPKIT_IVAR;
+    SEL _reserved2 APPKIT_IVAR;
     struct __cwFlags {
 	unsigned int        isActive:1;
 	unsigned int        isBordered:1;
@@ -22,7 +22,7 @@
 	unsigned int        isNotContinuous:1;
         unsigned int        refusesFR:1;
 	unsigned int	    reservedColorWell:27;
-    } _cwFlags;
+    } _cwFlags APPKIT_IVAR;
 }
 
 - (void)deactivate;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h	2018-05-28 18:39:29.000000000 -0700
@@ -40,7 +40,7 @@
 
 @interface NSComboBox : NSTextField {
     /*All instance variables are private*/
-    id _dataSource;
+    id _dataSource APPKIT_IVAR;
 }
 
 @property BOOL hasVerticalScroller;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h	2018-05-28 18:39:29.000000000 -0700
@@ -15,8 +15,8 @@
 
 @interface NSComboBoxCell : NSTextFieldCell   {
     /*All instance variables are private*/
-    id _delegate;
-    id _dataSource;
+    id _delegate APPKIT_IVAR;
+    id _dataSource APPKIT_IVAR;
     struct __cbcFlags {
         unsigned int usesDataSource:1;
         unsigned int completes:1;
@@ -27,14 +27,14 @@
         unsigned int synchronizingSelection:1;
         unsigned int reserved:9;
 	unsigned int visibleItems:16;
-    } _cbcFlags;
-    NSButtonCell *_buttonCell;
-    NSTableView *_tableView;
-    NSScrollView *_scrollView;
-    NSWindow *_popUp;
-    NSMutableArray *_popUpList;
-    NSRect *_cellFrame;
-    void *_reserved;
+    } _cbcFlags APPKIT_IVAR;
+    NSButtonCell *_buttonCell APPKIT_IVAR;
+    NSTableView *_tableView APPKIT_IVAR;
+    NSScrollView *_scrollView APPKIT_IVAR;
+    NSWindow *_popUp APPKIT_IVAR;
+    NSMutableArray *_popUpList APPKIT_IVAR;
+    NSRect *_cellFrame APPKIT_IVAR;
+    void *_reserved APPKIT_IVAR;
  }
 
 @property BOOL hasVerticalScroller;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h	2018-05-28 18:39:29.000000000 -0700
@@ -17,8 +17,8 @@
 @interface NSControl : NSView
 {
     /*All instance variables are private*/
-    NSControlAuxiliary *_aux;
-    id		_cell;
+    NSControlAuxiliary *_aux APPKIT_IVAR;
+    id		_cell APPKIT_IVAR;
     struct __conFlags {
         unsigned int enabled:1;
         unsigned int ignoreMultiClick:1;
@@ -31,7 +31,7 @@
         unsigned int hsmlwidth:1;
         unsigned int dontValidate:1;
         unsigned int reserved:22;
-    } _conFlags;
+    } _conFlags APPKIT_IVAR;
 }
 
 @property (nullable, weak) id target; // Target is weak for zeroing-weak compatible objects in apps linked on 10.10 or later. Otherwise the behavior of this property is 'assign’.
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
-    void *_reserved;
-    void *_reserved2;
+    void *_reserved APPKIT_IVAR;
+    void *_reserved2 APPKIT_IVAR;
 #endif
-    int _specialPurposeType;
-    id _bindingAdaptor;
-    NSMutableArray *_editors;
-    NSMutableArray *_declaredKeys;
-    NSMutableDictionary *_dependentKeyToModelKeyTable;
-    NSMutableDictionary *_modelKeyToDependentKeyTable;
-    NSMutableArray *_modelKeysToRefreshEachTime;
+    int _specialPurposeType APPKIT_IVAR;
+    id _bindingAdaptor APPKIT_IVAR;
+    NSMutableArray *_editors APPKIT_IVAR;
+    NSMutableArray *_declaredKeys APPKIT_IVAR;
+    NSMutableDictionary *_dependentKeyToModelKeyTable APPKIT_IVAR;
+    NSMutableDictionary *_modelKeyToDependentKeyTable APPKIT_IVAR;
+    NSMutableArray *_modelKeysToRefreshEachTime APPKIT_IVAR;
     struct __bindingsControllerFlags {
         unsigned int _alwaysPresentsApplicationModalAlerts:1;
         unsigned int _refreshesAllModelKeys:1;
         unsigned int _multipleObservedModelObjects:1;
         unsigned int _isEditing:1;
         unsigned int _reservedController:28;
-    } _bindingsControllerFlags;
+    } _bindingsControllerFlags APPKIT_IVAR;
 #if !__LP64__
-    NSMutableDictionary *_reservedOther;
+    NSMutableDictionary *_reservedOther APPKIT_IVAR;
 #endif
 @protected    // all instance variables are private
-    id _modelObservingTracker;
-    id _expectedObservingInfo;
-    id _singleValueAccessor;
+    id _modelObservingTracker APPKIT_IVAR;
+    id _expectedObservingInfo APPKIT_IVAR;
+    id _singleValueAccessor APPKIT_IVAR;
 }
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-- (void)objectDidBeginEditing:(id)editor;
-- (void)objectDidEndEditing:(id)editor;
+- (void)objectDidBeginEditing:(id<NSEditor>)editor;
+- (void)objectDidEndEditing:(id<NSEditor>)editor;
 - (void)discardEditing;
 - (BOOL)commitEditing;
 - (void)commitEditingWithDelegate:(nullable id)delegate didCommitSelector:(nullable SEL)didCommitSelector contextInfo:(nullable void *)contextInfo;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2018-05-28 18:39:29.000000000 -0700
@@ -17,14 +17,14 @@
 
 @interface NSCursor : NSObject <NSCoding> {
     /*All instance variables are private*/
-    NSPoint _hotSpot;
+    NSPoint _hotSpot APPKIT_IVAR;
     struct _cursorFlags {
 	unsigned int onMouseExited:1;
 	unsigned int onMouseEntered:1;
         unsigned int cursorType:8;
 	unsigned int :22;
-    } _flags;
-    id _image;
+    } _flags APPKIT_IVAR;
+    id _image APPKIT_IVAR;
 }
 
 /* Returns the application's current cursor. This is not necessarily the cursor that is currently being displayed on the system. If you need the currently displayed cursor, use currentSystemCursor.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h	2018-05-28 18:39:29.000000000 -0700
@@ -11,9 +11,15 @@
 
 @interface NSCustomImageRep : NSImageRep {
     /*All instance variables are private*/
-    SEL _drawMethod;
-    id _drawObject;
-    unsigned int _reserved;
+#if __OBJC2__
+    unsigned int _reserved APPKIT_IVAR;
+    SEL _drawMethod APPKIT_IVAR;
+    id _drawObject APPKIT_IVAR;
+#else /* __OBJC2__ */
+    SEL _drawMethod APPKIT_IVAR;
+    id _drawObject APPKIT_IVAR;
+    unsigned int _reserved APPKIT_IVAR;
+#endif /* __OBJC2__ */
 }
 // Note that the block passed to the below method may be invoked whenever and on whatever thread the image itself is drawn on. Care should be taken to ensure that all state accessed within the drawingHandler block is done so in a thread safe manner.
 - (instancetype)initWithSize:(NSSize)size flipped:(BOOL)drawingHandlerShouldBeCalledWithFlippedContext drawingHandler:(BOOL (^)(NSRect dstRect))drawingHandler NS_AVAILABLE_MAC(10_8);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h	2018-05-28 18:39:29.000000000 -0700
@@ -12,14 +12,14 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSCustomTouchBarItem : NSTouchBarItem {
 @private
-    NSView *_view;
-    NSViewController *_viewController;
-    NSString *_customizationLabel;
-    NSInteger _preferredPopoverTransposerPriority;
-    Class _preferredPopoverTransposerClass;
-    CGFloat _preferredZOrder;
+    NSView *_view APPKIT_IVAR;
+    NSViewController *_viewController APPKIT_IVAR;
+    NSString *_customizationLabel APPKIT_IVAR;
+    NSInteger _preferredPopoverTransposerPriority APPKIT_IVAR;
+    Class _preferredPopoverTransposerClass APPKIT_IVAR;
+    CGFloat _preferredZOrder APPKIT_IVAR;
 #if !__OBJC2__
-    void *_customTouchBarItemReserved[3] __unused;
+    void *_customTouchBarItemReserved[3] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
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
 
 /* An NSDataAsset instance provides access to a data entry in an asset catalog such as Images.xcassets. Data entries and image entries in asset catalogs do not share the same namespace. For example, if an asset catalog contains an image entry named @"foo" but no data entry named @"foo", [[NSDataAsset alloc] initWithName:@"foo"] will return nil.
 */
 
 NS_CLASS_AVAILABLE_MAC(10_11) @interface NSDataAsset : NSObject<NSCopying> {
-    void *_namedData;
+    void *_namedData APPKIT_IVAR;
 }
 
 - (instancetype)init NS_UNAVAILABLE;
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
@@ -40,9 +40,9 @@
 @interface NSDatePickerCell : NSActionCell
 {
 @private
-    NSTimeInterval _timeInterval;
-    NSDate *_minDate;
-    NSDate *_maxDate;
+    NSTimeInterval _timeInterval APPKIT_IVAR;
+    NSDate *_minDate APPKIT_IVAR;
+    NSDate *_maxDate APPKIT_IVAR;
     struct __dateCellFlags {
         unsigned int elements:16;
         unsigned int controlStyle:3;
@@ -53,19 +53,19 @@
         unsigned int digitsEntered:2;
         unsigned int forcesLeadingZeroes:1;
         unsigned int wrapsDateComponentArithmetic:1;
-    } _dcFlags;
-    __weak id<NSDatePickerCellDelegate> _delegate;
-    NSCalendar *_calendar;
-    NSLocale *_locale;
-    NSTimeZone *_timeZone;
-    NSColor *_backgroundColor;
-    NSColor *_textColor;
-    int _indexOfSelectedSubfield;
-    int _reserved0 __unused;
-    id _reserved1;
-    id _reserved2;
-    id _reserved3;
-    id _reserved4;
+    } _dcFlags APPKIT_IVAR;
+    __weak id<NSDatePickerCellDelegate> _delegate APPKIT_IVAR;
+    NSCalendar *_calendar APPKIT_IVAR;
+    NSLocale *_locale APPKIT_IVAR;
+    NSTimeZone *_timeZone APPKIT_IVAR;
+    NSColor *_backgroundColor APPKIT_IVAR;
+    NSColor *_textColor APPKIT_IVAR;
+    int _indexOfSelectedSubfield APPKIT_IVAR;
+    int _reserved0 __unused APPKIT_IVAR;
+    id _reserved1 APPKIT_IVAR;
+    id _reserved2 APPKIT_IVAR;
+    id _reserved3 APPKIT_IVAR;
+    id _reserved4 APPKIT_IVAR;
 }
 
 - (instancetype)initTextCell:(NSString *)string NS_DESIGNATED_INITIALIZER;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h	2018-05-28 18:39:29.000000000 -0700
@@ -31,23 +31,23 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSDictionaryController : NSArrayController {
 @private
-    void *_reserved5 __unused;
-    void *_reserved6 __unused;
-    void *_reserved7 __unused;
-	id _contentDictionary;
-	NSString *_initialKey;
-	id _initialValue;
-	NSUInteger _minimumInsertionKeyIndex;
-	NSString *_localizedKeyStringsFileName;
-	NSDictionary *_localizedKeyForKeyDictionary;
-	NSDictionary *_keyForLocalizedKeyDictionary;
-	NSArray *_includedKeys;
-	NSArray *_excludedKeys;
+    void *_reserved5 __unused APPKIT_IVAR;
+    void *_reserved6 __unused APPKIT_IVAR;
+    void *_reserved7 __unused APPKIT_IVAR;
+	id _contentDictionary APPKIT_IVAR;
+	NSString *_initialKey APPKIT_IVAR;
+	id _initialValue APPKIT_IVAR;
+	NSUInteger _minimumInsertionKeyIndex APPKIT_IVAR;
+	NSString *_localizedKeyStringsFileName APPKIT_IVAR;
+	NSDictionary *_localizedKeyForKeyDictionary APPKIT_IVAR;
+	NSDictionary *_keyForLocalizedKeyDictionary APPKIT_IVAR;
+	NSArray *_includedKeys APPKIT_IVAR;
+	NSArray *_excludedKeys APPKIT_IVAR;
     struct __dictionaryControllerFlags {
         unsigned int _deepCopiesValues:1;
         unsigned int _suppressBuildingDictionary:1;
         unsigned int _reservedDictionaryController:30;
-    } _dictionaryControllerFlags;
+    } _dictionaryControllerFlags APPKIT_IVAR;
 }
 
 - (NSDictionaryControllerKeyValuePair *)newObject;    // overridden from the superclass to create a key-value pair to represent an entry in the content dictionary of the controller; method is invoked for insertions of new key-value pairs as well as transforming existing dictionary entries into key-value pairs for display
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h	2018-05-28 18:39:29.000000000 -0700
@@ -19,19 +19,19 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSDockTile : NSObject {
     @private
-    __weak id _owner;
-    void *_dockContextRef;
-    NSView *_contentView;
-    NSView *_frameView;
-    NSView *_backstopView;
-    NSString *_badgeLabel;
+    __weak id _owner APPKIT_IVAR;
+    void *_dockContextRef APPKIT_IVAR;
+    NSView *_contentView APPKIT_IVAR;
+    NSView *_frameView APPKIT_IVAR;
+    NSView *_backstopView APPKIT_IVAR;
+    NSString *_badgeLabel APPKIT_IVAR;
     struct {
         unsigned int showsAppBadge:1;
         unsigned int reserved:31;
-    } _dFlags;
-    NSSize _dockTileSize;
-    id _miniViewController;
-    id reserved[4] __unused;
+    } _dFlags APPKIT_IVAR;
+    NSSize _dockTileSize APPKIT_IVAR;
+    id _miniViewController APPKIT_IVAR;
+    id reserved[4] __unused APPKIT_IVAR;
 }
 
 /* get the size of the dock tile, in screen coordinates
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
     @private
-    NSWindow *_window;
-    id _windowControllers;
-    NSURL *_fileURL;
-    NSString *_fileType;
-    NSPrintInfo *_printInfo;
-    long _documentReserved __unused;
-    NSView *savePanelAccessory __unused;
-    id _displayName;
-    id _privateData;
-    NSUndoManager *_undoManager;
+    NSWindow *_window APPKIT_IVAR;
+    id _windowControllers APPKIT_IVAR;
+    NSURL *_fileURL APPKIT_IVAR;
+    NSString *_fileType APPKIT_IVAR;
+    NSPrintInfo *_printInfo APPKIT_IVAR;
+    long _documentReserved __unused APPKIT_IVAR;
+    NSView *savePanelAccessory __unused APPKIT_IVAR;
+    id _displayName APPKIT_IVAR;
+    id _privateData APPKIT_IVAR;
+    NSUndoManager *_undoManager APPKIT_IVAR;
     struct __docFlags {
 	unsigned int inClose:1;
 	unsigned int hasUndoManager:1;
@@ -102,8 +104,8 @@
 	unsigned int hasInvalidRestorableState:1;
 	unsigned int hasEverHadInvalidRestorableState:1;
 	unsigned int RESERVED:25;
-    } _docFlags;
-    NSString *_savePanelSaveType;
+    } _docFlags APPKIT_IVAR;
+    NSString *_savePanelSaveType APPKIT_IVAR;
 }
 
 #pragma mark *** Initialization ***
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
     @private
-    id _documents;
-    id _moreVars;
-    NSArray *_cachedTypeDescriptions;
-    NSMutableDictionary *_recents;
-    int _recentsLimit;
+    id _documents APPKIT_IVAR;
+    id _moreVars APPKIT_IVAR;
+    NSArray *_cachedTypeDescriptions APPKIT_IVAR;
+    NSMutableDictionary *_recents APPKIT_IVAR;
+    int _recentsLimit APPKIT_IVAR;
 }
 
 #pragma mark *** The Shared Document Controller ***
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
 APPKIT_EXTERN NSDraggingImageComponentKey const NSDraggingImageComponentIconKey NS_AVAILABLE_MAC(10_7);
 APPKIT_EXTERN NSDraggingImageComponentKey const NSDraggingImageComponentLabelKey NS_AVAILABLE_MAC(10_7);
 
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSDraggingImageComponent : NSObject {
 @private
-    NSDraggingImageComponentKey _key;
-    id	_contents;
-    NSRect _frame;
+    NSDraggingImageComponentKey _key APPKIT_IVAR;
+    id	_contents APPKIT_IVAR;
+    NSRect _frame APPKIT_IVAR;
 }
 
 + (NSDraggingImageComponent *)draggingImageComponentWithKey:(NSDraggingImageComponentKey)key;
@@ -51,13 +51,13 @@
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSDraggingItem : NSObject {
 @private
-    id _item;
-    NSRect _frame;
-    NSArray *_components;
-    NSArray *(^_componentsProvider)(void);
+    id _item APPKIT_IVAR;
+    NSRect _frame APPKIT_IVAR;
+    NSArray *_components APPKIT_IVAR;
+    NSArray *(^_componentsProvider)(void) APPKIT_IVAR;
 #if !__LP64__
-    NSInteger _reserved1;
-    NSInteger _reserved2;
+    NSInteger _reserved1 APPKIT_IVAR;
+    NSInteger _reserved2 APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h	2018-05-28 18:39:29.000000000 -0700
@@ -19,30 +19,30 @@
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSDraggingSession : NSObject {
 @private
-    void *_private;
+    void *_private APPKIT_IVAR;
 #if !__LP64__
-    NSPoint _dragLocation;
+    NSPoint _dragLocation APPKIT_IVAR;
 #endif
-    NSPoint _offset;
-    id<NSDraggingSource> _source;
-    id _alternateDragSource;
-    id<NSDraggingSource> _filePromiseDragSource;
-    NSPasteboard *_pboard;
-    NSImage *_compositeImageCache;
+    NSPoint _offset APPKIT_IVAR;
+    id<NSDraggingSource> _source APPKIT_IVAR;
+    id _alternateDragSource APPKIT_IVAR;
+    id<NSDraggingSource> _filePromiseDragSource APPKIT_IVAR;
+    NSPasteboard *_pboard APPKIT_IVAR;
+    NSImage *_compositeImageCache APPKIT_IVAR;
 #if !__LP64__
-    id _filePromiseProviders;
+    id _filePromiseProviders APPKIT_IVAR;
 #endif
-    BOOL _animatesOnCancelOrFail;
+    BOOL _animatesOnCancelOrFail APPKIT_IVAR;
 #if !__LP64__    
-    BOOL _reservedBOOL1;
-    BOOL _reservedBOOL2;
-    BOOL _reservedBOOL3;
-    BOOL _reservedBOOL4;
-    BOOL _reservedBOOL5;
-    BOOL _reservedBOOL6;
-    BOOL _reservedBOOL7;
-    NSInteger _reservedInteger1;
-    NSInteger _reservedInteger2;
+    BOOL _reservedBOOL1 APPKIT_IVAR;
+    BOOL _reservedBOOL2 APPKIT_IVAR;
+    BOOL _reservedBOOL3 APPKIT_IVAR;
+    BOOL _reservedBOOL4 APPKIT_IVAR;
+    BOOL _reservedBOOL5 APPKIT_IVAR;
+    BOOL _reservedBOOL6 APPKIT_IVAR;
+    BOOL _reservedBOOL7 APPKIT_IVAR;
+    NSInteger _reservedInteger1 APPKIT_IVAR;
+    NSInteger _reservedInteger2 APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2018-05-28 18:39:29.000000000 -0700
@@ -33,27 +33,27 @@
 @interface NSDrawer : NSResponder <NSAccessibilityElement, NSAccessibility>
 {
     /* All instance variables are private */
-    NSDrawerState 	_drawerState;
-    NSDrawerState	_drawerNextState;
-    NSRectEdge 		_drawerEdge;
-    NSRectEdge 		_drawerNextEdge;
-    NSRectEdge 		_drawerPreferredEdge;
-    float 		_drawerPercent;
-    float 		_drawerPercentSaved;
-    CGFloat		_drawerLeadingOffset;
-    CGFloat		_drawerTrailingOffset;
-    NSLock 		*_drawerLock;
-    NSWindow		*_drawerWindow;
-    NSWindow 		*_drawerParentWindow;
-    NSWindow		*_drawerNextParentWindow;
-    NSString		*_drawerSaveName;
-    CFAbsoluteTime 	_drawerStartTime;
-    CFTimeInterval 	_drawerTotalTime;
-    CFRunLoopRef 	_drawerLoop;
-    CFRunLoopTimerRef 	_drawerTimer;
-    id 			_drawerDelegate;
-    unsigned int	_drawerFlags;
-    CFRunLoopObserverRef _drawerObserver;
+    NSDrawerState 	_drawerState APPKIT_IVAR;
+    NSDrawerState	_drawerNextState APPKIT_IVAR;
+    NSRectEdge 		_drawerEdge APPKIT_IVAR;
+    NSRectEdge 		_drawerNextEdge APPKIT_IVAR;
+    NSRectEdge 		_drawerPreferredEdge APPKIT_IVAR;
+    float 		_drawerPercent APPKIT_IVAR;
+    float 		_drawerPercentSaved APPKIT_IVAR;
+    CGFloat		_drawerLeadingOffset APPKIT_IVAR;
+    CGFloat		_drawerTrailingOffset APPKIT_IVAR;
+    NSLock 		*_drawerLock APPKIT_IVAR;
+    NSWindow		*_drawerWindow APPKIT_IVAR;
+    NSWindow 		*_drawerParentWindow APPKIT_IVAR;
+    NSWindow		*_drawerNextParentWindow APPKIT_IVAR;
+    NSString		*_drawerSaveName APPKIT_IVAR;
+    CFAbsoluteTime 	_drawerStartTime APPKIT_IVAR;
+    CFTimeInterval 	_drawerTotalTime APPKIT_IVAR;
+    CFRunLoopRef 	_drawerLoop APPKIT_IVAR;
+    CFRunLoopTimerRef 	_drawerTimer APPKIT_IVAR;
+    id 			_drawerDelegate APPKIT_IVAR;
+    unsigned int	_drawerFlags APPKIT_IVAR;
+    CFRunLoopObserverRef _drawerObserver APPKIT_IVAR;
 }
 
 - (instancetype)initWithContentSize:(NSSize)contentSize preferredEdge:(NSRectEdge)edge;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h	2018-05-28 18:39:29.000000000 -0700
@@ -13,9 +13,9 @@
 
 @interface NSEPSImageRep : NSImageRep {
     /*All instance variables are private*/
-    NSPoint _bBoxOrigin;
-    NSData *_epsData;
-    NSPDFImageRep* _pdfImageRep;
+    NSPoint _bBoxOrigin APPKIT_IVAR;
+    NSData *_epsData APPKIT_IVAR;
+    NSPDFImageRep* _pdfImageRep APPKIT_IVAR;
 }
 
 + (nullable instancetype)imageRepWithData:(NSData *)epsData;	/* Convenience of initWithData: */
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
@@ -316,14 +316,14 @@
 
 @interface NSEvent : NSObject <NSCopying, NSCoding> {
     /*All instance variables are private*/
-    NSEventType _type;
-    NSPoint _location;
-    unsigned int _modifierFlags;
-    id _WSTimestamp;
-    NSTimeInterval _timestamp;
-    NSInteger _windowNumber;
-    __weak NSWindow *_window;
-    NSGraphicsContext* _context;
+    NSEventType _type APPKIT_IVAR;
+    NSPoint _location APPKIT_IVAR;
+    unsigned int _modifierFlags APPKIT_IVAR;
+    id _WSTimestamp APPKIT_IVAR;
+    NSTimeInterval _timestamp APPKIT_IVAR;
+    NSInteger _windowNumber APPKIT_IVAR;
+    __weak NSWindow *_window APPKIT_IVAR;
+    NSGraphicsContext* _context APPKIT_IVAR;
     union {
         struct {
             int eventNumber;
@@ -396,11 +396,11 @@
         int tabletPointData[14];
         int tabletProximityData[14];
 #endif
-    } _data;
-    void *_eventRef;
+    } _data APPKIT_IVAR;
+    void *_eventRef APPKIT_IVAR;
 #if __LP64__
-    void *reserved1;
-    void *reserved2;
+    void *reserved1 APPKIT_IVAR;
+    void *reserved2 APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h	2018-05-28 18:39:29.000000000 -0700
@@ -19,18 +19,18 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSFilePromiseProvider : NSObject <NSPasteboardWriting> {
 @private
-    NSString *_fileType;
-    NSArray<NSString *> *_reservedA;
-    id _reservedB;
-    __weak id <NSFilePromiseProviderDelegate> _delegate;
-    id _userInfo;
-    NSURL *_destinationURL;
-    NSInteger _dragggingSequenceNumber;
+    NSString *_fileType APPKIT_IVAR;
+    NSArray<NSString *> *_reservedA APPKIT_IVAR;
+    id _reservedB APPKIT_IVAR;
+    __weak id <NSFilePromiseProviderDelegate> _delegate APPKIT_IVAR;
+    id _userInfo APPKIT_IVAR;
+    NSURL *_destinationURL APPKIT_IVAR;
+    NSInteger _dragggingSequenceNumber APPKIT_IVAR;
     struct {
         unsigned int valid;
         unsigned int reserved:31;
-    } _flags;
-    id _private __unused;
+    } _flags APPKIT_IVAR;
+    id _private __unused APPKIT_IVAR;
 }
 
 /* The UTI of the promised file type. An exception is thrown if the fileType does not conform to kUTTypeData or kUTTypeDirectory */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2018-05-28 18:39:29.000000000 -0700
@@ -18,21 +18,21 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSFilePromiseReceiver : NSObject <NSPasteboardReading> {
 @private
-    NSPasteboard *_pasteboard;
-    NSPasteboardItem *_pasteboardItem;
-    NSArray<NSString*> *_fileTypes;
-    NSArray<NSString *> *_reservedA;
-    NSArray<NSString*> *_fileNames;
-    NSArray<NSURL*> *_fileURLs;
-    NSOperationQueue *_operationQueue;
-    NSInteger _promiseType;
-    void (^_readerBlock)(NSURL *, NSError * __nullable);
+    NSPasteboard *_pasteboard APPKIT_IVAR;
+    NSPasteboardItem *_pasteboardItem APPKIT_IVAR;
+    NSArray<NSString*> *_fileTypes APPKIT_IVAR;
+    NSArray<NSString *> *_reservedA APPKIT_IVAR;
+    NSArray<NSString*> *_fileNames APPKIT_IVAR;
+    NSArray<NSURL*> *_fileURLs APPKIT_IVAR;
+    NSOperationQueue *_operationQueue APPKIT_IVAR;
+    NSInteger _promiseType APPKIT_IVAR;
+    void (^_readerBlock)(NSURL *, NSError * __nullable) APPKIT_IVAR;
     struct {
         unsigned int usesFileCoordination:1;
         unsigned int registered:1;
         unsigned int reserved:30;
-    } _flags;
-    id _private __unused;
+    } _flags APPKIT_IVAR;
+    id _private __unused APPKIT_IVAR;
 }
 
 /* A view must register what types it accepts via -registerForDraggedTypes:. Use this class method to get the file promise drag types that NSFilePromiseReceiver can accept, in order to register a view to accept promised files.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2018-05-28 18:39:29.000000000 -0700
@@ -23,9 +23,9 @@
 NS_AUTOMATED_REFCOUNT_WEAK_UNAVAILABLE
 @interface NSFont : NSObject <NSCopying, NSSecureCoding> {
     /* All instance variables are private */
-    NSString *_name;
-    CGFloat _size;
-    NSInteger _retainCount;
+    NSString *_name APPKIT_IVAR;
+    CGFloat _size APPKIT_IVAR;
+    NSInteger _retainCount APPKIT_IVAR;
     struct __fFlags {
         unsigned int _isScreenFont:1;
         unsigned int _systemFontType:8;
@@ -35,8 +35,8 @@
         unsigned int _inInstanceCache:1;
         unsigned int _appearanceSize:1;
         unsigned int _reserved2:13;
-    } _fFlags;
-    id _private;
+    } _fFlags APPKIT_IVAR;
+    id _private APPKIT_IVAR;
 }
 
 /********* Factory *********/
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
 
 @interface NSFontDescriptor: NSObject <NSCopying, NSSecureCoding> {
 /* All instance variables are private */
-    NSMutableDictionary *_attributes;
-    id _reserved1;
-    id _reserved2;
-    id _reserved3;
-    id _reserved4;
-    id _reserved5;
+    NSMutableDictionary *_attributes APPKIT_IVAR;
+    id _reserved1 APPKIT_IVAR;
+    id _reserved2 APPKIT_IVAR;
+    id _reserved3 APPKIT_IVAR;
+    id _reserved4 APPKIT_IVAR;
+    id _reserved5 APPKIT_IVAR;
 }
 
 /* Core attribute access */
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
 {
 /*All instance variables are private*/
 @private
-    NSFontPanel * _panel;
+    NSFontPanel * _panel APPKIT_IVAR;
 #ifndef __OBJC2__
-    unsigned int _fmReserved1;
+    unsigned int _fmReserved1 APPKIT_IVAR;
 #endif
-    SEL _action;
-    id _actionOrigin;
-    id _target;
-    NSFont *_selFont;
+    SEL _action APPKIT_IVAR;
+    id _actionOrigin APPKIT_IVAR;
+    id _target APPKIT_IVAR;
+    NSFont *_selFont APPKIT_IVAR;
     struct _fmFlags {
 	unsigned int multipleFont:1;
 	unsigned int disabled:1;
         unsigned int senderTagMode:2;
 	unsigned int _RESERVED:12;
-    } _fmFlags;
+    } _fmFlags APPKIT_IVAR;
 #ifndef __OBJC2__
-    unsigned short _fmReserved3;
+    unsigned short _fmReserved3 APPKIT_IVAR;
 #endif
-    id _delegate;
-    id _collections;
+    id _delegate APPKIT_IVAR;
+    id _collections APPKIT_IVAR;
 #ifndef __OBJC2__
-    id _hiddenCollections;
-    NSUInteger _fmReserved4;
+    id _hiddenCollections APPKIT_IVAR;
+    NSUInteger _fmReserved4 APPKIT_IVAR;
 #endif
 }
 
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
@@ -34,31 +43,31 @@
 NS_AUTOMATED_REFCOUNT_WEAK_UNAVAILABLE
 @interface NSFontPanel : NSPanel {
     /*All instance variables are private*/
-    NSFontManager *_manager;
-    NSArray *_collectionNames;
-    id _selection;
-    void *_carbonNotification; 
-    id _targetObject;
-
-    id			_familyList;
-    id                  _faceList;
-    id                  _sizeList;
-    id                  _mainCollectionList;
-    id			_sizeField;
-    id                  _sizeSlider;
-    id                  _sizeSliderBox;
-    id			_preview;
-    id			_previewContainer;
-    id                  _mainSplitView;
-    id			_mmCollectionList;	
-    id			_mmFamilyList;
-    id                  _mmFaceList;
-    id                  _mmSizeList;
-    id			_fullSizeHeightConstraint;
-    id                  _searchField;
-    id			_fixedListButton;
-    id		        _sliderButton; 
-    id		        _accessoryView; 
+    NSFontManager *_manager APPKIT_IVAR;
+    NSArray *_collectionNames APPKIT_IVAR;
+    id _selection APPKIT_IVAR;
+    void *_carbonNotification APPKIT_IVAR;
+    id _targetObject APPKIT_IVAR;
+
+    id			_familyList APPKIT_IVAR;
+    id                  _faceList APPKIT_IVAR;
+    id                  _sizeList APPKIT_IVAR;
+    id                  _mainCollectionList APPKIT_IVAR;
+    id			_sizeField APPKIT_IVAR;
+    id                  _sizeSlider APPKIT_IVAR;
+    id                  _sizeSliderBox APPKIT_IVAR;
+    id			_preview APPKIT_IVAR;
+    id			_previewContainer APPKIT_IVAR;
+    id                  _mainSplitView APPKIT_IVAR;
+    id			_mmCollectionList APPKIT_IVAR;
+    id			_mmFamilyList APPKIT_IVAR;
+    id                  _mmFaceList APPKIT_IVAR;
+    id                  _mmSizeList APPKIT_IVAR;
+    id			_fullSizeHeightConstraint APPKIT_IVAR;
+    id                  _searchField APPKIT_IVAR;
+    id			_fixedListButton APPKIT_IVAR;
+    id		        _sliderButton APPKIT_IVAR;
+    id		        _accessoryView APPKIT_IVAR;
     struct __fpFlags {
 	unsigned int	    setFontChange:1;
 	unsigned int	    setFontAttributeChange:1;
@@ -73,40 +82,43 @@
         unsigned int        _uiMode:8;
         unsigned int        _miniMode:1;
         unsigned int _reserved:13;
-    } _fpFlags;
+    } _fpFlags APPKIT_IVAR;
 
-    id			_regularModeBox; 
-    id			_miniModeBox; 
-    id			_sizeBox;
-    id			_collectionLabel; 
-    id			_sizeLabel; 
-    id                  _faceDivider;
-    id                  _familyLabel;
-    id			_sizeStyleButton; 
-    id			_newSizeField; 
-    id			_editSizeList; 
-    id			_editSizeListBox; 
-    id			_editSizeSliderBox; 
-    id			_editSizeSliderMaxField; 
-    id			_editSizeSliderMinField; 
-    id			_sizeEditWindow; 
-    id			_availableSizes; 
-
-    id _addCollectionButton;
-    id _removeCollectionButton;
-
-    CGFloat _fontPanelPreviewHeight; 
-    id _typographyPanel;
-    id _actionButton;
-    id _fontEffectsBox;
-    int _sizeStyle;
+    id			_regularModeBox APPKIT_IVAR;
+    id			_miniModeBox APPKIT_IVAR;
+    id			_sizeBox APPKIT_IVAR;
+    id			_collectionLabel APPKIT_IVAR;
+    id			_sizeLabel APPKIT_IVAR;
+    id                  _faceDivider APPKIT_IVAR;
+    id                  _familyLabel APPKIT_IVAR;
+    id			_sizeStyleButton APPKIT_IVAR;
+    id			_newSizeField APPKIT_IVAR;
+    id			_editSizeList APPKIT_IVAR;
+    id			_editSizeListBox APPKIT_IVAR;
+    id			_editSizeSliderBox APPKIT_IVAR;
+    id			_editSizeSliderMaxField APPKIT_IVAR;
+    id			_editSizeSliderMinField APPKIT_IVAR;
+    id			_sizeEditWindow APPKIT_IVAR;
+    id			_availableSizes APPKIT_IVAR;
+
+    id _addCollectionButton APPKIT_IVAR;
+    id _removeCollectionButton APPKIT_IVAR;
+
+    CGFloat _fontPanelPreviewHeight APPKIT_IVAR;
+    id _typographyPanel APPKIT_IVAR;
+    id _actionButton APPKIT_IVAR;
+    id _fontEffectsBox APPKIT_IVAR;
+    int _sizeStyle APPKIT_IVAR;
 
-    id _fontPanelToolbar;
-    id _fontPanelContentView;
+    id _fontPanelToolbar APPKIT_IVAR;
+    id _fontPanelContentView APPKIT_IVAR;
 
 #if !__LP64__
-    id _fpUnused[70];
+    id _fpUnused[69] APPKIT_IVAR;
 #endif /* !__LP64__ */
+
+@private
+    id _familyToFaceConstraint APPKIT_IVAR;
 }
 
 @property (class, readonly, strong) NSFontPanel *sharedFontPanel;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -12,11 +12,11 @@
 @interface NSFormCell : NSActionCell
 {
     /*All instance variables are private*/
-    CGFloat	_titleWidth;
-    id		_titleCell;
-    CGFloat	_titleEndPoint;
+    CGFloat	_titleWidth APPKIT_IVAR;
+    id		_titleCell APPKIT_IVAR;
+    CGFloat	_titleEndPoint APPKIT_IVAR;
 #if __LP64__
-    CGFloat    _preferredTextFieldWidth;
+    CGFloat    _preferredTextFieldWidth APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2018-05-28 18:39:30.000000000 -0700
@@ -32,25 +32,25 @@
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSGestureRecognizer : NSObject <NSCoding> {
   @private
-    NSMutableArray                   *_targets;
-    id                                _target;
-    SEL                               _action;
-    NSMutableArray                   *_delayedEvents;
-    NSView                           *_view;
-    NSEvent                          *_updateEvent;
-    id <NSGestureRecognizerDelegate>  _delegate;
-    NSMutableSet                     *_friends;
-    NSGestureRecognizerState          _state;
-    NSUInteger                        _gestureFlags;
-    NSUInteger                        _delayFlags;
+    NSMutableArray                   *_targets APPKIT_IVAR;
+    id                                _target APPKIT_IVAR;
+    SEL                               _action APPKIT_IVAR;
+    NSMutableArray                   *_delayedEvents APPKIT_IVAR;
+    NSView                           *_view APPKIT_IVAR;
+    NSEvent                          *_updateEvent APPKIT_IVAR;
+    id <NSGestureRecognizerDelegate>  _delegate APPKIT_IVAR;
+    NSMutableSet                     *_friends APPKIT_IVAR;
+    NSGestureRecognizerState          _state APPKIT_IVAR;
+    NSUInteger                        _gestureFlags APPKIT_IVAR;
+    NSUInteger                        _delayFlags APPKIT_IVAR;
     
-    NSMutableSet                     *_failureRequirements;
-    NSMutableSet                     *_failureDependents;
-    NSMutableSet                     *_dynamicFailureRequirements;
-    NSMutableSet                     *_dynamicFailureDependents;
-    id                                _failureMap;
+    NSMutableSet                     *_failureRequirements APPKIT_IVAR;
+    NSMutableSet                     *_failureDependents APPKIT_IVAR;
+    NSMutableSet                     *_dynamicFailureRequirements APPKIT_IVAR;
+    NSMutableSet                     *_dynamicFailureDependents APPKIT_IVAR;
+    id                                _failureMap APPKIT_IVAR;
     
-    id                                _reserved;
+    id                                _reserved APPKIT_IVAR;
 }
 
 /* valid action method signatures:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h	2018-05-28 18:39:30.000000000 -0700
@@ -11,7 +11,7 @@
 
 @interface NSGlyphInfo : NSObject <NSCopying, NSSecureCoding> {
     @package
-    NSString *_baseString;
+    NSString *_baseString APPKIT_IVAR;
 }
 
 + (nullable NSGlyphInfo *)glyphInfoWithCGGlyph:(CGGlyph)glyph forFont:(NSFont *)font baseString:(NSString *)string API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2018-05-28 18:39:30.000000000 -0700
@@ -9,6 +9,7 @@
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -49,13 +50,13 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSGradient : NSObject <NSCopying, NSCoding> {
 @private
-    NSArray *_colorArray;
-    NSColorSpace *_colorSpace;
-    void *_functionRef;
-    void *_componentArray;
-    void *_reserved1 __unused;
-    void *_reserved2 __unused;
-    void *_reserved3 __unused;
+    NSArray *_colorArray APPKIT_IVAR;
+    NSColorSpace *_colorSpace APPKIT_IVAR;
+    void *_functionRef APPKIT_IVAR;
+    void *_componentArray APPKIT_IVAR;
+    void *_reserved1 __unused APPKIT_IVAR;
+    void *_reserved2 __unused APPKIT_IVAR;
+    void *_reserved3 __unused APPKIT_IVAR;
 }
 
 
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h	2018-05-28 18:39:30.000000000 -0700
@@ -48,19 +48,19 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSGridView : NSView {
 @private
-    NSGridCellPlacement _xPlacement;
-    NSGridCellPlacement _yPlacement;
-    NSGridRowAlignment _rowAlignment;
-    CGFloat _rowSpacing;
-    CGFloat _colSpacing;
-    NSMutableArray *_columns;
-    NSMutableArray *_rows;
-    NSMapTable *_cellTable;
-    NSInteger _currentConstraintGeneration;
+    NSGridCellPlacement _xPlacement APPKIT_IVAR;
+    NSGridCellPlacement _yPlacement APPKIT_IVAR;
+    NSGridRowAlignment _rowAlignment APPKIT_IVAR;
+    CGFloat _rowSpacing APPKIT_IVAR;
+    CGFloat _colSpacing APPKIT_IVAR;
+    NSMutableArray *_columns APPKIT_IVAR;
+    NSMutableArray *_rows APPKIT_IVAR;
+    NSMapTable *_cellTable APPKIT_IVAR;
+    NSInteger _currentConstraintGeneration APPKIT_IVAR;
 #if !__OBJC2__
-    id  _reserved __unused;
-    id  _reserved2 __unused;
-    id  _reserved3 __unused;
+    id  _reserved __unused APPKIT_IVAR;
+    id  _reserved2 __unused APPKIT_IVAR;
+    id  _reserved3 __unused APPKIT_IVAR;
 #endif
 }
 
@@ -114,23 +114,23 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSGridRow : NSObject <NSCoding> {
 @private
-    NSGridView *_owningGridView;
-    NSMutableArray <NSGridCell*> *_cells;
-    NSLayoutYAxisAnchor* _top;
+    NSGridView *_owningGridView APPKIT_IVAR;
+    NSMutableArray <NSGridCell*> *_cells APPKIT_IVAR;
+    NSLayoutYAxisAnchor* _top APPKIT_IVAR;
 #if !__OBJC2__
-    id  _reserved __unused;
-    id  _reserved2 __unused;
-    id  _reserved3 __unused;
+    id  _reserved __unused APPKIT_IVAR;
+    id  _reserved2 __unused APPKIT_IVAR;
+    id  _reserved3 __unused APPKIT_IVAR;
 #endif
     
-    NSGridCellPlacement _yPlacement;
-    NSGridRowAlignment _rowAlignment;
-    NSInteger _hasContentInGeneration;
-
-    CGFloat _height;
-    CGFloat _topPadding;
-    CGFloat _bottomPadding;
-    BOOL _hidden;
+    NSGridCellPlacement _yPlacement APPKIT_IVAR;
+    NSGridRowAlignment _rowAlignment APPKIT_IVAR;
+    NSInteger _hasContentInGeneration APPKIT_IVAR;
+
+    CGFloat _height APPKIT_IVAR;
+    CGFloat _topPadding APPKIT_IVAR;
+    CGFloat _bottomPadding APPKIT_IVAR;
+    BOOL _hidden APPKIT_IVAR;
 }
 
 @property (readonly,weak) NSGridView *gridView;
@@ -156,21 +156,21 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSGridColumn : NSObject <NSCoding> {
 @private
-    NSGridView *_owningGridView;
-    NSLayoutXAxisAnchor *_leading;
+    NSGridView *_owningGridView APPKIT_IVAR;
+    NSLayoutXAxisAnchor *_leading APPKIT_IVAR;
     
 #if !__OBJC2__
-    id  _reserved __unused;
-    id  _reserved2 __unused;
-    id  _reserved3 __unused;
+    id  _reserved __unused APPKIT_IVAR;
+    id  _reserved2 __unused APPKIT_IVAR;
+    id  _reserved3 __unused APPKIT_IVAR;
 #endif
     
-    NSInteger _hasContentInGeneration;
-    NSGridCellPlacement _xPlacement;
-    CGFloat _width;
-    CGFloat _trailingPadding;
-    CGFloat _leadingPadding;
-    BOOL _hidden;
+    NSInteger _hasContentInGeneration APPKIT_IVAR;
+    NSGridCellPlacement _xPlacement APPKIT_IVAR;
+    CGFloat _width APPKIT_IVAR;
+    CGFloat _trailingPadding APPKIT_IVAR;
+    CGFloat _leadingPadding APPKIT_IVAR;
+    BOOL _hidden APPKIT_IVAR;
 }
 
 @property (readonly,weak) NSGridView *gridView;
@@ -193,21 +193,21 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSGridCell : NSObject <NSCoding> {
 @private
-    __weak NSGridRow *_row;
-    __weak NSGridColumn *_column;
-    NSView  *_contentView;
-    NSGridCell *_headOfMergedCell;
-    NSArray<NSLayoutConstraint*> *_customPlacementConstraints;
+    __weak NSGridRow *_row APPKIT_IVAR;
+    __weak NSGridColumn *_column APPKIT_IVAR;
+    NSView  *_contentView APPKIT_IVAR;
+    NSGridCell *_headOfMergedCell APPKIT_IVAR;
+    NSArray<NSLayoutConstraint*> *_customPlacementConstraints APPKIT_IVAR;
     
 #if !__OBJC2__
-    id  _reserved __unused;
-    id  _reserved2 __unused;
-    id  _reserved3 __unused;
+    id  _reserved __unused APPKIT_IVAR;
+    id  _reserved2 __unused APPKIT_IVAR;
+    id  _reserved3 __unused APPKIT_IVAR;
 #endif
     
-    NSGridCellPlacement _xPlacement;
-    NSGridCellPlacement _yPlacement;
-    NSGridRowAlignment _rowAlignment;
+    NSGridCellPlacement _xPlacement APPKIT_IVAR;
+    NSGridCellPlacement _yPlacement APPKIT_IVAR;
+    NSGridRowAlignment _rowAlignment APPKIT_IVAR;
 }
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2018-05-28 18:39:30.000000000 -0700
@@ -14,16 +14,16 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSGroupTouchBarItem : NSTouchBarItem {
 @private
-    NSTouchBar *_groupTouchBar;
-    NSString *_customizationLabel;
-    NSUserInterfaceLayoutDirection _groupUserInterfaceLayoutDirection;
+    NSTouchBar *_groupTouchBar APPKIT_IVAR;
+    NSString *_customizationLabel APPKIT_IVAR;
+    NSUserInterfaceLayoutDirection _groupUserInterfaceLayoutDirection APPKIT_IVAR;
     struct __gtbiFlags {
         unsigned int hasAutomaticLayoutDirection:1;
         unsigned int reserved:31;
-    } _gtbiFlags;
-    id _private;
+    } _gtbiFlags APPKIT_IVAR;
+    id _private APPKIT_IVAR;
 #if !__OBJC2__
-    void *_groupTouchBarItemReserved[1] __unused;
+    void *_groupTouchBarItemReserved[1] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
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
 
 @interface NSHelpManager : NSObject
 {
     /*All instance variables are private*/
-    NSMapTable		*_helpMapTable;
-    NSMapTable		*_keyMapTable;
-    NSMapTable		*_bundleMapTable;
-    NSWindow		*_helpWindow;
-    NSWindow		*_shadowWindow;
-    NSWindow		*_evtWindow;
-    NSBundle		*_helpBundle;
+    NSMapTable		*_helpMapTable APPKIT_IVAR;
+    NSMapTable		*_keyMapTable APPKIT_IVAR;
+    NSMapTable		*_bundleMapTable APPKIT_IVAR;
+    NSWindow		*_helpWindow APPKIT_IVAR;
+    NSWindow		*_shadowWindow APPKIT_IVAR;
+    NSWindow		*_evtWindow APPKIT_IVAR;
+    NSBundle		*_helpBundle APPKIT_IVAR;
 }
 
 @property (class, readonly, strong) NSHelpManager *sharedHelpManager;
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
 {
     /*All instance variables are private*/
-    NSImageName _name;
-    NSSize _size;
+    NSImageName _name APPKIT_IVAR;
+    NSSize _size APPKIT_IVAR;
     struct __imageFlags {
 	unsigned int scalable:1;
 	unsigned int dataRetained:1;
@@ -78,9 +78,9 @@
         unsigned int isTemplate:1;
         unsigned int failedToExpand:1;
         unsigned int reserved1:8;
-    } _flags;
-    volatile id _reps;
-    _NSImageAuxiliary *_imageAuxiliary;
+    } _flags APPKIT_IVAR;
+    volatile id _reps APPKIT_IVAR;
+    _NSImageAuxiliary *_imageAuxiliary APPKIT_IVAR;
 }
 
 + (nullable NSImage *)imageNamed:(NSImageName)name;	/* If this finds & creates the image, only name is saved when archived */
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
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -34,16 +34,16 @@
 @interface NSImageCell : NSCell <NSCopying, NSCoding>
 {
     /*All instance variables are private*/
-    id _controlView;      
+    id _controlView APPKIT_IVAR;
     struct __ICFlags {
         unsigned int _unused:22;
         unsigned int _animates:1;
         unsigned int _align:4;
         unsigned int _scale:2;
         unsigned int _style:3;
-    } _icFlags;
-    struct _NSImageCellAnimationState *_animationState;
-    NSImage *_scaledImage;
+    } _icFlags APPKIT_IVAR;
+    struct _NSImageCellAnimationState *_animationState APPKIT_IVAR;
+    NSImage *_scaledImage APPKIT_IVAR;
 }
 
 @property NSImageAlignment imageAlignment;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2018-05-28 18:39:30.000000000 -0700
@@ -21,7 +21,7 @@
 
 @class NSPasteboard, NSGraphicsContext, NSURL;
 
-typedef NSString * NSImageHintKey NS_STRING_ENUM;
+typedef NSString * NSImageHintKey NS_TYPED_ENUM;
 
 /* NSImageRepMatchesDevice indicates the value is variable, depending on the output device. It can be passed in (or received back) as the value of bitsPerSample, pixelsWide, and pixelsHigh.
 */
@@ -48,11 +48,18 @@
         unsigned int bitsPerSample:8;
         unsigned int internalLayoutDirection:2;
 	unsigned int gsaved:14;
-    } _repFlags;
-    NSColorSpaceName _colorSpaceName;
-    NSSize _size;
-    int _pixelsWide;
-    int _pixelsHigh;
+    } _repFlags APPKIT_IVAR;
+#if __OBJC2__
+    int _pixelsWide APPKIT_IVAR;
+    NSColorSpaceName _colorSpaceName APPKIT_IVAR;
+    NSSize _size APPKIT_IVAR;
+    int _pixelsHigh APPKIT_IVAR;
+#else /* __OBJC2__ */
+    NSColorSpaceName _colorSpaceName APPKIT_IVAR;
+    NSSize _size APPKIT_IVAR;
+    int _pixelsWide APPKIT_IVAR;
+    int _pixelsHigh APPKIT_IVAR;
+#endif /* __OBJC2__ */
 }
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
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
     /* All instance variables are private */
     struct __IVFlags {
-        unsigned int _hasImageView:1;
+        unsigned int _hasImageSubview:1;
         unsigned int _usesCachedImage:1;
-        unsigned int _unused:24;
+        unsigned int _usesSubview:1;
+        unsigned int _hasCachedUsesSubview:1;
+        unsigned int _unused:22;
         unsigned int _rejectsMultiFileDrops:1;
         unsigned int _compatibleScalingAndAlignment:1;
         unsigned int _reserved:1;
         unsigned int _overridesDrawing:1;
         unsigned int _allowsCutCopyPaste:1;
         unsigned int _editable:1;
-    } _ivFlags;
-    id _target;                    // for action messages
-    SEL _action;                   // call here after an image drag-drop
+    } _ivFlags APPKIT_IVAR;
+    id _target APPKIT_IVAR;                    // for action messages
+    SEL _action APPKIT_IVAR;                   // call here after an image drag-drop
 }
 
 @property (nullable, strong) NSImage *image;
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h	2018-05-28 18:39:30.000000000 -0700
@@ -8,6 +8,7 @@
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
 #import <Foundation/NSRange.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -58,22 +59,22 @@
 @interface NSInputManager : NSObject <NSTextInput> {
 /*All instance variables are private*/
 @private
-    id _currentClient;
-    id _server;			// an NSInputServer obj, usually
-    id _bundleObj;		// principal obj instance of bundle, if any
-    id _keybindings;		// optional extra bindings, if any
-    NSString *_trueName;	// name passed to "init"
-    NSString *_connectionName;	// the connection banner
-    NSString *_hostName;	// host to run on or nil if own host
-    NSString *_procToExec;	// process path, if any
-    NSString *_visibleName;	// localized user-visible name
-    NSString *_bundleName;	// path to bundle, if any
-    NSString *_language;		// language name
-    NSImage *_image;		// image for menu item
-    unsigned int _flags;
-    NSString *_keyBindingsName;	// path to the default bindings, if any
+    id _currentClient APPKIT_IVAR;
+    id _server APPKIT_IVAR;			// an NSInputServer obj, usually
+    id _bundleObj APPKIT_IVAR;		// principal obj instance of bundle, if any
+    id _keybindings APPKIT_IVAR;		// optional extra bindings, if any
+    NSString *_trueName APPKIT_IVAR;	// name passed to "init"
+    NSString *_connectionName APPKIT_IVAR;	// the connection banner
+    NSString *_hostName APPKIT_IVAR;	// host to run on or nil if own host
+    NSString *_procToExec APPKIT_IVAR;	// process path, if any
+    NSString *_visibleName APPKIT_IVAR;	// localized user-visible name
+    NSString *_bundleName APPKIT_IVAR;	// path to bundle, if any
+    NSString *_language APPKIT_IVAR;		// language name
+    NSImage *_image APPKIT_IVAR;		// image for menu item
+    unsigned int _flags APPKIT_IVAR;
+    NSString *_keyBindingsName APPKIT_IVAR;	// path to the default bindings, if any
 #ifndef __OBJC2__
-    int _reservedInputManager2;
+    int _reservedInputManager2 APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h	2018-05-28 18:39:30.000000000 -0700
@@ -8,6 +8,7 @@
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
 #import <Foundation/NSRange.h>
+#import <AppKit/AppKitDefines.h>
 
 /* These methods must be implemented by the delegate.
 */
@@ -63,8 +64,8 @@
 
 NS_CLASS_DEPRECATED_MAC(10_0, 10_6)
 @interface NSInputServer : NSObject <NSInputServiceProvider, NSInputServerMouseTracker> {
-    NSString *_name;
-    id _delegate;
+    NSString *_name APPKIT_IVAR;
+    id _delegate APPKIT_IVAR;
 }
 
 - (instancetype) initWithDelegate:(null_unspecified id)delegate name:(null_unspecified NSString *)name NS_DEPRECATED_MAC(10_0, 10_6);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h	2018-05-28 18:39:30.000000000 -0700
@@ -14,7 +14,7 @@
     NSWindows95InterfaceStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_8) = 2,
     NSMacintoshInterfaceStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_8) = 3
 };
-typedef NSUInteger NSInterfaceStyle NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in 10.8
+typedef NSUInteger NSInterfaceStyle NS_DEPRECATED_MAC(10_0, 10_8);
 
 APPKIT_EXTERN NSInterfaceStyle NSInterfaceStyleForKey(NSString *key, NSResponder *responder) NS_DEPRECATED_MAC(10_0, 10_8);
     // Responders can use this function to parameterize their drawing and behavior.  If the responder has specific defaults to control various aspects of its interface individually, the keys for those special settings can be passed in, otherwise pass nil to get the global setting.  The responder should always be passed, but in situations where a responder is not available, pass nil.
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2018-05-28 18:39:30.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/NSGeometry.h>
 #import <Foundation/NSArray.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -24,13 +25,13 @@
 @interface NSLayoutAnchor<AnchorType> : NSObject <NSCopying, NSCoding>
 {
     @private
-    id  _item;
-    NSInteger _attr;
-    id _reserved1;
-    id _reserved2;
-    id _reserved3;
-    id _reserved4;
-    id _reserved5;
+    id  _item APPKIT_IVAR;
+    NSInteger _attr APPKIT_IVAR;
+    id _reserved1 APPKIT_IVAR;
+    id _reserved2 APPKIT_IVAR;
+    id _reserved3 APPKIT_IVAR;
+    id _reserved4 APPKIT_IVAR;
+    id _reserved5 APPKIT_IVAR;
 }
 
 // These methods return an inactive constraint of the form thisAnchor = otherAnchor.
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
@@ -109,22 +90,22 @@
 @interface NSLayoutConstraint : NSObject <NSAnimatablePropertyContainer>
 {
     @private
-    id _container;
-    __weak id _firstItem;
-    __weak id _secondItem;
-    CGFloat _constant;
-    CGFloat _loweredConstant;
-    id _markerAndPositiveExtraVar;
-    id _negativeExtraVar;
+    id _container APPKIT_IVAR;
+    __weak id _firstItem APPKIT_IVAR;
+    __weak id _secondItem APPKIT_IVAR;
+    CGFloat _constant APPKIT_IVAR;
+    CGFloat _loweredConstant APPKIT_IVAR;
+    id _markerAndPositiveExtraVar APPKIT_IVAR;
+    id _negativeExtraVar APPKIT_IVAR;
 #if __OBJC2__
-    uint64_t _layoutConstraintFlags;
-    float _coefficient;
-    NSLayoutPriority _priority;
+    uint64_t _layoutConstraintFlags APPKIT_IVAR;
+    float _coefficient APPKIT_IVAR;
+    NSLayoutPriority _priority APPKIT_IVAR;
 #else
-    float _coefficient;
-    NSLayoutPriority _priority;
-    uint64_t _layoutConstraintFlags;
-    id _flange;
+    float _coefficient APPKIT_IVAR;
+    NSLayoutPriority _priority APPKIT_IVAR;
+    uint64_t _layoutConstraintFlags APPKIT_IVAR;
+    id _flange APPKIT_IVAR;
 #endif
 }
 
@@ -321,7 +302,7 @@
  
  Note that not all views have an intrinsicContentSize.  A horizontal slider has an intrinsic height, but no intrinsic width - the slider artwork has no intrinsic best width.  A horizontal NSSlider returns (NSViewNoIntrinsicMetric, <slider height>) for intrinsicContentSize.  An NSBox returns (NSViewNoIntrinsicMetric, NSViewNoIntrinsicMetric).  The _intrinsic_ content size is concerned only with data that is in the view itself, not in other views.
  */
-APPKIT_EXTERN const CGFloat NSViewNoInstrinsicMetric; // Deprecated. Use NSViewNoIntrinsicMetric.
+APPKIT_EXTERN const CGFloat NSViewNoInstrinsicMetric NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSViewNoIntrinsicMetric", 10_7, 10_14);
 APPKIT_EXTERN const CGFloat NSViewNoIntrinsicMetric NS_AVAILABLE_MAC(10_11); // -1
 
 @property (readonly) NSSize intrinsicContentSize NS_AVAILABLE_MAC(10_7);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h	2018-05-28 18:39:30.000000000 -0700
@@ -19,31 +19,31 @@
 @interface NSLayoutGuide : NSObject <NSCoding, NSUserInterfaceItemIdentification>
 {
     @private
-    id            _owningView;
-    NSString     *_identifier;
-    NSISVariable *_minYVariable;
-    NSISVariable *_minXVariable;
-    NSISVariable *_widthVariable;
-    NSISVariable *_heightVariable;
-    __weak NSLayoutXAxisAnchor *_left;
-    __weak NSLayoutXAxisAnchor *_right;
-    __weak NSLayoutXAxisAnchor *_leading;
-    __weak NSLayoutXAxisAnchor *_trailing;
-    __weak NSLayoutYAxisAnchor *_top;
-    __weak NSLayoutYAxisAnchor *_bottom;
-    __weak NSLayoutDimension   *_width;
-    __weak NSLayoutDimension   *_height;
-    __weak NSLayoutXAxisAnchor *_centerX;
-    __weak NSLayoutYAxisAnchor *_centerY;
+    id            _owningView APPKIT_IVAR;
+    NSString     *_identifier APPKIT_IVAR;
+    NSISVariable *_minYVariable APPKIT_IVAR;
+    NSISVariable *_minXVariable APPKIT_IVAR;
+    NSISVariable *_widthVariable APPKIT_IVAR;
+    NSISVariable *_heightVariable APPKIT_IVAR;
+    __weak NSLayoutXAxisAnchor *_left APPKIT_IVAR;
+    __weak NSLayoutXAxisAnchor *_right APPKIT_IVAR;
+    __weak NSLayoutXAxisAnchor *_leading APPKIT_IVAR;
+    __weak NSLayoutXAxisAnchor *_trailing APPKIT_IVAR;
+    __weak NSLayoutYAxisAnchor *_top APPKIT_IVAR;
+    __weak NSLayoutYAxisAnchor *_bottom APPKIT_IVAR;
+    __weak NSLayoutDimension   *_width APPKIT_IVAR;
+    __weak NSLayoutDimension   *_height APPKIT_IVAR;
+    __weak NSLayoutXAxisAnchor *_centerX APPKIT_IVAR;
+    __weak NSLayoutYAxisAnchor *_centerY APPKIT_IVAR;
     
-    NSRect  _frame;
-    id _aux;
-    id  _reserved2 __unused;
-
-    unsigned int    _shouldBeArchived:1;
-    unsigned int    _frameNeedsUpdate:1;
-    unsigned int    _frameIsObserved:1;
-    unsigned int    _reservedFlags:29 __unused;
+    NSRect  _frame APPKIT_IVAR;
+    id _aux APPKIT_IVAR;
+    id  _reserved2 __unused APPKIT_IVAR;
+
+    unsigned int    _shouldBeArchived:1 APPKIT_IVAR;
+    unsigned int    _frameNeedsUpdate:1 APPKIT_IVAR;
+    unsigned int    _frameIsObserved:1 APPKIT_IVAR;
+    unsigned int    _reservedFlags:29 __unused APPKIT_IVAR;
 }
 
 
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
@@ -69,25 +69,25 @@
     /*All instance variables are private*/
     
 @private
-    NSTextStorage *_textStorage;
-    NSGlyphGenerator *_glyphGenerator;
-    NSTypesetter *_typesetter;
-    
-    NSMutableArray *_textContainers;
-    NSStorage *_containerUsedRects;
-    
-    NSStorage *_glyphs;
-    NSRunStorage *_containerRuns;
-    NSRunStorage *_fragmentRuns;
-    NSRunStorage *_glyphLocations;
-    NSRunStorage *_glyphRotationRuns;
-    
-    NSRect _extraLineFragmentRect;
-    NSRect _extraLineFragmentUsedRect;
-    NSTextContainer *_extraLineFragmentContainer;
+    NSTextStorage *_textStorage APPKIT_IVAR;
+    NSGlyphGenerator *_glyphGenerator APPKIT_IVAR;
+    NSTypesetter *_typesetter APPKIT_IVAR;
+    
+    NSMutableArray *_textContainers APPKIT_IVAR;
+    NSStorage *_containerUsedRects APPKIT_IVAR;
+    
+    NSStorage *_glyphs APPKIT_IVAR;
+    NSRunStorage *_containerRuns APPKIT_IVAR;
+    NSRunStorage *_fragmentRuns APPKIT_IVAR;
+    NSRunStorage *_glyphLocations APPKIT_IVAR;
+    NSRunStorage *_glyphRotationRuns APPKIT_IVAR;
+    
+    NSRect _extraLineFragmentRect APPKIT_IVAR;
+    NSRect _extraLineFragmentUsedRect APPKIT_IVAR;
+    NSTextContainer *_extraLineFragmentContainer APPKIT_IVAR;
     
-    NSSortedArray *_glyphHoles;
-    NSSortedArray *_layoutHoles;
+    NSSortedArray *_glyphHoles APPKIT_IVAR;
+    NSSortedArray *_layoutHoles APPKIT_IVAR;
     
     struct __lmFlags {
         unsigned int containersAreFull:1;
@@ -120,51 +120,51 @@
         unsigned int flipsIfNeeded:1;
         unsigned int allowNonContig:1;
         unsigned int useNonContig:1;
-    } _lmFlags;
+    } _lmFlags APPKIT_IVAR;
     
-    id _delegate;
+    id _delegate APPKIT_IVAR;
     
     // Enable/disable stacks
-    unsigned short _textViewResizeDisableStack;
-    unsigned short _displayInvalidationDisableStack;
-    NSRange _deferredDisplayCharRange;
+    unsigned short _textViewResizeDisableStack APPKIT_IVAR;
+    unsigned short _displayInvalidationDisableStack APPKIT_IVAR;
+    NSRange _deferredDisplayCharRange APPKIT_IVAR;
     
     // Cache for first text view
-    NSTextView *_firstTextView;
+    NSTextView *_firstTextView APPKIT_IVAR;
     
     // Cache for rectangle arrays
-    NSRect *_cachedRectArray;
-    NSUInteger _cachedRectArrayCapacity;
+    NSRect *_cachedRectArray APPKIT_IVAR;
+    NSUInteger _cachedRectArrayCapacity APPKIT_IVAR;
     
     // Cache for glyph strings
-    char *_glyphBuffer;
-    NSUInteger _glyphBufferSize;
+    char *_glyphBuffer APPKIT_IVAR;
+    NSUInteger _glyphBufferSize APPKIT_IVAR;
     
     // Cache for faster glyph location lookup
-    NSRange _cachedLocationNominalGlyphRange;
-    NSUInteger _cachedLocationGlyphIndex;
-    NSPoint _cachedLocation;
-    NSRange _cachedFontCharRange;
-    NSFont *_cachedFont;
+    NSRange _cachedLocationNominalGlyphRange APPKIT_IVAR;
+    NSUInteger _cachedLocationGlyphIndex APPKIT_IVAR;
+    NSPoint _cachedLocation APPKIT_IVAR;
+    NSRange _cachedFontCharRange APPKIT_IVAR;
+    NSFont *_cachedFont APPKIT_IVAR;
     
     // Cache for first unlaid glyph and character
-    NSUInteger _firstUnlaidGlyphIndex;
-    NSUInteger _firstUnlaidCharIndex;
+    NSUInteger _firstUnlaidGlyphIndex APPKIT_IVAR;
+    NSUInteger _firstUnlaidCharIndex APPKIT_IVAR;
     
     // Outlets for ruler accessory view.
-    NSBox *_rulerAccView;
-    id _rulerAccViewAlignmentButtons;
-    id _rulerAccViewSpacing;
-    NSTabWell *_rulerAccViewLeftTabWell;
-    NSTabWell *_rulerAccViewRightTabWell;
-    NSTabWell *_rulerAccViewCenterTabWell;
-    NSTabWell *_rulerAccViewDecimalTabWell;
-    id _rulerAccViewStyles;
-    id _rulerAccViewLists;
+    NSBox *_rulerAccView APPKIT_IVAR;
+    id _rulerAccViewAlignmentButtons APPKIT_IVAR;
+    id _rulerAccViewSpacing APPKIT_IVAR;
+    NSTabWell *_rulerAccViewLeftTabWell APPKIT_IVAR;
+    NSTabWell *_rulerAccViewRightTabWell APPKIT_IVAR;
+    NSTabWell *_rulerAccViewCenterTabWell APPKIT_IVAR;
+    NSTabWell *_rulerAccViewDecimalTabWell APPKIT_IVAR;
+    id _rulerAccViewStyles APPKIT_IVAR;
+    id _rulerAccViewLists APPKIT_IVAR;
     
-    NSRange _newlyFilledGlyphRange;
+    NSRange _newlyFilledGlyphRange APPKIT_IVAR;
     
-    id _extraData;
+    id _extraData APPKIT_IVAR;
 }
 
 /**************************** Initialization ****************************/
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -19,13 +19,13 @@
 
 @interface NSLevelIndicatorCell : NSActionCell {
 @private
-    double _value;
-    double _minValue;
-    double _maxValue;
-    double _warningValue;
-    double _criticalValue;
-    int    _numberOfTickMarks;
-    int    _numberOfMajorTickMarks;
+    double _value APPKIT_IVAR;
+    double _minValue APPKIT_IVAR;
+    double _maxValue APPKIT_IVAR;
+    double _warningValue APPKIT_IVAR;
+    double _criticalValue APPKIT_IVAR;
+    int    _numberOfTickMarks APPKIT_IVAR;
+    int    _numberOfMajorTickMarks APPKIT_IVAR;
     struct {
         unsigned int indicatorStyle:4;
         unsigned int tickMarkPosition:1;
@@ -34,12 +34,12 @@
         unsigned int tieredCapacity:1;
         unsigned int inTableView:1;
         unsigned int reserved:22;
-    } _liFlags;
-    NSRect _cellFrame;
-    id     _aux;
-    id     _core;
-    int    _reserved1 __unused;
-    int    _reserved2 __unused;
+    } _liFlags APPKIT_IVAR;
+    NSRect _cellFrame APPKIT_IVAR;
+    id     _aux APPKIT_IVAR;
+    id     _core APPKIT_IVAR;
+    int    _reserved1 __unused APPKIT_IVAR;
+    int    _reserved2 __unused APPKIT_IVAR;
 }
 
 - (instancetype)initWithLevelIndicatorStyle:(NSLevelIndicatorStyle)levelIndicatorStyle;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h	2018-05-28 18:39:30.000000000 -0700
@@ -13,13 +13,13 @@
 NS_CLASS_AVAILABLE(10_10, NA)
 @interface NSMagnificationGestureRecognizer : NSGestureRecognizer {
 @private
-    NSPoint _location;
-    NSPoint _reserved1;
-    NSInteger _mflags __unused;
-    CGFloat _magnification;
-    id _reserved2;
+    NSPoint _location APPKIT_IVAR;
+    NSPoint _reserved1 APPKIT_IVAR;
+    NSInteger _mflags __unused APPKIT_IVAR;
+    CGFloat _magnification APPKIT_IVAR;
+    id _reserved2 APPKIT_IVAR;
 #ifndef __OBJC2__
-    NSInteger _reserved3;
+    NSInteger _reserved3 APPKIT_IVAR;
 #endif
 }
 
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
     /*All instance variables are private*/
-    id                          _reserved2;
-    SEL                         _reserved3;
-    SEL                         _doubleAction;
-    SEL                         _errorAction;
-    __weak id                   _delegate;
-    id                          _selectedCell;
-    NSInteger                   _selectedRow;
-    NSInteger                   _selectedCol;
-    NSInteger                   _numRows;
-    NSInteger                   _numCols;
-    NSSize                      _cellSize;
-    NSSize                      _intercell;
-    id                          _font;
-    id                          _protoCell;
-    id                          _cellClass;
-    NSColor                    *_backgroundColor;
-    id                          _private;
-    NSMutableArray	       *_cells;
-    _MFlags                     _mFlags;
+    id                          _reserved2 APPKIT_IVAR;
+    SEL                         _reserved3 APPKIT_IVAR;
+    SEL                         _doubleAction APPKIT_IVAR;
+    SEL                         _errorAction APPKIT_IVAR;
+    __weak id                   _delegate APPKIT_IVAR;
+    id                          _selectedCell APPKIT_IVAR;
+    NSInteger                   _selectedRow APPKIT_IVAR;
+    NSInteger                   _selectedCol APPKIT_IVAR;
+    NSInteger                   _numRows APPKIT_IVAR;
+    NSInteger                   _numCols APPKIT_IVAR;
+    NSSize                      _cellSize APPKIT_IVAR;
+    NSSize                      _intercell APPKIT_IVAR;
+    id                          _font APPKIT_IVAR;
+    id                          _protoCell APPKIT_IVAR;
+    id                          _cellClass APPKIT_IVAR;
+    NSColor                    *_backgroundColor APPKIT_IVAR;
+    id                          _private APPKIT_IVAR;
+    NSMutableArray	       *_cells APPKIT_IVAR;
+    _MFlags                     _mFlags APPKIT_IVAR;
 }
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h	2018-05-28 18:39:30.000000000 -0700
@@ -18,6 +18,7 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -41,7 +42,7 @@
 @interface NSMediaLibraryBrowserController : NSObject
 {
 @private
-    id _browserProxy;
+    id _browserProxy APPKIT_IVAR;
 }
 
 @property (getter=isVisible) BOOL visible;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2018-05-28 18:39:30.000000000 -0700
@@ -21,10 +21,10 @@
 {
     /*All instance variables are private*/
     @private
-    NSMenu *_supermenu;
-    NSString *_title;
-    id _itemArray;
-    id _extra;
+    NSMenu *_supermenu APPKIT_IVAR;
+    NSString *_title APPKIT_IVAR;
+    id _itemArray APPKIT_IVAR;
+    id _extra APPKIT_IVAR;
     struct __mFlags {
         unsigned int noAutoenable:1;
         unsigned int inMain:1;
@@ -47,8 +47,8 @@
 	unsigned int delegateIsUnsafeUnretained:1;
         unsigned int avoidUsingCache:1;
         unsigned int RESERVED:10;
-    } _mFlags;
-    NSString *_uiid;
+    } _mFlags APPKIT_IVAR;
+    NSString *_uiid APPKIT_IVAR;
 }
 
 /* Designated initializer.  If this menu is used as a submenu of an item in the application's main menu, then the title is what appears in the menu bar.  Otherwise, the title is ignored.  Do not pass nil (an exception will result), but you may pass an empty string.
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2018-05-28 18:39:30.000000000 -0700
@@ -8,6 +8,7 @@
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
 #import <AppKit/AppKitDefines.h>
+#import <AppKit/NSUserInterfaceItemIdentification.h>
 #import <AppKit/NSUserInterfaceValidation.h>
 #import <AppKit/NSView.h>
 #import <AppKit/NSCell.h>
@@ -21,30 +22,30 @@
 {
     /*All instance variables are private*/
     @private
-    NSMenu *_menu;
-    NSString *_title;
-    NSString *_keyEquivalent;
+    NSMenu *_menu APPKIT_IVAR;
+    NSString *_title APPKIT_IVAR;
+    NSString *_keyEquivalent APPKIT_IVAR;
 #if __LP64__
-    NSString *_uiid;
-    id _repObject;
-    NSMenu *_submenu;
-    id _extraData;
-    id _target;
-    SEL _action;
-    NSInteger _tag;
-    unsigned char _keyEquivalentModifierMask;
+    NSString *_uiid APPKIT_IVAR;
+    id _repObject APPKIT_IVAR;
+    NSMenu *_submenu APPKIT_IVAR;
+    id _extraData APPKIT_IVAR;
+    id _target APPKIT_IVAR;
+    SEL _action APPKIT_IVAR;
+    NSInteger _tag APPKIT_IVAR;
+    unsigned char _keyEquivalentModifierMask APPKIT_IVAR;
 #else
-    NSUInteger _keyEquivalentModifierMask;
-    NSInteger _userKEGenerationCount;
-    NSInteger _state;
-    NSImage *_image;
-    NSMenu *_submenu;
-    NSString *_uiid;
-    id _repObject;
-    id _target;
-    SEL _action;
-    NSInteger _tag;
-    id _extraData;    
+    NSUInteger _keyEquivalentModifierMask APPKIT_IVAR;
+    NSInteger _userKEGenerationCount APPKIT_IVAR;
+    NSInteger _state APPKIT_IVAR;
+    NSImage *_image APPKIT_IVAR;
+    NSMenu *_submenu APPKIT_IVAR;
+    NSString *_uiid APPKIT_IVAR;
+    id _repObject APPKIT_IVAR;
+    id _target APPKIT_IVAR;
+    SEL _action APPKIT_IVAR;
+    NSInteger _tag APPKIT_IVAR;
+    id _extraData APPKIT_IVAR;    
 #endif
     struct __miFlags {
         unsigned int keGenerationCount:8;
@@ -66,7 +67,7 @@
         unsigned int hiddenActiveKE:1;
         unsigned int noRepeatKEs:1;
         unsigned int targetWeak:1;
-    } _miFlags;
+    } _miFlags APPKIT_IVAR;
 }
 
 @property (class) BOOL usesUserKeyEquivalents;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -18,14 +18,14 @@
 @interface NSMenuItemCell : NSButtonCell {
     /*All instance variables are private*/
     @private
-    id _extraData;
-    NSSize _stateImageSize;
-    NSSize _imageSize;
-    NSSize _titleSize;
+    id _extraData APPKIT_IVAR;
+    NSSize _stateImageSize APPKIT_IVAR;
+    NSSize _imageSize APPKIT_IVAR;
+    NSSize _titleSize APPKIT_IVAR;
 #if ! __LP64__
-    NSSize _keyEquivalentSize;
+    NSSize _keyEquivalentSize APPKIT_IVAR;
 #endif
-    NSSize _size;
+    NSSize _size APPKIT_IVAR;
     struct __micFlags {
         unsigned int needsSizing:1;
         unsigned int reserved:1;
@@ -33,7 +33,7 @@
         unsigned int keyEquivGlyphWidth:16;
 	unsigned int uniqueAgainstMain:1;
         unsigned int RESERVED:12;
-    } _micFlags;
+    } _micFlags APPKIT_IVAR;
 }
 
 - (instancetype)initTextCell:(NSString *)string NS_DESIGNATED_INITIALIZER;
@@ -42,8 +42,8 @@
 @property (nullable, strong) NSMenuItem *menuItem;
 
 #if ! __LP64__
-- (void)setMenuView:(NSMenuView *)menuView;
-- (NSMenuView *)menuView;
+- (void)setMenuView:(nullable NSMenuView *)menuView;
+- (nullable NSMenuView *)menuView;
 #endif
 
 @property BOOL needsSizing;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h	2018-05-28 18:39:30.000000000 -0700
@@ -19,23 +19,23 @@
 @interface NSMenuView : NSView {
     /*All instance variables are private*/
     @private
-    NSMenu *_menu;
-    NSMutableArray *_cells;
-    CGFloat _stateImageWidth;
-    CGFloat _imageAndTitleWidth;
-    CGFloat _keyEquivalentWidth;
-    CGFloat *_extents;
-    unsigned _extentsCapacity;
-    int _highlightedItemIndex;
-    BOOL *_submenuPopupCancel;
-    NSMenuView *_attachedMenuView;
-    CGFloat _scrollArrowHeight;
-    CGFloat _maxWinHeight;
-    NSFont *_font;
-    NSSize _minSize;
-    CGFloat _horizontalEdgePad;
-    void *trackingState;
-    id _scrollingView;
+    NSMenu *_menu APPKIT_IVAR;
+    NSMutableArray *_cells APPKIT_IVAR;
+    CGFloat _stateImageWidth APPKIT_IVAR;
+    CGFloat _imageAndTitleWidth APPKIT_IVAR;
+    CGFloat _keyEquivalentWidth APPKIT_IVAR;
+    CGFloat *_extents APPKIT_IVAR;
+    unsigned _extentsCapacity APPKIT_IVAR;
+    int _highlightedItemIndex APPKIT_IVAR;
+    BOOL *_submenuPopupCancel APPKIT_IVAR;
+    NSMenuView *_attachedMenuView APPKIT_IVAR;
+    CGFloat _scrollArrowHeight APPKIT_IVAR;
+    CGFloat _maxWinHeight APPKIT_IVAR;
+    NSFont *_font APPKIT_IVAR;
+    NSSize _minSize APPKIT_IVAR;
+    CGFloat _horizontalEdgePad APPKIT_IVAR;
+    void *trackingState APPKIT_IVAR;
+    id _scrollingView APPKIT_IVAR;
     struct __mvFlags {
         unsigned int needsSizing:1;
         unsigned int releasingWindow:1;
@@ -50,7 +50,7 @@
         unsigned int savedHODState:1;
         unsigned int drawCenter:1;
         unsigned int RESERVED:5;
-    } _mvFlags;
+    } _mvFlags APPKIT_IVAR;
 }
 
 + (CGFloat)menuBarHeight;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h	2018-05-28 18:39:30.000000000 -0700
@@ -8,6 +8,7 @@
 // Please note that NSMovie and NSMovieView are deprecated. These classes still exist in 32-bit, but only limited functionality for NSMovie is provided in 64-bit. This minimal functionality will allow you to correctly read and write archives containing NSMovie's in 64-bit. You can also access a QTMovie instance created from the movie data in the NSMovie archive (64-bit only). This is provided as a means for backwards compatibility only. Please transition to using QTMovie as soon as possible.
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 @class NSPasteboard, NSURL;
 
@@ -24,15 +25,15 @@
 #endif
 
   @private
-    void*    _movie;
-    NSURL*   _url;
+    void*    _movie APPKIT_IVAR;
+    NSURL*   _url APPKIT_IVAR;
 #ifndef __OBJC2__
     struct {
-	int dispose:1;
-	int reserved:31;
+	int dispose:1 APPKIT_IVAR;
+	int reserved:31 APPKIT_IVAR;
     } _movieFlags;
-    long     _reserved1;
-    long     _reserved2;
+    long     _reserved1 APPKIT_IVAR;
+    long     _reserved2 APPKIT_IVAR;
 #endif
 }
 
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
 {
   @protected
-    NSMovie*       _fMovie;
-    float          _fRate;
-    float          _fVolume;
-    _MVFlags       _fFlags;
-
-    void*          _fAuxData;
-    unsigned long  _fReserved1;
-    unsigned long  _fReserved2;
-    unsigned long  _fReserved3;
+    NSMovie*       _fMovie APPKIT_IVAR;
+    float          _fRate APPKIT_IVAR;
+    float          _fVolume APPKIT_IVAR;
+    _MVFlags       _fFlags APPKIT_IVAR;
+
+    void*          _fAuxData APPKIT_IVAR;
+    unsigned long  _fReserved1 APPKIT_IVAR;
+    unsigned long  _fReserved2 APPKIT_IVAR;
+    unsigned long  _fReserved3 APPKIT_IVAR;
 }
 
 - (void) setMovie:(NSMovie*)movie NS_DEPRECATED_MAC(10_0, 10_5);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2018-05-28 18:39:30.000000000 -0700
@@ -19,24 +19,24 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSNibName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSNibName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSIBObjectData;
 
 @interface NSNib : NSObject <NSCoding> {
    @private
-    NSData *_data;
-    NSArray *_images;
-    NSArray *_sounds;
-    NSBundle *_bundle;
+    NSData *_data APPKIT_IVAR;
+    NSArray *_images APPKIT_IVAR;
+    NSArray *_sounds APPKIT_IVAR;
+    NSBundle *_bundle APPKIT_IVAR;
     struct _NSNibFlags {
         unsigned int _isKeyed:1;
         unsigned int _inheritsDecodeTimeBundle:1;
         unsigned int _inheritsDecodeTimePath:1;
         unsigned int _reserved:29;
-    } _flags;
-    NSString *_path;
-    id _reusableDecoder;
+    } _flags APPKIT_IVAR;
+    NSString *_path APPKIT_IVAR;
+    id _reusableDecoder APPKIT_IVAR;
 }
 
 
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h	2018-05-28 18:39:30.000000000 -0700
@@ -6,15 +6,16 @@
 */
 
 #import <Foundation/NSObject.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @interface NSNibConnector : NSObject <NSCoding>
 {
     @private
-    id _source;		/* The source of the connection. */
-    id _destination;	/* The destination of the connection. */
-    NSString *_label;	/* The label of the connection. */
+    id _source APPKIT_IVAR;		/* The source of the connection. */
+    id _destination APPKIT_IVAR;	/* The destination of the connection. */
+    NSString *_label APPKIT_IVAR;	/* The label of the connection. */
 }
 @property (nullable, assign) id source;
 @property (nullable, assign) id destination;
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h	2018-05-28 18:39:30.000000000 -0700
@@ -16,8 +16,8 @@
 
 @interface NSObjectController : NSController {
 @private
-    void *_reserved3 __unused;
-    id _managedProxy;
+    void *_reserved3 __unused APPKIT_IVAR;
+    id _managedProxy APPKIT_IVAR;
     struct __objectControllerFlags {
         unsigned int _editable:1;
         unsigned int _automaticallyPreparesContent:1;
@@ -28,13 +28,13 @@
         unsigned int _hasFetched:1;
         unsigned int _batches:1;
         unsigned int _reservedObjectController:24;
-    } _objectControllerFlags;
-    NSString *_objectClassName;
-    Class _objectClass;
-    NSArray *_contentObjectArray;
+    } _objectControllerFlags APPKIT_IVAR;
+    NSString *_objectClassName APPKIT_IVAR;
+    Class _objectClass APPKIT_IVAR;
+    NSArray *_contentObjectArray APPKIT_IVAR;
 @protected    // all instance variables are private
-    id _content;
-    id _objectHandler;
+    id _content APPKIT_IVAR;
+    id _objectHandler APPKIT_IVAR;
 }
 
 - (instancetype)initWithContent:(nullable id)content NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-05-28 18:39:30.000000000 -0700
@@ -74,7 +74,6 @@
 	NSOpenGLPFAVirtualScreenCount = 128,	/* number of virtual screens in this format     */
  	NSOpenGLPFAOpenGLProfile NS_ENUM_AVAILABLE_MAC(10_7)     =  99,	/* specify an OpenGL Profile to use             */
    
-        /* The following attributes are deprecated. */
 	NSOpenGLPFAStereo NS_ENUM_DEPRECATED_MAC(10_0, 10_12)        =   6,
 	NSOpenGLPFAOffScreen NS_ENUM_DEPRECATED_MAC(10_0, 10_7)        =  53,
 	NSOpenGLPFAFullScreen NS_ENUM_DEPRECATED_MAC(10_0, 10_6)       =  54,
@@ -104,11 +103,11 @@
 @interface NSOpenGLPixelFormat : NSObject <NSCoding>
 {
 @private
-    struct _CGLPixelFormatObject *_CGLPixelFormat;
-    void *_reserved1 __unused;
-    void *_reserved2 __unused;
-    void *_reserved3 __unused;
-    void *_reserved4 __unused;
+    struct _CGLPixelFormatObject *_CGLPixelFormat APPKIT_IVAR;
+    void *_reserved1 __unused APPKIT_IVAR;
+    void *_reserved2 __unused APPKIT_IVAR;
+    void *_reserved3 __unused APPKIT_IVAR;
+    void *_reserved4 __unused APPKIT_IVAR;
 }
 
 - (nullable NSOpenGLPixelFormat *)initWithCGLPixelFormatObj:(struct _CGLPixelFormatObject *)format NS_AVAILABLE_MAC(10_6) NS_DESIGNATED_INITIALIZER;
@@ -135,9 +134,9 @@
 @interface NSOpenGLPixelBuffer : NSObject
 {
 @private
-    struct _CGLPBufferObject *_CGLPBuffer;
-    void			*_reserved1 __unused;
-    void			*_reserved2 __unused;
+    struct _CGLPBufferObject *_CGLPBuffer APPKIT_IVAR;
+    void			*_reserved1 __unused APPKIT_IVAR;
+    void			*_reserved2 __unused APPKIT_IVAR;
 }
 
 /*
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
 
 
@@ -193,8 +191,8 @@
 @interface NSOpenGLContext : NSObject <NSLocking>
 {
 @private
-    __weak NSView *_view;
-    struct _CGLContextObject *_CGLContext;
+    __weak NSView *_view APPKIT_IVAR;
+    struct _CGLContextObject *_CGLContext APPKIT_IVAR;
 }
 
 /* Context creation */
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2018-05-28 18:39:30.000000000 -0700
@@ -17,7 +17,7 @@
 {
 @private
 #ifndef __OBJC2__
-    void *_reserved[7] __unused;
+    void *_reserved[7] __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2018-05-28 18:39:30.000000000 -0700
@@ -13,11 +13,11 @@
 
 @interface NSOpenGLView : NSView {
   @private
-    NSOpenGLContext*     _openGLContext;
-    NSOpenGLPixelFormat* _pixelFormat;
-    NSInteger                _reserved1 __unused;
-    NSInteger                _reserved2 __unused;
-    NSInteger                _reserved3 __unused;
+    NSOpenGLContext*     _openGLContext APPKIT_IVAR;
+    NSOpenGLPixelFormat* _pixelFormat APPKIT_IVAR;
+    NSInteger                _reserved1 __unused APPKIT_IVAR;
+    NSInteger                _reserved2 __unused APPKIT_IVAR;
+    NSInteger                _reserved3 __unused APPKIT_IVAR;
 }
 
 + (NSOpenGLPixelFormat*)defaultPixelFormat;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -15,8 +15,8 @@
 
 @interface NSOpenPanel : NSSavePanel {
 @private
-    char _reservedOpenPanel[4] __unused;
-    void *_privateOpenPanel __unused;
+    char _reservedOpenPanel[4] __unused APPKIT_IVAR;
+    void *_privateOpenPanel __unused APPKIT_IVAR;
 }
 
 /* Creates a new instance of the NSOpenPanel. This class is not a singleton. 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2018-05-28 18:39:30.000000000 -0700
@@ -22,40 +22,6 @@
 @protocol NSOutlineViewDelegate, NSOutlineViewDataSource;
 
 typedef struct __OvFlags {
-#ifdef __BIG_ENDIAN__
-    unsigned int delegateWillDisplayCell:1;
-    unsigned int delegateShouldEditTableColumn:1;
-    unsigned int delegateShouldSelectItem:1;
-    unsigned int delegateShouldSelectTableColumn:1;
-    unsigned int delegateSelectionShouldChangeInOutlineView:1;
-    unsigned int delegateShouldCollapseItem:1;
-    unsigned int delegateShouldExpandItem:1;
-    unsigned int autoresizesOutlineColumn:1;
-    unsigned int autoSaveExpandItems:1;
-    unsigned int enableExpandNotifications:1;
-    unsigned int delegateWillDisplayOutlineCell:1;
-    unsigned int subclassRowForItem:1;
-    unsigned int selectionAdjustmentDisabled:1;
-    unsigned int stronglyReferencesItems:1;
-    unsigned int animateExpandAndCollapse:1;
-    unsigned int delegateHeightOfRowByItem:1;
-    unsigned int delayRowEntryFreeDisabled:1;
-    unsigned int numberOfRowsDataExpandEntered:1;
-    unsigned int validDataSourceMethods:1;
-    unsigned int reloadingData:1;
-    unsigned int dataSourceDraggingEndedAt:1;
-    unsigned int dataSourceDraggedImageMovedTo:1;
-    unsigned int delegateShouldShowOutlineCellForItem:1;
-    unsigned int delegateAutoExpandItem:1;
-    unsigned int delegateAutoCollapseItem:1;
-    unsigned int delegateShouldAutoExpandItem:1;
-    unsigned int unused2:1;
-    unsigned int _isSpringLoadingFlashing:1;
-    unsigned int dontRedisplayOnFrameChange:1;
-    unsigned int allowAutomaticAnimations:1;
-    unsigned int dataSourceObjectValueByItem:1;
-    unsigned int unused3:1;
-#else
     unsigned int unused3:1;
     unsigned int dataSourceObjectValueByItem:1;
     unsigned int allowAutomaticAnimations:1;
@@ -88,7 +54,6 @@
     unsigned int delegateShouldSelectItem:1;
     unsigned int delegateShouldEditTableColumn:1;
     unsigned int delegateWillDisplayCell:1;
-#endif
 } _OVFlags;
 
 /* NSOutlineViewDropOnItemIndex may be used as a valid childIndex of a drop target item. In this case, the drop will happen directly on the target item.
@@ -99,30 +64,30 @@
 
 @interface NSOutlineView : NSTableView <NSAccessibilityOutline> {
   @private
-    NSInteger            _numberOfRows;    
-    _NSOVRowEntry       *_rowEntryTree;
-    NSMapTable          *_itemToEntryMap;
-    CFMutableArrayRef    _rowEntryArray;
-    NSInteger            _firstRowIndexDrawn;
-    id                   _autoExpandTimerItem;
-    NSTableColumn        *_outlineTableColumn;
-    BOOL                 _initedRows;
-    BOOL                  _indentationMarkerInCell;
-    NSInteger            _indentationPerLevel;
-    NSButtonCell         *_outlineCell;
-    NSRect               _trackingOutlineFrame;
-    id                   _expandingItem;
-    NSMutableArray       *_draggedItems;
-    _OVFlags             _ovFlags;
-    id                   _unused_ovLock __unused;
-    long                *_indentArray;
-    long                 _originalWidth;
-    id                   _expandSet;
-    id                   _expandSetToExpandItemsInto;
-    long                 _indentArraySize;
-    NSButtonCell        *_trackingOutlineCell;
-    NSInteger            _trackingRow;
-    id                   _ovReserved;
+    NSInteger            _numberOfRows APPKIT_IVAR;    
+    _NSOVRowEntry       *_rowEntryTree APPKIT_IVAR;
+    NSMapTable          *_itemToEntryMap APPKIT_IVAR;
+    CFMutableArrayRef    _rowEntryArray APPKIT_IVAR;
+    NSInteger            _firstRowIndexDrawn APPKIT_IVAR;
+    id                   _autoExpandTimerItem APPKIT_IVAR;
+    NSTableColumn        *_outlineTableColumn APPKIT_IVAR;
+    BOOL                 _initedRows APPKIT_IVAR;
+    BOOL                  _indentationMarkerInCell APPKIT_IVAR;
+    NSInteger            _indentationPerLevel APPKIT_IVAR;
+    NSButtonCell         *_outlineCell APPKIT_IVAR;
+    NSRect               _trackingOutlineFrame APPKIT_IVAR;
+    id                   _expandingItem APPKIT_IVAR;
+    NSMutableArray       *_draggedItems APPKIT_IVAR;
+    _OVFlags             _ovFlags APPKIT_IVAR;
+    id                   _unused_ovLock __unused APPKIT_IVAR;
+    long                *_indentArray APPKIT_IVAR;
+    long                 _originalWidth APPKIT_IVAR;
+    id                   _expandSet APPKIT_IVAR;
+    id                   _expandSetToExpandItemsInto APPKIT_IVAR;
+    long                 _indentArraySize APPKIT_IVAR;
+    NSButtonCell        *_trackingOutlineCell APPKIT_IVAR;
+    NSInteger            _trackingRow APPKIT_IVAR;
+    id                   _ovReserved APPKIT_IVAR;
 }
 
 #pragma clang diagnostic push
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h	2018-05-28 18:39:30.000000000 -0700
@@ -12,15 +12,16 @@
 @interface NSPDFImageRep : NSImageRep
 {
   @private
-    NSData* _pdfData;
-    int     _reserved1 __unused;
-    int     _reserved2 __unused;
-
-    id      _private;
+    NSData *_pdfData APPKIT_IVAR;
+#if !__OBJC2__
+    int     _reserved1 __unused APPKIT_IVAR;
+    int     _reserved2 __unused APPKIT_IVAR;
+#endif /* !__OBJC2__ */
+    id      _private APPKIT_IVAR;
 }
 
-+ (nullable instancetype)imageRepWithData:(NSData*)pdfData;
-- (nullable instancetype)initWithData:(NSData*)pdfData;
++ (nullable instancetype)imageRepWithData:(NSData *)pdfData;
+- (nullable instancetype)initWithData:(NSData *)pdfData;
 
 @property (readonly, strong) NSData *PDFRepresentation;
 @property (readonly) NSRect bounds;			// for current page
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h	2018-05-28 18:39:30.000000000 -0700
@@ -17,12 +17,12 @@
 
 NS_CLASS_AVAILABLE_MAC(10_9)
 @interface NSPDFInfo : NSObject <NSCopying, NSCoding> {
-    NSURL *_URL;
-    NSArray *_tagNames;
-    NSPaperOrientation _orientation;
-    NSSize _paperSize;
-    NSMutableDictionary *_attributes;
-    BOOL _fileExtensionHidden;
+    NSURL *_URL APPKIT_IVAR;
+    NSArray *_tagNames APPKIT_IVAR;
+    NSPaperOrientation _orientation APPKIT_IVAR;
+    NSSize _paperSize APPKIT_IVAR;
+    NSMutableDictionary *_attributes APPKIT_IVAR;
+    BOOL _fileExtensionHidden APPKIT_IVAR;
 };
 
 @property (copy, nullable) NSURL *URL;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -6,6 +6,7 @@
 */
 
 #import <Foundation/NSObject.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -20,11 +21,11 @@
 
 NS_CLASS_AVAILABLE_MAC(10_9)
 @interface NSPDFPanel : NSObject {
-    NSViewController *_accessoryController;
-    NSPDFPanelOptions _options;
-    NSString *_defaultFileName;
-    id _panel;
-    id _private;
+    NSViewController *_accessoryController APPKIT_IVAR;
+    NSPDFPanelOptions _options APPKIT_IVAR;
+    NSString *_defaultFileName APPKIT_IVAR;
+    id _panel APPKIT_IVAR;
+    id _private APPKIT_IVAR;
 };
 
 /* Create a new NSPDFPanel.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h	2018-05-28 18:39:30.000000000 -0700
@@ -12,17 +12,16 @@
 @interface NSPICTImageRep : NSImageRep
 {
     /*All instance variables are private*/
-    NSPoint      _pictOrigin;		/* topLeft of picFrame */
-    NSData*      _pictData;
-#if !__LP64__
-    unsigned int _reserved1;
-    unsigned int _reserved2;
-#else
-    id		 _imageRep;
-    NSUInteger   _pictOffset;
-    unsigned int _reserved1;
-    unsigned int _reserved2;
-#endif
+    NSPoint      _pictOrigin APPKIT_IVAR;		/* topLeft of picFrame */
+    NSData*      _pictData APPKIT_IVAR;
+#if __LP64__
+    id		 _imageRep APPKIT_IVAR;
+    NSUInteger   _pictOffset APPKIT_IVAR;
+#endif /* __LP64__ */
+#if !__OBJC2__
+    unsigned int _reserved1 APPKIT_IVAR;
+    unsigned int _reserved2 APPKIT_IVAR;
+#endif /* !__OBJC2__ */
 }
 
 + (nullable instancetype)imageRepWithData:(NSData *)pictData;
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
@@ -27,14 +27,14 @@
 NS_CLASS_AVAILABLE(10_8, NA)
 @interface NSPageController : NSViewController <NSAnimatablePropertyContainer, NSCoding> {
 @private
-    NSView *_contentView;
-    NSViewController *_selectedViewController;
-    NSPageControllerObjectIdentifier _currentIdentifier;
-    NSPageControllerTransitionStyle _transitionStyle;
-    __weak id<NSPageControllerDelegate> _delegate;
-    NSInteger _selectedIndex;
-    NSMutableArray *_arrangedObjects;
-    NSMutableArray *_snapshots;
+    NSView *_contentView APPKIT_IVAR;
+    NSViewController *_selectedViewController APPKIT_IVAR;
+    NSPageControllerObjectIdentifier _currentIdentifier APPKIT_IVAR;
+    NSPageControllerTransitionStyle _transitionStyle APPKIT_IVAR;
+    __weak id<NSPageControllerDelegate> _delegate APPKIT_IVAR;
+    NSInteger _selectedIndex APPKIT_IVAR;
+    NSMutableArray *_arrangedObjects APPKIT_IVAR;
+    NSMutableArray *_snapshots APPKIT_IVAR;
     struct __pcDelegateFlags {
         unsigned int delegateRespondsToIdentifierForRepresentedObject:1;
         unsigned int delegateRespondsToViewControllerForIdentifier:1;
@@ -45,23 +45,23 @@
         unsigned int delegateRespondsToDidLiveTransition:1;
         unsigned int delegateRespondsToReserved1:1;
         unsigned int reserved:24;
-    }_pcDelegateFlags;
+    }_pcDelegateFlags APPKIT_IVAR;
     struct __pcFlags {
         unsigned int templateCacheIsInvalid:1;
         unsigned int private1:1;
         unsigned int private2:1;
         unsigned int inSwipeGesture:1;
         unsigned int reserved:28;
-    }_pcFlags;
-    BOOL *_cancelAnimation;
-    NSMutableDictionary *_reusueQueue;
-    NSMutableDictionary *_templateCache;
-    NSView *_transitionView;
+    }_pcFlags APPKIT_IVAR;
+    BOOL *_cancelAnimation APPKIT_IVAR;
+    NSMutableDictionary *_reusueQueue APPKIT_IVAR;
+    NSMutableDictionary *_templateCache APPKIT_IVAR;
+    NSView *_transitionView APPKIT_IVAR;
     
-    __weak id _animator;
-    NSDictionary *_animationsDictionary;
+    __weak id _animator APPKIT_IVAR;
+    NSDictionary *_animationsDictionary APPKIT_IVAR;
     
-    id _private;
+    id _private APPKIT_IVAR;
 }
 
 @property (nullable, weak) IBOutlet id<NSPageControllerDelegate> delegate;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h	2018-05-28 18:39:30.000000000 -0700
@@ -14,17 +14,15 @@
 
 @interface NSPageLayout : NSObject {
     @private
-    NSMutableArray *_accessoryControllers;
-    NSPrintInfo *_originalPrintInfo;
-    id _delegate;
-    SEL _didEndSelector;
-    void *_contextInfo;
-    NSPrintInfo *_presentedPrintInfo;
-    NSWindowController *_windowController;
-#if __LP64__
-    id _reserved[4] __unused;
-#else
-    unsigned char _compatibilityPadding[156];
+    NSMutableArray *_accessoryControllers APPKIT_IVAR;
+    NSPrintInfo *_originalPrintInfo APPKIT_IVAR;
+    id _delegate APPKIT_IVAR;
+    SEL _didEndSelector APPKIT_IVAR;
+    void *_contextInfo APPKIT_IVAR;
+    NSPrintInfo *_presentedPrintInfo APPKIT_IVAR;
+    NSWindowController *_windowController APPKIT_IVAR;
+#if ! __LP64__
+    unsigned char _compatibilityPadding[156] APPKIT_IVAR;
 #endif
 }
 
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h	2018-05-28 18:39:30.000000000 -0700
@@ -13,19 +13,19 @@
 NS_CLASS_AVAILABLE(10_10, NA)
 @interface NSPanGestureRecognizer : NSGestureRecognizer <NSCoding> {
 @private
-    NSPoint _location;
-    NSPoint _translation;
-    NSUInteger _buttonMask;
-    NSInteger _buttonCount;
-    id _velocityFilter;
-    CGFloat private0 __unused;
-    CGFloat private1 __unused;
+    NSPoint _location APPKIT_IVAR;
+    NSPoint _translation APPKIT_IVAR;
+    NSUInteger _buttonMask APPKIT_IVAR;
+    NSInteger _buttonCount APPKIT_IVAR;
+    id _velocityFilter APPKIT_IVAR;
+    CGFloat private0 __unused APPKIT_IVAR;
+    CGFloat private1 __unused APPKIT_IVAR;
     struct __pgrFlags {
         unsigned int    reserved0:1;
         unsigned int    reserved:31;
-    } __pgrFlags __unused;
-    id _reserved0;
-    id _reserved1 __unused;
+    } __pgrFlags __unused APPKIT_IVAR;
+    id _reserved0 APPKIT_IVAR;
+    id _reserved1 __unused APPKIT_IVAR;
 }
 
 /* bitfield of the button(s) required to recognize this click where bit 0 is the primary button, 1 is the secondary button, etc...
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -7,9 +7,7 @@
 
 #import <AppKit/NSWindow.h>
 
-@interface NSPanel : NSWindow {
-
-}
+@interface NSPanel : NSWindow
 
 @property (getter=isFloatingPanel) BOOL floatingPanel;
 @property BOOL becomesKeyOnlyIfNeeded;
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
@@ -28,9 +28,9 @@
 #if __LP64__
         unsigned int :32;
 #endif
-    } _flags;
-    CGFloat _location;
-    id _reserved;
+    } _flags APPKIT_IVAR;
+    CGFloat _location APPKIT_IVAR;
+    id _reserved APPKIT_IVAR;
 }
 
 + (NSCharacterSet *)columnTerminatorsForLocale:(nullable NSLocale *)aLocale NS_AVAILABLE(10_11, 7_0); // Returns the column terminators for locale. Passing nil returns an instance corresponding to +[NSLocale systemLocale]. For matching user's formatting preferences, pass +[NSLocale currentLocale]. Can be used as the value for NSTabColumnTerminatorsAttributeName to make a decimal tab stop.
@@ -58,14 +58,14 @@
 NS_CLASS_AVAILABLE(10_0, 6_0) @interface NSParagraphStyle : NSObject <NSCopying, NSMutableCopying, NSSecureCoding>
 {
     /*All instance variables are private*/
-    CGFloat _lineSpacing;
-    CGFloat _paragraphSpacing;
-    CGFloat _headIndent;
-    CGFloat _tailIndent;
-    CGFloat _firstLineHeadIndent;
-    CGFloat _minimumLineHeight;
-    CGFloat _maximumLineHeight;
-    NSArray *_tabStops;
+    CGFloat _lineSpacing APPKIT_IVAR;
+    CGFloat _paragraphSpacing APPKIT_IVAR;
+    CGFloat _headIndent APPKIT_IVAR;
+    CGFloat _tailIndent APPKIT_IVAR;
+    CGFloat _firstLineHeadIndent APPKIT_IVAR;
+    CGFloat _minimumLineHeight APPKIT_IVAR;
+    CGFloat _maximumLineHeight APPKIT_IVAR;
+    NSArray *_tabStops APPKIT_IVAR;
     struct {
         NSTextAlignment alignment:4;
         NSLineBreakMode lineBreakMode:4;
@@ -78,9 +78,9 @@
 #if __LP64__
         unsigned int :32;
 #endif
-    } _flags;
-    CGFloat _defaultTabInterval;
-    id _extraData;
+    } _flags APPKIT_IVAR;
+    CGFloat _defaultTabInterval APPKIT_IVAR;
+    id _extraData APPKIT_IVAR;
 }
 
 @property (class, readonly, copy) NSParagraphStyle *defaultParagraphStyle; // This class property returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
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
@@ -74,15 +74,15 @@
 @interface NSPasteboard : NSObject
 {
     @private
-    id			_pboard;
-    int			_gen;
-    id			_owners;
-    CFIndex		_cachedTypeNameChangeCount;
-    id			_cachedTypeNames;
-    NSMutableDictionary *_promiseTypeNamesByIdentifier;
-    id			_support;	
-    id			_pasteboardItems;
-    void *		_reserved[3] __unused;
+    id			_pboard APPKIT_IVAR;
+    int			_gen APPKIT_IVAR;
+    id			_owners APPKIT_IVAR;
+    CFIndex		_cachedTypeNameChangeCount APPKIT_IVAR;
+    id			_cachedTypeNames APPKIT_IVAR;
+    NSMutableDictionary *_promiseTypeNamesByIdentifier APPKIT_IVAR;
+    id			_support APPKIT_IVAR;	
+    id			_pasteboardItems APPKIT_IVAR;
+    void *		_reserved[3] __unused APPKIT_IVAR;
 }
 
 @property (class, readonly, strong) NSPasteboard *generalPasteboard;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2018-05-28 18:39:30.000000000 -0700
@@ -37,11 +37,11 @@
 NS_CLASS_AVAILABLE(10_6, NA)
 @interface NSPasteboardItem : NSObject <NSPasteboardWriting, NSPasteboardReading> {
     @private
-    NSPasteboard    *_pasteboard;
-    NSUInteger	    _index;
-    NSInteger	    _gen;
-    id		    _auxObject;
-    void	    *_reserved __unused;
+    NSPasteboard    *_pasteboard APPKIT_IVAR;
+    NSUInteger	    _index APPKIT_IVAR;
+    NSInteger	    _gen APPKIT_IVAR;
+    id		    _auxObject APPKIT_IVAR;
+    void	    *_reserved __unused APPKIT_IVAR;
 }
 
 /* Returns an array of UTI strings of the data types supported by the receiver.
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
-    NSColor *_backgroundColor;
-    NSMutableArray *_borderColors;
-    NSMutableArray *_cells;
-    NSPathComponentCell *_clickedCell;
-    NSPathComponentCell *_hoveredCell;
-    NSPopUpButtonCell *_popUpButtonCell;
-    NSRect _currentRect;
-    NSAnimation *_animation;
-    NSArray *_allowedTypes;
-    SEL _doubleAction;
-    __weak id<NSPathCellDelegate> _delegate;
+    NSColor *_backgroundColor APPKIT_IVAR;
+    NSMutableArray *_borderColors APPKIT_IVAR;
+    NSMutableArray *_cells APPKIT_IVAR;
+    NSPathComponentCell *_clickedCell APPKIT_IVAR;
+    NSPathComponentCell *_hoveredCell APPKIT_IVAR;
+    NSPopUpButtonCell *_popUpButtonCell APPKIT_IVAR;
+    NSRect _currentRect APPKIT_IVAR;
+    NSAnimation *_animation APPKIT_IVAR;
+    NSArray *_allowedTypes APPKIT_IVAR;
+    SEL _doubleAction APPKIT_IVAR;
+    __weak id<NSPathCellDelegate> _delegate APPKIT_IVAR;
     struct {
         unsigned int cbs:4;
         unsigned int reserved:28;
-    } _piFlags;
-    NSPathStyle _pathStyle;
-    id _aux;
+    } _piFlags APPKIT_IVAR;
+    NSPathStyle _pathStyle APPKIT_IVAR;
+    id _aux APPKIT_IVAR;
 }
 
 /* See NSPathControl for documentation on all the properties listed below. The NSPathControl directly calls the cell's methods.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -20,14 +20,14 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSPathComponentCell : NSTextFieldCell {
 @private
-    NSImage *_image;
+    NSImage *_image APPKIT_IVAR;
     // The full size width for this component, shown when the mouse is over the cell. The result is cached from [self cellSize].width. The min size width for this component is acquired from [self cellSizeForBounds:NSZeroRect].width, and is always shown, no matter what.
-    CGFloat _fullWidth;
+    CGFloat _fullWidth APPKIT_IVAR;
     // The resized width, when there isn't a mouse over it, or set to the full width for items that can't be shrunk, or don't need to be
-    CGFloat _resizedWidth;
+    CGFloat _resizedWidth APPKIT_IVAR;
     // The current width is the size we are using when drawing
-    CGFloat _currentWidth;
-    NSURL *_url;
+    CGFloat _currentWidth APPKIT_IVAR;
+    NSURL *_url APPKIT_IVAR;
     struct {
         unsigned int shouldDrawArrow:1;
         unsigned int drawsAsNavigationBar:1;
@@ -35,8 +35,8 @@
         unsigned int isLastItem:1;
         unsigned int isDropTarget:1;
         unsigned int reserved:27;
-    } _flags; 
-    NSImage *_originalImage;
+    } _flags APPKIT_IVAR; 
+    NSImage *_originalImage APPKIT_IVAR;
 }
 
 /* See NSPathComponent.h for details on the image & URL properties.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h	2018-05-28 18:39:30.000000000 -0700
@@ -41,11 +41,11 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSPathControl : NSControl {
 @private
-    NSDragOperation _draggingSourceOperationMaskForLocal;
-    NSDragOperation _draggingSourceOperationMaskForNonLocal;
-    NSInteger _reserved __unused;
-    id _delegate;
-    id _pathAux;
+    NSDragOperation _draggingSourceOperationMaskForLocal APPKIT_IVAR;
+    NSDragOperation _draggingSourceOperationMaskForNonLocal APPKIT_IVAR;
+    NSInteger _reserved __unused APPKIT_IVAR;
+    id _delegate APPKIT_IVAR;
+    id _pathAux APPKIT_IVAR;
 }
 
 @property(getter=isEditable) BOOL editable NS_AVAILABLE_MAC(10_10);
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h	2018-05-28 18:39:30.000000000 -0700
@@ -6,6 +6,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -17,7 +18,7 @@
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSPathControlItem : NSObject {
 @private
-    NSPathComponentCell *_secretCell;
+    NSPathComponentCell *_secretCell APPKIT_IVAR;
 }
 
 /* The title of the path item.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h	2018-05-28 18:39:30.000000000 -0700
@@ -15,13 +15,13 @@
 
 @interface NSPersistentDocument : NSDocument {
 @private
-    NSManagedObjectModel *_managedObjectModel;
-    NSManagedObjectContext *_managedObjectContext;
-    id _store;
-    uintptr_t _pDocFlags;
-    id _relatedRequestURLs;
-    void *_reserved3 __unused;
-    void *_reserved4 __unused;
+    NSManagedObjectModel *_managedObjectModel APPKIT_IVAR;
+    NSManagedObjectContext *_managedObjectContext APPKIT_IVAR;
+    id _store APPKIT_IVAR;
+    uintptr_t _pDocFlags APPKIT_IVAR;
+    id _relatedRequestURLs APPKIT_IVAR;
+    void *_reserved3 __unused APPKIT_IVAR;
+    void *_reserved4 __unused APPKIT_IVAR;
 }
 
 // Persistent documents always have a managed context (and a persistent store coordinator through that context).
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h	2018-05-28 18:39:30.000000000 -0700
@@ -20,9 +20,9 @@
     struct __pbFlags {
         unsigned int needsPullsDownFromTemplate:1;  // for decoding old nibs only!
         unsigned int RESERVED:31;
-    } _pbFlags;
+    } _pbFlags APPKIT_IVAR;
 #if __LP64__
-    id _popupReserved __unused;
+    id _popupReserved __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h	2018-05-28 18:39:30.000000000 -0700
@@ -6,6 +6,7 @@
 */
 
 #import <Foundation/NSArray.h>
+#import <AppKit/NSMenu.h>
 #import <AppKit/NSMenuItemCell.h>
 #import <AppKit/NSMenuItem.h>
 
@@ -19,11 +20,11 @@
     NSPopUpArrowAtBottom = 2
 };
 
-@interface NSPopUpButtonCell : NSMenuItemCell {
+@interface NSPopUpButtonCell : NSMenuItemCell <NSMenuItemValidation> {
     /*All instance variables are private*/
     @private
-    NSMenu *_menu;
-    int _selectedIndex;
+    NSMenu *_menu APPKIT_IVAR;
+    int _selectedIndex APPKIT_IVAR;
     struct __pbcFlags {
         unsigned int pullsDown:1;
         unsigned int preferredEdge:3;
@@ -32,13 +33,12 @@
         unsigned int altersStateOfSelectedItem:1;
         unsigned int decoding:1;
         unsigned int arrowPosition:2;
-        unsigned int ignoreMenuLayout:1;
         unsigned int drawing:1;
         unsigned int menuShouldBeUniquedAgainstMain:1;
-        unsigned int RESERVED:19;
-    } _pbcFlags;
+        unsigned int RESERVED:20;
+    } _pbcFlags APPKIT_IVAR;
 #if __LP64__
-    id _popupReserved __unused;
+    id _popupReserved __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h	2018-05-28 18:39:30.000000000 -0700
@@ -58,27 +58,27 @@
 @interface NSPopover : NSResponder <NSAccessibilityElement, NSAccessibility> {
 #endif
 @private
-    id _bindingAdaptor;
-    id _delegate;
-    id _visualRepresentation;
-    NSView *_positioningView;
-    NSViewController *_contentViewController;
-    NSWindow *_positioningWindow;
-    NSInteger _appearance;
-    NSPopoverBehavior _behavior;
-    id _popoverPrivateData;
-    NSRectEdge _preferredEdge;
+    id _bindingAdaptor APPKIT_IVAR;
+    id _delegate APPKIT_IVAR;
+    id _visualRepresentation APPKIT_IVAR;
+    NSView *_positioningView APPKIT_IVAR;
+    NSViewController *_contentViewController APPKIT_IVAR;
+    NSWindow *_positioningWindow APPKIT_IVAR;
+    NSAppearance *_appearance APPKIT_IVAR;
+    NSPopoverBehavior _behavior APPKIT_IVAR;
+    id _popoverPrivateData APPKIT_IVAR;
+    NSRectEdge _preferredEdge APPKIT_IVAR;
 #if !__LP64__    
-    NSPoint _unused2;
+    NSPoint _unused2 APPKIT_IVAR;
 #endif
-    NSSize _contentSize;
-    NSRect _positioningRect;
+    NSSize _contentSize APPKIT_IVAR;
+    NSRect _positioningRect APPKIT_IVAR;
 #if !__LP64__
-    id _unused3;
+    id _unused3 APPKIT_IVAR;
 #endif
-    id _postCloseBlock;
+    id _postCloseBlock APPKIT_IVAR;
 #if !__LP64__
-    id _reserved[1];
+    id _reserved[1] APPKIT_IVAR;
 #endif
     struct {
         unsigned int animates:1;
@@ -89,12 +89,13 @@
         unsigned int toolbarHidesAnchor:1;
         unsigned int closing:1;
         unsigned int registeredForGeometryInWindowDidChange:1;
+        unsigned int registeredForEffectiveAppearanceDidChange:1;
         unsigned int keepTopStable:1;
         unsigned int implicitlyDetached:1;
         unsigned int hidesDetachedWindowOnDeactivate:1;
         unsigned int requiresCorrectContentAppearance:1;
-        unsigned int reserved:20;
-    } _flags;
+        unsigned int reserved:19;
+    } _flags APPKIT_IVAR;
 }
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
@@ -199,7 +200,7 @@
 APPKIT_EXTERN NSString * const NSPopoverCloseReasonKey NS_AVAILABLE_MAC(10_7);
 
 /* Possible values for NSPopoverCloseReasonKey */
-typedef NSString * NSPopoverCloseReasonValue NS_STRING_ENUM;
+typedef NSString * NSPopoverCloseReasonValue NS_TYPED_ENUM;
 /* the popover is being closed in a standard way */
 APPKIT_EXTERN NSPopoverCloseReasonValue const NSPopoverCloseReasonStandard NS_AVAILABLE_MAC(10_7);
 /* The popover has been closed because it is being detached to a window */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2018-05-28 18:39:30.000000000 -0700
@@ -12,24 +12,24 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSPopoverTouchBarItem : NSTouchBarItem {
 @private
-    NSTouchBar *_popoverTouchBar;
-    NSTouchBar *_pressAndHoldTouchBar;
+    NSTouchBar *_popoverTouchBar APPKIT_IVAR;
+    NSTouchBar *_pressAndHoldTouchBar APPKIT_IVAR;
     
-    id _overlay;
+    id _overlay APPKIT_IVAR;
     
-    NSString *_customizationLabel;
+    NSString *_customizationLabel APPKIT_IVAR;
     
-    NSView *_collapsedRepresentation;
+    NSView *_collapsedRepresentation APPKIT_IVAR;
     
-    NSImage *_collapsedRepresentationImage;
-    NSString *_collapsedRepresentationLabel;
+    NSImage *_collapsedRepresentationImage APPKIT_IVAR;
+    NSString *_collapsedRepresentationLabel APPKIT_IVAR;
     
-    unsigned _showsCloseButton:1;
-    unsigned _showsControlStrip:1;
-    unsigned _collapsedRepresentationChevronBehavior:2;
+    unsigned _showsCloseButton:1 APPKIT_IVAR;
+    unsigned _showsControlStrip:1 APPKIT_IVAR;
+    unsigned _collapsedRepresentationChevronBehavior:2 APPKIT_IVAR;
 #if !__OBJC2__
-    unsigned _popoverTouchBarItemReservedFlags: 28 __unused;
-    void *_popoverTouchBarItemReserved[3] __unused;
+    unsigned _popoverTouchBarItemReservedFlags: 28 __unused APPKIT_IVAR;
+    void *_popoverTouchBarItemReserved[3] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h	2018-05-28 18:39:30.000000000 -0700
@@ -15,16 +15,16 @@
 
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSPredicateEditor : NSRuleEditor {
-    id _allTemplates;
-    NSArray *_rootTrees;
-    NSArray *_rootHeaderTrees;
-    id _predicateTarget;
-    SEL _predicateAction;
+    id _allTemplates APPKIT_IVAR;
+    NSArray *_rootTrees APPKIT_IVAR;
+    NSArray *_rootHeaderTrees APPKIT_IVAR;
+    id _predicateTarget APPKIT_IVAR;
+    SEL _predicateAction APPKIT_IVAR;
     struct {
 	unsigned suppressAction:4;
 	unsigned reserved:28;
-    } _peFlags;
-    id _predicateEditorReserved[3];
+    } _peFlags APPKIT_IVAR;
+    id _predicateEditorReserved[3] APPKIT_IVAR;
 }
 
 /* Setter - Sets the NSPredicateEditorRowTemplates for the NSPredicateEditor.  When created, NSPredicateEditor contains a template representing compound predicates; if you wish to keep it, you should take care to include it in this array.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h	2018-05-28 18:39:30.000000000 -0700
@@ -7,10 +7,9 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
-
-
 #import <Foundation/NSComparisonPredicate.h>
 #import <CoreData/NSAttributeDescription.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -19,20 +18,20 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSPredicateEditorRowTemplate : NSObject <NSCoding, NSCopying> {
     @private
-    NSInteger _templateType;
-    NSUInteger _predicateOptions;
-    NSUInteger _predicateModifier;
-    NSUInteger _leftAttributeType;
-    NSUInteger _rightAttributeType;
-    NSArray *_views;
+    NSInteger _templateType APPKIT_IVAR;
+    NSUInteger _predicateOptions APPKIT_IVAR;
+    NSUInteger _predicateModifier APPKIT_IVAR;
+    NSUInteger _leftAttributeType APPKIT_IVAR;
+    NSUInteger _rightAttributeType APPKIT_IVAR;
+    NSArray *_views APPKIT_IVAR;
     
     struct {
 	unsigned leftIsWildcard:1;
 	unsigned rightIsWildcard:1;
 	unsigned reserved:30;
-    } _ptFlags;
+    } _ptFlags APPKIT_IVAR;
     
-    id _patternReserved __unused;
+    id _patternReserved __unused APPKIT_IVAR;
 }
 
 /* returns a positive number if the template can represent the predicate, and zero if it cannot.  The highest match determines which template is responsible for displaying the predicate.  Developers can override this to determine which predicates their custom template handles.  By default, this returns values in the range [0., 1.]
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h	2018-05-28 18:39:30.000000000 -0700
@@ -13,13 +13,13 @@
 NS_CLASS_AVAILABLE(10_10, NA)
 @interface NSPressGestureRecognizer : NSGestureRecognizer <NSCoding> {
 @private
-    NSPoint _location;
-    NSUInteger _buttonMask;
-    NSTimeInterval _minimumPressDuration;
-    CGFloat _allowableMovement;
-    NSInteger _buttonCount;
-    NSInteger _lcflags;
-    id _reserved1;
+    NSPoint _location APPKIT_IVAR;
+    NSUInteger _buttonMask APPKIT_IVAR;
+    NSTimeInterval _minimumPressDuration APPKIT_IVAR;
+    CGFloat _allowableMovement APPKIT_IVAR;
+    NSInteger _buttonCount APPKIT_IVAR;
+    NSInteger _lcflags APPKIT_IVAR;
+    id _reserved1 APPKIT_IVAR;
 }
 
 /* bitfield of the button(s) required to recognize this click where bit 0 is the primary button, 1 is the secondary button, etc...
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h	2018-05-28 18:39:30.000000000 -0700
@@ -14,8 +14,8 @@
 
 NS_CLASS_AVAILABLE_MAC(10_10_3)
 @interface NSPressureConfiguration : NSObject {
-    NSPressureBehavior _pressureBehavior;
-    NSInteger _reserved1;
+    NSPressureBehavior _pressureBehavior APPKIT_IVAR;
+    NSInteger _reserved1 APPKIT_IVAR;
 }
 
 @property(readonly) NSPressureBehavior pressureBehavior;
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
 
 @interface NSPrintInfo : NSObject<NSCopying, NSCoding> {
     @private
-    NSMutableDictionary *_attributes;
-    id _moreVars;
+    NSMutableDictionary *_attributes APPKIT_IVAR;
+    id _moreVars APPKIT_IVAR;
 }
 
 /* Set or get the "shared" instance of NSPrintInfo. The shared print info object is the one that is used automatically by -[NSPageLayout runModal] and +[NSPrintOperation printOperationWithView:].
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
 
@@ -72,23 +72,21 @@
 
 @interface NSPrintPanel : NSObject {
     @private
-    NSMutableArray *_accessoryControllers;
-    id _previewController;
-    NSView *_thumbnailView;
-    NSInteger _options;
-    NSString *_defaultButtonTitle;
-    NSString *_helpAnchor;
-    NSString *_jobStyleHint;
-    NSPrintInfo *_originalPrintInfo;
-    id _delegate;
-    SEL _didEndSelector;
-    void *_contextInfo;
-    NSPrintInfo *_presentedPrintInfo;
-    NSWindowController *_windowController;
-#if __LP64__
-    id _reserved[2] __unused;
-#else
-    unsigned char _compatibilityPadding[192];
+    NSMutableArray *_accessoryControllers APPKIT_IVAR;
+    id _previewController APPKIT_IVAR;
+    NSView *_thumbnailView APPKIT_IVAR;
+    NSInteger _options APPKIT_IVAR;
+    NSString *_defaultButtonTitle APPKIT_IVAR;
+    NSString *_helpAnchor APPKIT_IVAR;
+    NSString *_jobStyleHint APPKIT_IVAR;
+    NSPrintInfo *_originalPrintInfo APPKIT_IVAR;
+    id _delegate APPKIT_IVAR;
+    SEL _didEndSelector APPKIT_IVAR;
+    void *_contextInfo APPKIT_IVAR;
+    NSPrintInfo *_presentedPrintInfo APPKIT_IVAR;
+    NSWindowController *_windowController APPKIT_IVAR;
+#if ! __LP64__
+    unsigned char _compatibilityPadding[192] APPKIT_IVAR;
 #endif
 }
 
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
 
 @interface NSPrinter: NSObject<NSCopying, NSCoding> {
     @private
-    NSString *_printerName;
-    void *_printer;
-    NSDictionary *_cachedDeviceDescription;
-    int _ppdCreationNum __unused;
-    void *_ppdNodes __unused;
-    void *_ppdPriv __unused;
-#if __LP64__
-    id _reserved[3] __unused;
-#else
-    unsigned char _compatibilityPadding[20];
+    NSString *_printerName APPKIT_IVAR;
+    void *_printer APPKIT_IVAR;
+    NSDictionary *_cachedDeviceDescription APPKIT_IVAR;
+    int _ppdCreationNum __unused APPKIT_IVAR;
+    void *_ppdNodes __unused APPKIT_IVAR;
+    void *_ppdPriv __unused APPKIT_IVAR;
+#if ! __LP64__
+    unsigned char _compatibilityPadding[20] APPKIT_IVAR;
 #endif
 }
 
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
@@ -18,37 +18,33 @@
 
 @interface NSProgressIndicator : NSView <NSAccessibilityProgressIndicator> {
 @private
-    BOOL		_isBezeled;
-    BOOL		_isIndeterminate;
-    BOOL		_threadedAnimation;
-    double		_minimum;
-    double		_maximum;
-    double		_value;
-    unsigned int        _animationIndex;
-    NSTimeInterval	_animationDelay;
-    id			_timer;
-    CGFloat     _drawingWidth;
-    id		_roundColor;
-    id          _reserved __unused;
-    struct __progressIndicatorFlags {
+    BOOL _isBezeled APPKIT_IVAR;
+    BOOL _isIndeterminate APPKIT_IVAR;
+    BOOL _threadedAnimation APPKIT_IVAR;
+    double _minimum APPKIT_IVAR;
+    double _maximum APPKIT_IVAR;
+    double _value APPKIT_IVAR;
+    unsigned int _animationIndex APPKIT_IVAR;
+    NSTimeInterval _animationDelay APPKIT_IVAR;
+    id<NSObject> _windowOcclusionChangedNotificationToken APPKIT_IVAR;
+    CGFloat _drawingWidth APPKIT_IVAR;
+    id _roundColor APPKIT_IVAR;
+    id<NSObject> _systemColorsChangedNotificationToken APPKIT_IVAR;
+    struct {
         unsigned int isSpinning:1;
         unsigned int isVector:1;
-        unsigned int isLocked:1;
         unsigned int controlTint:3;
+        unsigned int spinningTint:2;
         unsigned int controlSize:2;
-	unsigned int style:1;
-        unsigned int _delayedStartup:1;
- 	unsigned int hideWhenStopped:1;
-        unsigned int revive:1;
-        unsigned int _temporarilyBlockHeartBeating:1;
-        unsigned int _isHidden:1;
-        unsigned int _isHeartBeatInstalled:1;
-        unsigned int _customRenderer:1;
-        unsigned int _lastFrame:8;
-        unsigned int _isDetaching:1;
-        unsigned int RESERVED:7;
-    } _progressIndicatorFlags;
-    id _NSProgressIndicatorReserved1 __unused;
+        unsigned int style:1;
+        unsigned int delayedStartup:1;
+        unsigned int hideWhenStopped:1;
+        unsigned int isHidden:1;
+        unsigned int isHeartBeatInstalled:1;
+        unsigned int customRenderer:1;
+        unsigned int RESERVED:17;
+    } _progressIndicatorFlags APPKIT_IVAR;
+    id _NSProgressIndicatorReserved1 __unused APPKIT_IVAR;
 }
 
 #pragma mark Options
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h	2018-05-28 18:39:30.000000000 -0700
@@ -14,9 +14,9 @@
 @interface NSQuickDrawView : NSView
 {
 @private
-    void*  _qdPort;
-    void*  _savePort;
-    BOOL   _synchToView;
+    void*  _qdPort APPKIT_IVAR;
+    void*  _savePort APPKIT_IVAR;
+    BOOL   _synchToView APPKIT_IVAR;
 }
 
 - (void*) qdPort NS_RETURNS_INNER_POINTER NS_DEPRECATED_MAC(10_0, 10_4);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h	2018-05-28 18:39:30.000000000 -0700
@@ -18,7 +18,7 @@
 @interface NSResponder : NSObject <NSCoding>
 {
     /*All instance variables are private*/
-    id _nextResponder;
+    id _nextResponder APPKIT_IVAR;
 }
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h	2018-05-28 18:39:30.000000000 -0700
@@ -13,13 +13,13 @@
 NS_CLASS_AVAILABLE(10_10, NA)
 @interface NSRotationGestureRecognizer : NSGestureRecognizer {
 @private
-    NSPoint _location;
-    NSPoint _reserved1;
-    NSInteger _rflags __unused;
-    CGFloat _rotation;
+    NSPoint _location APPKIT_IVAR;
+    NSPoint _reserved1 APPKIT_IVAR;
+    NSInteger _rflags __unused APPKIT_IVAR;
+    CGFloat _rotation APPKIT_IVAR;
 #ifndef __OBJC2__
-    NSInteger _reserved2;
-    NSInteger _reserved3;
+    NSInteger _reserved2 APPKIT_IVAR;
+    NSInteger _reserved3 APPKIT_IVAR;
 #endif
 }
 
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
@@ -67,23 +67,23 @@
 
 @interface NSRuleEditor : NSControl {
     @private
-    id _ruleDataSource;
-    __weak id _ruleDelegate;
-    NSIndexSet *_draggingRows;
-    NSMutableArray *_rowCache;
-    NSView *_slicesHolder;
-    NSMutableArray *_slices;
-    CGFloat _sliceHeight;
-    CGFloat _alignmentGridWidth;
-    NSInteger _subviewIndexOfDropLine;
-    id _dropLineView;
-    NSViewAnimation *_currentAnimation;
-    id _unused1 __unused;
-    NSString *_stringsFileName;
-    id _standardLocalizer;
-    id _headerLocalizer;
-    NSPredicate *_predicate;
-    NSInteger _nestingMode;
+    id _ruleDataSource APPKIT_IVAR;
+    __weak id _ruleDelegate APPKIT_IVAR;
+    NSIndexSet *_draggingRows APPKIT_IVAR;
+    NSMutableArray *_rowCache APPKIT_IVAR;
+    NSView *_slicesHolder APPKIT_IVAR;
+    NSMutableArray *_slices APPKIT_IVAR;
+    CGFloat _sliceHeight APPKIT_IVAR;
+    CGFloat _alignmentGridWidth APPKIT_IVAR;
+    NSInteger _subviewIndexOfDropLine APPKIT_IVAR;
+    id _dropLineView APPKIT_IVAR;
+    NSViewAnimation *_currentAnimation APPKIT_IVAR;
+    id _unused1 __unused APPKIT_IVAR;
+    NSString *_stringsFileName APPKIT_IVAR;
+    id _standardLocalizer APPKIT_IVAR;
+    id _headerLocalizer APPKIT_IVAR;
+    NSPredicate *_predicate APPKIT_IVAR;
+    NSInteger _nestingMode APPKIT_IVAR;
     struct {
 	unsigned elideUpdating:1;
 	unsigned lastAlternateKeyValue:1;
@@ -98,17 +98,17 @@
 	unsigned allowsEmptyCompoundRows:1;
 	unsigned dropChangedRowCount:1;
 	unsigned reserved:20;
-    } _ruleEditorFlags;
-    NSString *_typeKeyPath;
-    NSString *_itemsKeyPath;
-    NSString *_valuesKeyPath;
-    NSString *_subrowsArrayKeyPath;
-    Class _rowClass;
-    id _boundArrayOwner;
-    NSString *_boundArrayKeyPath;
-    id _ruleReserved1 __unused;
-    NSInteger _lastRow;
-    id _ruleReserved2 __unused;
+    } _ruleEditorFlags APPKIT_IVAR;
+    NSString *_typeKeyPath APPKIT_IVAR;
+    NSString *_itemsKeyPath APPKIT_IVAR;
+    NSString *_valuesKeyPath APPKIT_IVAR;
+    NSString *_subrowsArrayKeyPath APPKIT_IVAR;
+    Class _rowClass APPKIT_IVAR;
+    id _boundArrayOwner APPKIT_IVAR;
+    NSString *_boundArrayKeyPath APPKIT_IVAR;
+    id _ruleReserved1 __unused APPKIT_IVAR;
+    NSInteger _lastRow APPKIT_IVAR;
+    id _ruleReserved2 __unused APPKIT_IVAR;
 }
 
 /* -- Configuring NSRuleEditor -- */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h	2018-05-28 18:39:30.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -14,10 +15,10 @@
 
 @interface NSRulerMarker : NSObject <NSCopying, NSCoding> {
     /*All instance variables are private*/
-    __weak NSRulerView *_ruler;
-    CGFloat _location;
-    NSImage *_image;
-    NSPoint _imageOrigin;
+    __weak NSRulerView *_ruler APPKIT_IVAR;
+    CGFloat _location APPKIT_IVAR;
+    NSImage *_image APPKIT_IVAR;
+    NSPoint _imageOrigin APPKIT_IVAR;
 
     struct __rFlags {
         unsigned int movable:1;
@@ -25,9 +26,9 @@
         unsigned int dragging:1;
         unsigned int pinned:1;
         unsigned int _reserved:28;
-    } _rFlags;
+    } _rFlags APPKIT_IVAR;
 
-    id _representedObject;
+    id _representedObject APPKIT_IVAR;
 }
 
 /**************************** Initialization ****************************/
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
@@ -25,31 +25,30 @@
 
 @interface NSRulerView : NSView {
 @private
-    __weak NSScrollView *_scrollView;
-    NSRulerOrientation _orientation;
+    __weak NSScrollView *_scrollView APPKIT_IVAR;
+    NSRulerOrientation _orientation APPKIT_IVAR;
 
-    NSString *_units;
-    CGFloat _originOffset;
+    NSString *_units APPKIT_IVAR;
+    CGFloat _originOffset APPKIT_IVAR;
 
-    CGFloat _ruleThickness;
-    CGFloat _thicknessForMarkers;
-    CGFloat _thicknessForAccessoryView;
-
-    __weak NSView *_clientView;
-    NSMutableArray *_markers;
-    NSView *_accessoryView;
+    CGFloat _ruleThickness APPKIT_IVAR;
+    CGFloat _thicknessForMarkers APPKIT_IVAR;
+    CGFloat _thicknessForAccessoryView APPKIT_IVAR;
+
+    __weak NSView *_clientView APPKIT_IVAR;
+    NSMutableArray *_markers APPKIT_IVAR;
+    NSView *_accessoryView APPKIT_IVAR;
 
     // Hash dict related caching
-    NSDictionary *_cachedHashDict;
-    CGFloat _cachedDocViewToRulerConversion;
+    NSDictionary *_cachedHashDict APPKIT_IVAR;
+    CGFloat _cachedDocViewToRulerConversion APPKIT_IVAR;
 
-    // Scroll optimization related caching
-    NSPoint _cachedContentBoundsOrigin;
+    NSPoint _reservedRulerView2 APPKIT_IVAR;
 
     // Dragging related caching
-    NSRulerMarker *_draggingMarker;
+    NSRulerMarker *_draggingMarker APPKIT_IVAR;
 
-    id _reservedRulerView1;
+    id _reservedRulerView1 APPKIT_IVAR;
 }
 
 /************************* Registering new units *************************/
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h	2018-05-28 18:39:30.000000000 -0700
@@ -56,22 +56,22 @@
 NS_CLASS_AVAILABLE(10_6, NA)
 @interface NSRunningApplication : NSObject {
     @private
-    id _superReserved __unused;
-    void *_asn;
-    void **_helpers;
-    id _obsInfo;
-    NSLock *_lock;
-    NSString *_bundleID;
-    NSString *_localizedName;
-    NSURL *_bundleURL;
-    NSURL *_executableURL;
-    NSDate *_launchDate;
-    NSImage *_icon;
-    int _pid;
-    unsigned int _lastSeed;
-    unsigned int _activeSeed;
-    unsigned int _staleSeed;
-    unsigned long long _obsMask;
+    id _superReserved __unused APPKIT_IVAR;
+    void *_asn APPKIT_IVAR;
+    void **_helpers APPKIT_IVAR;
+    id _obsInfo APPKIT_IVAR;
+    NSLock *_lock APPKIT_IVAR;
+    NSString *_bundleID APPKIT_IVAR;
+    NSString *_localizedName APPKIT_IVAR;
+    NSURL *_bundleURL APPKIT_IVAR;
+    NSURL *_executableURL APPKIT_IVAR;
+    NSDate *_launchDate APPKIT_IVAR;
+    NSImage *_icon APPKIT_IVAR;
+    int _pid APPKIT_IVAR;
+    unsigned int _lastSeed APPKIT_IVAR;
+    unsigned int _activeSeed APPKIT_IVAR;
+    unsigned int _staleSeed APPKIT_IVAR;
+    unsigned long long _obsMask APPKIT_IVAR;
     struct {
 	unsigned fetchedDynamic:1;
 	unsigned deadToUs:1;
@@ -83,8 +83,8 @@
 	unsigned arch:3;
 	unsigned activationPolicy:3;
         unsigned reserved1:19;
-    } _aflags;
-    id _appReserved __unused;
+    } _aflags APPKIT_IVAR;
+    id _appReserved __unused APPKIT_IVAR;
 }
 
 /* Indicates that the process is an exited application.  This is observable through KVO. */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2018-05-28 18:39:30.000000000 -0700
@@ -26,8 +26,7 @@
     unsigned int isExpanded:1;
     unsigned int allowsOtherFileTypes:1;
     unsigned int canCreateDirectories:1;
-    unsigned int canSelectedHiddenExtension:1;
-    unsigned int reserved2:1;
+    unsigned int reserved2:2;
     unsigned int delegate_shouldShowFilename:1;
     unsigned int delegate_compareFilename:1;
     unsigned int delegate_shouldEnableURL:1;
@@ -57,43 +56,43 @@
 @interface NSSavePanel : NSPanel {
 @protected
     // All instance variables should be considered private
-    NSView *__navView;
-    NSView  *_accessoryView;
-    NSArray *_allowedFileTypes;
-    NSString *_validatedPosixName;
-    NSString *_hiddenExtension;
+    id       _reservedID2 APPKIT_IVAR;
+    NSView  *_accessoryView APPKIT_IVAR;
+    NSArray *_allowedFileTypes APPKIT_IVAR;
+    NSString *_validatedPosixName APPKIT_IVAR;
+    NSString *_hiddenExtension APPKIT_IVAR;
         
-    IBOutlet NSTextField  *_messageTextField;
-    IBOutlet NSView       *_savePane;
-    IBOutlet NSBox        *_saveNavSeparatorBox;
-    IBOutlet NSView       *_savePaneTopPartsContainer;
-    IBOutlet NSTextField  *_nameField;
-    IBOutlet NSTextField  *_nameFieldLabel;
-    IBOutlet NSButton     *_expansionButton;
-    IBOutlet NSView       *_directoryPopUpContainer;
-    IBOutlet NSControl    *_directoryPopUp;
-    IBOutlet NSTextField  *_directoryPopUpLabel;
-    IBOutlet NSView       *_navViewContainer;
-    IBOutlet NSView       *_accessoryViewContainer;
-    IBOutlet NSView       *_bottomControlsContainer;
-    IBOutlet NSButton     *_hideExtensionButton;
-    IBOutlet NSButton     *_newFolderButton;
-    IBOutlet NSButton     *_cancelButton;
-    IBOutlet NSButton     *_okButton;
+    IBOutlet NSTextField  *_messageTextField APPKIT_IVAR;
+    IBOutlet NSView       *_savePane APPKIT_IVAR;
+    id _reservedID6 APPKIT_IVAR;
+    IBOutlet NSView       *_savePaneTopPartsContainer APPKIT_IVAR;
+    IBOutlet NSTextField  *_nameField APPKIT_IVAR;
+    IBOutlet NSTextField  *_nameFieldLabel APPKIT_IVAR;
+    IBOutlet NSButton     *_expansionButton APPKIT_IVAR;
+    id _reservedID3 APPKIT_IVAR;
+    id _reservedID4 APPKIT_IVAR;
+    id _reservedID5 APPKIT_IVAR;
+    IBOutlet NSView       *_navViewContainer APPKIT_IVAR;
+    IBOutlet NSView       *_accessoryViewContainer APPKIT_IVAR;
+    IBOutlet NSView       *_bottomControlsContainer APPKIT_IVAR;
+    id                     _reservedRemoved APPKIT_IVAR;
+    IBOutlet NSButton     *_newFolderButton APPKIT_IVAR;
+    IBOutlet NSButton     *_cancelButton APPKIT_IVAR;
+    IBOutlet NSButton     *_okButton APPKIT_IVAR;
 
-    id _filepathInputController; // Unused
-    id _reservedID;
+    id _filepathInputController APPKIT_IVAR; // Unused
+    id _reservedID APPKIT_IVAR;
 
-    _SPFlags	_spFlags;
+    _SPFlags	_spFlags APPKIT_IVAR;
     
-    NSSavePanelAuxiliary *_spAuxiliaryStorage;
+    NSSavePanelAuxiliary *_spAuxiliaryStorage APPKIT_IVAR;
     
 @private
-    char _unused:1 __unused;
+    char _unused:1 __unused APPKIT_IVAR;
 #if !__LP64__
-    char _reserved[4];
+    char _reserved[4] APPKIT_IVAR;
 #endif
-    IBOutlet NSProgressIndicator *_openProgressIndicator;
+    IBOutlet NSProgressIndicator *_openProgressIndicator APPKIT_IVAR;
 }
 
 /* Creates a new instance of the NSSavePanel. This class is not a singleton. 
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2018-05-28 18:39:30.000000000 -0700
@@ -21,10 +21,10 @@
 @interface NSScreen : NSObject {
 /*All instance variables are private*/
 @private
-    NSRect _frame;          // cached value, possibly stale
-    NSWindowDepth _depth;  
-    int _screenNumber;
-    id _auxiliaryStorage;
+    NSRect _frame APPKIT_IVAR;          // cached value, possibly stale
+    NSWindowDepth _depth APPKIT_IVAR;  
+    int _screenNumber APPKIT_IVAR;
+    id _auxiliaryStorage APPKIT_IVAR;
 }
 
 @property (class, readonly, copy) NSArray<NSScreen *> *screens;	/* All screens; first one is "zero" screen */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h	2018-05-28 18:39:30.000000000 -0700
@@ -9,10 +9,6 @@
 #import <AppKit/NSScroller.h>
 #import <AppKit/NSTextFinder.h>
 
-#ifndef NSEDGEINSETS_DEFINED
-#import <AppKit/NSLayoutConstraint.h>
-#endif
-
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSColor, NSClipView, NSRulerView, NSScroller;
@@ -23,47 +19,19 @@
     NSScrollElasticityAllowed   = 2, // allow content to be scrolled past its bounds on this axis in an elastic fashion
 } NS_ENUM_AVAILABLE_MAC(10_7);
 
-typedef struct __SFlags {
-#ifdef __BIG_ENDIAN__
-    unsigned int vScrollerRequired:1;
-    unsigned int hScrollerRequired:1;
-    unsigned int vScrollerStatus:1;
-    unsigned int hScrollerStatus:1;
-    unsigned int noDynamicScrolling:1;
-    NSBorderType borderType:2;
-    unsigned int oldRulerInstalled:1;
-    unsigned int showRulers:1;
-    unsigned int hasHorizontalRuler:1;
-    unsigned int hasVerticalRuler:1;
-    unsigned int needsTile:1;
-    unsigned int doesNotDrawBackground:1;
-    unsigned int skipRemoveSuperviewCheck:1;
-    unsigned int focusRingNeedsRedisplay:1;
-    unsigned int hasCustomLineBorderColor:1;
-    unsigned int autohidesScrollers:1;
-    unsigned int autoforwardsScrollWheelEvents:1;
-    unsigned int findBarVisible:1;
-    unsigned int unused:1;
-    unsigned int vContentElasticity:2;
-    unsigned int hContentElasticity:2;
-    unsigned int predominantAxisScrolling:1;
-    unsigned int findBarPosition:2;
-    unsigned int registeredForWindowWillClose:1;
-    unsigned int unarchiving:1;
-    unsigned int RESERVED:3;
-#else
-    unsigned int RESERVED:3;
+typedef struct {
+    unsigned int RESERVED1:3;
     unsigned int unarchiving:1;
     unsigned int registeredForWindowWillClose:1;
     unsigned int findBarPosition:2;
     unsigned int predominantAxisScrolling:1;
     unsigned int hContentElasticity:2;
     unsigned int vContentElasticity:2;
-    unsigned int unused:1;
+    unsigned int RESERVED2:1;
     unsigned int findBarVisible:1;
     unsigned int autoforwardsScrollWheelEvents:1;
     unsigned int autohidesScrollers:1;
-    unsigned int hasCustomLineBorderColor:1;
+    unsigned int RESERVED3:1;
     unsigned int focusRingNeedsRedisplay:1;
     unsigned int skipRemoveSuperviewCheck:1;
     unsigned int doesNotDrawBackground:1;
@@ -78,24 +46,23 @@
     unsigned int vScrollerStatus:1;
     unsigned int hScrollerRequired:1;
     unsigned int vScrollerRequired:1;
-#endif
 } _SFlags;
 
 @interface NSScrollView : NSView <NSTextFinderBarContainer>
 {
     /*All instance variables are private*/
-    NSScroller *_vScroller;
-    NSScroller *_hScroller;
-    NSClipView *_contentView;
-    NSClipView *_headerClipView;
-    NSView *    _cornerView;
-    id          _ruler;
-    _SFlags     _sFlags;
-    id          _extraIvars;
+    NSScroller *_vScroller APPKIT_IVAR;
+    NSScroller *_hScroller APPKIT_IVAR;
+    NSClipView *_contentView APPKIT_IVAR;
+    NSClipView *_headerClipView APPKIT_IVAR;
+    NSView     *_cornerView APPKIT_IVAR;
+    id          _ruler APPKIT_IVAR;
+    _SFlags     _sFlags APPKIT_IVAR;
+    id          _extraIvars APPKIT_IVAR;
     
     // new rulers
-    NSRulerView *_horizontalRuler;
-    NSRulerView *_verticalRuler;
+    NSRulerView *_horizontalRuler APPKIT_IVAR;
+    NSRulerView *_verticalRuler APPKIT_IVAR;
 }
 
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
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
@@ -54,9 +40,9 @@
 @interface NSScroller : NSControl
 {
     /*All instance variables are private*/
-    CGFloat _curValue;
-    CGFloat _percent;
-    CGFloat _knobSize;
+    CGFloat _curValue APPKIT_IVAR;
+    CGFloat _percent APPKIT_IVAR;
+    CGFloat _knobSize APPKIT_IVAR;
     struct __sFlags2 {
         unsigned int hitPart:4;
         unsigned int controlSize:2;
@@ -71,12 +57,12 @@
         unsigned int isAnimatingKnob:1;
         unsigned int isTrackingMouse:1;
         unsigned int reserved:14;
-    } _sFlags2;
-    id _reserved;
-    SEL _reserved2;
+    } _sFlags2 APPKIT_IVAR;
+    id _reserved APPKIT_IVAR;
+    SEL _reserved2 APPKIT_IVAR;
     struct _sFlags {
         unsigned int            isHoriz:1;
-        NSScrollArrowPosition   arrowsLoc:2;
+        NSUInteger              arrowsLoc:2;
         NSUsableScrollerParts   partsUsable:2;
         unsigned int            fine:1;
         unsigned int            needsEnableFlush:1;
@@ -88,7 +74,7 @@
         unsigned int            reserved:1;
         unsigned int            controlTint:3;
         unsigned int            repeatCount:16;
-    } sFlags;
+    } sFlags APPKIT_IVAR;
 }
 
 /* A subclass of NSScroller can override this method to certify that its customizations are compatible with 10.7's new iOS-like "Overlay" scroller style and behaviors.  By default, AppKit assumes that instances of NSScroller subclasses may not be compatible with the way that Overlay scrollers are presented, and falls back to the more compatible 10.6-like scroller metrics and behavior for subclassed scrollers.  The recommended override technique for a subclass "MyCustomScroller" that wants to delcare itself compatible with Overlay scroller presentation is:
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h	2018-05-28 18:39:31.000000000 -0700
@@ -96,40 +96,40 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubber : NSView {
 @private
-    __weak id _delegate;
-    __weak id _dataSource;
-    id _tx;
-
-    NSScrollView *_scrollView;
-    NSView *_translationView;
-    NSPanGestureRecognizer   *_scrubGestureRecognizer;
-    NSPanGestureRecognizer   *_scrollGestureRecognizer;
-    NSPressGestureRecognizer *_pressGestureRecognizer;
-    
-    NSButton *_arrowLeft;
-    NSButton *_arrowRight;
-    
-    NSView  *_backgroundView;
-    NSColor *_backgroundColor;
-    
-    NSScrubberAlignment _itemAlignment;
-    NSScrubberMode _mode;
-    
-    id _autoscrollLink;
-    NSPoint _autoscrollEffectivePoint;
-    CGFloat _autoscrollRatio;
-    CGFloat _autoscrollVelocity;
-    NSTimeInterval _autoscrollBasis;
-    
-    unsigned int _isInteracting:1;
-    unsigned int _isMovingSelection:1;
-    unsigned int _continuous:1;
-    unsigned int _ignoresTouches:1;
-    unsigned int _trackingChangedItem:1;
-    unsigned int _reservedFlags:27 __unused;
+    __weak id _delegate APPKIT_IVAR;
+    __weak id _dataSource APPKIT_IVAR;
+    id _tx APPKIT_IVAR;
+
+    NSScrollView *_scrollView APPKIT_IVAR;
+    NSView *_translationView APPKIT_IVAR;
+    NSPanGestureRecognizer   *_scrubGestureRecognizer APPKIT_IVAR;
+    NSPanGestureRecognizer   *_scrollGestureRecognizer APPKIT_IVAR;
+    NSPressGestureRecognizer *_pressGestureRecognizer APPKIT_IVAR;
+    
+    NSButton *_arrowLeft APPKIT_IVAR;
+    NSButton *_arrowRight APPKIT_IVAR;
+    
+    NSView  *_backgroundView APPKIT_IVAR;
+    NSColor *_backgroundColor APPKIT_IVAR;
+    
+    NSScrubberAlignment _itemAlignment APPKIT_IVAR;
+    NSScrubberMode _mode APPKIT_IVAR;
+    
+    id _autoscrollLink APPKIT_IVAR;
+    NSPoint _autoscrollEffectivePoint APPKIT_IVAR;
+    CGFloat _autoscrollRatio APPKIT_IVAR;
+    CGFloat _autoscrollVelocity APPKIT_IVAR;
+    NSTimeInterval _autoscrollBasis APPKIT_IVAR;
+    
+    unsigned int _isInteracting:1 APPKIT_IVAR;
+    unsigned int _isMovingSelection:1 APPKIT_IVAR;
+    unsigned int _continuous:1 APPKIT_IVAR;
+    unsigned int _ignoresTouches:1 APPKIT_IVAR;
+    unsigned int _trackingChangedItem:1 APPKIT_IVAR;
+    unsigned int _reservedFlags:27 __unused APPKIT_IVAR;
     
 #ifndef __OBJC2__
-    id _reserved __unused;
+    id _reserved __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h	2018-05-28 18:39:31.000000000 -0700
@@ -18,13 +18,13 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberArrangedView : NSView {
 @private
-    id _cache __unused;
-    os_unfair_lock _flagLock;
-    unsigned int _selected:1;
-    unsigned int _highlighted:1;
+    id _cache __unused APPKIT_IVAR;
+    os_unfair_lock _flagLock APPKIT_IVAR;
+    unsigned int _selected:1 APPKIT_IVAR;
+    unsigned int _highlighted:1 APPKIT_IVAR;
 #if !__OBJC2__
-    unsigned int _reservedArrangedViewFlags:30 __unused;
-    id _arrangedViewReserved[2] __unused;
+    unsigned int _reservedArrangedViewFlags:30 __unused APPKIT_IVAR;
+    id _arrangedViewReserved[2] __unused APPKIT_IVAR;
 #endif
 }
 
@@ -44,7 +44,7 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberSelectionView : NSScrubberArrangedView {
 #if !__OBJC2__
-    id _selectionViewReserved[4] __unused;
+    id _selectionViewReserved[4] __unused APPKIT_IVAR;
 #endif
 }
 @end
@@ -58,14 +58,14 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberItemView : NSScrubberArrangedView {
 @private
-    id _background;
-    id _foreground;
-    id _maskOne;
-    id _maskTwo;
-    unsigned int _edge:2;
+    id _background APPKIT_IVAR;
+    id _foreground APPKIT_IVAR;
+    id _maskOne APPKIT_IVAR;
+    id _maskTwo APPKIT_IVAR;
+    unsigned int _edge:2 APPKIT_IVAR;
 #if !__OBJC2__
-    unsigned int _scrubberItemViewReservedFlags:30 __unused;
-    id _scrubberItemViewReserved[3] __unused;
+    unsigned int _scrubberItemViewReservedFlags:30 __unused APPKIT_IVAR;
+    id _scrubberItemViewReserved[3] __unused APPKIT_IVAR;
 #endif
 }
 
@@ -80,9 +80,9 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberTextItemView : NSScrubberItemView {
 @private
-    NSTextField *_textField;
+    NSTextField *_textField APPKIT_IVAR;
 #if !__OBJC2__
-    id _scrubberTextItemViewReserved[4] __unused;
+    id _scrubberTextItemViewReserved[4] __unused APPKIT_IVAR;
 #endif
 }
 
@@ -101,10 +101,10 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberImageItemView : NSScrubberItemView {
 @private
-    NSImageView *_imageView;
-    NSImageAlignment _alignment;
+    NSImageView *_imageView APPKIT_IVAR;
+    NSImageAlignment _alignment APPKIT_IVAR;
 #if !__OBJC2__
-    id _scrubberImageItemViewReserved[4] __unused;
+    id _scrubberImageItemViewReserved[4] __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h	2018-05-28 18:39:31.000000000 -0700
@@ -6,6 +6,7 @@
  */
 
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -22,13 +23,13 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberLayoutAttributes : NSObject <NSCopying> {
 @private
-    NSInteger _itemIndex;
-    NSRect _frame;
-    CGFloat _alpha;
-    unsigned int _escapes:1;
-    unsigned int _reservedLayoutAttributeFlags:31 __unused;
+    NSInteger _itemIndex APPKIT_IVAR;
+    NSRect _frame APPKIT_IVAR;
+    CGFloat _alpha APPKIT_IVAR;
+    unsigned int _escapes:1 APPKIT_IVAR;
+    unsigned int _reservedLayoutAttributeFlags:31 __unused APPKIT_IVAR;
 #ifndef __OBJC2__
-    id _reserved[2] __unused;
+    id _reserved[2] __unused APPKIT_IVAR;
 #endif
 }
 
@@ -49,9 +50,9 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberLayout : NSObject <NSCoding> {
 @private
-    __weak id _private;
-    unsigned int _dirty:1;
-    unsigned int _reservedFlags:31 __unused;
+    __weak id _private APPKIT_IVAR;
+    unsigned int _dirty:1 APPKIT_IVAR;
+    unsigned int _reservedFlags:31 __unused APPKIT_IVAR;
 }
 
 #pragma mark Base Implementation
@@ -120,9 +121,9 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberFlowLayout : NSScrubberLayout {
 @private
-    id _support;
-    CGFloat _itemSpacing;
-    NSSize _itemSize;
+    id _support APPKIT_IVAR;
+    CGFloat _itemSpacing APPKIT_IVAR;
+    NSSize _itemSize APPKIT_IVAR;
 }
 
 /// The amount of horizontal spacing between items in points. The default value is 0.0.
@@ -144,7 +145,7 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberProportionalLayout : NSScrubberLayout {
 @private
-    NSInteger _numberOfVisibleItems;
+    NSInteger _numberOfVisibleItems APPKIT_IVAR;
 }
 
 /// The number of items that should fit within the scrubber's viewport at once.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h	2018-05-28 18:39:31.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSSearchFieldRecentsAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSSearchFieldRecentsAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSSearchField;
 
@@ -27,10 +27,10 @@
         unsigned int _reselecting:1;
         unsigned int _isSearching:1;
         unsigned int _reserved:29;
-    } _sfFlags;
-    unsigned int _reserved2;
-    unsigned int _reserved3;
-    unsigned int _reserved4;
+    } _sfFlags APPKIT_IVAR;
+    unsigned int _reserved2 APPKIT_IVAR;
+    unsigned int _reserved3 APPKIT_IVAR;
+    unsigned int _reserved4 APPKIT_IVAR;
 }
 
 /* The rectangle for the search text-field within the bounds of the search field. Subclasses can override this method for custom layout purposes. The isCentered parameter is YES when centersPlaceholder is YES and the caller is interested in the centered appearance. It is NO either when centersPlaceholder is NO or when centersPlaceholder is YES and the caller is interested in the non-centered appearance. Use this instead of -[NSSearchFieldCell searchTextRectForBounds:].
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h	2018-05-28 18:39:31.000000000 -0700
@@ -47,18 +47,18 @@
         unsigned int subclassOverridesRectForCancelButtonWhenCentered:2;
 	unsigned int resumeEditingOnCancel:1;
 	unsigned int reserved:5;
-    } _sfFlags;
-    NSButtonCell*   _searchButtonCell;
-    NSButtonCell*   _cancelButtonCell;
-    NSMenu*         _searchMenuTemplate;
-    NSString*       _recentsAutosaveName;
-    NSMutableArray* _recentSearches;
-    NSMenu*         _searchMenu;
-    NSTimer*        _partialStringTimer;
-    unsigned int _reserved1;
-    unsigned int _reserved2;
-    unsigned int _reserved3;
-    unsigned int _reserved4 __unused;
+    } _sfFlags APPKIT_IVAR;
+    NSButtonCell*   _searchButtonCell APPKIT_IVAR;
+    NSButtonCell*   _cancelButtonCell APPKIT_IVAR;
+    NSMenu*         _searchMenuTemplate APPKIT_IVAR;
+    NSString*       _recentsAutosaveName APPKIT_IVAR;
+    NSMutableArray* _recentSearches APPKIT_IVAR;
+    NSMenu*         _searchMenu APPKIT_IVAR;
+    NSTimer*        _partialStringTimer APPKIT_IVAR;
+    unsigned int _reserved1 APPKIT_IVAR;
+    unsigned int _reserved2 APPKIT_IVAR;
+    unsigned int _reserved3 APPKIT_IVAR;
+    unsigned int _reserved4 __unused APPKIT_IVAR;
 }
 
 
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
@@ -16,8 +16,8 @@
 @interface NSSecureTextFieldCell : NSTextFieldCell {
 /*All instance variables are private*/
     @private
-    BOOL _echosBullets;
-    BOOL _csMode __unused;
+    BOOL _echosBullets APPKIT_IVAR;
+    BOOL _csMode __unused APPKIT_IVAR;
 }
 
 @property BOOL echosBullets;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h	2018-05-28 18:39:31.000000000 -0700
@@ -15,10 +15,10 @@
 
 @interface NSSegmentedCell : NSActionCell {
   @private
-    NSMutableArray* _segmentItems;
-    NSInteger           _selectedSegment;
-    NSInteger           _keySegment;
-    NSRect          _lastBounds;
+    NSMutableArray* _segmentItems APPKIT_IVAR;
+    NSInteger           _selectedSegment APPKIT_IVAR;
+    NSInteger           _keySegment APPKIT_IVAR;
+    NSRect          _lastBounds APPKIT_IVAR;
     struct {
         unsigned int trackingMode:3;
         unsigned int trimmedLabels:1;
@@ -34,11 +34,11 @@
         unsigned int segmentedSeparated:1;
         unsigned int animateNextLayout:1;
         unsigned int reserved:9;
-    } _seFlags;
-    id           _segmentTrackingInfo;
-    id           _menuUniquer;
-    NSInteger    _reserved3;
-    NSInteger    _reserved4;
+    } _seFlags APPKIT_IVAR;
+    id           _segmentTrackingInfo APPKIT_IVAR;
+    id           _menuUniquer APPKIT_IVAR;
+    NSInteger    _reserved3 APPKIT_IVAR;
+    NSInteger    _reserved4 APPKIT_IVAR;
 }
 
 /* Number of segments
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2018-05-28 18:39:31.000000000 -0700
@@ -50,10 +50,10 @@
 
 @interface NSSegmentedControl : NSControl <NSUserInterfaceCompression> {
   @private
-    NSInteger _reserved1;
-    NSInteger _reserved2;
-    NSInteger _reserved3;
-    id        _scAux;
+    NSInteger _reserved1 APPKIT_IVAR;
+    NSInteger _reserved2 APPKIT_IVAR;
+    NSInteger _reserved3 APPKIT_IVAR;
+    id        _scAux APPKIT_IVAR;
 }
 
 @property NSInteger segmentCount;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2018-05-28 18:39:31.000000000 -0700
@@ -9,6 +9,7 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,12 +17,12 @@
 
 @interface NSShadow : NSObject <NSCopying, NSCoding> {
     /*All instance variables are private*/
-    NSUInteger _shadowFlags;
-    NSSize _shadowOffset;
-    CGFloat _shadowBlurRadius;
-    NSColor *_shadowColor;
-    CGFloat _reservedFloat[3];
-    void *_reserved;
+    NSUInteger _shadowFlags APPKIT_IVAR;
+    NSSize _shadowOffset APPKIT_IVAR;
+    CGFloat _shadowBlurRadius APPKIT_IVAR;
+    NSColor *_shadowColor APPKIT_IVAR;
+    CGFloat _reservedFloat[3] APPKIT_IVAR;
+    void *_reserved APPKIT_IVAR;
 }
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;     // designated initializer, returns a default shadow with zero offset, zero blur radius, and default color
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
@@ -57,7 +57,7 @@
 NS_CLASS_AVAILABLE(10_8, NA)
 @interface NSSharingService : NSObject {
 @private
-    id _reserved;
+    id _reserved APPKIT_IVAR;
 }
 @property (nullable, weak) id <NSSharingServiceDelegate> delegate;
 @property (readonly, copy) NSString *title;
@@ -216,7 +216,7 @@
 @interface NSSharingServicePicker : NSObject 
 {
 @private
-    id _reserved;
+    id _reserved APPKIT_IVAR;
 }
 
 @property (nullable, weak) id <NSSharingServicePickerDelegate> delegate;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -17,13 +17,13 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSSharingServicePickerTouchBarItem : NSTouchBarItem {
 @private
-    __kindof NSPopoverTouchBarItem *_internalPopoverItem;
-    __weak NSTouchBarSharingServicePickerViewController *_pickerViewController;
-    NSString *_customizationLabel;
-    __weak id<NSSharingServicePickerTouchBarItemDelegate> _delegate;
+    __kindof NSPopoverTouchBarItem *_internalPopoverItem APPKIT_IVAR;
+    __weak NSTouchBarSharingServicePickerViewController *_pickerViewController APPKIT_IVAR;
+    NSString *_customizationLabel APPKIT_IVAR;
+    __weak id<NSSharingServicePickerTouchBarItemDelegate> _delegate APPKIT_IVAR;
 
 #if !__OBJC2__
-    void *_sharingServicePickerTouchBarItemReserved[4] __unused;
+    void *_sharingServicePickerTouchBarItemReserved[4] __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2018-05-28 18:39:31.000000000 -0700
@@ -72,79 +72,79 @@
 @interface NSSimpleHorizontalTypesetter : NSTypesetter {
 /* These are read-only ivars */
     /* Global Info */
-    NSLayoutManager *layoutManager;	/* Current layout manager */
-    NSTextStorage *textStorage;		/* Current text storage being laid out */
+    NSLayoutManager *layoutManager APPKIT_IVAR;	/* Current layout manager */
+    NSTextStorage *textStorage APPKIT_IVAR;		/* Current text storage being laid out */
 
     /* Global info about the state of the layout of current line fragment */
-    unsigned firstGlyphIndex;		/* First glyph of the line fragment, glyph[0] stores this */
-    unsigned curGlyphIndex; 		/* Current glyph (relative to firstGlyphIndex) being laid out */
-    unsigned firstInvalidGlyphIndex;	/* Index into glyphs[]; index of first location where .glyph and .glyphInscription are invalid */
+    unsigned firstGlyphIndex APPKIT_IVAR;		/* First glyph of the line fragment, glyph[0] stores this */
+    unsigned curGlyphIndex APPKIT_IVAR; 		/* Current glyph (relative to firstGlyphIndex) being laid out */
+    unsigned firstInvalidGlyphIndex APPKIT_IVAR;	/* Index into glyphs[]; index of first location where .glyph and .glyphInscription are invalid */
 
     /* Global info about the current cache of glyphs */
-    NSTypesetterGlyphInfo *glyphs;	/* Glyphs 0..curGlyphIndex-1 are valid in here */
-    NSGlyph *glyphCache;
-    NSGlyphInscription *glyphInscriptionCache;
-    unsigned *glyphCharacterIndexCache;
-    BOOL *glyphElasticCache;
-
-    NSSize glyphLocationOffset;		/* Offset of all glyphs in glyphs[] array */
-
-    float curMaxGlyphLocation;		/* Maximum location upto where glyphs can be laid */
-    unsigned lastFixedGlyphIndex;	/* Index of last glyph to be laid out at a fixed location (basically start of line or tab loc) */
-    unsigned sizeOfGlyphInfo;
+    NSTypesetterGlyphInfo *glyphs APPKIT_IVAR;	/* Glyphs 0..curGlyphIndex-1 are valid in here */
+    NSGlyph *glyphCache APPKIT_IVAR;
+    NSGlyphInscription *glyphInscriptionCache APPKIT_IVAR;
+    unsigned *glyphCharacterIndexCache APPKIT_IVAR;
+    BOOL *glyphElasticCache APPKIT_IVAR;
+
+    NSSize glyphLocationOffset APPKIT_IVAR;		/* Offset of all glyphs in glyphs[] array */
+
+    float curMaxGlyphLocation APPKIT_IVAR;		/* Maximum location upto where glyphs can be laid */
+    unsigned lastFixedGlyphIndex APPKIT_IVAR;	/* Index of last glyph to be laid out at a fixed location (basically start of line or tab loc) */
+    unsigned sizeOfGlyphInfo APPKIT_IVAR;
 
     /* Info about current glyph (glyph at curGlyphIndex) and previous glyph */
-    NSGlyph curGlyph;
-    NSGlyphInscription curGlyphInscription;
-    unsigned curCharacterIndex;
+    NSGlyph curGlyph APPKIT_IVAR;
+    NSGlyphInscription curGlyphInscription APPKIT_IVAR;
+    unsigned curCharacterIndex APPKIT_IVAR;
 @private	/* All further instance variables are private */
-    unsigned previousGlyph;		/* Previous glyph */
-    unsigned previousBaseGlyphIndex;	/* Index of previous base glyph */
-    unsigned previousBaseGlyph;		/* Previous base glyph */
-    NSFont *previousFont;		/* Font of the previous glyph; cached */
-    float curGlyphOffset;		/* The location where the next glyph should be laid out (used when glyphLayoutMode != NSGlyphLayoutWithPrevious) */
-    BOOL curGlyphOffsetOutOfDate;	/* If yes, then compute curGlyphOffset */
-    BOOL curGlyphIsAControlGlyph;
-    BOOL containerBreakAfterCurGlyph;   /* If yes, go on to next container. */
-    BOOL wrapAfterCurGlyph;		/* Indicates the the line fragment should be done after this glyph */
-    float curSpaceAfter;		/* Manual kerning attribute; cached */
-    float previousSpaceAfter;
-    NSGlyphLayoutMode glyphLayoutMode;	/* Can we compose current glyph with previous; cached */
-    float curGlyphExtentAboveLocation;	/* Distance above and below its display origin that the glyph requires */
-    float curGlyphExtentBelowLocation;
-    NSLayoutDirection curLayoutDirection;
-    NSTextAlignment curTextAlignment;	/* Evaluated to be one of L, R, or C */
+    unsigned previousGlyph APPKIT_IVAR;		/* Previous glyph */
+    unsigned previousBaseGlyphIndex APPKIT_IVAR;	/* Index of previous base glyph */
+    unsigned previousBaseGlyph APPKIT_IVAR;		/* Previous base glyph */
+    NSFont *previousFont APPKIT_IVAR;		/* Font of the previous glyph; cached */
+    float curGlyphOffset APPKIT_IVAR;		/* The location where the next glyph should be laid out (used when glyphLayoutMode != NSGlyphLayoutWithPrevious) */
+    BOOL curGlyphOffsetOutOfDate APPKIT_IVAR;	/* If yes, then compute curGlyphOffset */
+    BOOL curGlyphIsAControlGlyph APPKIT_IVAR;
+    BOOL containerBreakAfterCurGlyph APPKIT_IVAR;   /* If yes, go on to next container. */
+    BOOL wrapAfterCurGlyph APPKIT_IVAR;		/* Indicates the the line fragment should be done after this glyph */
+    float curSpaceAfter APPKIT_IVAR;		/* Manual kerning attribute; cached */
+    float previousSpaceAfter APPKIT_IVAR;
+    NSGlyphLayoutMode glyphLayoutMode APPKIT_IVAR;	/* Can we compose current glyph with previous; cached */
+    float curGlyphExtentAboveLocation APPKIT_IVAR;	/* Distance above and below its display origin that the glyph requires */
+    float curGlyphExtentBelowLocation APPKIT_IVAR;
+    NSLayoutDirection curLayoutDirection APPKIT_IVAR;
+    NSTextAlignment curTextAlignment APPKIT_IVAR;	/* Evaluated to be one of L, R, or C */
 
     /* Cached info about character attributes; these can last beyond one line fragment */
 @public
-    NSFont *curFont;			/* Current font; cached */
-    NSRect curFontBoundingBox;		/* Bounding box for the current font; cached */
-    BOOL curFontIsFixedPitch;		/* Whether or not the current font is fixed pitch, cached */
-    NSPoint curFontAdvancement;		/* If curFontIsFixedPitch, this stores the advancement, cached */
-    _NSPositionOfGlyphMethod curFontPositionOfGlyphMethod;	/* Obtained from methodFor, cached */
+    NSFont *curFont APPKIT_IVAR;			/* Current font; cached */
+    NSRect curFontBoundingBox APPKIT_IVAR;		/* Bounding box for the current font; cached */
+    BOOL curFontIsFixedPitch APPKIT_IVAR;		/* Whether or not the current font is fixed pitch, cached */
+    NSPoint curFontAdvancement APPKIT_IVAR;		/* If curFontIsFixedPitch, this stores the advancement, cached */
+    _NSPositionOfGlyphMethod curFontPositionOfGlyphMethod APPKIT_IVAR;	/* Obtained from methodFor, cached */
 @private
-    NSDictionary *attrs;	       	/* Attributes for the current glyph; cached */
-    NSRange attrsRange;			/* And character range over which it applies */
-    float curBaselineOffset;		/* Current baseline offset, from the baseline offset and superscript attrs; cached */
-    float curMinBaselineDistance;	/* Minimum baseline distance attribute, cached */
-    float curMaxBaselineDistance;	/* Maximum baseline distance attribute, cached */
-    int curSuperscript;			/* Value of the superscript attr; cached */
-    NSParagraphStyle *curParaStyle;	/* Paragraph attributes, cached */
-    NSTextContainer *curContainer;
-    unsigned curContainerIndex;
-    float curContainerLineFragmentPadding;
-    BOOL curContainerIsSimpleRectangular;	/* Whether the current container is simple rectangular, cached */
-    NSSize curContainerSize;		/* [curContainer containerSize], cached */
-    float curMinLineHeight;		/* [curParaStyle minLineHeight], cached */
-    float curMaxLineHeight;		/* [curParaStyle maxLineHeight], cached */
+    NSDictionary *attrs APPKIT_IVAR;	       	/* Attributes for the current glyph; cached */
+    NSRange attrsRange APPKIT_IVAR;			/* And character range over which it applies */
+    float curBaselineOffset APPKIT_IVAR;		/* Current baseline offset, from the baseline offset and superscript attrs; cached */
+    float curMinBaselineDistance APPKIT_IVAR;	/* Minimum baseline distance attribute, cached */
+    float curMaxBaselineDistance APPKIT_IVAR;	/* Maximum baseline distance attribute, cached */
+    int curSuperscript APPKIT_IVAR;			/* Value of the superscript attr; cached */
+    NSParagraphStyle *curParaStyle APPKIT_IVAR;	/* Paragraph attributes, cached */
+    NSTextContainer *curContainer APPKIT_IVAR;
+    unsigned curContainerIndex APPKIT_IVAR;
+    float curContainerLineFragmentPadding APPKIT_IVAR;
+    BOOL curContainerIsSimpleRectangular APPKIT_IVAR;	/* Whether the current container is simple rectangular, cached */
+    NSSize curContainerSize APPKIT_IVAR;		/* [curContainer containerSize], cached */
+    float curMinLineHeight APPKIT_IVAR;		/* [curParaStyle minLineHeight], cached */
+    float curMaxLineHeight APPKIT_IVAR;		/* [curParaStyle maxLineHeight], cached */
     
     /* Other, more global info */
-    NSString *textString;		/* Basically [textStorage string] */
+    NSString *textString APPKIT_IVAR;		/* Basically [textStorage string] */
 
     /* There is capacityOfGlyphs items in the following arrays. */
-    unsigned capacityOfGlyphs;		/* Capacity of array pointed to by the following items */
+    unsigned capacityOfGlyphs APPKIT_IVAR;		/* Capacity of array pointed to by the following items */
 
-    BOOL busy;	/* This typesetter is currently servicing a call; if the typesetter is "not busy" then none of the other accessor methods are valid, because typesetters don't maintain state across invocations of the main entry point. */
+    BOOL busy APPKIT_IVAR;	/* This typesetter is currently servicing a call; if the typesetter is "not busy" then none of the other accessor methods are valid, because typesetters don't maintain state across invocations of the main entry point. */
 
     struct {
 	unsigned _glyphPostLay:1;
@@ -155,17 +155,17 @@
         unsigned _tabType:2;
         unsigned _tabEOL:1;
 	unsigned reserved:23;
-    } _tsFlags;
+    } _tsFlags APPKIT_IVAR;
 
 @public
     /* Bidi-related cached info */
-    unsigned char *glyphBidiLevelCache;
-    unsigned char curBidiLevel;		/* Resolved bidirectional embedding level of current glyph */
+    unsigned char *glyphBidiLevelCache APPKIT_IVAR;
+    unsigned char curBidiLevel APPKIT_IVAR;		/* Resolved bidirectional embedding level of current glyph */
     
 @private
-    unsigned char previousBidiLevel;
-    unsigned char _reservedChars[2];
-    unsigned _reserved2[6];
+    unsigned char previousBidiLevel APPKIT_IVAR;
+    unsigned char _reservedChars[2] APPKIT_IVAR;
+    unsigned _reserved2[6] APPKIT_IVAR;
 }
 
 + (id)sharedInstance; 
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h	2018-05-28 18:39:31.000000000 -0700
@@ -15,14 +15,14 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSSliderAccessory : NSObject <NSCoding, NSAccessibility, NSAccessibilityElement> {
 @private
-    id _content;
-    id _container;
-    NSSliderAccessoryBehavior *_behavior;
-    signed char _enabled: 1;
+    id _content APPKIT_IVAR;
+    id _container APPKIT_IVAR;
+    NSSliderAccessoryBehavior *_behavior APPKIT_IVAR;
+    signed char _enabled: 1 APPKIT_IVAR;
 
 #if !__OBJC2__
-    unsigned int _sliderAccessoryReservedFlags: 31 __unused;
-    void *_sliderAccessoryReserved[3] __unused;
+    unsigned int _sliderAccessoryReservedFlags: 31 __unused APPKIT_IVAR;
+    void *_sliderAccessoryReserved[3] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h	2018-05-28 18:39:31.000000000 -0700
@@ -21,15 +21,15 @@
 @interface NSSliderCell : NSActionCell
 {
     /*All instance variables are private*/
-    id       _sliderCellPrivateData;
-    CGFloat  _previousValue;
-    CGFloat  _knobOffset;
-    int      _numberOfTickMarks;
-    double	_altIncValue;
-    double	_value;
-    double	_maxValue;
-    double	_minValue;
-    NSRect	_trackRect;
+    id       _sliderCellPrivateData APPKIT_IVAR;
+    CGFloat  _previousValue APPKIT_IVAR;
+    CGFloat  _knobOffset APPKIT_IVAR;
+    int      _numberOfTickMarks APPKIT_IVAR;
+    double	_altIncValue APPKIT_IVAR;
+    double	_value APPKIT_IVAR;
+    double	_maxValue APPKIT_IVAR;
+    double	_minValue APPKIT_IVAR;
+    NSRect	_trackRect APPKIT_IVAR;
     struct __sliderCellFlags {
         unsigned int weAreVertical:1;
         unsigned int weAreVerticalSet:1;
@@ -46,7 +46,7 @@
         unsigned int collapseOnResize:1;
         unsigned int startedOnAccessory:1;
         unsigned int reserved2:17;
-    } _scFlags;
+    } _scFlags APPKIT_IVAR;
 }
 
 @property (class, readonly) BOOL prefersTrackingUntilMouseUp;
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -21,14 +21,14 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSSliderTouchBarItem : NSTouchBarItem {
 @private
-    __kindof NSView *_view;
-    id _autounbinder;
-    __weak id _target;
-    SEL _action;
-    NSString *_customizationLabel;
+    __kindof NSView *_view APPKIT_IVAR;
+    id _autounbinder APPKIT_IVAR;
+    __weak id _target APPKIT_IVAR;
+    SEL _action APPKIT_IVAR;
+    NSString *_customizationLabel APPKIT_IVAR;
 
 #if !__OBJC2__
-    void *_sliderTouchBarItemReserved[4] __unused;
+    void *_sliderTouchBarItemReserved[4] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2018-05-28 18:39:31.000000000 -0700
@@ -18,16 +18,16 @@
 
 APPKIT_EXTERN NSPasteboardType const NSSoundPboardType;
 
-typedef NSString * NSSoundName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * NSSoundPlaybackDeviceIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSSoundName NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSSoundPlaybackDeviceIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
 @interface NSSound : NSObject <NSCopying, NSCoding, NSPasteboardReading, NSPasteboardWriting>
 {
 @private
-    __weak id<NSSoundDelegate> _delegate;
-    id _info;
-    id _reserved[6];
-    uint32_t _sFlags;
+    __weak id<NSSoundDelegate> _delegate APPKIT_IVAR;
+    id _info APPKIT_IVAR;
+    id _reserved[6] APPKIT_IVAR;
+    uint32_t _sFlags APPKIT_IVAR;
 }
 
 /* If this finds & creates the sound, only name is saved when archived.
@@ -100,7 +100,7 @@
 
 @interface NSSound (NSDeprecated)
 
-/* Methods that were deprecated in Mac OS 10.5. You can now use +soundUnfilteredTypes to get an array of Uniform Type Identifiers (UTIs).
+/* You can now use +soundUnfilteredTypes to get an array of Uniform Type Identifiers (UTIs).
 */
 + (null_unspecified NSArray *)soundUnfilteredFileTypes NS_DEPRECATED_MAC(10_0, 10_5);
 + (null_unspecified NSArray *)soundUnfilteredPasteboardTypes NS_DEPRECATED_MAC(10_0, 10_5);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h	2018-05-28 18:39:31.000000000 -0700
@@ -17,7 +17,7 @@
 
 @interface NSSpeechRecognizer : NSObject {
 @private // All instance variables are private
-    id	_privateNSSpeechRecognizerVars;
+    id	_privateNSSpeechRecognizerVars APPKIT_IVAR;
 }
 
 - (nullable instancetype)init;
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
@@ -76,7 +76,7 @@
 
 @interface NSSpeechSynthesizer : NSObject {
 @private // All instance variables are private
-    id	_privateNSSpeechSynthesizerVars;
+    id	_privateNSSpeechSynthesizerVars APPKIT_IVAR;
 }
 
 - (nullable instancetype)initWithVoice:(nullable NSSpeechSynthesizerVoiceName)voice;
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
@@ -44,26 +44,24 @@
 
 @private
     // All instance variables are private and subject to future change.  Do not access them.
-    id _guessesBrowser;
-    id _wordField;
-    id _languagePopUp;
+    id _guessesBrowser APPKIT_IVAR;
+    id _wordField APPKIT_IVAR;
+    id _languagePopUp APPKIT_IVAR;
+    id _topLevelPanels APPKIT_IVAR;
+    id _panel APPKIT_IVAR;
 #ifndef __OBJC2__
-    id _reserved1;
+    id _reserved2 APPKIT_IVAR;
 #endif
-    id _panel;
+    id _correctButton APPKIT_IVAR;
+    id _guessButton APPKIT_IVAR;
+    id _ignoreButton APPKIT_IVAR;
 #ifndef __OBJC2__
-    id _reserved2;
+    id _reserved3 APPKIT_IVAR;
 #endif
-    id _correctButton;
-    id _guessButton;
-    id _ignoreButton;
-#ifndef __OBJC2__
-    id _reserved3;
-#endif
-    id _languagesBrowser;
-    id _quotesBrowser;
-    id _replacementsBrowser;
-    id _defineButton;
+    id _languagesBrowser APPKIT_IVAR;
+    id _quotesBrowser APPKIT_IVAR;
+    id _replacementsBrowser APPKIT_IVAR;
+    id _defineButton APPKIT_IVAR;
     
     struct __scFlags {
         unsigned int autoShowGuesses:1;
@@ -78,15 +76,15 @@
         unsigned int languagesHidden:1;
         unsigned int quotesByLanguage:1;
         unsigned int _reserved:21;
-    } _scFlags;
+    } _scFlags APPKIT_IVAR;
     
-    id _substitutionsPanel;
+    id _substitutionsPanel APPKIT_IVAR;
 #ifndef __OBJC2__
-    id _reserved4;
+    id _reserved4 APPKIT_IVAR;
 #endif
-    id _learnButton;
-    id _infoField;
-    id _grammarControl;
+    id _learnButton APPKIT_IVAR;
+    id _infoField APPKIT_IVAR;
+    id _grammarControl APPKIT_IVAR;
 }
 
 /* Only one per application. */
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
@@ -24,7 +24,7 @@
 
 @interface NSSplitView : NSView {
     @private
-    id _variables;
+    id _variables APPKIT_IVAR;
 }
 
 /* Set or get whether the long axes of a split view's dividers are oriented up-and-down (YES) or left-and-right (NO).
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2018-05-28 18:39:31.000000000 -0700
@@ -28,12 +28,12 @@
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSSplitViewController : NSViewController <NSSplitViewDelegate, NSUserInterfaceValidations> {
 @private
-    NSSplitView *_splitView;
-    id _splitViewControllerPrivateData;
+    NSSplitView *_splitView APPKIT_IVAR;
+    id _splitViewControllerPrivateData APPKIT_IVAR;
 #ifndef __OBJC2__
     struct {
         unsigned int _reserved:32;
-    } _splitViewControllerFlags;
+    } _splitViewControllerFlags APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewItem.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -41,7 +41,7 @@
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSSplitViewItem : NSObject <NSAnimatablePropertyContainer, NSCoding> {
 @private
-    id _splitViewItemPrivateData;
+    id _splitViewItemPrivateData APPKIT_IVAR;
     struct {
         unsigned int _collapsed:1;
         unsigned int _canCollapse:1;
@@ -50,7 +50,7 @@
         unsigned int _springLoaded:1;
         unsigned int _forceWithinWindowBlending:1;
         unsigned int _reserved:26;
-    } _flags;
+    } _flags APPKIT_IVAR;
 }
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h	2018-05-28 18:39:31.000000000 -0700
@@ -101,30 +101,30 @@
 NS_CLASS_AVAILABLE(10_9, NA)
 @interface NSStackView : NSView {
 @private
-    id _delegate;
+    id _delegate APPKIT_IVAR;
     
-    NSUserInterfaceLayoutOrientation _orientation;
-    NSInteger _alignment;
-    NSEdgeInsets _edgeInsets;
-    CGFloat _spacing;
+    NSUserInterfaceLayoutOrientation _orientation APPKIT_IVAR;
+    NSInteger _alignment APPKIT_IVAR;
+    NSEdgeInsets _edgeInsets APPKIT_IVAR;
+    CGFloat _spacing APPKIT_IVAR;
     
-    NSLayoutPriority _verticalClippingResistancePriority;
-    NSLayoutPriority _horizontalClippingResistancePriority;
-    NSLayoutPriority _verticalHuggingPriority;
-    NSLayoutPriority _horizontalHuggingPriority;
+    NSLayoutPriority _verticalClippingResistancePriority APPKIT_IVAR;
+    NSLayoutPriority _horizontalClippingResistancePriority APPKIT_IVAR;
+    NSLayoutPriority _verticalHuggingPriority APPKIT_IVAR;
+    NSLayoutPriority _horizontalHuggingPriority APPKIT_IVAR;
     
-    BOOL _unused __unused;
-    id _unused2 __unused;
-    id _unused3 __unused;
+    BOOL _unused __unused APPKIT_IVAR;
+    id _unused2 __unused APPKIT_IVAR;
+    id _unused3 __unused APPKIT_IVAR;
     
-    id _private;
+    id _private APPKIT_IVAR;
     
     struct {
         unsigned int _inDealloc:1;
         unsigned int _detachesHiddenViews:1;
         unsigned int _baselineRelativeArrangement:1;
         unsigned int _reserved:29;
-    } _flags;
+    } _flags APPKIT_IVAR;
 }
 
 + (instancetype)stackViewWithViews:(NSArray<NSView *> *)views; // Returns an autoreleased horizontal StackView with the provided views set as the leading views, and has translatesAutoresizingMaskIntoConstraints set to NO.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBar.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBar.h	2018-05-28 18:39:31.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -21,10 +22,10 @@
 @interface NSStatusBar : NSObject
 {
  @private
-    id             _items;
-    void           *_fReserved1;
-    void           *_fReserved2 __unused;
-    NSInteger      _registeredForNote;
+    id             _items APPKIT_IVAR;
+    void           *_fReserved1 APPKIT_IVAR;
+    void           *_fReserved2 __unused APPKIT_IVAR;
+    NSInteger      _registeredForNote APPKIT_IVAR;
 }
 
 @property (class, readonly, strong) NSStatusBar *systemStatusBar;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBarButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBarButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBarButton.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusBarButton.h	2018-05-28 18:39:31.000000000 -0700
@@ -14,7 +14,7 @@
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSStatusBarButton : NSButton {
 @private
-    id _statusBarButtonPrivate __unused;
+    id _statusBarButtonPrivate __unused APPKIT_IVAR;
 }
 
 /// When YES the status bar icon has a disabled/off appearance while still being functional, such as allowing selection and actions. Defaults to NO.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSStatusItemAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSStatusItemAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @class NSAttributedString;
 @class NSStatusBarButton;
@@ -32,16 +32,16 @@
 
 @interface NSStatusItem : NSObject {
  @private
-    NSStatusBar* _fStatusBar;
-    CGFloat      _fLength;
-    NSWindow*    _fWindow;
-    NSView*      _fView;
-    int          _fPriority;
-    NSUInteger   _fFlags;
-    id		 _statusItemMenu;
-    NSMutableDictionary *_replicants;
-    id _fReserved __unused;
-    NSString *_displayIdentifier;
+    NSStatusBar* _fStatusBar APPKIT_IVAR;
+    CGFloat      _fLength APPKIT_IVAR;
+    NSWindow*    _fWindow APPKIT_IVAR;
+    NSView*      _fView APPKIT_IVAR;
+    int          _fPriority APPKIT_IVAR;
+    NSUInteger   _fFlags APPKIT_IVAR;
+    id		 _statusItemMenu APPKIT_IVAR;
+    NSMutableDictionary *_replicants APPKIT_IVAR;
+    id _fReserved __unused APPKIT_IVAR;
+    NSString *_displayIdentifier APPKIT_IVAR;
 }
 
 /*  The status bar that the receiver is displayed in.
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepper.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepper.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepper.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepper.h	2018-05-28 18:39:31.000000000 -0700
@@ -9,10 +9,10 @@
 
 @interface NSStepper : NSControl <NSAccessibilityStepper> {
   @private
-    unsigned int _reserved1;
-    unsigned int _reserved2;
-    unsigned int _reserved3;
-    unsigned int _reserved4;
+    unsigned int _reserved1 APPKIT_IVAR;
+    unsigned int _reserved2 APPKIT_IVAR;
+    unsigned int _reserved3 APPKIT_IVAR;
+    unsigned int _reserved4 APPKIT_IVAR;
 }
 
 @property double minValue;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperCell.h	2018-05-28 18:39:31.000000000 -0700
@@ -9,21 +9,21 @@
 
 @interface NSStepperCell : NSActionCell {
   @private
-    double _value;
-    double _minValue;
-    double _maxValue;
-    double _increment;
+    double _value APPKIT_IVAR;
+    double _minValue APPKIT_IVAR;
+    double _maxValue APPKIT_IVAR;
+    double _increment APPKIT_IVAR;
     struct {
         unsigned int valueWraps:1;
         unsigned int autorepeat:1;
         unsigned int drawing:1;
         unsigned int stats1:1;
         unsigned int reserved:28;
-    } _stFlags;
-    unsigned int _reserved1;
-    unsigned int _reserved2;
-    unsigned int _reserved3;
-    unsigned int _reserved4;
+    } _stFlags APPKIT_IVAR;
+    unsigned int _reserved1 APPKIT_IVAR;
+    unsigned int _reserved2 APPKIT_IVAR;
+    unsigned int _reserved3 APPKIT_IVAR;
+    unsigned int _reserved4 APPKIT_IVAR;
 }
 
 @property double minValue;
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
 
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSStoryboard : NSObject {
 @private
-    id _privateStoryboardData;
+    id _privateStoryboardData APPKIT_IVAR;
     struct _storyboardFlags {
         unsigned int reserved:32;
-    };
+    } APPKIT_IVAR;
 }
 
 /* The main UI storyboard for the application, specified by the "NSMainStoryboardFile" key in its Info.plist */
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
 
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSStoryboardSegue : NSObject {
 @private
-    void (^_performHandler)(void);
-    NSString *_identifier;
-    id _sourceController;
-    id _destinationController;
-    void (^_prepareHandler)(void);
+    void (^_performHandler)(void) APPKIT_IVAR;
+    NSString *_identifier APPKIT_IVAR;
+    id _sourceController APPKIT_IVAR;
+    id _destinationController APPKIT_IVAR;
+    void (^_prepareHandler)(void) APPKIT_IVAR;
 }
 
 // Convenience constructor for returning a segue that performs a handler block in its -perform method.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h	2018-05-28 18:39:31.000000000 -0700
@@ -16,7 +16,7 @@
 #if !__OBJC2__
 {
 @private
-    id impl;
+    id impl APPKIT_IVAR;
 }
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabView.h	2018-05-28 18:39:31.000000000 -0700
@@ -48,30 +48,30 @@
 @private
     	/* Persistent properties */
     
-    id                           _tabViewItems;                 // array of NSTabViewItem
-    NSTabViewItem	        *_selectedTabViewItem;		// nil only if _tabViewItems is empty
-    NSFont		        *_font;				// font use to display the tab label
+    id                           _tabViewItems APPKIT_IVAR;                 // array of NSTabViewItem
+    NSTabViewItem	        *_selectedTabViewItem APPKIT_IVAR;		// nil only if _tabViewItems is empty
+    NSFont		        *_font APPKIT_IVAR;				// font use to display the tab label
     struct __NSTabViewTypeFlags {
         unsigned int tabViewBorderType:3;
         unsigned int tabPosition:5;
         unsigned int reserved:24;
-    } _typeFlags;
-    BOOL		         _allowTruncatedLabels;
-    __weak id<NSTabViewDelegate> _delegate;
+    } _typeFlags APPKIT_IVAR;
+    BOOL		         _allowTruncatedLabels APPKIT_IVAR;
+    __weak id<NSTabViewDelegate> _delegate APPKIT_IVAR;
 
     	/* Non-Persistent properties */
 
-    BOOL		         _tabViewUnusedBOOL1 __unused;
+    BOOL		         _tabViewUnusedBOOL1 __unused APPKIT_IVAR;
     
-    BOOL		         _drawsBackground;		// YES if we draw the background when borderless
-    NSTabViewItem	        *_pressedTabViewItem;		// using during tracking
-    NSInteger		         _endTabWidth;			// Width of the end tab. It depends on the font used.
-    NSInteger		         _maxOverlap;			// Maximum tab overlap. Function of _enTabWidth
-    CGFloat		         _tabHeight;			// Cache height of tabs
-    NSTabViewItem	        *_tabViewItemWithKeyView;	// the tabViewItem with the keyView "outline"
-    NSView 		        *_originalNextKeyView;		// Original nextKeyView of the tabView. Needed to restore the keyViewLoop.
+    BOOL		         _drawsBackground APPKIT_IVAR;		// YES if we draw the background when borderless
+    NSTabViewItem	        *_pressedTabViewItem APPKIT_IVAR;		// using during tracking
+    NSInteger		         _endTabWidth APPKIT_IVAR;			// Width of the end tab. It depends on the font used.
+    NSInteger		         _maxOverlap APPKIT_IVAR;			// Maximum tab overlap. Function of _enTabWidth
+    CGFloat		         _tabHeight APPKIT_IVAR;			// Cache height of tabs
+    NSTabViewItem	        *_tabViewItemWithKeyView APPKIT_IVAR;	// the tabViewItem with the keyView "outline"
+    NSView 		        *_originalNextKeyView APPKIT_IVAR;		// Original nextKeyView of the tabView. Needed to restore the keyViewLoop.
 #if __LP64__
-    NSLayoutConstraint          *_tabViewMinimumSizeConstraint; // Width constraint for the tab view based on its minimum size
+    NSLayoutConstraint          *_tabViewMinimumSizeConstraint APPKIT_IVAR; // Width constraint for the tab view based on its minimum size
 #endif
     
     struct __NSTabViewDelegateRespondTo {
@@ -80,7 +80,7 @@
         unsigned int didSelectTabViewItem:1;
         unsigned int didChangeNumberOfTabViewItems:1;
         unsigned int reserved:28;
-    } _delegateRespondTo;
+    } _delegateRespondTo APPKIT_IVAR;
     
     struct __NSTabViewFlags {
         unsigned int needsLayout:1;
@@ -94,10 +94,10 @@
         unsigned int allowsPropertyChange:1;
         unsigned int ownedByTabViewController:1;
         unsigned int reserved:19;
-    } _flags;
-    NSTabViewItem 	*_focusedTabViewItem;
+    } _flags APPKIT_IVAR;
+    NSTabViewItem 	*_focusedTabViewItem APPKIT_IVAR;
 
-    void		*_tabViewUnused2 __unused;
+    void		*_tabViewUnused2 __unused APPKIT_IVAR;
 }
 
 	/* Select */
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewController.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewController.h	2018-05-28 18:39:31.000000000 -0700
@@ -37,15 +37,15 @@
 NS_CLASS_AVAILABLE_MAC(10_10)
 @interface NSTabViewController : NSViewController <NSTabViewDelegate, NSToolbarDelegate> {
 @private
-    NSTabView *_tabView;
-    id _tabViewControllerPrivateData;
+    NSTabView *_tabView APPKIT_IVAR;
+    id _tabViewControllerPrivateData APPKIT_IVAR;
     
     struct {
         unsigned int _changingSelection:1;
         unsigned int _addingInitialTabViewItems:1;
         unsigned int _tabBarIsDrivingTabMove:1;
         unsigned int __extra:29;
-    } _tabViewControllerFlags;
+    } _tabViewControllerFlags APPKIT_IVAR;
 }
 
 /// The style that this NSTabViewController displays its UI as. Defaults to \c NSTabViewControllerTabStyleSegmentedControlOnTop.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTabViewItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -22,16 +22,16 @@
 @interface NSTabViewItem : NSObject <NSCoding> {
 @private
     /* Persistent properties */
-    id			_identifier;
-    NSString		*__label;			// the label
-    NSView		*_view;				// view to be displayed
-    __weak NSView	*__initialFirstResponder;	// initial first responder for that view
-    NSColor		*__color;			// the color of the tab. By default [NSColor controlColor]
-    NSTabView		*_tabView;			// back pointer to the tabView. Could be nil.
+    id			_identifier APPKIT_IVAR;
+    NSString		*__label APPKIT_IVAR;			// the label
+    NSView		*_view APPKIT_IVAR;				// view to be displayed
+    __weak NSView	*__initialFirstResponder APPKIT_IVAR;	// initial first responder for that view
+    NSColor		*__color APPKIT_IVAR;			// the color of the tab. By default [NSColor controlColor]
+    NSTabView		*_tabView APPKIT_IVAR;			// back pointer to the tabView. Could be nil.
 
     /* Non-persistent properties */
-    NSTabState		_tabState;			// NSSelectedTab, NSBackgroundTab, or NSPressedTab
-    NSView		*_lastKeyView;			// The "last" view in this items keyboard loop
+    NSTabState		_tabState APPKIT_IVAR;			// NSSelectedTab, NSBackgroundTab, or NSPressedTab
+    NSView		*_lastKeyView APPKIT_IVAR;			// The "last" view in this items keyboard loop
 
     struct __tviFlags {
 	unsigned int hasCustomColor:1;			// YES if _color != [NSColor controlColor]
@@ -40,12 +40,12 @@
 	unsigned int isTabDisabled:1;
         unsigned int isActive:1;
 	unsigned int RESERVED:27;
-    } _tviFlags;
+    } _tviFlags APPKIT_IVAR;
     
-    NSSize		_labelSize;			// Cached label size. Valid if _labelSizeValid equal YES
-    NSRect		_tabRect;			// Cached tabRect
-    NSToolTipTag	_tabToolTipTag;			// Saved tool tip tag, for when text label is truncated.
-    id _auxiliaryStorage;
+    NSSize		_labelSize APPKIT_IVAR;			// Cached label size. Valid if _labelSizeValid equal YES
+    NSRect		_tabRect APPKIT_IVAR;			// Cached tabRect
+    NSToolTipTag	_tabToolTipTag APPKIT_IVAR;			// Saved tool tip tag, for when text label is truncated.
+    id _auxiliaryStorage APPKIT_IVAR;
 }
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableCellView.h	2018-05-28 18:39:31.000000000 -0700
@@ -23,13 +23,13 @@
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSTableCellView : NSView {
 @private
-    NSBackgroundStyle _backgroundStyle;
-    id _objectValue;
-    id _aux;
-    NSTableViewRowSizeStyle _rowSizeStyle;
+    NSBackgroundStyle _backgroundStyle APPKIT_IVAR;
+    id _objectValue APPKIT_IVAR;
+    id _aux APPKIT_IVAR;
+    NSTableViewRowSizeStyle _rowSizeStyle APPKIT_IVAR;
 
-    NSTextField *_textField;
-    NSImageView *_imageView;
+    __weak NSTextField *_textField APPKIT_IVAR;
+    __weak NSImageView *_imageView APPKIT_IVAR;
 }
 
 /* The 'objectValue' is automatically set by the table when using bindings, or the result from the dataSource method -tableView:objectValueForTableColumn:row:. Key Value Observing (KVO) compliant so user interface elements can be bound to the 'objectValue'. 
@@ -41,7 +41,7 @@
 @property (nullable, assign) IBOutlet NSTextField *textField;
 @property (nullable, assign) IBOutlet NSImageView *imageView;
 
-/* The backgroundStyle property is automatically set by the enclosing NSTableRowView to let this view know what its background looks like. For instance, when the -backgroundStyle is NSBackgroundStyleDark, the view should use a light text color. Upon setting, the default implementation automatically forwards calls to all subviews that implement -setBackgroundStyle: or are an NSControl (which have NSCells that respond to -setBackgroundStyle:).
+/* The backgroundStyle property is automatically set by the enclosing NSTableRowView to let this view know what its background looks like. For instance, when the -backgroundStyle is NSBackgroundStyleEmphasized, the view should use a contrasting text color. The system label colors (labelColor, secondaryLabelColor, tertiaryLabelColor, and quaternaryLabelColor) automatically adapt when displayed with an emphasized backgroundStyle. Upon setting, the default implementation automatically forwards calls to all subviews that implement -setBackgroundStyle: or are an NSControl (which have NSCells that respond to -setBackgroundStyle:).
  */
 @property NSBackgroundStyle backgroundStyle;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h	2018-05-28 18:39:31.000000000 -0700
@@ -23,13 +23,13 @@
 
 @interface NSTableColumn : NSObject <NSCoding, NSUserInterfaceItemIdentification> {
     /*All instance variables are private */
-    id		_identifier;
-    CGFloat	_width;
-    CGFloat	_minWidth;
-    CGFloat	_maxWidth;
-    __weak NSTableView *_tableView;
-    NSCell	*_headerCell;
-    NSCell	*_dataCell;
+    id		_identifier APPKIT_IVAR;
+    CGFloat	_width APPKIT_IVAR;
+    CGFloat	_minWidth APPKIT_IVAR;
+    CGFloat	_maxWidth APPKIT_IVAR;
+    __weak NSTableView *_tableView APPKIT_IVAR;
+    NSCell	*_headerCell APPKIT_IVAR;
+    NSCell	*_dataCell APPKIT_IVAR;
     struct __colFlags {
         unsigned int	oldIsResizable:1;
         unsigned int	isEditable:1;
@@ -39,8 +39,8 @@
         unsigned int    autoResizingAllowed:1;
         unsigned int    hidden:1; // Defaults to NO
         unsigned int	RESERVED:18;
-    } _cFlags;
-    id _tcAuxiliaryStorage;
+    } _cFlags APPKIT_IVAR;
+    id _tcAuxiliaryStorage APPKIT_IVAR;
 }
 
 /* Designated initializer for NSTableColumns. Prior to 10.7, the parameter type was 'id', but it is now an 'NSString *'. See also -setIdentifier: and -identifier, and NSUserInterfaceItemIdentification.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h	2018-05-28 18:39:31.000000000 -0700
@@ -14,25 +14,29 @@
 @class NSImage;
 @class NSCursor;
 
-@interface NSTableHeaderView : NSView {
+@interface NSTableHeaderView : NSView <NSViewToolTipOwner> {
+@protected
     /* All instance variables are private */ 
-    __weak NSTableView *_tableView;
-    NSInteger _resizedColumn;
-    NSInteger _draggedColumn;
-    NSInteger _pressedColumn;
-    NSImage *_headerDragImage;
-    CGFloat _draggedDistance;
-    unsigned int _isColumnResizing:1;
-    unsigned int _showHandCursorFired:1;
-    unsigned int _toolTipRectsDirty:1;
-    unsigned int _alignTitleWithDataCell:1;
-    unsigned int _nextColumnAfterDrawnOneIsSelected:1;
-    unsigned int _wantsTranslucency:1;
-    unsigned int _addedBlurToClipView:1;
-    unsigned int _usedNewHeight:1;
-    unsigned int _reserved:24;
-    BOOL _skipDrawingSeparator;
-    id _viewDataX;
+    __weak NSTableView *_tableView APPKIT_IVAR;
+    NSInteger _resizedColumn APPKIT_IVAR;
+    NSInteger _draggedColumn APPKIT_IVAR;
+    NSInteger _pressedColumn APPKIT_IVAR;
+    NSImage *_headerDragImage APPKIT_IVAR;
+    CGFloat _draggedDistance APPKIT_IVAR;
+    unsigned int _isColumnResizing:1 APPKIT_IVAR;
+    unsigned int _showHandCursorFired:1 APPKIT_IVAR;
+    unsigned int _toolTipRectsDirty:1 APPKIT_IVAR;
+    unsigned int _alignTitleWithDataCell:1 APPKIT_IVAR;
+    unsigned int _nextColumnAfterDrawnOneIsSelected:1 APPKIT_IVAR;
+    unsigned int _wantsTranslucency:1 APPKIT_IVAR;
+    unsigned int _addedBlurToClipView:1 APPKIT_IVAR;
+    unsigned int _usedNewHeight:1 APPKIT_IVAR;
+@private
+    unsigned int _drawsBackground:1 APPKIT_IVAR;
+@protected
+    unsigned int _reserved:23 APPKIT_IVAR;
+    BOOL _skipDrawingSeparator APPKIT_IVAR;
+    id _viewDataX APPKIT_IVAR;
 }
 
 @property (nullable, weak) NSTableView *tableView;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableRowView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableRowView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableRowView.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableRowView.h	2018-05-28 18:39:31.000000000 -0700
@@ -20,42 +20,43 @@
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSTableRowView : NSView <NSAccessibilityRow> {
 @private
-    __unsafe_unretained NSView **_columnViews;
-    NSInteger _columnCount;
+    __unsafe_unretained NSView **_columnViews APPKIT_IVAR;
+    NSInteger _columnCount APPKIT_IVAR;
     
-    NSTableViewSelectionHighlightStyle _selectionHighlightStyle;
-    NSTableViewDraggingDestinationFeedbackStyle _draggingDestinationFeedbackStyle;
+    NSTableViewSelectionHighlightStyle _selectionHighlightStyle APPKIT_IVAR;
+    NSTableViewDraggingDestinationFeedbackStyle _draggingDestinationFeedbackStyle APPKIT_IVAR;
     
-    CGFloat _dropOperationIndentation;
+    CGFloat _dropOperationIndentation APPKIT_IVAR;
 
-    NSColor *_backgroundColor;
-    NSMutableDictionary<NSNumber *, NSArray<NSLayoutConstraint *> *> *_columnConstraints;
+    NSColor *_backgroundColor APPKIT_IVAR;
+    NSMutableDictionary<NSNumber *, NSArray<NSLayoutConstraint *> *> *_columnConstraints APPKIT_IVAR;
 
-    unsigned int _targetForDropOperation:1;
-    unsigned int _groupRowStyle:2;
-    unsigned int _priorRowSelected:1;
-    unsigned int _nextRowSelected:1;
-    unsigned int _selected:1;
-    unsigned int _emphasized:1;
-    unsigned int _hasAssociatedViews:1;
-    unsigned int _backgroundStylesDirty:1;
-    unsigned int _isFloating:1;
-    unsigned int _hasCustomGridColor:1;
-    unsigned int _usingCachedImageOnly:1;
-    unsigned int _gridStyleMask:4;
-    unsigned int _updatingBackgroundStyle:1;
-    unsigned int _locationNeedsUpdating:1;
-    unsigned int _isStatic:1;
-    unsigned int _hasSelectedBackgroundView:1;
-    unsigned int _selectionBlendingMode:1;
-    unsigned int _checkingFontRefColor:1;
-    unsigned int _forDeletion:1;
-    unsigned int _emphasizedForDropOperation:1;
-    unsigned int _keyViewLoopIsDirty:1;
-    unsigned int _hasSelectionAlpha:1;
-    unsigned int _hasLayoutChangedListener:1;
+    unsigned int _targetForDropOperation:1 APPKIT_IVAR;
+    unsigned int _groupRowStyle:2 APPKIT_IVAR;
+    unsigned int _priorRowSelected:1 APPKIT_IVAR;
+    unsigned int _nextRowSelected:1 APPKIT_IVAR;
+    unsigned int _selected:1 APPKIT_IVAR;
+    unsigned int _emphasized:1 APPKIT_IVAR;
+    unsigned int _hasAssociatedViews:1 APPKIT_IVAR;
+    unsigned int _backgroundStylesDirty:1 APPKIT_IVAR;
+    unsigned int _isFloating:1 APPKIT_IVAR;
+    unsigned int _hasCustomGridColor:1 APPKIT_IVAR;
+    unsigned int _usingCachedImageOnly:1 APPKIT_IVAR;
+    unsigned int _gridStyleMask:4 APPKIT_IVAR;
+    unsigned int _updatingBackgroundStyle:1 APPKIT_IVAR;
+    unsigned int _locationNeedsUpdating:1 APPKIT_IVAR;
+    unsigned int _isStatic:1 APPKIT_IVAR;
+    unsigned int _hasSelectedBackgroundView:1 APPKIT_IVAR;
+    unsigned int _selectionBlendingMode:1 APPKIT_IVAR;
+    unsigned int _checkingFontRefColor:1 APPKIT_IVAR;
+    unsigned int _forDeletion:1 APPKIT_IVAR;
+    unsigned int _emphasizedForDropOperation:1 APPKIT_IVAR;
+    unsigned int _keyViewLoopIsDirty:1 APPKIT_IVAR;
+    unsigned int _hasSelectionAlpha:1 APPKIT_IVAR;
+    unsigned int _hasLayoutChangedListener:1 APPKIT_IVAR;
+    unsigned int _canUseSelectionMaterialWithRegularHighlights:1 APPKIT_IVAR;
 #if !__LP64__    
-    unsigned int _reserved2:4 __unused;
+    unsigned int _reserved2:3 __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h	2018-05-28 18:39:31.000000000 -0700
@@ -20,27 +20,6 @@
 @protocol NSTableViewDelegate, NSTableViewDataSource;
 
 typedef struct __TvFlags {
-#ifdef __BIG_ENDIAN__
-    unsigned int        allowsColumnReordering:1;
-    unsigned int        allowsColumnResizing:1;
-    unsigned int        hasBlurBackgroundViews:1;
-    unsigned int        allowsEmptySelection:1;
-    unsigned int        allowsMultipleSelection:1;
-    unsigned int        allowsColumnSelection:1;
-    unsigned int        selectionType:2;
-    unsigned int        allowGapRow:1;
-    unsigned int        compareWidthWithSuperview:2;
-    unsigned int        delegateWillDisplayCell:1;
-    unsigned int        delegateShouldEditTableColumn:1;
-    unsigned int        delegateShouldSelectRow:1;
-    unsigned int        delegateShouldSelectTableColumn:1;
-    unsigned int        delegateSelectionShouldChangeInTableView:1;
-    unsigned int        oldAutoresizesAllColumnsToFit:1;
-    unsigned int        dataSourceSetObjectValue:1;
-    unsigned int        selectionPostingDisableCount:7;
-    unsigned int        movedPostingDisableCount:6;
-    unsigned int        refusesFirstResponder:1;
-#else
     unsigned int        refusesFirstResponder:1;
     unsigned int        movedPostingDisableCount:6;
     unsigned int        selectionPostingDisableCount:7;
@@ -60,7 +39,6 @@
     unsigned int        hasBlurBackgroundViews:1;
     unsigned int        allowsColumnResizing:1;
     unsigned int        allowsColumnReordering:1;
-#endif
 } _TvFlags;
 
 /* In drag and drop, used to specify a dropOperation.  For example, given a table with N rows (numbered with row 0 at the top visually), a row of N-1 and operation of NSTableViewDropOn would specify a drop on the last row.  To specify a drop below the last row, one would use a row of N and NSTableViewDropAbove for the operation.
@@ -158,39 +136,39 @@
     NSTableRowActionEdgeTrailing, // Action buttons that appear on the trailing (or right) edge of an NSTableRowView
 } NS_ENUM_AVAILABLE_MAC(10_11);
 
-typedef NSString * NSTableViewAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTableViewAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
 
 @interface NSTableView : NSControl <NSUserInterfaceValidations, NSTextViewDelegate, NSDraggingSource, NSAccessibilityTable>
 {
     /* All instance variables are private */
-    NSTableHeaderView   *_headerView;
-    NSView              *_cornerView;
-    NSMutableArray      *_tableColumns;
-    NSCell              *_editingCell;
+    NSTableHeaderView   *_headerView APPKIT_IVAR;
+    NSView              *_cornerView APPKIT_IVAR;
+    NSMutableArray      *_tableColumns APPKIT_IVAR;
+    NSCell              *_editingCell APPKIT_IVAR;
     // NOTE: accessing the _delegate or _dataSource ivars directly is not supported! They are opaque objects, and may not represent the real delegate.
-    id                  _delegate;
-    id                  _dataSource;
-    NSSize              _intercellSpacing;
-    CGFloat             _rowHeight;
-    NSInteger           _lastSelectedColumn;
-    NSInteger           _lastSelectedRow;
-    NSInteger           _editingRow;
-    NSInteger           _editingColumn;
-    NSMutableIndexSet   *_selectedColumns;
-    NSMutableIndexSet   *_selectedRows;
-    id                  _columnDragInfoX;
-    NSColor             *_backgroundColor;
-    NSColor             *_gridColor;
-    id                  _rowDataX;
-    id                  _reserved3;
-    NSIndexSet          *_oldSelection;
-    SEL                 _doubleAction;
-    NSRect              _rectOfLastColumn;
-    NSInteger           _lastCachedRectColumn;
-    NSRect              _unused2;
-    NSInteger           _unused3;
-    _TvFlags            _tvFlags;
-    id                  _reserved;
+    id                  _delegate APPKIT_IVAR;
+    id                  _dataSource APPKIT_IVAR;
+    NSSize              _intercellSpacing APPKIT_IVAR;
+    CGFloat             _rowHeight APPKIT_IVAR;
+    NSInteger           _lastSelectedColumn APPKIT_IVAR;
+    NSInteger           _lastSelectedRow APPKIT_IVAR;
+    NSInteger           _editingRow APPKIT_IVAR;
+    NSInteger           _editingColumn APPKIT_IVAR;
+    NSMutableIndexSet   *_selectedColumns APPKIT_IVAR;
+    NSMutableIndexSet   *_selectedRows APPKIT_IVAR;
+    id                  _columnDragInfoX APPKIT_IVAR;
+    NSColor             *_backgroundColor APPKIT_IVAR;
+    NSColor             *_gridColor APPKIT_IVAR;
+    id                  _rowDataX APPKIT_IVAR;
+    id                  _reserved3 APPKIT_IVAR;
+    NSIndexSet          *_oldSelection APPKIT_IVAR;
+    SEL                 _doubleAction APPKIT_IVAR;
+    NSRect              _rectOfLastColumn APPKIT_IVAR;
+    NSInteger           _lastCachedRectColumn APPKIT_IVAR;
+    NSRect              _unused2 APPKIT_IVAR;
+    NSInteger           _unused3 APPKIT_IVAR;
+    _TvFlags            _tvFlags APPKIT_IVAR;
+    id                  _reserved APPKIT_IVAR;
 }
 
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableViewRowAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableViewRowAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableViewRowAction.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableViewRowAction.h	2018-05-28 18:39:31.000000000 -0700
@@ -6,6 +6,7 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -21,14 +22,14 @@
 NS_CLASS_AVAILABLE_MAC(10_11)
 @interface NSTableViewRowAction : NSObject <NSCopying> {
 @private
-    NSTableViewRowActionStyle _style;
-    NSString *_title;
-    void (^_handler)(NSTableViewRowAction *action, NSInteger row);
-    NSColor *_backgroundColor;
+    NSTableViewRowActionStyle _style APPKIT_IVAR;
+    NSString *_title APPKIT_IVAR;
+    void (^_handler)(NSTableViewRowAction *action, NSInteger row) APPKIT_IVAR;
+    NSColor *_backgroundColor APPKIT_IVAR;
 #ifndef __OBJC2__
-    unsigned int _flags:32;
+    unsigned int _flags:32 APPKIT_IVAR;
 #endif
-    NSImage *_image;
+    NSImage *_image APPKIT_IVAR;
 }
 
 + (instancetype)rowActionWithStyle:(NSTableViewRowActionStyle)style title:(NSString *)title handler:(void (^)(NSTableViewRowAction *action, NSInteger row))handler;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2018-05-28 18:39:31.000000000 -0700
@@ -64,7 +64,7 @@
 
 @interface NSText : NSView <NSChangeSpelling, NSIgnoreMisspelledWords> {
     /*All instance variables are private*/
-    id _ivars;
+    id _ivars APPKIT_IVAR;
 }
 
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAlternatives.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAlternatives.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAlternatives.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAlternatives.h	2018-05-28 18:39:31.000000000 -0700
@@ -17,9 +17,9 @@
 NS_CLASS_AVAILABLE(10_8, NA)
 @interface NSTextAlternatives : NSObject {
 @private
-    NSString *_primaryString;
-    NSArray *_alternativeStrings;
-    id _internal;
+    NSString *_primaryString APPKIT_IVAR;
+    NSArray *_alternativeStrings APPKIT_IVAR;
+    id _internal APPKIT_IVAR;
 }
 
 - (instancetype)initWithPrimaryString:(NSString *)primaryString alternativeStrings:(NSArray<NSString *> *)alternativeStrings;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h	2018-05-28 18:39:31.000000000 -0700
@@ -38,14 +38,14 @@
 NS_CLASS_AVAILABLE(10_0, 7_0) @interface NSTextAttachment : NSObject <NSTextAttachmentContainer, NSCoding>
 {
     /*All instance variables are private*/
-    NSFileWrapper *_fileWrapper;
-    id <NSTextAttachmentCell>_cell;
+    NSFileWrapper *_fileWrapper APPKIT_IVAR;
+    id <NSTextAttachmentCell>_cell APPKIT_IVAR;
     struct {
         unsigned int cellWasExplicitlySet:1;
         unsigned int ignoresOrientation:1;
         unsigned int allowsEditingContents:1;
         unsigned int :29;
-    } _flags;
+    } _flags APPKIT_IVAR;
 }
 
 /**************************** Initialization ****************************/
@@ -116,8 +116,10 @@
 // Simple class to provide basic attachment cell functionality. By default this class causes NSTextView to send out delegate messages when the attachment is clicked on or dragged.
 @interface NSTextAttachmentCell : NSCell <NSTextAttachmentCell> {
     /*All instance variables are private*/
-    NSTextAttachment *_attachment;
+    NSTextAttachment *_attachment APPKIT_IVAR;
 }
+
+- (void)setCellBaselineOffset:(NSPoint)offset;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h	2018-05-28 18:39:31.000000000 -0700
@@ -19,10 +19,10 @@
     /*All instance variables are private*/
     
 @private
-    NSLayoutManager *_layoutManager;
-    NSTextView *_textView;
-    NSSize _size;
-    CGFloat _lineFragmentPadding;
+    NSLayoutManager *_layoutManager APPKIT_IVAR;
+    NSTextView *_textView APPKIT_IVAR;
+    NSSize _size APPKIT_IVAR;
+    CGFloat _lineFragmentPadding APPKIT_IVAR;
     struct __tcFlags {
         unsigned short widthTracksTextView:1;
         unsigned short heightTracksTextView:1;
@@ -30,7 +30,7 @@
         unsigned short lineBreakMode:4;
         unsigned short oldAPI:1;
         unsigned short _reserved:8;
-    } _tcFlags;
+    } _tcFlags APPKIT_IVAR;
 }
 
 /**************************** Initialization ****************************/
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2018-05-28 18:39:31.000000000 -0700
@@ -16,8 +16,8 @@
 @interface NSTextField : NSControl <NSUserInterfaceValidations, NSAccessibilityNavigableStaticText>
 {
     /*All instance variables are private*/
-    id _delegate;
-    SEL _errorAction;
+    id _delegate APPKIT_IVAR;
+    SEL _errorAction APPKIT_IVAR;
 }
 
 @property (nullable, copy) NSString *placeholderString NS_AVAILABLE_MAC(10_10);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h	2018-05-28 18:39:31.000000000 -0700
@@ -19,8 +19,8 @@
 
 @interface NSTextFieldCell : NSActionCell  {
     /*All instance variables are private*/
-    NSColor *_backgroundColor;
-    NSColor *_textColor;
+    NSColor *_backgroundColor APPKIT_IVAR;
+    NSColor *_textColor APPKIT_IVAR;
     struct __tfFlags {
         unsigned int drawsBackground:1;
         unsigned int bezelStyle:3;
@@ -42,7 +42,7 @@
         unsigned int enableCP:1;
         unsigned int automaticCompletionDisabled:1;
         unsigned int reservedTextFieldCell:7;
-    } _tfFlags;
+    } _tfFlags APPKIT_IVAR;
 }
 
 - (instancetype)initTextCell:(NSString *)string NS_DESIGNATED_INITIALIZER;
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
 
@@ -51,14 +51,14 @@
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSTextFinder : NSObject <NSCoding> {
 @private
-    id _client;
-    id _content;
-    id <NSTextFinderBarContainer> _container;
-    NSUInteger _style;
-    BOOL _incrementalEnabled;
-    BOOL _shouldDim;
+    id _client APPKIT_IVAR;
+    id _content APPKIT_IVAR;
+    id <NSTextFinderBarContainer> _container APPKIT_IVAR;
+    NSUInteger _style APPKIT_IVAR;
+    BOOL _incrementalEnabled APPKIT_IVAR;
+    BOOL _shouldDim APPKIT_IVAR;
     
-    id _private __unused;
+    id _private __unused APPKIT_IVAR;
 }
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputContext.h	2018-05-28 18:39:31.000000000 -0700
@@ -14,25 +14,25 @@
 
 @class NSEvent;
 
-typedef NSString * NSTextInputSourceIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTextInputSourceIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
 NS_CLASS_AVAILABLE(10_6, NA)
 @interface NSTextInputContext : NSObject {
 @private
-    id _client; // weak reference
+    id _client APPKIT_IVAR; // weak reference
 
-    NSArray *_inputLocales;
+    NSArray *_inputLocales APPKIT_IVAR;
 
-    void *_documentID;
-    id _keyBindings;
-    id _keyBindingManager;
+    void *_documentID APPKIT_IVAR;
+    id _keyBindings APPKIT_IVAR;
+    id _keyBindingManager APPKIT_IVAR;
 
-    NSString *_commandCharacters;
+    NSString *_commandCharacters APPKIT_IVAR;
 
-    NSInteger _documentRefcon;
+    NSInteger _documentRefcon APPKIT_IVAR;
 
-    id _reserved[2] __unused;
-    id _auxiliary;
+    id _reserved[2] __unused APPKIT_IVAR;
+    id _auxiliary APPKIT_IVAR;
 
     struct {
 	unsigned int _acceptsGlyphInfo:1;
@@ -56,7 +56,7 @@
 
 	unsigned int _unmarkbeforeinsert:1;
 	unsigned int _completionHandlingClient:1;
-    } _ticFlags;
+    } _ticFlags APPKIT_IVAR;
 }
 
 /* The current activated text input context object. The Cocoa Text Input system communicates primarily with the client of the activated input context via the NSTextInputClient protocol.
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
 
 @interface NSTextList : NSObject <NSCoding, NSCopying> {
     /*All instance variables are private*/
-    NSString *_markerFormat;
-    NSUInteger _listFlags;
-    NSInteger _startIndex;
-    void *_listSecondary;
+    NSString *_markerFormat APPKIT_IVAR;
+    NSUInteger _listFlags APPKIT_IVAR;
+    NSInteger _startIndex APPKIT_IVAR;
+    void *_listSecondary APPKIT_IVAR;
 }
 
 - (instancetype)initWithMarkerFormat:(NSTextListMarkerFormat)format options:(NSUInteger)mask;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h	2018-05-28 18:39:31.000000000 -0700
@@ -34,8 +34,8 @@
 NS_CLASS_AVAILABLE(10_0, 7_0) @interface NSTextStorage : NSMutableAttributedString
 {
     /*All instance variables are private*/
-    NSRange _editedRange;
-    NSInteger _editedDelta;
+    NSRange _editedRange APPKIT_IVAR;
+    NSInteger _editedDelta APPKIT_IVAR;
     struct {
         unsigned int editedMask:8;
         unsigned int postWillProcess:1;
@@ -45,9 +45,9 @@
 #if __LP64__
         unsigned int :32;
 #endif
-    } _flags;
-    NSMutableArray *_layoutManagers;
-    id _sideData;
+    } _flags APPKIT_IVAR;
+    NSMutableArray *_layoutManagers APPKIT_IVAR;
+    id _sideData APPKIT_IVAR;
 }
 
 /**************************** Layout manager ****************************/
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextTable.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextTable.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextTable.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextTable.h	2018-05-28 18:39:31.000000000 -0700
@@ -58,13 +58,13 @@
 /* NSTextBlock is the basic object for text block layout, and the superclass of the other classes. */
 @interface NSTextBlock : NSObject <NSCoding, NSCopying> {
     /*All instance variables are private*/
-    void *_propVals;
-    NSUInteger _propMask;
-    NSUInteger _typeMask;
-    id _primParamVal;
-    id _otherParamVals;
-    void *_blockPrimary;
-    void *_blockSecondary;
+    void *_propVals APPKIT_IVAR;
+    NSUInteger _propMask APPKIT_IVAR;
+    NSUInteger _typeMask APPKIT_IVAR;
+    id _primParamVal APPKIT_IVAR;
+    id _otherParamVals APPKIT_IVAR;
+    void *_blockPrimary APPKIT_IVAR;
+    void *_blockSecondary APPKIT_IVAR;
 }
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
@@ -105,13 +105,13 @@
 
 /* NSTextTableBlock is a subclass of NSTextBlock used for a block that appears as a cell in a text table. */
 @interface NSTextTableBlock : NSTextBlock {
-    NSTextTable *_table;
-    NSInteger _rowNum;
-    NSInteger _colNum;
-    NSInteger _rowSpan;
-    NSInteger _colSpan;
-    void *_tableBlockPrimary;
-    void *_tableBlockSecondary;
+    NSTextTable *_table APPKIT_IVAR;
+    NSInteger _rowNum APPKIT_IVAR;
+    NSInteger _colNum APPKIT_IVAR;
+    NSInteger _rowSpan APPKIT_IVAR;
+    NSInteger _colSpan APPKIT_IVAR;
+    void *_tableBlockPrimary APPKIT_IVAR;
+    void *_tableBlockSecondary APPKIT_IVAR;
 }
 
 - (instancetype)initWithTable:(NSTextTable *)table startingRow:(NSInteger)row rowSpan:(NSInteger)rowSpan startingColumn:(NSInteger)col columnSpan:(NSInteger)colSpan NS_DESIGNATED_INITIALIZER;     // Designated initializer
@@ -127,11 +127,11 @@
 
 /* NSTextTable represents a table as a whole. */
 @interface NSTextTable : NSTextBlock {
-    NSUInteger _numCols;
-    NSUInteger _tableFlags;
-    id _lcache;
-    void *_tablePrimary;
-    void *_tableSecondary;
+    NSUInteger _numCols APPKIT_IVAR;
+    NSUInteger _tableFlags APPKIT_IVAR;
+    id _lcache APPKIT_IVAR;
+    void *_tablePrimary APPKIT_IVAR;
+    void *_tableSecondary APPKIT_IVAR;
 }
 
 /* These methods control the basic parameters of the table. */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2018-05-28 18:39:31.000000000 -0700
@@ -24,6 +24,8 @@
 #import <Foundation/NSTextCheckingResult.h>
 #import <AppKit/NSTouchBarItem.h>
 #import <AppKit/NSCandidateListTouchBarItem.h>
+#import <AppKit/NSColorPanel.h>
+#import <AppKit/NSMenu.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h	2018-05-28 18:39:31.000000000 -0700
@@ -16,22 +16,22 @@
 NS_CLASS_AVAILABLE(10_10, NA)
 @interface NSTitlebarAccessoryViewController : NSViewController <NSAnimationDelegate, NSAnimatablePropertyContainer> {
 @private
-    NSLayoutAttribute _layoutAttribute;
-    CGFloat _fullScreenMinHeight;
-    NSClipView *_containingClipView;
-    CGFloat _revealAmount;
-    BOOL _inFullScreen;
-    BOOL _isToolbarAccessoryView;
-    NSInteger _updateCount;
+    NSLayoutAttribute _layoutAttribute APPKIT_IVAR;
+    CGFloat _fullScreenMinHeight APPKIT_IVAR;
+    NSClipView *_containingClipView APPKIT_IVAR;
+    CGFloat _revealAmount APPKIT_IVAR;
+    BOOL _inFullScreen APPKIT_IVAR;
+    BOOL _isToolbarAccessoryView APPKIT_IVAR;
+    NSInteger _updateCount APPKIT_IVAR;
     
-    unsigned int _hidden:1;
-    unsigned int _unusedTVC2:1 __unused;
-    unsigned int _updatingFrame:1;
-    unsigned int _registered:1;
-    unsigned int _reservedTVC:28 __unused;
+    unsigned int _hidden:1 APPKIT_IVAR;
+    unsigned int _unusedTVC2:1 __unused APPKIT_IVAR;
+    unsigned int _updatingFrame:1 APPKIT_IVAR;
+    unsigned int _registered:1 APPKIT_IVAR;
+    unsigned int _reservedTVC:28 __unused APPKIT_IVAR;
 
-    id _animationData;
-    CGFloat _visibleAmount; // For animating visibility
+    id _animationData APPKIT_IVAR;
+    CGFloat _visibleAmount APPKIT_IVAR; // For animating visibility
 }
 
 /* The layoutAttribute defaults to NSLayoutAttributeBottom, telling the window to place this view controller's view under the titlebar. NSLayoutAttributeRight is also supported, telling the window to place the view controller's view on the right side of the window. For applications linked on Mac OS 10.11 or later, NSLayoutAttributeLeft is also supported; placing the item on the left side of the window (adjacent and to the right of the close/minimize/maximize buttons). All other values are currently invalid and will assert.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h	2018-05-28 18:39:31.000000000 -0700
@@ -55,15 +55,15 @@
 
 
 @interface NSTokenField : NSTextField {    
-    BOOL _reserved1;
-    BOOL _reserved2;
-    BOOL _reserved3;
-    BOOL _reserved4;
-
-    NSTrackingRectTag  _trackingRectTag;
-    id _reserved5;
-    id _reserved6;
-    id _reserved7;
+    BOOL _reserved1 APPKIT_IVAR;
+    BOOL _reserved2 APPKIT_IVAR;
+    BOOL _reserved3 APPKIT_IVAR;
+    BOOL _reserved4 APPKIT_IVAR;
+
+    NSTrackingRectTag  _trackingRectTag APPKIT_IVAR;
+    id _reserved5 APPKIT_IVAR;
+    id _reserved6 APPKIT_IVAR;
+    id _reserved7 APPKIT_IVAR;
 }
 
 /* For apps linked against 10.12, this property has zeroing weak memory semantics. When linked against an older SDK, or with objects that do not support zeroing weak references this falls back to having `assign` semantics. */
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
 @interface NSTokenFieldCell : NSTextFieldCell {
 @private
-    NSCharacterSet *_tokenizingCharacterSet;
-    __weak id _delegate;
-    NSTimeInterval _completionDelay;
-    id _cache;
-    id _defaultTerminator;
-    id _trackingArea;
-    id _lastCell;
-    NSRect _lastCellFrame;
-    BOOL *_autoCompleteCancel;
-    id _reserved[6] __unused;
+    NSCharacterSet *_tokenizingCharacterSet APPKIT_IVAR;
+    __weak id _delegate APPKIT_IVAR;
+    NSTimeInterval _completionDelay APPKIT_IVAR;
+    id _cache APPKIT_IVAR;
+    id _defaultTerminator APPKIT_IVAR;
+    id _trackingArea APPKIT_IVAR;
+    id _lastCell APPKIT_IVAR;
+    NSRect _lastCellFrame APPKIT_IVAR;
+    BOOL *_autoCompleteCancel APPKIT_IVAR;
+    id _reserved[6] __unused APPKIT_IVAR;
     struct {
         unsigned int _style:4;
 
@@ -52,7 +47,7 @@
         unsigned int _performingDrop:1;
 
         unsigned int _reserved:20;
-    } _tfcFlags;
+    } _tfcFlags APPKIT_IVAR;
 }
 
 /* Sets the default token style used for each new token.  However, if the delegate implements tokenField:styleForRepresentedObject:, that return value will be used instead.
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
@@ -32,25 +32,25 @@
 
 @interface NSToolbar : NSObject {
 @private
-    NSToolbarIdentifier			_toolbarIdentifier;
+    NSToolbarIdentifier			_toolbarIdentifier APPKIT_IVAR;
 
-    NSMutableArray *		_currentItems;
-    NSMutableArray *		_currentItemIdentifiers;
+    NSMutableArray *		_currentItems APPKIT_IVAR;
+    NSMutableArray *		_currentItemIdentifiers APPKIT_IVAR;
 
-    NSView *_fullScreenAccessoryView;
+    NSView *_fullScreenAccessoryView APPKIT_IVAR;
     struct {
         unsigned int _hideBaselineOverride:1;
         unsigned int _reserved:31;
-    } _tbFlags2;
+    } _tbFlags2 APPKIT_IVAR;
     
-    NSToolbarItemIdentifier			_selectedItemIdentifier;
-    void *		_metrics;
+    NSToolbarItemIdentifier			_selectedItemIdentifier APPKIT_IVAR;
+    void *		_metrics APPKIT_IVAR;
 
-    __weak id			_delegate;
-    NSWindow *			_logicalWindow;
-    id				_configPalette;
-    id 				_toolbarView;
-    NSInteger			_syncPostEnabledCount;
+    __weak id			_delegate APPKIT_IVAR;
+    NSWindow *			_logicalWindow APPKIT_IVAR;
+    id				_configPalette APPKIT_IVAR;
+    id 				_toolbarView APPKIT_IVAR;
+    NSInteger			_syncPostEnabledCount APPKIT_IVAR;
     
     struct __tbFlags {
 	unsigned int allowsUserCustomization:1;
@@ -83,10 +83,10 @@
         unsigned int autovalidatesItemsDisabled:1;
         unsigned int inAutovalidation:1;
 	unsigned int loadedMetrics:1;
-    } _tbFlags;
+    } _tbFlags APPKIT_IVAR;
 
-    NSInteger			_customizationSheetWidth;
-    id				_tbReserved;
+    NSInteger			_customizationSheetWidth APPKIT_IVAR;
+    id				_tbReserved APPKIT_IVAR;
 }
 
 /* The identifier is used to form the toolbar's autosave name.  Also, toolbars with the same identifier are implicitly synchronized so that they maintain the same state. */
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
-    __weak NSToolbar *  _toolbar;
-    NSImage *		_image;
-    NSToolbarItemIdentifier _itemIdentifier;
+    __weak NSToolbar *  _toolbar APPKIT_IVAR;
+    NSImage *		_image APPKIT_IVAR;
+    NSToolbarItemIdentifier _itemIdentifier APPKIT_IVAR;
     
-    NSString *		_label;
-    NSTextAlignment	_labelAlignment;
-    NSString *		_paletteLabel;
+    NSString *		_label APPKIT_IVAR;
+    NSTextAlignment	_labelAlignment APPKIT_IVAR;
+    NSString *		_paletteLabel APPKIT_IVAR;
     
-    NSString *		_toolTip;
-    NSMenuItem *	_menuItemRep;
-    NSInteger		_tag;
+    NSString *		_toolTip APPKIT_IVAR;
+    NSMenuItem *	_menuItemRep APPKIT_IVAR;
+    NSInteger		_tag APPKIT_IVAR;
     
     struct __tbiFlags {
 	unsigned int viewRespondsToIsEnabled:1;
@@ -60,17 +61,19 @@
 	unsigned int sizeHasBeenSet:1;
         unsigned int stateWasDisabledBeforeSheet:1;
         unsigned int wantsToBeCentered:1;
+        unsigned int isMeasuring:1;
+        unsigned int ignoresMinMax:1;
 
-        unsigned int RESERVED:7;
-    } _tbiFlags;
-    id                  _tbiReserved;
+        unsigned int RESERVED:5;
+    } _tbiFlags APPKIT_IVAR;
+    id                  _tbiReserved APPKIT_IVAR;
         
-    id			_itemViewer;
-    NSView *		_view;
-    NSSize		_minSize;
-    NSSize		_maxSize;
+    id			_itemViewer APPKIT_IVAR;
+    NSView *		_view APPKIT_IVAR;
+    NSSize		_minSize APPKIT_IVAR;
+    NSSize		_maxSize APPKIT_IVAR;
 #if __LP64__
-    id			_toolbarItemReserved __unused;
+    id			_toolbarItemReserved __unused APPKIT_IVAR;
 #endif
 }
 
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItemGroup.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItemGroup.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItemGroup.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItemGroup.h	2018-05-28 18:39:31.000000000 -0700
@@ -6,7 +6,6 @@
 */
 
 #import <AppKit/NSToolbarItem.h>
-#import <AppKit/AppKit.h>
 #import <Foundation/Foundation.h>
 
 
@@ -17,12 +16,12 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSToolbarItemGroup : NSToolbarItem {
     @private
-    id _groupItems;
+    id _groupItems APPKIT_IVAR;
     struct {
       unsigned dirtiedLayout:1;
       unsigned reserved:31;
-    } _giFlags;
-    id _giReserved __unused;
+    } _giFlags APPKIT_IVAR;
+    id _giReserved __unused APPKIT_IVAR;
 }
 
 /* Set or get the array of subitems for the toolbar item.  By default, a NSToolbarItemGroup has an empty array of subitems.  You should call this to set the subitems before returning the item to the toolbar.  NSToolbarItemGroups may not contain other NSToolbarItemGroups as subitems.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h	2018-05-28 18:39:31.000000000 -0700
@@ -9,6 +9,7 @@
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
 #import <Foundation/NSDate.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -42,21 +43,21 @@
 NS_CLASS_AVAILABLE(10_6, NA)
 @interface NSTouch : NSObject <NSCopying> {
 @private
-    NSInteger _index;
-    id _identity;
-    NSTouchPhase _phase;
-    NSPoint _pos1;
-    NSInteger _privateFlags;
-    NSView *_view;
-    id _reserved1;
-    NSPoint _pos0;
-    NSInteger _reserved4;
-    id _device;
-    NSSize  _deviceSize;
-    NSInteger _contextId;
-    NSTimeInterval _timestamp;
+    NSInteger _index APPKIT_IVAR;
+    id _identity APPKIT_IVAR;
+    NSTouchPhase _phase APPKIT_IVAR;
+    NSPoint _pos1 APPKIT_IVAR;
+    NSInteger _privateFlags APPKIT_IVAR;
+    NSView *_view APPKIT_IVAR;
+    id _reserved1 APPKIT_IVAR;
+    NSPoint _pos0 APPKIT_IVAR;
+    NSInteger _reserved4 APPKIT_IVAR;
+    id _device APPKIT_IVAR;
+    NSSize  _deviceSize APPKIT_IVAR;
+    NSInteger _contextId APPKIT_IVAR;
+    NSTimeInterval _timestamp APPKIT_IVAR;
 #if ! __LP64__
-    id _reserved8;
+    id _reserved8 APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2018-05-28 18:39:31.000000000 -0700
@@ -11,35 +11,35 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSTouchBarCustomizationIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTouchBarCustomizationIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
 @protocol NSTouchBarDelegate, NSTouchBarProvider;
 
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSTouchBar : NSObject <NSCoding> {
 @private
-    id _configuration;
+    id _configuration APPKIT_IVAR;
 
-    NSTouchBarItemIdentifier _principalItemIdentifier;
+    NSTouchBarItemIdentifier _principalItemIdentifier APPKIT_IVAR;
     
-    NSSet<NSTouchBarItem *> *_templateItems;
+    NSSet<NSTouchBarItem *> *_templateItems APPKIT_IVAR;
     
-    __weak id <NSTouchBarDelegate> _delegate;
+    __weak id <NSTouchBarDelegate> _delegate APPKIT_IVAR;
     
-    NSCache *_itemCache;
+    NSCache *_itemCache APPKIT_IVAR;
     
-    NSInteger _visibilityCount;
+    NSInteger _visibilityCount APPKIT_IVAR;
     
-    unsigned _isBuildingItems:1;
+    unsigned _isBuildingItems:1 APPKIT_IVAR;
     
-    unsigned _suppressesLessFocusedTouchBars:1;
-    unsigned _suppressesMoreFocusedTouchBars:1;
-    unsigned _suppressedByLessFocusedTouchBars:1;
-    unsigned _suppressedByMoreFocusedTouchBars:1;
+    unsigned _suppressesLessFocusedTouchBars:1 APPKIT_IVAR;
+    unsigned _suppressesMoreFocusedTouchBars:1 APPKIT_IVAR;
+    unsigned _suppressedByLessFocusedTouchBars:1 APPKIT_IVAR;
+    unsigned _suppressedByMoreFocusedTouchBars:1 APPKIT_IVAR;
     
-    id _fbReserved;
+    id _fbReserved APPKIT_IVAR;
 #if !__OBJC2__
-    void *_touchBarReserved[4] __unused;
+    void *_touchBarReserved[4] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2018-05-28 18:39:31.000000000 -0700
@@ -9,7 +9,7 @@
 
 #import <Foundation/Foundation.h>
 
-typedef NSString * NSTouchBarItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSTouchBarItemIdentifier NS_TYPED_EXTENSIBLE_ENUM;
 
 @class NSTouchBar, NSViewController, NSView, NSImage, NSGestureRecognizer;
 @class NSString;
@@ -26,12 +26,12 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSTouchBarItem : NSObject <NSCoding> {
 @private
-    NSTouchBarItemIdentifier _identifier;
-    NSTouchBarItemPriority _visibilityPriority;
-    NSInteger _visibilityCount;
+    NSTouchBarItemIdentifier _identifier APPKIT_IVAR;
+    NSTouchBarItemPriority _visibilityPriority APPKIT_IVAR;
+    NSInteger _visibilityCount APPKIT_IVAR;
 
 #if !__OBJC2__
-    void *_touchBarItemReserved[5] __unused;
+    void *_touchBarItemReserved[5] __unused APPKIT_IVAR;
 #endif /* !__OBJC2__ */
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h	2018-05-28 18:39:31.000000000 -0700
@@ -9,6 +9,7 @@
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSObjCRuntime.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/AppKitDefines.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -40,12 +41,12 @@
 @interface NSTrackingArea : NSObject <NSCopying, NSCoding>
 {
 @private
-    NSRect _rect;
-    __weak id _owner;
-    NSDictionary * _userInfo;
-    NSTrackingAreaOptions _options;
-    NSInteger _privateFlags;
-    id _reserved;
+    NSRect _rect APPKIT_IVAR;
+    __weak id _owner APPKIT_IVAR;
+    NSDictionary * _userInfo APPKIT_IVAR;
+    NSTrackingAreaOptions _options APPKIT_IVAR;
+    NSInteger _privateFlags APPKIT_IVAR;
+    id _reserved APPKIT_IVAR;
 }
 - (instancetype)initWithRect:(NSRect)rect options:(NSTrackingAreaOptions)options owner:(nullable id)owner userInfo:(nullable NSDictionary<id, id> *)userInfo;
 @property (readonly) NSRect rect;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h	2018-05-28 18:39:31.000000000 -0700
@@ -15,12 +15,12 @@
 
 
 @interface NSTreeController : NSObjectController {
-    id _treeControllerReserved1;
-    NSArray *_modelObservingKeyPaths;
-    id _treeStructureObservers;
-    id _arrangedObjects;
-    id _rootNode;
-    id _selectionIndexPaths;
+    id _treeControllerReserved1 APPKIT_IVAR;
+    NSArray *_modelObservingKeyPaths APPKIT_IVAR;
+    id _treeStructureObservers APPKIT_IVAR;
+    id _arrangedObjects APPKIT_IVAR;
+    id _rootNode APPKIT_IVAR;
+    id _selectionIndexPaths APPKIT_IVAR;
     struct __treeControllerFlags {
         unsigned int _avoidsEmptySelection:1;
         unsigned int _preservesSelection:1;
@@ -35,12 +35,12 @@
         unsigned int _skipSortingAfterFetch:1;
 	unsigned int _usesIdenticalComparisonOfModelObjects:1;
         unsigned int _reservedTreeController:20;
-    } _treeControllerFlags;
-    NSArray *_selectedObjects;
-    NSString *_childrenKeyPath;
-    NSString *_countKeyPath;
-    NSString *_leafKeyPath;
-    NSArray *_sortDescriptors;
+    } _treeControllerFlags APPKIT_IVAR;
+    NSArray *_selectedObjects APPKIT_IVAR;
+    NSString *_childrenKeyPath APPKIT_IVAR;
+    NSString *_countKeyPath APPKIT_IVAR;
+    NSString *_leafKeyPath APPKIT_IVAR;
+    NSArray *_sortDescriptors APPKIT_IVAR;
 }
 
 - (void)rearrangeObjects; // triggers rearranging the content objects for the user interface, including sorting (and filtering if provided by subclasses); subclasses can invoke this method if any parameter that affects the arranged objects changes
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h	2018-05-28 18:39:31.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -14,16 +15,16 @@
 
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSTreeNode : NSObject {
-    id _childNodesProxy;
-    id _representedObject;
-    void *_observationInfo;
-    id _reserved2;
-    NSMutableArray *_childNodes;
-    __weak NSTreeNode *_parentNode;
+    id _childNodesProxy APPKIT_IVAR;
+    id _representedObject APPKIT_IVAR;
+    void *_observationInfo APPKIT_IVAR;
+    id _reserved2 APPKIT_IVAR;
+    NSMutableArray *_childNodes APPKIT_IVAR;
+    __weak NSTreeNode *_parentNode APPKIT_IVAR;
     struct __NSTreeNodeFlags {
 	unsigned int ignoreObserving:1;
 	unsigned int reserved:31;
-    } _NSTreeNodeFlags;
+    } _NSTreeNodeFlags APPKIT_IVAR;
 }
 
 + (instancetype)treeNodeWithRepresentedObject:(nullable id)modelObject;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h	2018-05-28 18:39:31.000000000 -0700
@@ -16,9 +16,9 @@
 
 @interface NSTypesetter : NSObject {
 #if __LP64__
-    void *_reserved;
+    void *_reserved APPKIT_IVAR;
 #else /* __LP64__ */
-    unsigned _reserved[2];
+    unsigned _reserved[2] APPKIT_IVAR;
 #endif /* __LP64__ */
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserDefaultsController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserDefaultsController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserDefaultsController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserDefaultsController.h	2018-05-28 18:39:31.000000000 -0700
@@ -16,17 +16,17 @@
 @interface NSUserDefaultsController : NSController {
 @private
 #if !__LP64__    
-    void *_reserved3;
-    void *_reserved4;
+    void *_reserved3 APPKIT_IVAR;
+    void *_reserved4 APPKIT_IVAR;
 #endif
-    NSUserDefaults *_defaults;
-    NSMutableDictionary *_valueBuffer;
-    NSDictionary *_initialValues;
+    NSUserDefaults *_defaults APPKIT_IVAR;
+    NSMutableDictionary *_valueBuffer APPKIT_IVAR;
+    NSDictionary *_initialValues APPKIT_IVAR;
     struct __userDefaultsControllerFlags {
         unsigned int _sharedInstance:1;
         unsigned int _appliesImmediately:1;
         unsigned int _reservedUserDefaultsController:30;
-    } _userDefaultsControllerFlags;
+    } _userDefaultsControllerFlags APPKIT_IVAR;
 }
 
 @property (class, readonly, strong) NSUserDefaultsController *sharedUserDefaultsController;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	2018-05-28 18:39:31.000000000 -0700
@@ -8,12 +8,13 @@
 #import <Foundation/NSObjCRuntime.h>
 #import <Foundation/NSGeometry.h>
 #import <Foundation/NSArray.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 NS_CLASS_AVAILABLE_MAC(10_13)
 @interface NSUserInterfaceCompressionOptions : NSObject <NSCopying, NSCoding> {
-    NSSet *_identifiers;
+    NSSet *_identifiers APPKIT_IVAR;
 }
 
 /*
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
 
@@ -106,17 +106,17 @@
 @interface NSView : NSResponder <NSAnimatablePropertyContainer, NSUserInterfaceItemIdentification, NSDraggingDestination, NSAppearanceCustomization, NSAccessibilityElement, NSAccessibility>
 {
     /* All instance variables are private */
-    NSRect              _frame;
-    NSRect              _bounds;
-    __kindof NSView    *_superview;
-    NSArray<__kindof NSView *> *_subviews;
-    NSWindow           *_window;
-    id                  _unused_was_gState;
-    id                  _frameMatrix;
-    CALayer             *_layer;
-    id     	        _dragTypes;
-    _NSViewAuxiliary    *_viewAuxiliary;
-    _VFlags     	_vFlags;
+    NSRect              _frame APPKIT_IVAR;
+    NSRect              _bounds APPKIT_IVAR;
+    __kindof NSView    *_superview APPKIT_IVAR;
+    NSArray<__kindof NSView *> *_subviews APPKIT_IVAR;
+    NSWindow           *_window APPKIT_IVAR;
+    id                  _unused_was_gState APPKIT_IVAR;
+    id                  _frameMatrix APPKIT_IVAR;
+    CALayer             *_layer APPKIT_IVAR;
+    id     	        _dragTypes APPKIT_IVAR;
+    _NSViewAuxiliary    *_viewAuxiliary APPKIT_IVAR;
+    _VFlags     	_vFlags APPKIT_IVAR;
     struct __VFlags2 {
         unsigned int nextKeyViewRefCount:14;
         unsigned int previousKeyViewRefCount:14;
@@ -124,7 +124,7 @@
         unsigned int hasToolTip:1;
         unsigned int cachedIsFlipped:1;
         unsigned int menuWasSet:1;
-    } _vFlags2;
+    } _vFlags2 APPKIT_IVAR;
 }
 
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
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
 @private
-    NSNibName _nibName;
-    NSBundle *_nibBundle;
-    id _representedObject;
-    NSString *_title;
-    IBOutlet NSView *view;
-    NSArray *_topLevelObjects;
-    NSPointerArray *_editors;
-    id _autounbinder;
-    NSString *_designNibBundleIdentifier;
-    id __privateData;
-    unsigned int _viewIsAppearing:1;
-    unsigned int _delayViewDidAppear:1;
-    unsigned int _isContentViewController:1;
-    unsigned int _shouldDirtyLayoutOnSizeChanges:1;
-    unsigned int _reserved:28 __unused;
+    NSNibName _nibName APPKIT_IVAR;
+    NSBundle *_nibBundle APPKIT_IVAR;
+    id _representedObject APPKIT_IVAR;
+    NSString *_title APPKIT_IVAR;
+    IBOutlet NSView *view APPKIT_IVAR;
+    NSArray *_topLevelObjects APPKIT_IVAR;
+    NSPointerArray *_editors APPKIT_IVAR;
+    id _autounbinder APPKIT_IVAR;
+    NSString *_designNibBundleIdentifier APPKIT_IVAR;
+    id __privateData APPKIT_IVAR;
+    unsigned int _viewIsAppearing:1 APPKIT_IVAR;
+    unsigned int _delayViewDidAppear:1 APPKIT_IVAR;
+    unsigned int _isContentViewController:1 APPKIT_IVAR;
+    unsigned int _shouldDirtyLayoutOnSizeChanges:1 APPKIT_IVAR;
+    unsigned int _reserved:28 __unused APPKIT_IVAR;
 }
 
 /* The designated initializer. The specified nib should typically have the class of the file's owner set to NSViewController, or a subclass of yours, with the "view" outlet connected to a view. If you pass in a nil nib name then -nibName will return nil. -loadView can be used to assign a view before -view is invoked. If you pass in a nil bundle then -nibBundle will return nil and -loadView will interpret it using the same rules as -[NSNib initWithNibNamed:bundle:].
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
@@ -1,121 +1,136 @@
 /*
     NSVisualEffectView.h
     Application Kit
-    Copyright (c) 2014-2017, Apple Inc.
+    Copyright (c) 2014-2018, Apple Inc.
     All rights reserved.
 */
 
 #import <AppKit/NSView.h>
+#import <AppKit/NSWindow.h>
+#import <AppKit/NSImage.h>
 #import <AppKit/NSCell.h>
+#import <Foundation/NSObjCRuntime.h>
 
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
-    struct NSVisualEffectViewInternal *_NSVisualEffectViewInternal;
+    struct NSVisualEffectViewInternal *_NSVisualEffectViewInternal APPKIT_IVAR;
     
 #if !__LP64__
-    uint8_t _reserved[40];
+    uint8_t _reserved[36] APPKIT_IVAR;
 #endif
-    CALayer *_darkenLayer;
-    CALayer *_maskLayer;
-    CALayer *_clearCopyLayer;
-    CALayer *_backdropLayer;
-    CALayer *_backdropLayerForMask __unused;
-    
-    unsigned int _dirty:1;
-    unsigned int _hasMask:1;
-    unsigned int _disableBlurFilter:1;
-    unsigned int _titlebarMaterialDrawsSeparator:1;
-    unsigned int _maskSet:1;
-    unsigned int _clear:1;
-    unsigned int _updateInDidMoveToWindow:1;
-    unsigned int _hasAcceleration:1;
-    unsigned int _emphasized:1;
-    unsigned int _hasAccelerationCached:1;
-    unsigned int _requiresBackdrop:1;
-    unsigned int _appearsDarker:1;
-    unsigned int _inheritsBlendGroup:1;
-    unsigned int _registeredForFrameChanges:1;
-    unsigned int _needsClearProxy:1;
-    unsigned int _reservedFlags:17 __unused;
+    CALayer *_darkenLayer APPKIT_IVAR;
+    CALayer *_colorCopyLayer APPKIT_IVAR;
+    CALayer *_backdropLayer APPKIT_IVAR;
+    NSImage *_maskImage APPKIT_IVAR;
+    
+    unsigned int _clear:1 APPKIT_IVAR;
+    unsigned int _emphasized:1 APPKIT_IVAR;
+    unsigned int _appearsDarker:1 APPKIT_IVAR;
+    unsigned int _inheritsBlendGroup:1 APPKIT_IVAR;
+    unsigned int _needsClearProxy:1 APPKIT_IVAR;
+    unsigned int _usesMaterialPreferredAppearance:1 APPKIT_IVAR;
+    unsigned int _reservedFlags:26 __unused APPKIT_IVAR;
 }
 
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
     /*All instance variables are private*/
-    NSRect              _frame;
-    __kindof NSView     *_contentView;
-    __weak id            _delegate;
-    __unsafe_unretained NSResponder *_firstResponder;
-    NSView		*_lastLeftHit;
-    NSView		*_lastRightHit;
-    id                  _unusedWindow2;
-    id                  _fieldEditor;
-    int                 _winEventMask;
-    NSInteger           _windowNum;
-    int			_level;
-    NSColor		*_backgroundColor;
-    __kindof NSView     *_borderView;
-    unsigned char	_postingDisabled;
-    unsigned char	_styleMask;
-    unsigned char	_flushDisabled;
-    unsigned char	_ignoreResignEvent:1;
-    unsigned char	_reservedWindow:7;
-    void		*_cursorRects;
-    void                *_trectTable;
-    NSImage		*_miniIcon;
-    int32_t		_bamboo;
-    NSMutableSet	*_dragTypes;
-    NSURL		*_representedURL;
-    NSSize		*_sizeLimits;
-    NSString		*_frameSaveName;
-    NSToolbar           *_toolbar;
+    NSRect              _frame APPKIT_IVAR;
+    __kindof NSView     *_contentView APPKIT_IVAR;
+    __weak id            _delegate APPKIT_IVAR;
+    __unsafe_unretained NSResponder *_firstResponder APPKIT_IVAR;
+    NSView		*_lastLeftHit APPKIT_IVAR;
+    NSView		*_lastRightHit APPKIT_IVAR;
+    id                  _unusedWindow2 APPKIT_IVAR;
+    id                  _fieldEditor APPKIT_IVAR;
+    int                 _winEventMask APPKIT_IVAR;
+    NSInteger           _windowNum APPKIT_IVAR;
+    int			_level APPKIT_IVAR;
+    NSColor		*_backgroundColor APPKIT_IVAR;
+    __kindof NSView     *_borderView APPKIT_IVAR;
+    unsigned char	_postingDisabled APPKIT_IVAR;
+    unsigned char	_styleMask APPKIT_IVAR;
+    unsigned char	_flushDisabled APPKIT_IVAR;
+    unsigned char	_ignoreResignEvent:1 APPKIT_IVAR;
+    unsigned char	_reservedWindow:7 APPKIT_IVAR;
+    void		*_cursorRects APPKIT_IVAR;
+    void                *_trectTable APPKIT_IVAR;
+    NSImage		*_miniIcon APPKIT_IVAR;
+    int32_t		_bamboo APPKIT_IVAR;
+    NSMutableSet	*_dragTypes APPKIT_IVAR;
+    NSURL		*_representedURL APPKIT_IVAR;
+    NSSize		*_sizeLimits APPKIT_IVAR;
+    NSString		*_frameSaveName APPKIT_IVAR;
+    NSToolbar           *_toolbar APPKIT_IVAR;
     struct __wFlags {
         unsigned int  backing:2;
         unsigned int  visible:1;
@@ -243,14 +236,14 @@
         unsigned int  floatingPanel:1;
         unsigned int  wantsToBeOnMainScreen:1;
         unsigned int  needsBuildLayerTree:1;
-        unsigned int  unused1:1;
+        unsigned int  deferCanDraw:1;
         unsigned int  titleIsRepresentedFilename:1;
         unsigned int  excludedFromWindowsMenu:1;
         unsigned int  depthLimit:4;
         unsigned int  delegateReturnsValidRequestor:1;
         unsigned int  lmouseupPending:1;
         unsigned int  rmouseupPending:1;
-        unsigned int  wantsToDestroyRealWindow:1;
+        unsigned int  unused1:1;
         unsigned int  wantsToRegDragTypes:1;
         unsigned int  sentInvalidateCursorRectsMsg:1;
         unsigned int  avoidsActivation:1;
@@ -258,14 +251,14 @@
         unsigned int  didRegDragTypes:1;
         unsigned int  delayedOneShot:1;
         unsigned int  postedNeedsDisplayNote:1;
-        unsigned int  postedInvalidCursorRectsNote:1;
+        unsigned int  unused2:1;
         unsigned int  initialFirstResponderTempSet:1;
         unsigned int  autodisplay:1;
         unsigned int  tossedFirstEvent:1;
         unsigned int  isImageCache:1;
         unsigned int  autolayoutEngagedSomewhere:1;
         unsigned int  hasRegisteredBackdropViews:1;
-        unsigned int  hasSubLevel:1;
+        unsigned int  unused3:1;
         unsigned int  keyViewSelectionDirection:2;
         unsigned int  defaultButtonCellKETemporarilyDisabled:1;
         unsigned int  defaultButtonCellKEDisabled:1;
@@ -278,10 +271,10 @@
         unsigned int  sentWindowNeedsDisplayMsg:1;
         unsigned int  wasModalAtSometime:1;
         unsigned int  windowWillBecomeFS:1; // 64
-    } _wFlags;
-    id _defaultButtonCell;
-    NSView *_initialFirstResponderX;
-    NSWindowAuxiliary *_auxiliaryStorage;
+    } _wFlags APPKIT_IVAR;
+    id _defaultButtonCell APPKIT_IVAR;
+    NSView *_initialFirstResponderX APPKIT_IVAR;
+    NSWindowAuxiliary *_auxiliaryStorage APPKIT_IVAR;
 }
 
 + (NSRect)frameRectForContentRect:(NSRect)cRect styleMask:(NSWindowStyleMask)style;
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2018-05-28 18:39:31.000000000 -0700
@@ -17,11 +17,11 @@
 
 @interface NSWindowController : NSResponder <NSSeguePerforming> {
 @private
-    NSWindow *_window;
-    NSNibName _windowNibName;
-    NSDocument *_document;
-    NSArray *_topLevelObjects;
-    __weak id _owner;
+    NSWindow *_window APPKIT_IVAR;
+    NSNibName _windowNibName APPKIT_IVAR;
+    NSDocument *_document APPKIT_IVAR;
+    NSArray *_topLevelObjects APPKIT_IVAR;
+    __weak id _owner APPKIT_IVAR;
     struct __wcFlags {
         unsigned int shouldCloseDocument:1;
         unsigned int shouldCascade:1;
@@ -32,9 +32,9 @@
         unsigned int nibIsMakingConnections:1;
         unsigned int sentWindowWillLoad:1;
         unsigned int RESERVED:24;
-    } _wcFlags;
-    NSString *_frameAutosaveName;
-    id _moreVars;
+    } _wcFlags APPKIT_IVAR;
+    NSString *_frameAutosaveName APPKIT_IVAR;
+    id _moreVars APPKIT_IVAR;
 }
 
 /* Designated Initializer.  window can be nil.  All other -init... methods call this, and then possibly do other setup.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h	2018-03-14 21:27:51.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h	2018-05-28 18:39:31.000000000 -0700
@@ -6,6 +6,7 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,16 +17,16 @@
 NS_CLASS_AVAILABLE_MAC(10_13)
 @interface NSWindowTab : NSObject {
 @private
-    NSString *_title;
-    NSAttributedString *_attributedTitle;
-    NSString *_toolTip;
-    NSImage *_image;
-    NSView *_accessoryView;
-    NSTabBarItem *_tabBarItem;
-    __weak NSWindow *_window;
-    
+    NSString *_title APPKIT_IVAR;
+    NSAttributedString *_attributedTitle APPKIT_IVAR;
+    NSString *_toolTip APPKIT_IVAR;
+    NSImage *_image APPKIT_IVAR;
+    NSView *_accessoryView APPKIT_IVAR;
+    NSTabBarItem *_tabBarItem APPKIT_IVAR;
+    __weak NSWindow *_window APPKIT_IVAR;
+
 #if !__OBJC2__
-    void *_extraReserved[2] __unused;
+    void *_extraReserved[2] __unused APPKIT_IVAR;
 #endif
 }
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h	2018-05-28 18:39:31.000000000 -0700
@@ -15,7 +15,7 @@
 NS_CLASS_AVAILABLE_MAC(10_13)
 @interface NSWindowTabGroup : NSObject {
 @private
-    NSWindowTabbingIdentifier _identifier;
+    NSWindowTabbingIdentifier _identifier APPKIT_IVAR;
 }
 
 /* The identifier for this group; all windows in the group will have the same identifier.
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
@@ -49,11 +49,11 @@
 @interface NSWorkspace : NSObject {
   /*All instance variables are private*/
   @private
-    NSNotificationCenter *notificationCenter;
+    NSNotificationCenter *notificationCenter APPKIT_IVAR;
 #if ! __LP64__
-    int deviceStatusCount;
-    int applicationStatusCount;
-    id _reservedWorkspace1;
+    int deviceStatusCount APPKIT_IVAR;
+    int applicationStatusCount APPKIT_IVAR;
+    id _reservedWorkspace1 APPKIT_IVAR;
 #endif
 }
 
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