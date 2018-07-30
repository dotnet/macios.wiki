#AppKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-07-10 22:26:32.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-07-26 23:18:45.000000000 -0400
@@ -2884,6 +2884,8 @@
     SwiftName: NSImageFrameCount
   - Name: NSImageGamma
     SwiftName: NSImageGamma
+  - Name: NSImageHintCTM
+    SwiftName: NSImageHintCTM
   - Name: NSImageInterlaced
     SwiftName: NSImageInterlaced
   - Name: NSImageLoopCount
@@ -3908,6 +3910,12 @@
         Type: "id _Nonnull"
   - Name: NSObject
     Methods:
+    - Selector: "defaultPlaceholderForMarker:withBinding:"
+      MethodKind: Class
+      SwiftName: "defaultPlaceholder(forMarker:withBinding:)"
+      Parameters:
+      - Position: 0
+        Type: "id _Nullable"
     - Selector: "objectDidBeginEditing:"
       MethodKind: Instance
       Parameters:
@@ -3918,6 +3926,12 @@
       Parameters:
       - Position: 0
         Type: "id _Nonnull"
+    - Selector: "setDefaultPlaceholder:forMarker:withBinding:"
+      MethodKind: Class
+      SwiftName: "setDefaultPlaceholder(_:forMarker:withBinding:)"
+      Parameters:
+      - Position: 1
+        Type: "id _Nullable"
   - Name: NSResponder
     Methods:
     - Selector: "tryToPerform:with:"
@@ -3981,6 +3995,13 @@
       SwiftName: stringWithSavedFrame
       Type: "NSString * _Nonnull"
   Protocols:
+  - Name: NSApplicationDelegate
+    Methods:
+    - Selector: "application:continueUserActivity:restorationHandler:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 2
+        Type: "void(^ _Nonnull)(NSArray *)"
   - Name: NSDraggingInfo
     Properties:
     - Name: draggedImage
@@ -4013,6 +4034,8 @@
       MethodKind: Instance
       SwiftName: "commitEditingAndReturnError()"
   Tags:
+  - Name: NSAccessibility
+    Availability: nonswift
   - Name: NSControlCharacterAction
     EnumKind: NSEnum
   - Name: NSGlyphProperty
@@ -4024,6 +4047,60 @@
   - Name: NSUnderlineStyle
     EnumKind: NSEnum
   Typedefs:
+  - Name: NSAccessibilityActionName
+    SwiftName: NSAccessibilityActionName
+    SwiftWrapper: struct
+  - Name: NSAccessibilityAnnotationAttributeKey
+    SwiftName: NSAccessibilityAnnotationAttributeKey
+    SwiftWrapper: struct
+  - Name: NSAccessibilityAnnotationPosition
+    SwiftName: NSAccessibilityAnnotationPosition
+    SwiftWrapper: struct
+  - Name: NSAccessibilityAttributeName
+    SwiftName: NSAccessibilityAttributeName
+    SwiftWrapper: struct
+  - Name: NSAccessibilityFontAttributeKey
+    SwiftName: NSAccessibilityFontAttributeKey
+    SwiftWrapper: struct
+  - Name: NSAccessibilityNotificationName
+    SwiftName: NSAccessibilityNotificationName
+    SwiftWrapper: struct
+  - Name: NSAccessibilityNotificationUserInfoKey
+    SwiftName: NSAccessibilityNotificationUserInfoKey
+    SwiftWrapper: struct
+  - Name: NSAccessibilityOrientation
+    SwiftName: NSAccessibilityOrientation
+    SwiftWrapper: struct
+  - Name: NSAccessibilityOrientationValue
+    SwiftName: NSAccessibilityOrientationValue
+    SwiftWrapper: struct
+  - Name: NSAccessibilityParameterizedAttributeName
+    SwiftName: NSAccessibilityParameterizedAttributeName
+    SwiftWrapper: struct
+  - Name: NSAccessibilityRole
+    SwiftName: NSAccessibilityRole
+    SwiftWrapper: struct
+  - Name: NSAccessibilityRulerMarkerType
+    SwiftName: NSAccessibilityRulerMarkerType
+    SwiftWrapper: struct
+  - Name: NSAccessibilityRulerMarkerTypeValue
+    SwiftName: NSAccessibilityRulerMarkerTypeValue
+    SwiftWrapper: struct
+  - Name: NSAccessibilityRulerUnitValue
+    SwiftName: NSAccessibilityRulerUnitValue
+    SwiftWrapper: struct
+  - Name: NSAccessibilitySortDirection
+    SwiftName: NSAccessibilitySortDirection
+    SwiftWrapper: struct
+  - Name: NSAccessibilitySortDirectionValue
+    SwiftName: NSAccessibilitySortDirectionValue
+    SwiftWrapper: struct
+  - Name: NSAccessibilitySubrole
+    SwiftName: NSAccessibilitySubrole
+    SwiftWrapper: struct
+  - Name: NSAccessibilityUnits
+    SwiftName: NSAccessibilityUnits
+    SwiftWrapper: struct
   - Name: NSAnimatablePropertyKey
     SwiftWrapper: struct
   - Name: NSBrowserColumnsAutosaveName
@@ -4156,6 +4233,14 @@
   - Name: NSClosePathBezierPathElement
     Availability: nonswift
     AvailabilityMsg: "prefer 'closePathBezierPathElement'"
+  - Name: NSColorSpaceModelCMYK
+    SwiftName: CMYK
+  - Name: NSColorSpaceModelLAB
+    SwiftName: LAB
+  - Name: NSColorSpaceModelRGB
+    SwiftName: RGB
+  - Name: NSCompositingOperationXOR
+    SwiftName: XOR
   - Name: NSCurveToBezierPathElement
     Availability: nonswift
     AvailabilityMsg: "prefer 'curveToBezierPathElement'"
@@ -4348,12 +4433,16 @@
     SwiftName: NSParagraphSeparatorCharacter
   - Name: NSPauseFunctionKey
     SwiftName: NSPauseFunctionKey
+  - Name: NSPopoverAppearanceHUD
+    SwiftName: HUD
   - Name: NSPrevFunctionKey
     SwiftName: NSPrevFunctionKey
   - Name: NSPrintFunctionKey
     SwiftName: NSPrintFunctionKey
   - Name: NSPrintScreenFunctionKey
     SwiftName: NSPrintScreenFunctionKey
+  - Name: NSPrinterTableOK
+    SwiftName: OK
   - Name: NSPrintingPaginationModeAutomatic
     SwiftName: autoPagination
   - Name: NSPrintingPaginationModeClip
@@ -4427,6 +4516,8 @@
     Availability: nonswift
     AvailabilityMsg: "prefer 'yearMonthDayDatePickerElementFlag'"
   Globals:
+  - Name: NSAccessibilityErrorCodeExceptionInfo
+    SwiftName: NSAccessibilityErrorCodeExceptionInfo
   - Name: NSCollectionElementKindInterItemGapIndicator
     SwiftName: "interItemGapIndicator"
   - Name: NSCollectionElementKindSectionFooter
@@ -4435,6 +4526,16 @@
     SwiftName: "sectionHeader"
   - Name: NSEventTrackingRunLoopMode
     SwiftName: eventTrackingRunLoopMode
+  - Name: NSFontCollectionActionKey
+    SwiftName: action
+  - Name: NSFontCollectionNameKey
+    SwiftName: name
+  - Name: NSFontCollectionOldNameKey
+    SwiftName: oldName
+  - Name: NSFontCollectionVisibilityKey
+    SwiftName: visibility
+  - Name: NSImageHintCTM
+    SwiftName: CTM
   - Name: NSImageNameActionTemplate
     SwiftName: "NSImage.Name.actionTemplate"
   - Name: NSImageNameAddTemplate
@@ -4715,6 +4816,41 @@
     SwiftName: "NSImage.Name.userGuest"
   - Name: NSModalPanelRunLoopMode
     SwiftName: modalPanelRunLoopMode
+  - Name: NSMultipleValuesMarker
+    Type: id
+    Nullability: N
+  - Name: NSNoSelectionMarker
+    Type: id
+    Nullability: N
+  - Name: NSNotApplicableMarker
+    Type: id
+    Nullability: N
+  - Name: NSTextMovementUserInfoKey
+    SwiftName: NSTextMovementUserInfoKey
+  Functions:
+  - Name: NSAccessibilityFrameInView
+    SwiftName: NSAccessibilityFrameInView
+  - Name: NSAccessibilityPointInView
+    SwiftName: NSAccessibilityPointInView
+  - Name: NSAccessibilityPostNotification
+    SwiftName: NSAccessibilityPostNotification
+  - Name: NSAccessibilityPostNotificationWithUserInfo
+    SwiftName: NSAccessibilityPostNotificationWithUserInfo
+    Parameters:
+    - Position: 2
+      Type: "NSDictionary<NSAccessibilityNotificationUserInfoKey,id> * _Nonnull"
+  - Name: NSAccessibilityRaiseBadArgumentException
+    SwiftName: NSAccessibilityRaiseBadArgumentException
+  - Name: NSAccessibilitySetMayContainProtectedContent
+    SwiftName: NSAccessibilitySetMayContainProtectedContent
+  - Name: NSAccessibilityUnignoredAncestor
+    SwiftName: NSAccessibilityUnignoredAncestor
+  - Name: NSAccessibilityUnignoredChildren
+    SwiftName: NSAccessibilityUnignoredChildren
+  - Name: NSAccessibilityUnignoredChildrenForOnlyChild
+    SwiftName: NSAccessibilityUnignoredChildrenForOnlyChild
+  - Name: NSAccessibilityUnignoredDescendant
+    SwiftName: NSAccessibilityUnignoredDescendant
 Classes:
 - Name: NSATSTypesetter
   Methods:
@@ -4823,6 +4959,11 @@
   - Name: bezierPathByReversingPath
     PropertyKind: Instance
     SwiftName: reversed
+- Name: NSBindingSelectionMarker
+  Properties:
+  - Name: noSelectionMarker
+    PropertyKind: Class
+    SwiftName: noSelection
 - Name: NSBrowser
   Methods:
   - Selector: "frameOfInsideOfColumn:"
@@ -4901,6 +5042,9 @@
   - Name: alternateSelectedControlTextColor
     PropertyKind: Class
     SwiftName: alternateSelectedControlTextColor
+  - Name: controlAccentColor
+    PropertyKind: Class
+    SwiftName: controlAccentColor
   - Name: controlBackgroundColor
     PropertyKind: Class
     SwiftName: controlBackgroundColor
@@ -5474,6 +5618,9 @@
     SwiftName: instantiate(withOwner:topLevelObjects:)
 - Name: NSObject
   Methods:
+  - Selector: "defaultPlaceholderForMarker:withBinding:"
+    MethodKind: Class
+    SwiftName: "defaultPlaceholder(for:with:)"
   - Selector: "infoForBinding:"
     MethodKind: Class
     SwiftName: infoForBinding(_:)
@@ -5486,6 +5633,9 @@
   - Selector: "optionDescriptionsForBinding:"
     MethodKind: Instance
     SwiftName: optionDescriptionsForBinding(_:)
+  - Selector: "setDefaultPlaceholder:forMarker:withBinding:"
+    MethodKind: Class
+    SwiftName: "setDefaultPlaceholder(_:for:with:)"
   - Selector: "validModesForFontPanel:"
     MethodKind: Class
     SwiftName: validModesForFontPanel(_:)
@@ -6815,6 +6965,42 @@
 Typedefs:
 - Name: NSAboutPanelOptionKey
   SwiftName: NSApplication.AboutPanelOptionKey
+- Name: NSAccessibilityActionName
+  SwiftName: NSAccessibility.Action
+- Name: NSAccessibilityAnnotationAttributeKey
+  SwiftName: NSAccessibility.AnnotationAttributeKey
+- Name: NSAccessibilityAnnotationPosition
+  SwiftName: NSAccessibility.AnnotationPosition
+- Name: NSAccessibilityAttributeName
+  SwiftName: NSAccessibility.Attribute
+- Name: NSAccessibilityFontAttributeKey
+  SwiftName: NSAccessibility.FontAttributeKey
+- Name: NSAccessibilityNotificationName
+  SwiftName: NSAccessibility.Notification
+- Name: NSAccessibilityNotificationUserInfoKey
+  SwiftName: NSAccessibility.NotificationUserInfoKey
+- Name: NSAccessibilityOrientation
+  SwiftName: NSAccessibility.Orientation
+- Name: NSAccessibilityOrientationValue
+  SwiftName: NSAccessibility.OrientationValue
+- Name: NSAccessibilityParameterizedAttributeName
+  SwiftName: NSAccessibility.ParameterizedAttribute
+- Name: NSAccessibilityRole
+  SwiftName: NSAccessibility.Role
+- Name: NSAccessibilityRulerMarkerType
+  SwiftName: NSAccessibility.RulerMarkerType
+- Name: NSAccessibilityRulerMarkerTypeValue
+  SwiftName: NSAccessibility.RulerMarkerTypeValue
+- Name: NSAccessibilityRulerUnitValue
+  SwiftName: NSAccessibility.RulerUnitValue
+- Name: NSAccessibilitySortDirection
+  SwiftName: NSAccessibility.SortDirection
+- Name: NSAccessibilitySortDirectionValue
+  SwiftName: NSAccessibility.SortDirectionValue
+- Name: NSAccessibilitySubrole
+  SwiftName: NSAccessibility.Subrole
+- Name: NSAccessibilityUnits
+  SwiftName: NSAccessibility.Units
 - Name: NSAnimationProgress
   SwiftName: NSAnimation.Progress
 - Name: NSAppearanceName
@@ -7078,6 +7264,14 @@
   SwiftName: NSEvent.SpecialKey.clearLine.rawValue
 - Name: NSCloudKitSharingServiceStandard
   SwiftName: standard
+- Name: NSColorSpaceModelCMYK
+  SwiftName: cmyk
+- Name: NSColorSpaceModelLAB
+  SwiftName: lab
+- Name: NSColorSpaceModelRGB
+  SwiftName: rgb
+- Name: NSCompositingOperationXOR
+  SwiftName: xor
 - Name: NSDeleteCharFunctionKey
   SwiftName: NSEvent.SpecialKey.deleteCharacter.rawValue
 - Name: NSDeleteCharacter
@@ -7282,12 +7476,16 @@
   SwiftName: asData
 - Name: NSPauseFunctionKey
   SwiftName: NSEvent.SpecialKey.pause.rawValue
+- Name: NSPopoverAppearanceHUD
+  SwiftName: hud
 - Name: NSPrevFunctionKey
   SwiftName: NSEvent.SpecialKey.prev.rawValue
 - Name: NSPrintFunctionKey
   SwiftName: NSEvent.SpecialKey.print.rawValue
 - Name: NSPrintScreenFunctionKey
   SwiftName: NSEvent.SpecialKey.printScreen.rawValue
+- Name: NSPrinterTableOK
+  SwiftName: ok
 - Name: NSPrintingPaginationModeAutomatic
   SwiftName: automatic
 - Name: NSPrintingPaginationModeClip
@@ -7555,6 +7753,8 @@
   SwiftName: edited
 - Name: NSAccessibilityEnabledAttribute
   SwiftName: enabled
+- Name: NSAccessibilityErrorCodeExceptionInfo
+  SwiftName: NSAccessibility.ErrorCodeExceptionInfo
 - Name: NSAccessibilityExpandedAttribute
   SwiftName: expanded
 - Name: NSAccessibilityExtrasMenuBarAttribute
@@ -8177,6 +8377,8 @@
   Availability: nonswift
 - Name: NSAppKitVersionNumberWithPatternColorLeakFix
   Availability: nonswift
+- Name: NSAppearanceDocumentAttribute
+  SwiftName: appearance
 - Name: NSApplicationActivatedEventType
   Availability: nonswift
 - Name: NSApplicationDeactivatedEventType
@@ -8594,15 +8796,15 @@
 - Name: NSFontCharacterSetAttribute
   SwiftName: characterSet
 - Name: NSFontCollectionActionKey
-  SwiftName: action
+  SwiftName: "NSFontCollection.actionUserInfoKey"
 - Name: NSFontCollectionDidChangeNotification
   SwiftName: NSFontCollection.didChangeNotification
 - Name: NSFontCollectionNameKey
-  SwiftName: name
+  SwiftName: "NSFontCollection.nameUserInfoKey"
 - Name: NSFontCollectionOldNameKey
-  SwiftName: oldName
+  SwiftName: "NSFontCollection.oldNameUserInfoKey"
 - Name: NSFontCollectionVisibilityKey
-  SwiftName: visibility
+  SwiftName: "NSFontCollection.visibilityUserInfoKey"
 - Name: NSFontCollectionWasHidden
   SwiftName: hidden
 - Name: NSFontCollectionWasRenamed
@@ -8759,6 +8961,8 @@
   SwiftName: frameCount
 - Name: NSImageGamma
   SwiftName: gamma
+- Name: NSImageHintCTM
+  SwiftName: ctm
 - Name: NSImageInterlaced
   SwiftName: interlaced
 - Name: NSImageLoopCount
@@ -9741,6 +9945,8 @@
   SwiftName: NSTextInputContext.keyboardSelectionDidChangeNotification
 - Name: NSTextLayoutSectionsAttribute
   SwiftName: textLayoutSections
+- Name: NSTextMovementUserInfoKey
+  SwiftName: NSText.movementUserInfoKey
 - Name: NSTextSizeMultiplierDocumentOption
   SwiftName: textSizeMultiplier
 - Name: NSTextStorageDidProcessEditingNotification
@@ -10057,10 +10263,30 @@
 Functions:
 - Name: NSAccessibilityActionDescription
   SwiftName: "getter:NSAccessibilityActionName.description(self:)"
+- Name: NSAccessibilityFrameInView
+  SwiftName: "NSAccessibility.screenRect(fromView:rect:)"
+- Name: NSAccessibilityPointInView
+  SwiftName: "NSAccessibility.screenPoint(fromView:point:)"
+- Name: NSAccessibilityPostNotification
+  SwiftName: "NSAccessibility.post(element:notification:)"
+- Name: NSAccessibilityPostNotificationWithUserInfo
+  SwiftName: "NSAccessibility.post(element:notification:userInfo:)"
+- Name: NSAccessibilityRaiseBadArgumentException
+  SwiftName: "NSAccessibility.raiseBadArgumentException(_:_:_:)"
 - Name: NSAccessibilityRoleDescription
   SwiftName: NSAccessibilityRole.description(self:with:)
 - Name: NSAccessibilityRoleDescriptionForUIElement
   SwiftName: NSAccessibilityRole.description(for:)
+- Name: NSAccessibilitySetMayContainProtectedContent
+  SwiftName: "NSAccessibility.setMayContainProtectedContent(_:)"
+- Name: NSAccessibilityUnignoredAncestor
+  SwiftName: "NSAccessibility.unignoredAncestor(of:)"
+- Name: NSAccessibilityUnignoredChildren
+  SwiftName: "NSAccessibility.unignoredChildren(from:)"
+- Name: NSAccessibilityUnignoredChildrenForOnlyChild
+  SwiftName: "NSAccessibility.unignoredChildrenForOnlyChild(from:)"
+- Name: NSAccessibilityUnignoredDescendant
+  SwiftName: "NSAccessibility.unignoredDescendant(of:)"
 - Name: NSApplicationLoad
   SwiftPrivate: true
 - Name: NSApplicationMain
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h	2018-07-10 22:41:48.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h	2018-07-26 23:30:07.000000000 -0400
@@ -182,5 +182,10 @@
 */
 APPKIT_EXTERN void NSAccessibilityPostNotification(id element, NSAccessibilityNotificationName notification);
 
+#ifdef __swift__
+// This struct is not available in Objective-C. Its only purpose is to create a namespace for accessibility symbols in Swift.
+typedef struct NSAccessibility { void *_reserved; } NSAccessibility;
+#endif
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2018-07-10 22:41:48.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2018-07-26 23:30:07.000000000 -0400
@@ -569,7 +569,7 @@
 
 /* This function allows an accessibility notification to be posted with a user info dictionary.  The user info dictionary can be nil.  Valid contents of the user info dictionary are limited to classes which can be returned to an accessibility client.  That list currently includes NSString, NSNumber, NSArray, NSValues of points, ranges, sizes, rects, and valid NSAccessibility objects.  Most accessibility notifications do not require a user info dictionary.
  */
-APPKIT_EXTERN void NSAccessibilityPostNotificationWithUserInfo(id element, NSAccessibilityNotificationName notification, NSDictionary<NSAccessibilityNotificationUserInfoKey, id> *userInfo) NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN void NSAccessibilityPostNotificationWithUserInfo(id element, NSAccessibilityNotificationName notification, NSDictionary<NSAccessibilityNotificationUserInfoKey, id> * __nullable userInfo) NS_AVAILABLE_MAC(10_7);
 
 
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2018-07-10 22:41:48.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2018-07-26 23:30:07.000000000 -0400
@@ -11,6 +11,7 @@
 #import <AppKit/AppKitDefines.h>
 #import <AppKit/NSUserInterfaceValidation.h>
 #import <AppKit/NSRunningApplication.h>
+#import <AppKit/NSUserActivity.h>
 #import <AppKit/NSUserInterfaceLayout.h>
 #import <AppKit/NSPrintInfo.h>
 #import <AppKit/NSPasteboard.h>
@@ -25,6 +26,7 @@
 @class NSUserActivity;
 @class CKShareMetadata;
 @protocol NSApplicationDelegate;
+@protocol NSUserActivityRestoring;
 
 typedef double NSAppKitVersion NS_TYPED_EXTENSIBLE_ENUM;
 /* The version of the AppKit framework */
@@ -400,7 +402,7 @@
  
  If this user activity was created automatically by having NSUbiquitousDocumentUserActivityType in a CFBundleDocumentTypes entry, AppKit can automatically restore the NSUserActivity on OS X if NO is returned, or this method is unimplemented. It will do so by creating a document of the appropriate type using the URL stored in the userInfo under the NSUserActivityDocumentURLKey. The document will have restoreUserActivity: called on it.
  */
-- (BOOL)application:(NSApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void(^)(NSArray *restorableObjects))restorationHandler NS_AVAILABLE_MAC(10_10);
+- (BOOL)application:(NSApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void(^)(NSArray<id<NSUserActivityRestoring>> *restorableObjects))restorationHandler NS_AVAILABLE_MAC(10_10);
 
 /* There are instances where continuing a NSUserActivity may fail. This will get called on the main thread if it does so. If it is unimplemented, AppKit will present the error. */
 - (void)application:(NSApplication *)application didFailToContinueUserActivityWithType:(NSString *)userActivityType error:(NSError *)error NS_AVAILABLE_MAC(10_10);
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-07-10 22:41:48.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-07-26 23:30:07.000000000 -0400
@@ -149,6 +149,7 @@
 APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSModificationTimeDocumentAttribute;  // NSDate containing the modification date of the document contents
 APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSManagerDocumentAttribute NS_AVAILABLE_MAC(10_5);  // NSString containing name of the author's manager
 APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSCategoryDocumentAttribute NS_AVAILABLE_MAC(10_6);  // NSString containing the document category
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSAppearanceDocumentAttribute NS_AVAILABLE_MAC(10_14); // NSAppearance used to evaluate named NSColors when saving. The appearance itself is not written out; it is just used to determine the generated color component values. If not specified the canonical default light appearance is used.
 
 // NSPlainTextDocumentType document attributes
 APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSCharacterEncodingDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"CharacterEncoding", NSNumber containing integer specifying NSStringEncoding for the file; default for plain text is the default encoding.  This key in options can specify the string encoding for reading the data.  Upon return, the document attributes can contain the actual encoding used.  For writing methods, this value is used for generating the plain text data.
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h	2018-07-10 22:41:48.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h	2018-07-26 23:30:08.000000000 -0400
@@ -175,7 +175,8 @@
         unsigned int visMode:1;
         unsigned int restoringState:1;
         unsigned int needsResize:1;
-        unsigned int reserved:10;
+        unsigned int itemPrototypeInitialized:1;
+        unsigned int reserved:9;
     } _cvFlags APPKIT_IVAR;
     id _delegate APPKIT_IVAR;
     NSMutableArray *_backgroundLayers APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h	2018-07-10 22:41:48.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h	2018-07-26 23:30:08.000000000 -0400
@@ -28,9 +28,10 @@
     NSInteger _dragggingSequenceNumber APPKIT_IVAR;
     struct {
         unsigned int valid;
-        unsigned int reserved:31;
+        unsigned int providedItem:1;
+        unsigned int reserved:30;
     } _flags APPKIT_IVAR;
-    id _private __unused APPKIT_IVAR;
+    id _private APPKIT_IVAR;
 }
 
 /* The UTI of the promised file type. An exception is thrown if the fileType does not conform to kUTTypeData or kUTTypeDirectory */
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2018-07-10 22:41:49.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2018-07-26 23:30:08.000000000 -0400
@@ -15,9 +15,18 @@
 
 @class NSString, NSError, NSAttributeDescription;
 
-APPKIT_EXTERN id NSMultipleValuesMarker;
-APPKIT_EXTERN id NSNoSelectionMarker;
-APPKIT_EXTERN id NSNotApplicableMarker;
+@interface NSBindingSelectionMarker : NSObject <NSCopying>
+// Subclassing or instantiating NSBindingSelectionMarker is not supported.
+- (instancetype)init NS_UNAVAILABLE;
+
+@property (class, readonly, strong) NSBindingSelectionMarker *multipleValuesSelectionMarker;
+@property (class, readonly, strong) NSBindingSelectionMarker *noSelectionMarker;
+@property (class, readonly, strong) NSBindingSelectionMarker *notApplicableSelectionMarker;
+@end
+
+APPKIT_EXTERN NSBindingSelectionMarker * NSMultipleValuesMarker NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBindingSelectionMarker.multipleValuesSelectionMarker", 10_0, API_TO_BE_DEPRECATED);
+APPKIT_EXTERN NSBindingSelectionMarker * NSNoSelectionMarker NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBindingSelectionMarker.noSelectionMarker", 10_0, API_TO_BE_DEPRECATED);
+APPKIT_EXTERN NSBindingSelectionMarker * NSNotApplicableMarker NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBindingSelectionMarker.notApplicableSelectionMarker", 10_0, API_TO_BE_DEPRECATED);
 
 APPKIT_EXTERN BOOL NSIsControllerMarker(__nullable id object);
 
@@ -61,8 +70,8 @@
 
 @interface NSObject (NSPlaceholders)
 
-+ (void)setDefaultPlaceholder:(nullable id)placeholder forMarker:(nullable id)marker withBinding:(NSBindingName)binding;    // marker can be nil or one of NSMultipleValuesMarker, NSNoSelectionMarker, NSNotApplicableMarker
-+ (nullable id)defaultPlaceholderForMarker:(nullable id)marker withBinding:(NSBindingName)binding;    // marker can be nil or one of NSMultipleValuesMarker, NSNoSelectionMarker, NSNotApplicableMarker
++ (void)setDefaultPlaceholder:(nullable id)placeholder forMarker:(nullable NSBindingSelectionMarker *)marker withBinding:(NSBindingName)binding;    // marker can be nil or one of multipleValuesSelectionMarker, noSelectionMarker, notApplicableSelectionMarker
++ (nullable id)defaultPlaceholderForMarker:(nullable NSBindingSelectionMarker *)marker withBinding:(NSBindingName)binding;    // marker can be nil or one of multipleValuesSelectionMarker, noSelectionMarker, notApplicableSelectionMarker
 
 @end
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2018-07-10 22:41:50.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2018-07-26 23:30:10.000000000 -0400
@@ -202,7 +202,7 @@
 
 /*************************** Document Content Access ***************************/
 #pragma mark Document Content Mutation
-// Replaces the contents at the specified range with attributedString. In addition to invoking -[NSTextStorage replaceCharactersInRange:withAttributedString:], this method ensures that the change is validated with -shouldChangeTextInRange:replacementString:/-didChangeText. Returns YES if the change was validated and performed. When attribute keys inside -typingAttributes are missing from attributedString, they are filled as the default value.
+// Replaces the contents at the specified range with attributedString. In addition to invoking -[NSTextStorage replaceCharactersInRange:withAttributedString:], this method ensures that the change is validated with -shouldChangeTextInRange:replacementString:/-didChangeText. Returns YES if the change was validated and performed. Upon replacement, each attribute run in attributedString is complemented by the attributes at range.location.
 - (BOOL)performValidatedReplacementInRange:(NSRange)range withAttributedString:(NSAttributedString *)attributedString NS_AVAILABLE_MAC(10_14);
 @end
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserActivity.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserActivity.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserActivity.h	2018-07-10 22:41:50.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserActivity.h	2018-07-26 23:30:10.000000000 -0400
@@ -21,7 +21,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@interface NSResponder (NSUserActivity)
+@protocol NSUserActivityRestoring <NSObject>
+/* This method exists to be overridden and will be called from the main thread. It will be called on any objects passed to the restorationHandler given to application:continueUserActivity:restorationHandler: below. You should use the state in the userInfo to restore the object. On OS X, activities managed by NSDocument can be restored automatically, if NO is returned from application:continueActivity:restorationHandler: (or it is unimplemented). In this situation, the document will be opened via -[NSDocumentController openDocumentWithContentsOfURL:display:completionHandler:], and will have restoreUserActivityState: called on it. */
+- (void)restoreUserActivityState:(NSUserActivity *)userActivity NS_AVAILABLE_MAC(10_10);
+@end
+
+@interface NSResponder (NSUserActivity) <NSUserActivityRestoring>
 
 /*
  Setting an NSUserActivity will cause it to become managed by AppKit/UIKIt. NSUserActivities managed by AppKit/UIKIt will be saved automatically at an appropriate time. You will have an opportunity to add state representing the user’s activity via the below updateUserActivityState: override. It is recommended that you override the updateUserActivityState: method to lazily write any state to the userInfo.
@@ -39,12 +44,9 @@
 /* This method exists to be overridden and will be called from the main thread. You should save any state representing the user's activity into the NSUserActivity's userInfo via its -addUserInfoEntriesFromDictionary method. When the state is out of date, you should mark the userActivity as needing to save via the needsSave property, and your override will be invoked again at an appropriate time. */
 - (void)updateUserActivityState:(NSUserActivity *)userActivity NS_AVAILABLE_MAC(10_10);
 
-/* This method exists to be overridden and will be called from the main thread. It will be called on any objects passed to the restorationHandler given to application:continueUserActivity:restorationHandler: below. You should use the state in the userInfo to restore the object. */
-- (void)restoreUserActivityState:(NSUserActivity *)userActivity NS_AVAILABLE_MAC(10_10);
-
 @end
 
-@interface NSDocument (NSUserActivity)
+@interface NSDocument (NSUserActivity) <NSUserActivityRestoring>
 
 /*
  This works just like the above responder methods for the most part.
@@ -58,9 +60,6 @@
 /* On OS X, The default implementation of this will put the fileURL into the userInfo with the NSUserActivityDocumentURLKey. NSDocument will automatically call needsSave on the userActivity when the fileURL changes. */
 - (void)updateUserActivityState:(NSUserActivity *)activity NS_AVAILABLE_MAC(10_10);
 
-/* On OS X, activities managed by NSDocument can be restored automatically, if NO is returned from application:continueActivity:restorationHandler: (or it is unimplemented). In this situation, the document will be opened via -[NSDocumentController openDocumentWithContentsOfURL:display:completionHandler:], and will have restoreUserActivityState: called on it. */
-- (void)restoreUserActivityState:(NSUserActivity *)activity NS_AVAILABLE_MAC(10_10);
-
 @end
 
 

```