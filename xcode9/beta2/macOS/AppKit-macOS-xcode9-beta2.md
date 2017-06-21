#AppKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2017-06-15 22:25:10.000000000 -0400
@@ -3,23 +3,27 @@
 SwiftVersions:
 - Version: 3
   Classes:
-  - Name: NSCell
+  - Name: NSTypesetter
     Methods:
-    - Selector: "highlightColorWithFrame:inView:"
-      MethodKind: Instance
-      NullabilityOfRet: N
+    - Selector: sharedSystemTypesetter
+      MethodKind: Class
+      SwiftName: sharedSystemTypesetter()
     Properties:
-    - Name: defaultFocusRingType
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: defaultMenu
+    - Name: attributesForExtraLineFragment
+      PropertyKind: Instance
+      Nullability: O
+    - Name: sharedSystemTypesetter
       PropertyKind: Class
+      SwiftName: sharedSystemTypesetter
       SwiftImportAsAccessors: true
-    - Name: prefersTrackingUntilMouseUp
+    - Name: defaultTypesetterBehavior
       PropertyKind: Class
       SwiftImportAsAccessors: true
   - Name: NSWindow
     Methods:
+    - Selector: "print:"
+      MethodKind: Instance
+      SwiftName: print(_:)
     - Selector: "trackEventsMatchingMask:timeout:mode:handler:"
       MethodKind: Instance
       Parameters:
@@ -27,9 +31,6 @@
         Nullability: N
         NoEscape: false
         Type: "void(^)(NSEvent *, BOOL *)"
-    - Selector: "print:"
-      MethodKind: Instance
-      SwiftName: print(_:)
     - Selector: "visualizeConstraints:"
       MethodKind: Instance
       Parameters:
@@ -43,58 +44,27 @@
       - Position: 1
         Nullability: N
     Properties:
-    - Name: resizeFlags
-      PropertyKind: Instance
-      Type: "NSInteger"
     - Name: defaultDepthLimit
       PropertyKind: Class
       SwiftImportAsAccessors: true
-  - Name: NSDocument
-    Methods:
-    - Selector: "printDocument:"
-      MethodKind: Instance
-      SwiftName: print(_:)
+    - Name: resizeFlags
+      PropertyKind: Instance
+      Type: "NSInteger"
+  - Name: NSAlignmentFeedbackFilter
     Properties:
-    - Name: autosavesInPlace
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: preservesVersions
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: autosavesDrafts
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: readableTypes
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: restorableStateKeyPaths
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: usesUbiquitousStorage
+    - Name: inputEventMask
       PropertyKind: Class
       SwiftImportAsAccessors: true
-    - Name: writableTypes
+  - Name: NSAnimationContext
+    Properties:
+    - Name: currentContext
       PropertyKind: Class
       SwiftImportAsAccessors: true
-  - Name: NSTreeController
-    Properties:
-    - Name: arrangedObjects
-      PropertyKind: Instance
-      Type: "id"
-      Nullability: N
-  - Name: NSView
+  - Name: NSCell
     Methods:
-    - Selector: "print:"
-      MethodKind: Instance
-      SwiftName: print(_:)
-    - Selector: 'registerForDraggedTypes:'
-      MethodKind: Instance
-      SwiftName: register(forDraggedTypes:)
-    - Selector: "getRectsExposedDuringLiveResize:count:"
+    - Selector: "highlightColorWithFrame:inView:"
       MethodKind: Instance
-      Parameters:
-      - Position: 0
-        Nullability: U
+      NullabilityOfRet: N
     Properties:
     - Name: defaultFocusRingType
       PropertyKind: Class
@@ -102,84 +72,7 @@
     - Name: defaultMenu
       PropertyKind: Class
       SwiftImportAsAccessors: true
-    - Name: focusView
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: compatibleWithResponsiveScrolling
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: requiresConstraintBasedLayout
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-  - Name: NSMenu
-    Methods:
-    - Selector: "indexOfItemWithRepresentedObject:"
-      MethodKind: Instance
-      Parameters:
-      - Position: 0
-        Nullability: N
-        Type: "id"
-    Properties:
-    - Name: menuBarVisible
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-  - Name: NSAttributedString
-    Properties:
-    - Name: textTypes
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: textUnfilteredTypes
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-  - Name: NSFont
-    Properties:
-    - Name: labelFontSize
-      PropertyKind: Class
-      SwiftName: labelFontSize
-      SwiftImportAsAccessors: true
-    - Name: smallSystemFontSize
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: systemFontSize
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-  - Name: NSFontCollection
-    Properties:
-    - Name: fontCollectionWithAllAvailableDescriptors
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: allFontCollectionNames
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-  - Name: NSParagraphStyle
-    Properties:
-    - Name: defaultParagraphStyle
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-  - Name: NSTypesetter
-    Methods:
-    - Selector: sharedSystemTypesetter
-      MethodKind: Class
-      SwiftName: sharedSystemTypesetter()
-    Properties:
-    - Name: sharedSystemTypesetter
-      PropertyKind: Class
-      SwiftName: sharedSystemTypesetter
-      SwiftImportAsAccessors: true
-    - Name: defaultTypesetterBehavior
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-    - Name: attributesForExtraLineFragment
-      PropertyKind: Instance
-      Nullability: O
-  - Name: NSAlignmentFeedbackFilter
-    Properties:
-    - Name: inputEventMask
-      PropertyKind: Class
-      SwiftImportAsAccessors: true
-  - Name: NSAnimationContext
-    Properties:
-    - Name: currentContext
+    - Name: prefersTrackingUntilMouseUp
       PropertyKind: Class
       SwiftImportAsAccessors: true
   - Name: NSCollectionViewLayout
@@ -270,6 +163,33 @@
     - Name: resizeUpDownCursor
       PropertyKind: Class
       SwiftImportAsAccessors: true
+  - Name: NSDocument
+    Methods:
+    - Selector: "printDocument:"
+      MethodKind: Instance
+      SwiftName: print(_:)
+    Properties:
+    - Name: readableTypes
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: restorableStateKeyPaths
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: usesUbiquitousStorage
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: writableTypes
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: autosavesInPlace
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: preservesVersions
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: autosavesDrafts
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
   - Name: NSDocumentController
     Properties:
     - Name: sharedDocumentController
@@ -306,6 +226,26 @@
     - Name: readableDraggedTypes
       PropertyKind: Class
       SwiftImportAsAccessors: true
+  - Name: NSFont
+    Properties:
+    - Name: smallSystemFontSize
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: systemFontSize
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: labelFontSize
+      PropertyKind: Class
+      SwiftName: labelFontSize
+      SwiftImportAsAccessors: true
+  - Name: NSFontCollection
+    Properties:
+    - Name: allFontCollectionNames
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: fontCollectionWithAllAvailableDescriptors
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
   - Name: NSFontManager
     Properties:
     - Name: sharedFontManager
@@ -369,6 +309,18 @@
     - Name: sharedMediaLibraryBrowserController
       PropertyKind: Class
       SwiftImportAsAccessors: true
+  - Name: NSMenu
+    Methods:
+    - Selector: "indexOfItemWithRepresentedObject:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: N
+        Type: "id"
+    Properties:
+    - Name: menuBarVisible
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
   - Name: NSMenuItem
     Properties:
     - Name: usesUserKeyEquivalents
@@ -563,6 +515,35 @@
     - Name: sharedUserDefaultsController
       PropertyKind: Class
       SwiftImportAsAccessors: true
+  - Name: NSView
+    Methods:
+    - Selector: "print:"
+      MethodKind: Instance
+      SwiftName: print(_:)
+    - Selector: "getRectsExposedDuringLiveResize:count:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: U
+    - Selector: 'registerForDraggedTypes:'
+      MethodKind: Instance
+      SwiftName: register(forDraggedTypes:)
+    Properties:
+    - Name: defaultFocusRingType
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: defaultMenu
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: focusView
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: compatibleWithResponsiveScrolling
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: requiresConstraintBasedLayout
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
   - Name: NSWorkspace
     Properties:
     - Name: sharedWorkspace
@@ -636,17 +617,25 @@
     - Name: highlightedBranchImage
       PropertyKind: Class
       SwiftImportAsAccessors: true
-  - Name: NSTableView
-    Methods:
-    - Selector: 'makeViewWithIdentifier:owner:'
-      MethodKind: Instance
-      SwiftName: 'make(withIdentifier:owner:)'
-  - Name: NSPasteboardItem
-    Methods:
-    - Selector: 'setDataProvider:forTypes:'
-      MethodKind: Instance
-      Parameters:
-      - Position: 1
+  - Name: NSAttributedString
+    Properties:
+    - Name: textTypes
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+    - Name: textUnfilteredTypes
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+  - Name: NSParagraphStyle
+    Properties:
+    - Name: defaultParagraphStyle
+      PropertyKind: Class
+      SwiftImportAsAccessors: true
+  - Name: NSPasteboardItem
+    Methods:
+    - Selector: 'setDataProvider:forTypes:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
         Nullability: N
         Type: "NSArray<id> *"
     - Selector: "setData:forType:"
@@ -664,6 +653,11 @@
       Parameters:
       - Position: 0
         Nullability: O
+  - Name: NSTableView
+    Methods:
+    - Selector: 'makeViewWithIdentifier:owner:'
+      MethodKind: Instance
+      SwiftName: 'make(withIdentifier:owner:)'
   - Name: NSBitmapImageRep
     Methods:
     - Selector: "getPixel:atX:y:"
@@ -676,22 +670,17 @@
       Parameters:
       - Position: 0
         Nullability: U
-  - Name: NSGroupTouchBarItem
-    Methods:
-    - Selector: 'groupItemWithIdentifier:items:'
-      MethodKind: Class
-      SwiftName: groupItem(withIdentifier:items:)
-    - Selector: 'groupItemWithIdentifier:items:allowedCompressionOptions:'
-      MethodKind: Class
-      SwiftName: groupItem(withIdentifier:items:allowedCompressionOptions:)
-    - Selector: 'alertStyleGroupItemWithIdentifier:'
-      MethodKind: Class
-      SwiftName: alertStyleGroupItem(withIdentifier:)
   - Name: NSMutableFontCollection
     Properties:
     - Name: fontCollectionWithAllAvailableDescriptors
       PropertyKind: Class
       SwiftImportAsAccessors: true
+  - Name: NSTreeController
+    Properties:
+    - Name: arrangedObjects
+      PropertyKind: Instance
+      Type: "id"
+      Nullability: N
   - Name: NSViewController
     Methods:
     - Selector: "initWithNibName:bundle:"
@@ -733,6 +722,17 @@
       Parameters:
       - Position: 0
         Nullability: O
+  - Name: NSGroupTouchBarItem
+    Methods:
+    - Selector: 'groupItemWithIdentifier:items:'
+      MethodKind: Class
+      SwiftName: groupItem(withIdentifier:items:)
+    - Selector: 'groupItemWithIdentifier:items:allowedCompressionOptions:'
+      MethodKind: Class
+      SwiftName: groupItem(withIdentifier:items:allowedCompressionOptions:)
+    - Selector: 'alertStyleGroupItemWithIdentifier:'
+      MethodKind: Class
+      SwiftName: alertStyleGroupItem(withIdentifier:)
   Protocols:
   - Name: NSWindowDelegate
     Methods:
@@ -1184,60 +1184,6 @@
   - Name: NSLineMovementDirection
     Availability: available
   Typedefs:
-  - Name: NSPasteboardType
-    SwiftName: NSPasteboardType
-    SwiftWrapper: none
-  - Name: NSPasteboardTypeFindPanelSearchOptionKey
-    SwiftName: NSPasteboardTypeFindPanelSearchOptionKey
-    SwiftWrapper: none
-  - Name: NSPasteboardTypeTextFinderOptionKey
-    SwiftName: NSPasteboardTypeTextFinderOptionKey
-    SwiftWrapper: none
-  - Name: NSViewAnimationKey
-    SwiftName: NSViewAnimationKey
-    SwiftWrapper: none
-  - Name: NSViewAnimationEffectName
-    SwiftName: NSViewAnimationEffectName
-    SwiftWrapper: none
-  - Name: NSAccessibilityRole
-    SwiftWrapper: none
-  - Name: NSAccessibilitySubrole
-    SwiftWrapper: none
-  - Name: NSDraggingImageComponentKey
-    SwiftName: NSDraggingImageComponentKey
-    SwiftWrapper: none
-  - Name: NSGraphicsContextAttributeKey
-    SwiftName: NSGraphicsContextAttributeKey
-    SwiftWrapper: none
-  - Name: NSGraphicsContextRepresentationFormatName
-    SwiftName: NSGraphicsContextRepresentationFormatName
-    SwiftWrapper: none
-  - Name: NSColorSpaceName
-    SwiftWrapper: none
-  - Name: NSAccessibilityNotificationName
-    SwiftWrapper: none
-  - Name: NSTextCheckingOptionKey
-    SwiftName: NSTextCheckingOptionKey
-    SwiftWrapper: none
-  - Name: NSPasteboardReadingOptionKey
-    SwiftName: NSPasteboardReadingOptionKey
-    SwiftWrapper: none
-  - Name: NSPrintInfoAttributeKey
-    SwiftName: NSPrintInfoAttributeKey
-    SwiftWrapper: none
-  - Name: NSPrintJobDispositionValue
-    SwiftName: NSPrintJobDispositionValue
-    SwiftWrapper: none
-  - Name: NSDefinitionOptionKey
-    SwiftName: NSDefinitionOptionKey
-    SwiftWrapper: none
-  - Name: NSDefinitionPresentationType
-    SwiftName: NSDefinitionPresentationType
-    SwiftWrapper: none
-  - Name: NSUserInterfaceItemIdentifier
-    SwiftWrapper: none
-  - Name: NSAccessibilityActionName
-    SwiftWrapper: none
   - Name: NSImageName
     SwiftName: NSImageName
     SwiftWrapper: none
@@ -1354,6 +1300,12 @@
   - Name: NSPrintInfoSettingKey
     SwiftName: NSPrintInfoSettingKey
     SwiftWrapper: none
+  - Name: NSPasteboardTypeTextFinderOptionKey
+    SwiftName: NSPasteboardTypeTextFinderOptionKey
+    SwiftWrapper: none
+  - Name: NSPasteboardTypeFindPanelSearchOptionKey
+    SwiftName: NSPasteboardTypeFindPanelSearchOptionKey
+    SwiftWrapper: none
   - Name: NSSoundPlaybackDeviceIdentifier
     SwiftName: NSSoundPlaybackDeviceIdentifier
     SwiftWrapper: none
@@ -1366,14 +1318,7 @@
   - Name: NSTextListMarkerFormat
     SwiftName: NSTextListMarkerFormat
     SwiftWrapper: none
-  - Name: NSBitmapImageRepPropertyKey
-    SwiftName: NSBitmapImageRepPropertyKey
-    SwiftWrapper: none
-  - Name: NSBindingName
-    SwiftWrapper: none
-  - Name: NSBindingOption
-    SwiftWrapper: none
-  - Name: NSBindingInfoKey
+  - Name: NSAccessibilityActionName
     SwiftWrapper: none
   - Name: NSAccessibilityAttributeName
     SwiftWrapper: none
@@ -1389,11 +1334,22 @@
     SwiftWrapper: none
   - Name: NSAccessibilityRulerUnitValue
     SwiftWrapper: none
-  - Name: NSPrintPanelJobStyleHint
-    SwiftName: NSPrintPanelJobStyleHint
+  - Name: NSAccessibilityNotificationName
     SwiftWrapper: none
-  - Name: NSPrintPanelAccessorySummaryKey
-    SwiftName: NSPrintPanelAccessorySummaryKey
+  - Name: NSAccessibilityNotificationUserInfoKey
+    SwiftWrapper: none
+  - Name: NSAccessibilityRole
+    SwiftWrapper: none
+  - Name: NSAccessibilitySubrole
+    SwiftWrapper: none
+  - Name: NSBindingName
+    SwiftWrapper: none
+  - Name: NSBindingOption
+    SwiftWrapper: none
+  - Name: NSBindingInfoKey
+    SwiftWrapper: none
+  - Name: NSBitmapImageRepPropertyKey
+    SwiftName: NSBitmapImageRepPropertyKey
     SwiftWrapper: none
   - Name: NSCollectionViewSupplementaryElementKind
     SwiftName: NSCollectionViewSupplementaryElementKind
@@ -1401,8 +1357,31 @@
   - Name: NSCollectionViewDecorationElementKind
     SwiftName: NSCollectionViewDecorationElementKind
     SwiftWrapper: none
-  - Name: NSToolbarItemIdentifier
-    SwiftName: NSToolbarItemIdentifier
+  - Name: NSColorSpaceName
+    SwiftWrapper: none
+  - Name: NSDraggingImageComponentKey
+    SwiftName: NSDraggingImageComponentKey
+    SwiftWrapper: none
+  - Name: NSGraphicsContextAttributeKey
+    SwiftName: NSGraphicsContextAttributeKey
+    SwiftWrapper: none
+  - Name: NSGraphicsContextRepresentationFormatName
+    SwiftName: NSGraphicsContextRepresentationFormatName
+    SwiftWrapper: none
+  - Name: NSPasteboardReadingOptionKey
+    SwiftName: NSPasteboardReadingOptionKey
+    SwiftWrapper: none
+  - Name: NSPrintInfoAttributeKey
+    SwiftName: NSPrintInfoAttributeKey
+    SwiftWrapper: none
+  - Name: NSPrintJobDispositionValue
+    SwiftName: NSPrintJobDispositionValue
+    SwiftWrapper: none
+  - Name: NSPrintPanelAccessorySummaryKey
+    SwiftName: NSPrintPanelAccessorySummaryKey
+    SwiftWrapper: none
+  - Name: NSPrintPanelJobStyleHint
+    SwiftName: NSPrintPanelJobStyleHint
     SwiftWrapper: none
   - Name: NSSpeechSynthesizerVoiceName
     SwiftName: NSSpeechSynthesizerVoiceName
@@ -1437,11 +1416,50 @@
   - Name: NSSpeechCommandDelimiterKey
     SwiftName: NSSpeechCommandDelimiterKey
     SwiftWrapper: none
-  - Name: NSAccessibilityNotificationUserInfoKey
+  - Name: NSTextCheckingOptionKey
+    SwiftName: NSTextCheckingOptionKey
+    SwiftWrapper: none
+  - Name: NSToolbarItemIdentifier
+    SwiftName: NSToolbarItemIdentifier
+    SwiftWrapper: none
+  - Name: NSUserInterfaceItemIdentifier
+    SwiftWrapper: none
+  - Name: NSViewAnimationKey
+    SwiftName: NSViewAnimationKey
+    SwiftWrapper: none
+  - Name: NSViewAnimationEffectName
+    SwiftName: NSViewAnimationEffectName
+    SwiftWrapper: none
+  - Name: NSDefinitionOptionKey
+    SwiftName: NSDefinitionOptionKey
+    SwiftWrapper: none
+  - Name: NSDefinitionPresentationType
+    SwiftName: NSDefinitionPresentationType
     SwiftWrapper: none
   - Name: NSWorkspaceDesktopImageOptionKey
     SwiftName: NSWorkspaceDesktopImageOptionKey
     SwiftWrapper: none
+  - Name: NSAttributedStringDocumentAttributeKey
+    SwiftName: NSAttributedStringDocumentAttributeKey
+    SwiftWrapper: none
+  - Name: NSAttributedStringDocumentType
+    SwiftName: NSAttributedStringDocumentType
+    SwiftWrapper: none
+  - Name: NSTextLayoutSectionKey
+    SwiftName: NSTextLayoutSectionKey
+    SwiftWrapper: none
+  - Name: NSTextEffectStyle
+    SwiftName: NSTextEffectStyle
+    SwiftWrapper: none
+  - Name: NSTextTabOptionKey
+    SwiftName: NSTextTabOptionKey
+    SwiftWrapper: none
+  - Name: NSAttributedStringDocumentReadingOptionKey
+    SwiftName: NSAttributedStringDocumentReadingOptionKey
+    SwiftWrapper: none
+  - Name: NSPasteboardType
+    SwiftName: NSPasteboardType
+    SwiftWrapper: none
   - Name: NSFontCollectionUserInfoKey
     SwiftName: NSFontCollectionUserInfoKey
     SwiftWrapper: none
@@ -1512,27 +1530,13 @@
     SwiftWrapper: none
   - Name: NSCellStateValue
     SwiftName: NSCellStateValue
-  - Name: NSAttributedStringDocumentAttributeKey
-    SwiftName: NSAttributedStringDocumentAttributeKey
-    SwiftWrapper: none
-  - Name: NSAttributedStringDocumentReadingOptionKey
-    SwiftName: NSAttributedStringDocumentReadingOptionKey
-    SwiftWrapper: none
-  - Name: NSAttributedStringDocumentType
-    SwiftName: NSAttributedStringDocumentType
-    SwiftWrapper: none
-  - Name: NSTextEffectStyle
-    SwiftName: NSTextEffectStyle
-    SwiftWrapper: none
-  - Name: NSTextLayoutSectionKey
-    SwiftName: NSTextLayoutSectionKey
-    SwiftWrapper: none
-  - Name: NSTextTabOptionKey
-    SwiftName: NSTextTabOptionKey
-    SwiftWrapper: none
   - Name: NSTextStorageEditedOptions
     Availability: available
   Enumerators:
+  - Name: NSProgressIndicatorStyleBar
+    SwiftName: barStyle
+  - Name: NSProgressIndicatorStyleSpinning
+    SwiftName: spinningStyle
   - Name: NSTIFFCompressionCCITTFAX3
     SwiftName: CCITTFAX3
   - Name: NSTIFFCompressionCCITTFAX4
@@ -1555,32 +1559,30 @@
     SwiftName: PNG
   - Name: NSBitmapImageFileTypeJPEG2000
     SwiftName: JPEG2000
-  - Name: NSProgressIndicatorStyleBar
-    SwiftName: barStyle
-  - Name: NSProgressIndicatorStyleSpinning
-    SwiftName: spinningStyle
-  - Name: NSUpdateWindowsRunLoopOrdering
-    SwiftName: NSUpdateWindowsRunLoopOrdering
-  - Name: NSDisplayWindowRunLoopOrdering
-    SwiftName: NSDisplayWindowRunLoopOrdering
-  - Name: NSResetCursorRectsRunLoopOrdering
-    SwiftName: NSResetCursorRectsRunLoopOrdering
-  - Name: NSViewNotSizable
-    SwiftName: viewNotSizable
-  - Name: NSViewMinXMargin
-    SwiftName: viewMinXMargin
-  - Name: NSViewWidthSizable
-    SwiftName: viewWidthSizable
-  - Name: NSViewMaxXMargin
-    SwiftName: viewMaxXMargin
-  - Name: NSViewMinYMargin
-    SwiftName: viewMinYMargin
-  - Name: NSViewHeightSizable
-    SwiftName: viewHeightSizable
-  - Name: NSViewMaxYMargin
-    SwiftName: viewMaxYMargin
-  - Name: NSTextReadInapplicableDocumentTypeError
-    SwiftPrivate: false
+  - Name: NSSpellingStateSpellingFlag
+    SwiftName: NSSpellingStateSpellingFlag
+  - Name: NSSpellingStateGrammarFlag
+    SwiftName: NSSpellingStateSpellingFlag
+  - Name: NSFontDescriptorTraitItalic
+    SwiftName: NSFontDescriptorTraitItalic
+  - Name: NSFontDescriptorTraitBold
+    SwiftName: NSFontDescriptorTraitBold
+  - Name: NSFontDescriptorTraitExpanded
+    SwiftName: NSFontDescriptorTraitExpanded
+  - Name: NSFontDescriptorTraitCondensed
+    SwiftName: NSFontDescriptorTraitCondensed
+  - Name: NSFontDescriptorTraitMonoSpace
+    SwiftName: NSFontDescriptorTraitMonoSpace
+  - Name: NSFontDescriptorTraitVertical
+    SwiftName: NSFontDescriptorTraitVertical
+  - Name: NSFontDescriptorTraitUIOptimized
+    SwiftName: NSFontDescriptorTraitUIOptimized
+  - Name: NSFontDescriptorTraitTightLeading
+    SwiftName: NSFontDescriptorTraitTightLeading
+  - Name: NSFontDescriptorTraitLooseLeading
+    SwiftName: NSFontDescriptorTraitLooseLeading
+  - Name: NSTextReadInapplicableDocumentTypeError
+    SwiftPrivate: false
   - Name: NSTextWriteInapplicableDocumentTypeError
     SwiftPrivate: false
   - Name: NSTextReadWriteErrorMinimum
@@ -1609,28 +1611,20 @@
     SwiftPrivate: false
   - Name: NSSharingServiceErrorMaximum
     SwiftPrivate: false
-  - Name: NSSpellingStateSpellingFlag
-    SwiftName: NSSpellingStateSpellingFlag
-  - Name: NSSpellingStateGrammarFlag
-    SwiftName: NSSpellingStateSpellingFlag
-  - Name: NSFontDescriptorTraitItalic
-    SwiftName: NSFontDescriptorTraitItalic
-  - Name: NSFontDescriptorTraitBold
-    SwiftName: NSFontDescriptorTraitBold
-  - Name: NSFontDescriptorTraitExpanded
-    SwiftName: NSFontDescriptorTraitExpanded
-  - Name: NSFontDescriptorTraitCondensed
-    SwiftName: NSFontDescriptorTraitCondensed
-  - Name: NSFontDescriptorTraitMonoSpace
-    SwiftName: NSFontDescriptorTraitMonoSpace
-  - Name: NSFontDescriptorTraitVertical
-    SwiftName: NSFontDescriptorTraitVertical
-  - Name: NSFontDescriptorTraitUIOptimized
-    SwiftName: NSFontDescriptorTraitUIOptimized
-  - Name: NSFontDescriptorTraitTightLeading
-    SwiftName: NSFontDescriptorTraitTightLeading
-  - Name: NSFontDescriptorTraitLooseLeading
-    SwiftName: NSFontDescriptorTraitLooseLeading
+  - Name: NSViewNotSizable
+    SwiftName: viewNotSizable
+  - Name: NSViewMinXMargin
+    SwiftName: viewMinXMargin
+  - Name: NSViewWidthSizable
+    SwiftName: viewWidthSizable
+  - Name: NSViewMaxXMargin
+    SwiftName: viewMaxXMargin
+  - Name: NSViewMinYMargin
+    SwiftName: viewMinYMargin
+  - Name: NSViewHeightSizable
+    SwiftName: viewHeightSizable
+  - Name: NSViewMaxYMargin
+    SwiftName: viewMaxYMargin
   - Name: NSLevelIndicatorStyleRelevancy
     SwiftName: relevancyLevelIndicatorStyle
   - Name: NSLevelIndicatorStyleContinuousCapacity
@@ -1639,439 +1633,13 @@
     SwiftName: discreteCapacityLevelIndicatorStyle
   - Name: NSLevelIndicatorStyleRating
     SwiftName: ratingLevelIndicatorStyle
+  - Name: NSUpdateWindowsRunLoopOrdering
+    SwiftName: NSUpdateWindowsRunLoopOrdering
+  - Name: NSDisplayWindowRunLoopOrdering
+    SwiftName: NSDisplayWindowRunLoopOrdering
+  - Name: NSResetCursorRectsRunLoopOrdering
+    SwiftName: NSResetCursorRectsRunLoopOrdering
   Globals:
-  - Name: NSAnimationProgressMark
-    SwiftName: NSAnimationProgressMark
-  - Name: NSApplicationLaunchIsDefaultLaunchKey
-    SwiftName: NSApplicationLaunchIsDefaultLaunchKey
-  - Name: NSApplicationLaunchUserNotificationKey
-    SwiftName: NSApplicationLaunchUserNotificationKey
-  - Name: NSPopoverCloseReasonKey
-    SwiftName: NSPopoverCloseReasonKey
-  - Name: NSBackingPropertyOldScaleFactorKey
-    SwiftName: NSBackingPropertyOldScaleFactorKey
-  - Name: NSBackingPropertyOldColorSpaceKey
-    SwiftName: NSBackingPropertyOldColorSpaceKey
-  - Name: NSWorkspaceApplicationKey
-    SwiftName: NSWorkspaceApplicationKey
-  - Name: NSWorkspaceVolumeLocalizedNameKey
-    SwiftName: NSWorkspaceVolumeLocalizedNameKey
-  - Name: NSWorkspaceVolumeOldLocalizedNameKey
-    SwiftName: NSWorkspaceVolumeOldLocalizedNameKey
-  - Name: NSWorkspaceVolumeURLKey
-    SwiftName: NSWorkspaceVolumeURLKey
-  - Name: NSWorkspaceVolumeOldURLKey
-    SwiftName: NSWorkspaceVolumeOldURLKey
-  - Name: NSEventDurationForever
-    SwiftName: NSEventDurationForever
-  - Name: NSFontIdentityMatrix
-    SwiftName: NSFontIdentityMatrix
-  - Name: NSGridViewSizeForContent
-    SwiftName: NSGridViewSizeForContent
-  - Name: NSImageRepMatchesDevice
-    SwiftName: NSImageRepMatchesDevice
-  - Name: NSOutlineViewDropOnItemIndex
-    SwiftName: NSOutlineViewDropOnItemIndex
-  - Name: NSSplitViewControllerAutomaticDimension
-    SwiftName: NSSplitViewControllerAutomaticDimension
-  - Name: NSSplitViewItemUnspecifiedDimension
-    SwiftName: NSSplitViewItemUnspecifiedDimension
-  - Name: NSStackViewSpacingUseDefault
-    SwiftName: NSStackViewSpacingUseDefault
-  - Name: NSVariableStatusItemLength
-    SwiftName: NSVariableStatusItemLength
-  - Name: NSSquareStatusItemLength
-    SwiftName: NSSquareStatusItemLength
-  - Name: NSViewNoIntrinsicMetric
-    SwiftName: NSViewNoIntrinsicMetric
-  - Name: NSSearchFieldRecentsTitleMenuItemTag
-    SwiftName: NSSearchFieldRecentsTitleMenuItemTag
-  - Name: NSSearchFieldRecentsMenuItemTag
-    SwiftName: NSSearchFieldRecentsMenuItemTag
-  - Name: NSSearchFieldClearRecentsMenuItemTag
-    SwiftName: NSSearchFieldClearRecentsMenuItemTag
-  - Name: NSSearchFieldNoRecentsMenuItemTag
-    SwiftName: NSSearchFieldNoRecentsMenuItemTag
-  - Name: NSWhite
-    Availability: available
-  - Name: NSLightGray
-    Availability: available
-  - Name: NSDarkGray
-    Availability: available
-  - Name: NSBlack
-    Availability: available
-  - Name: NSPasteboardTypePDF
-    SwiftName: NSPasteboardTypePDF
-  - Name: NSPasteboardTypeTIFF
-    SwiftName: NSPasteboardTypeTIFF
-  - Name: NSPasteboardTypePNG
-    SwiftName: NSPasteboardTypePNG
-  - Name: NSPasteboardTypeRTF
-    SwiftName: NSPasteboardTypeRTF
-  - Name: NSPasteboardTypeRTFD
-    SwiftName: NSPasteboardTypeRTFD
-  - Name: NSPasteboardTypeHTML
-    SwiftName: NSPasteboardTypeHTML
-  - Name: NSStringPboardType
-    Availability: available
-  - Name: NSFilenamesPboardType
-    Availability: available
-  - Name: NSTIFFPboardType
-    Availability: available
-  - Name: NSRTFPboardType
-    Availability: available
-  - Name: NSTabularTextPboardType
-    Availability: available
-  - Name: NSFontPboardType
-    Availability: available
-  - Name: NSRulerPboardType
-    Availability: available
-  - Name: NSColorPboardType
-    Availability: available
-  - Name: NSRTFDPboardType
-    Availability: available
-  - Name: NSHTMLPboardType
-    Availability: available
-  - Name: NSURLPboardType
-    Availability: available
-  - Name: NSPDFPboardType
-    Availability: available
-  - Name: NSMultipleTextSelectionPboardType
-    Availability: available
-  - Name: NSFileContentsPboardType
-    SwiftName: NSFileContentsPboardType
-  - Name: NSPostScriptPboardType
-    SwiftName: NSPostScriptPboardType
-  - Name: NSVCardPboardType
-    SwiftName: NSVCardPboardType
-  - Name: NSInkTextPboardType
-    SwiftName: NSInkTextPboardType
-  - Name: NSFilesPromisePboardType
-    SwiftName: NSFilesPromisePboardType
-  - Name: NSPasteboardTypeFindPanelSearchOptions
-    Availability: available
-  - Name: NSSoundPboardType
-    Availability: available
-  - Name: NSFindPanelSearchOptionsPboardType
-    SwiftName: NSFindPanelSearchOptionsPboardType
-  - Name: NSViewAnimationTargetKey
-    SwiftName: NSViewAnimationTargetKey
-  - Name: NSViewAnimationStartFrameKey
-    SwiftName: NSViewAnimationStartFrameKey
-  - Name: NSViewAnimationEndFrameKey
-    SwiftName: NSViewAnimationEndFrameKey
-  - Name: NSViewAnimationEffectKey
-    SwiftName: NSViewAnimationEffectKey
-  - Name: NSViewAnimationFadeInEffect
-    SwiftName: NSViewAnimationFadeInEffect
-  - Name: NSViewAnimationFadeOutEffect
-    SwiftName: NSViewAnimationFadeOutEffect
-  - Name: NSAccessibilityUnknownRole
-    SwiftName: NSAccessibilityUnknownRole
-  - Name: NSAccessibilityButtonRole
-    SwiftName: NSAccessibilityButtonRole
-  - Name: NSAccessibilityRadioButtonRole
-    SwiftName: NSAccessibilityRadioButtonRole
-  - Name: NSAccessibilityCheckBoxRole
-    SwiftName: NSAccessibilityCheckBoxRole
-  - Name: NSAccessibilitySliderRole
-    SwiftName: NSAccessibilitySliderRole
-  - Name: NSAccessibilityTabGroupRole
-    SwiftName: NSAccessibilityTabGroupRole
-  - Name: NSAccessibilityTextFieldRole
-    SwiftName: NSAccessibilityTextFieldRole
-  - Name: NSAccessibilityStaticTextRole
-    SwiftName: NSAccessibilityStaticTextRole
-  - Name: NSAccessibilityTextAreaRole
-    SwiftName: NSAccessibilityTextAreaRole
-  - Name: NSAccessibilityScrollAreaRole
-    SwiftName: NSAccessibilityScrollAreaRole
-  - Name: NSAccessibilityPopUpButtonRole
-    SwiftName: NSAccessibilityPopUpButtonRole
-  - Name: NSAccessibilityMenuButtonRole
-    SwiftName: NSAccessibilityMenuButtonRole
-  - Name: NSAccessibilityTableRole
-    SwiftName: NSAccessibilityTableRole
-  - Name: NSAccessibilityApplicationRole
-    SwiftName: NSAccessibilityApplicationRole
-  - Name: NSAccessibilityGroupRole
-    SwiftName: NSAccessibilityGroupRole
-  - Name: NSAccessibilityRadioGroupRole
-    SwiftName: NSAccessibilityRadioGroupRole
-  - Name: NSAccessibilityListRole
-    SwiftName: NSAccessibilityListRole
-  - Name: NSAccessibilityScrollBarRole
-    SwiftName: NSAccessibilityScrollBarRole
-  - Name: NSAccessibilityValueIndicatorRole
-    SwiftName: NSAccessibilityValueIndicatorRole
-  - Name: NSAccessibilityImageRole
-    SwiftName: NSAccessibilityImageRole
-  - Name: NSAccessibilityMenuBarRole
-    SwiftName: NSAccessibilityMenuBarRole
-  - Name: NSAccessibilityMenuBarItemRole
-    SwiftName: NSAccessibilityMenuBarItemRole
-  - Name: NSAccessibilityMenuRole
-    SwiftName: NSAccessibilityMenuRole
-  - Name: NSAccessibilityMenuItemRole
-    SwiftName: NSAccessibilityMenuItemRole
-  - Name: NSAccessibilityColumnRole
-    SwiftName: NSAccessibilityColumnRole
-  - Name: NSAccessibilityRowRole
-    SwiftName: NSAccessibilityRowRole
-  - Name: NSAccessibilityToolbarRole
-    SwiftName: NSAccessibilityToolbarRole
-  - Name: NSAccessibilityBusyIndicatorRole
-    SwiftName: NSAccessibilityBusyIndicatorRole
-  - Name: NSAccessibilityProgressIndicatorRole
-    SwiftName: NSAccessibilityProgressIndicatorRole
-  - Name: NSAccessibilityWindowRole
-    SwiftName: NSAccessibilityWindowRole
-  - Name: NSAccessibilityDrawerRole
-    SwiftName: NSAccessibilityDrawerRole
-  - Name: NSAccessibilitySystemWideRole
-    SwiftName: NSAccessibilitySystemWideRole
-  - Name: NSAccessibilityOutlineRole
-    SwiftName: NSAccessibilityOutlineRole
-  - Name: NSAccessibilityIncrementorRole
-    SwiftName: NSAccessibilityIncrementorRole
-  - Name: NSAccessibilityBrowserRole
-    SwiftName: NSAccessibilityBrowserRole
-  - Name: NSAccessibilityComboBoxRole
-    SwiftName: NSAccessibilityComboBoxRole
-  - Name: NSAccessibilitySplitGroupRole
-    SwiftName: NSAccessibilitySplitGroupRole
-  - Name: NSAccessibilitySplitterRole
-    SwiftName: NSAccessibilitySplitterRole
-  - Name: NSAccessibilityColorWellRole
-    SwiftName: NSAccessibilityColorWellRole
-  - Name: NSAccessibilityGrowAreaRole
-    SwiftName: NSAccessibilityGrowAreaRole
-  - Name: NSAccessibilitySheetRole
-    SwiftName: NSAccessibilitySheetRole
-  - Name: NSAccessibilityHelpTagRole
-    SwiftName: NSAccessibilityHelpTagRole
-  - Name: NSAccessibilityMatteRole
-    SwiftName: NSAccessibilityMatteRole
-  - Name: NSAccessibilityRulerRole
-    SwiftName: NSAccessibilityRulerRole
-  - Name: NSAccessibilityRulerMarkerRole
-    SwiftName: NSAccessibilityRulerMarkerRole
-  - Name: NSAccessibilityLinkRole
-    SwiftName: NSAccessibilityLinkRole
-  - Name: NSAccessibilityDisclosureTriangleRole
-    SwiftName: NSAccessibilityDisclosureTriangleRole
-  - Name: NSAccessibilityGridRole
-    SwiftName: NSAccessibilityGridRole
-  - Name: NSAccessibilityRelevanceIndicatorRole
-    SwiftName: NSAccessibilityRelevanceIndicatorRole
-  - Name: NSAccessibilityLevelIndicatorRole
-    SwiftName: NSAccessibilityLevelIndicatorRole
-  - Name: NSAccessibilityCellRole
-    SwiftName: NSAccessibilityCellRole
-  - Name: NSAccessibilityPopoverRole
-    SwiftName: NSAccessibilityPopoverRole
-  - Name: NSAccessibilityLayoutAreaRole
-    SwiftName: NSAccessibilityLayoutAreaRole
-  - Name: NSAccessibilityLayoutItemRole
-    SwiftName: NSAccessibilityLayoutItemRole
-  - Name: NSAccessibilityHandleRole
-    SwiftName: NSAccessibilityHandleRole
-  - Name: NSAccessibilityUnknownSubrole
-    SwiftName: NSAccessibilityUnknownSubrole
-  - Name: NSAccessibilityCloseButtonSubrole
-    SwiftName: NSAccessibilityCloseButtonSubrole
-  - Name: NSAccessibilityZoomButtonSubrole
-    SwiftName: NSAccessibilityZoomButtonSubrole
-  - Name: NSAccessibilityMinimizeButtonSubrole
-    SwiftName: NSAccessibilityMinimizeButtonSubrole
-  - Name: NSAccessibilityToolbarButtonSubrole
-    SwiftName: NSAccessibilityToolbarButtonSubrole
-  - Name: NSAccessibilityTableRowSubrole
-    SwiftName: NSAccessibilityTableRowSubrole
-  - Name: NSAccessibilityOutlineRowSubrole
-    SwiftName: NSAccessibilityOutlineRowSubrole
-  - Name: NSAccessibilitySecureTextFieldSubrole
-    SwiftName: NSAccessibilitySecureTextFieldSubrole
-  - Name: NSAccessibilityStandardWindowSubrole
-    SwiftName: NSAccessibilityStandardWindowSubrole
-  - Name: NSAccessibilityDialogSubrole
-    SwiftName: NSAccessibilityDialogSubrole
-  - Name: NSAccessibilitySystemDialogSubrole
-    SwiftName: NSAccessibilitySystemDialogSubrole
-  - Name: NSAccessibilityFloatingWindowSubrole
-    SwiftName: NSAccessibilityFloatingWindowSubrole
-  - Name: NSAccessibilitySystemFloatingWindowSubrole
-    SwiftName: NSAccessibilitySystemFloatingWindowSubrole
-  - Name: NSAccessibilityIncrementArrowSubrole
-    SwiftName: NSAccessibilityIncrementArrowSubrole
-  - Name: NSAccessibilityDecrementArrowSubrole
-    SwiftName: NSAccessibilityDecrementArrowSubrole
-  - Name: NSAccessibilityIncrementPageSubrole
-    SwiftName: NSAccessibilityIncrementPageSubrole
-  - Name: NSAccessibilityDecrementPageSubrole
-    SwiftName: NSAccessibilityDecrementPageSubrole
-  - Name: NSAccessibilitySearchFieldSubrole
-    SwiftName: NSAccessibilitySearchFieldSubrole
-  - Name: NSAccessibilityTextAttachmentSubrole
-    SwiftName: NSAccessibilityTextAttachmentSubrole
-  - Name: NSAccessibilityTextLinkSubrole
-    SwiftName: NSAccessibilityTextLinkSubrole
-  - Name: NSAccessibilityTimelineSubrole
-    SwiftName: NSAccessibilityTimelineSubrole
-  - Name: NSAccessibilitySortButtonSubrole
-    SwiftName: NSAccessibilitySortButtonSubrole
-  - Name: NSAccessibilityRatingIndicatorSubrole
-    SwiftName: NSAccessibilityRatingIndicatorSubrole
-  - Name: NSAccessibilityContentListSubrole
-    SwiftName: NSAccessibilityContentListSubrole
-  - Name: NSAccessibilityDefinitionListSubrole
-    SwiftName: NSAccessibilityDefinitionListSubrole
-  - Name: NSAccessibilityFullScreenButtonSubrole
-    SwiftName: NSAccessibilityFullScreenButtonSubrole
-  - Name: NSAccessibilityToggleSubrole
-    SwiftName: NSAccessibilityToggleSubrole
-  - Name: NSAccessibilitySwitchSubrole
-    SwiftName: NSAccessibilitySwitchSubrole
-  - Name: NSAccessibilityDescriptionListSubrole
-    SwiftName: NSAccessibilityDescriptionListSubrole
-  - Name: NSDraggingImageComponentIconKey
-    SwiftName: NSDraggingImageComponentIconKey
-  - Name: NSDraggingImageComponentLabelKey
-    SwiftName: NSDraggingImageComponentLabelKey
-  - Name: NSGraphicsContextDestinationAttributeName
-    SwiftName: NSGraphicsContextDestinationAttributeName
-  - Name: NSGraphicsContextRepresentationFormatAttributeName
-    SwiftName: NSGraphicsContextRepresentationFormatAttributeName
-  - Name: NSGraphicsContextPSFormat
-    SwiftName: NSGraphicsContextPSFormat
-  - Name: NSGraphicsContextPDFFormat
-    SwiftName: NSGraphicsContextPDFFormat
-  - Name: NSCalibratedWhiteColorSpace
-    SwiftName: NSCalibratedWhiteColorSpace
-  - Name: NSCalibratedRGBColorSpace
-    SwiftName: NSCalibratedRGBColorSpace
-  - Name: NSDeviceWhiteColorSpace
-    SwiftName: NSDeviceWhiteColorSpace
-  - Name: NSDeviceRGBColorSpace
-    SwiftName: NSDeviceRGBColorSpace
-  - Name: NSDeviceCMYKColorSpace
-    SwiftName: NSDeviceCMYKColorSpace
-  - Name: NSNamedColorSpace
-    SwiftName: NSNamedColorSpace
-  - Name: NSPatternColorSpace
-    SwiftName: NSPatternColorSpace
-  - Name: NSCustomColorSpace
-    SwiftName: NSCustomColorSpace
-  - Name: NSCalibratedBlackColorSpace
-    SwiftName: NSCalibratedBlackColorSpace
-  - Name: NSDeviceBlackColorSpace
-    SwiftName: NSDeviceBlackColorSpace
-  - Name: NSAccessibilityMainWindowChangedNotification
-    SwiftName: NSAccessibilityMainWindowChangedNotification
-  - Name: NSAccessibilityFocusedWindowChangedNotification
-    SwiftName: NSAccessibilityFocusedWindowChangedNotification
-  - Name: NSAccessibilityFocusedUIElementChangedNotification
-    SwiftName: NSAccessibilityFocusedUIElementChangedNotification
-  - Name: NSAccessibilityApplicationActivatedNotification
-    SwiftName: NSAccessibilityApplicationActivatedNotification
-  - Name: NSAccessibilityApplicationDeactivatedNotification
-    SwiftName: NSAccessibilityApplicationDeactivatedNotification
-  - Name: NSAccessibilityApplicationHiddenNotification
-    SwiftName: NSAccessibilityApplicationHiddenNotification
-  - Name: NSAccessibilityApplicationShownNotification
-    SwiftName: NSAccessibilityApplicationShownNotification
-  - Name: NSAccessibilityWindowCreatedNotification
-    SwiftName: NSAccessibilityWindowCreatedNotification
-  - Name: NSAccessibilityWindowMovedNotification
-    SwiftName: NSAccessibilityWindowMovedNotification
-  - Name: NSAccessibilityWindowResizedNotification
-    SwiftName: NSAccessibilityWindowResizedNotification
-  - Name: NSAccessibilityWindowMiniaturizedNotification
-    SwiftName: NSAccessibilityWindowMiniaturizedNotification
-  - Name: NSAccessibilityWindowDeminiaturizedNotification
-    SwiftName: NSAccessibilityWindowDeminiaturizedNotification
-  - Name: NSAccessibilityDrawerCreatedNotification
-    SwiftName: NSAccessibilityDrawerCreatedNotification
-  - Name: NSAccessibilitySheetCreatedNotification
-    SwiftName: NSAccessibilitySheetCreatedNotification
-  - Name: NSAccessibilityUIElementDestroyedNotification
-    SwiftName: NSAccessibilityUIElementDestroyedNotification
-  - Name: NSAccessibilityValueChangedNotification
-    SwiftName: NSAccessibilityValueChangedNotification
-  - Name: NSAccessibilityTitleChangedNotification
-    SwiftName: NSAccessibilityTitleChangedNotification
-  - Name: NSAccessibilityResizedNotification
-    SwiftName: NSAccessibilityResizedNotification
-  - Name: NSAccessibilityMovedNotification
-    SwiftName: NSAccessibilityMovedNotification
-  - Name: NSAccessibilityCreatedNotification
-    SwiftName: NSAccessibilityCreatedNotification
-  - Name: NSAccessibilityLayoutChangedNotification
-    SwiftName: NSAccessibilityLayoutChangedNotification
-  - Name: NSAccessibilityHelpTagCreatedNotification
-    SwiftName: NSAccessibilityHelpTagCreatedNotification
-  - Name: NSAccessibilitySelectedTextChangedNotification
-    SwiftName: NSAccessibilitySelectedTextChangedNotification
-  - Name: NSAccessibilityRowCountChangedNotification
-    SwiftName: NSAccessibilityRowCountChangedNotification
-  - Name: NSAccessibilitySelectedChildrenChangedNotification
-    SwiftName: NSAccessibilitySelectedChildrenChangedNotification
-  - Name: NSAccessibilitySelectedRowsChangedNotification
-    SwiftName: NSAccessibilitySelectedRowsChangedNotification
-  - Name: NSAccessibilitySelectedColumnsChangedNotification
-    SwiftName: NSAccessibilitySelectedColumnsChangedNotification
-  - Name: NSAccessibilityRowExpandedNotification
-    SwiftName: NSAccessibilityRowExpandedNotification
-  - Name: NSAccessibilityRowCollapsedNotification
-    SwiftName: NSAccessibilityRowCollapsedNotification
-  - Name: NSAccessibilitySelectedCellsChangedNotification
-    SwiftName: NSAccessibilitySelectedCellsChangedNotification
-  - Name: NSAccessibilityUnitsChangedNotification
-    SwiftName: NSAccessibilityUnitsChangedNotification
-  - Name: NSAccessibilitySelectedChildrenMovedNotification
-    SwiftName: NSAccessibilitySelectedChildrenMovedNotification
-  - Name: NSAccessibilityAnnouncementRequestedNotification
-    SwiftName: NSAccessibilityAnnouncementRequestedNotification
-  - Name: NSTextCheckingOrthographyKey
-    SwiftName: NSTextCheckingOrthographyKey
-  - Name: NSTextCheckingQuotesKey
-    SwiftName: NSTextCheckingQuotesKey
-  - Name: NSTextCheckingReplacementsKey
-    SwiftName: NSTextCheckingReplacementsKey
-  - Name: NSTextCheckingReferenceDateKey
-    SwiftName: NSTextCheckingReferenceDateKey
-  - Name: NSTextCheckingReferenceTimeZoneKey
-    SwiftName: NSTextCheckingReferenceTimeZoneKey
-  - Name: NSTextCheckingDocumentURLKey
-    SwiftName: NSTextCheckingDocumentURLKey
-  - Name: NSTextCheckingDocumentTitleKey
-    SwiftName: NSTextCheckingDocumentTitleKey
-  - Name: NSTextCheckingDocumentAuthorKey
-    SwiftName: NSTextCheckingDocumentAuthorKey
-  - Name: NSTextCheckingRegularExpressionsKey
-    SwiftName: NSTextCheckingRegularExpressionsKey
-  - Name: NSTextCheckingSelectedRangeKey
-    SwiftName: NSTextCheckingSelectedRangeKey
-  - Name: NSPasteboardURLReadingFileURLsOnlyKey
-    SwiftName: NSPasteboardURLReadingFileURLsOnlyKey
-  - Name: NSPasteboardURLReadingContentsConformToTypesKey
-    SwiftName: NSPasteboardURLReadingContentsConformToTypesKey
-  - Name: NSPrintSpoolJob
-    SwiftName: NSPrintSpoolJob
-  - Name: NSPrintPreviewJob
-    SwiftName: NSPrintPreviewJob
-  - Name: NSPrintSaveJob
-    SwiftName: NSPrintSaveJob
-  - Name: NSPrintCancelJob
-    SwiftName: NSPrintCancelJob
-  - Name: NSDefinitionPresentationTypeKey
-    SwiftName: NSDefinitionPresentationTypeKey
-  - Name: NSTableViewRowViewKey
-    SwiftName: NSTableViewRowViewKey
-  - Name: NSOutlineViewDisclosureButtonKey
-    SwiftName: NSOutlineViewDisclosureButtonKey
-  - Name: NSOutlineViewShowHideButtonKey
-    SwiftName: NSOutlineViewShowHideButtonKey
   - Name: NSAccessibilityPressAction
     SwiftName: NSAccessibilityPressAction
   - Name: NSAccessibilityIncrementAction
@@ -2094,250 +1662,6 @@
     SwiftName: NSAccessibilityShowAlternateUIAction
   - Name: NSAccessibilityShowDefaultUIAction
     SwiftName: NSAccessibilityShowDefaultUIAction
-  - Name: NSImageCompressionMethod
-    SwiftName: NSImageCompressionMethod
-  - Name: NSImageCompressionFactor
-    SwiftName: NSImageCompressionFactor
-  - Name: NSImageDitherTransparency
-    SwiftName: NSImageDitherTransparency
-  - Name: NSImageRGBColorTable
-    SwiftName: NSImageRGBColorTable
-  - Name: NSImageInterlaced
-    SwiftName: NSImageInterlaced
-  - Name: NSImageColorSyncProfileData
-    SwiftName: NSImageColorSyncProfileData
-  - Name: NSImageFrameCount
-    SwiftName: NSImageFrameCount
-  - Name: NSImageCurrentFrame
-    SwiftName: NSImageCurrentFrame
-  - Name: NSImageCurrentFrameDuration
-    SwiftName: NSImageCurrentFrameDuration
-  - Name: NSImageLoopCount
-    SwiftName: NSImageLoopCount
-  - Name: NSImageGamma
-    SwiftName: NSImageGamma
-  - Name: NSImageProgressive
-    SwiftName: NSImageProgressive
-  - Name: NSImageEXIFData
-    SwiftName: NSImageEXIFData
-  - Name: NSImageFallbackBackgroundColor
-    SwiftName: NSImageFallbackBackgroundColor
-  - Name: NSObservedObjectKey
-    SwiftName: NSObservedObjectKey
-  - Name: NSObservedKeyPathKey
-    SwiftName: NSObservedKeyPathKey
-  - Name: NSOptionsKey
-    SwiftName: NSOptionsKey
-  - Name: NSAlignmentBinding
-    SwiftName: NSAlignmentBinding
-  - Name: NSAlternateImageBinding
-    SwiftName: NSAlternateImageBinding
-  - Name: NSAlternateTitleBinding
-    SwiftName: NSAlternateTitleBinding
-  - Name: NSAnimateBinding
-    SwiftName: NSAnimateBinding
-  - Name: NSAnimationDelayBinding
-    SwiftName: NSAnimationDelayBinding
-  - Name: NSArgumentBinding
-    SwiftName: NSArgumentBinding
-  - Name: NSAttributedStringBinding
-    SwiftName: NSAttributedStringBinding
-  - Name: NSContentArrayBinding
-    SwiftName: NSContentArrayBinding
-  - Name: NSContentArrayForMultipleSelectionBinding
-    SwiftName: NSContentArrayForMultipleSelectionBinding
-  - Name: NSContentBinding
-    SwiftName: NSContentBinding
-  - Name: NSContentDictionaryBinding
-    SwiftName: NSContentDictionaryBinding
-  - Name: NSContentHeightBinding
-    SwiftName: NSContentHeightBinding
-  - Name: NSContentObjectBinding
-    SwiftName: NSContentObjectBinding
-  - Name: NSContentObjectsBinding
-    SwiftName: NSContentObjectsBinding
-  - Name: NSContentSetBinding
-    SwiftName: NSContentSetBinding
-  - Name: NSContentValuesBinding
-    SwiftName: NSContentValuesBinding
-  - Name: NSContentWidthBinding
-    SwiftName: NSContentWidthBinding
-  - Name: NSCriticalValueBinding
-    SwiftName: NSCriticalValueBinding
-  - Name: NSDataBinding
-    SwiftName: NSDataBinding
-  - Name: NSDisplayPatternTitleBinding
-    SwiftName: NSDisplayPatternTitleBinding
-  - Name: NSDisplayPatternValueBinding
-    SwiftName: NSDisplayPatternValueBinding
-  - Name: NSDocumentEditedBinding
-    SwiftName: NSDocumentEditedBinding
-  - Name: NSDoubleClickArgumentBinding
-    SwiftName: NSDoubleClickArgumentBinding
-  - Name: NSDoubleClickTargetBinding
-    SwiftName: NSDoubleClickTargetBinding
-  - Name: NSEditableBinding
-    SwiftName: NSEditableBinding
-  - Name: NSEnabledBinding
-    SwiftName: NSEnabledBinding
-  - Name: NSExcludedKeysBinding
-    SwiftName: NSExcludedKeysBinding
-  - Name: NSFilterPredicateBinding
-    SwiftName: NSFilterPredicateBinding
-  - Name: NSFontBinding
-    SwiftName: NSFontBinding
-  - Name: NSFontBoldBinding
-    SwiftName: NSFontBoldBinding
-  - Name: NSFontFamilyNameBinding
-    SwiftName: NSFontFamilyNameBinding
-  - Name: NSFontItalicBinding
-    SwiftName: NSFontItalicBinding
-  - Name: NSFontNameBinding
-    SwiftName: NSFontNameBinding
-  - Name: NSFontSizeBinding
-    SwiftName: NSFontSizeBinding
-  - Name: NSHeaderTitleBinding
-    SwiftName: NSHeaderTitleBinding
-  - Name: NSHiddenBinding
-    SwiftName: NSHiddenBinding
-  - Name: NSImageBinding
-    SwiftName: NSImageBinding
-  - Name: NSIncludedKeysBinding
-    SwiftName: NSIncludedKeysBinding
-  - Name: NSInitialKeyBinding
-    SwiftName: NSInitialKeyBinding
-  - Name: NSInitialValueBinding
-    SwiftName: NSInitialValueBinding
-  - Name: NSIsIndeterminateBinding
-    SwiftName: NSIsIndeterminateBinding
-  - Name: NSLabelBinding
-    SwiftName: NSLabelBinding
-  - Name: NSLocalizedKeyDictionaryBinding
-    SwiftName: NSLocalizedKeyDictionaryBinding
-  - Name: NSManagedObjectContextBinding
-    SwiftName: NSManagedObjectContextBinding
-  - Name: NSMaximumRecentsBinding
-    SwiftName: NSMaximumRecentsBinding
-  - Name: NSMaxValueBinding
-    SwiftName: NSMaxValueBinding
-  - Name: NSMaxWidthBinding
-    SwiftName: NSMaxWidthBinding
-  - Name: NSMinValueBinding
-    SwiftName: NSMinValueBinding
-  - Name: NSMinWidthBinding
-    SwiftName: NSMinWidthBinding
-  - Name: NSMixedStateImageBinding
-    SwiftName: NSMixedStateImageBinding
-  - Name: NSOffStateImageBinding
-    SwiftName: NSOffStateImageBinding
-  - Name: NSOnStateImageBinding
-    SwiftName: NSOnStateImageBinding
-  - Name: NSPositioningRectBinding
-    SwiftName: NSPositioningRectBinding
-  - Name: NSPredicateBinding
-    SwiftName: NSPredicateBinding
-  - Name: NSRecentSearchesBinding
-    SwiftName: NSRecentSearchesBinding
-  - Name: NSRepresentedFilenameBinding
-    SwiftName: NSRepresentedFilenameBinding
-  - Name: NSRowHeightBinding
-    SwiftName: NSRowHeightBinding
-  - Name: NSSelectedIdentifierBinding
-    SwiftName: NSSelectedIdentifierBinding
-  - Name: NSSelectedIndexBinding
-    SwiftName: NSSelectedIndexBinding
-  - Name: NSSelectedLabelBinding
-    SwiftName: NSSelectedLabelBinding
-  - Name: NSSelectedObjectBinding
-    SwiftName: NSSelectedObjectBinding
-  - Name: NSSelectedObjectsBinding
-    SwiftName: NSSelectedObjectsBinding
-  - Name: NSSelectedTagBinding
-    SwiftName: NSSelectedTagBinding
-  - Name: NSSelectedValueBinding
-    SwiftName: NSSelectedValueBinding
-  - Name: NSSelectedValuesBinding
-    SwiftName: NSSelectedValuesBinding
-  - Name: NSSelectionIndexesBinding
-    SwiftName: NSSelectionIndexesBinding
-  - Name: NSSelectionIndexPathsBinding
-    SwiftName: NSSelectionIndexPathsBinding
-  - Name: NSSortDescriptorsBinding
-    SwiftName: NSSortDescriptorsBinding
-  - Name: NSTargetBinding
-    SwiftName: NSTargetBinding
-  - Name: NSTextColorBinding
-    SwiftName: NSTextColorBinding
-  - Name: NSTitleBinding
-    SwiftName: NSTitleBinding
-  - Name: NSToolTipBinding
-    SwiftName: NSToolTipBinding
-  - Name: NSTransparentBinding
-    SwiftName: NSTransparentBinding
-  - Name: NSValueBinding
-    SwiftName: NSValueBinding
-  - Name: NSValuePathBinding
-    SwiftName: NSValuePathBinding
-  - Name: NSValueURLBinding
-    SwiftName: NSValueURLBinding
-  - Name: NSVisibleBinding
-    SwiftName: NSVisibleBinding
-  - Name: NSWarningValueBinding
-    SwiftName: NSWarningValueBinding
-  - Name: NSWidthBinding
-    SwiftName: NSWidthBinding
-  - Name: NSAllowsEditingMultipleValuesSelectionBindingOption
-    SwiftName: NSAllowsEditingMultipleValuesSelectionBindingOption
-  - Name: NSAllowsNullArgumentBindingOption
-    SwiftName: NSAllowsNullArgumentBindingOption
-  - Name: NSAlwaysPresentsApplicationModalAlertsBindingOption
-    SwiftName: NSAlwaysPresentsApplicationModalAlertsBindingOption
-  - Name: NSConditionallySetsEditableBindingOption
-    SwiftName: NSConditionallySetsEditableBindingOption
-  - Name: NSConditionallySetsEnabledBindingOption
-    SwiftName: NSConditionallySetsEnabledBindingOption
-  - Name: NSConditionallySetsHiddenBindingOption
-    SwiftName: NSConditionallySetsHiddenBindingOption
-  - Name: NSContinuouslyUpdatesValueBindingOption
-    SwiftName: NSContinuouslyUpdatesValueBindingOption
-  - Name: NSCreatesSortDescriptorBindingOption
-    SwiftName: NSCreatesSortDescriptorBindingOption
-  - Name: NSDeletesObjectsOnRemoveBindingsOption
-    SwiftName: NSDeletesObjectsOnRemoveBindingsOption
-  - Name: NSDisplayNameBindingOption
-    SwiftName: NSDisplayNameBindingOption
-  - Name: NSDisplayPatternBindingOption
-    SwiftName: NSDisplayPatternBindingOption
-  - Name: NSContentPlacementTagBindingOption
-    SwiftName: NSContentPlacementTagBindingOption
-  - Name: NSHandlesContentAsCompoundValueBindingOption
-    SwiftName: NSHandlesContentAsCompoundValueBindingOption
-  - Name: NSInsertsNullPlaceholderBindingOption
-    SwiftName: NSInsertsNullPlaceholderBindingOption
-  - Name: NSInvokesSeparatelyWithArrayObjectsBindingOption
-    SwiftName: NSInvokesSeparatelyWithArrayObjectsBindingOption
-  - Name: NSMultipleValuesPlaceholderBindingOption
-    SwiftName: NSMultipleValuesPlaceholderBindingOption
-  - Name: NSNoSelectionPlaceholderBindingOption
-    SwiftName: NSNoSelectionPlaceholderBindingOption
-  - Name: NSNotApplicablePlaceholderBindingOption
-    SwiftName: NSNotApplicablePlaceholderBindingOption
-  - Name: NSNullPlaceholderBindingOption
-    SwiftName: NSNullPlaceholderBindingOption
-  - Name: NSRaisesForNotApplicableKeysBindingOption
-    SwiftName: NSRaisesForNotApplicableKeysBindingOption
-  - Name: NSPredicateFormatBindingOption
-    SwiftName: NSPredicateFormatBindingOption
-  - Name: NSSelectorNameBindingOption
-    SwiftName: NSSelectorNameBindingOption
-  - Name: NSSelectsAllWhenSettingContentBindingOption
-    SwiftName: NSSelectsAllWhenSettingContentBindingOption
-  - Name: NSValidatesImmediatelyBindingOption
-    SwiftName: NSValidatesImmediatelyBindingOption
-  - Name: NSValueTransformerNameBindingOption
-    SwiftName: NSValueTransformerNameBindingOption
-  - Name: NSValueTransformerBindingOption
-    SwiftName: NSValueTransformerBindingOption
   - Name: NSAccessibilityRoleAttribute
     SwiftName: NSAccessibilityRoleAttribute
   - Name: NSAccessibilityRoleDescriptionAttribute
@@ -2692,4368 +2016,3857 @@
     SwiftName: NSAccessibilityPicasUnitValue
   - Name: NSAccessibilityUnknownUnitValue
     SwiftName: NSAccessibilityUnknownUnitValue
-  - Name: NSPrintPhotoJobStyleHint
-    SwiftName: NSPrintPhotoJobStyleHint
-  - Name: NSPrintAllPresetsJobStyleHint
-    SwiftName: NSPrintAllPresetsJobStyleHint
-  - Name: NSPrintNoPresetsJobStyleHint
-    SwiftName: NSPrintNoPresetsJobStyleHint
-  - Name: NSPrintPanelAccessorySummaryItemNameKey
-    SwiftName: NSPrintPanelAccessorySummaryItemNameKey
-  - Name: NSPrintPanelAccessorySummaryItemDescriptionKey
-    SwiftName: NSPrintPanelAccessorySummaryItemDescriptionKey
-  - Name: NSCollectionElementKindSectionHeader
-    SwiftName: NSCollectionElementKindSectionHeader
-  - Name: NSCollectionElementKindSectionFooter
-    SwiftName: NSCollectionElementKindSectionFooter
-  - Name: NSCollectionElementKindInterItemGapIndicator
-    SwiftName: NSCollectionElementKindInterItemGapIndicator
-  - Name: NSToolbarSeparatorItemIdentifier
-    SwiftName: NSToolbarSeparatorItemIdentifier
-  - Name: NSToolbarSpaceItemIdentifier
-    SwiftName: NSToolbarSpaceItemIdentifier
-  - Name: NSToolbarFlexibleSpaceItemIdentifier
-    SwiftName: NSToolbarFlexibleSpaceItemIdentifier
-  - Name: NSToolbarShowColorsItemIdentifier
-    SwiftName: NSToolbarShowColorsItemIdentifier
-  - Name: NSToolbarShowFontsItemIdentifier
-    SwiftName: NSToolbarShowFontsItemIdentifier
-  - Name: NSToolbarCustomizeToolbarItemIdentifier
-    SwiftName: NSToolbarCustomizeToolbarItemIdentifier
-  - Name: NSToolbarPrintItemIdentifier
-    SwiftName: NSToolbarPrintItemIdentifier
-  - Name: NSToolbarToggleSidebarItemIdentifier
-    SwiftName: NSToolbarToggleSidebarItemIdentifier
-  - Name: NSToolbarCloudSharingItemIdentifier
-    SwiftName: NSToolbarCloudSharingItemIdentifier
-  - Name: NSSpeechStatusProperty
-    SwiftName: NSSpeechStatusProperty
-  - Name: NSSpeechErrorsProperty
-    SwiftName: NSSpeechErrorsProperty
-  - Name: NSSpeechInputModeProperty
-    SwiftName: NSSpeechInputModeProperty
-  - Name: NSSpeechCharacterModeProperty
-    SwiftName: NSSpeechCharacterModeProperty
-  - Name: NSSpeechNumberModeProperty
-    SwiftName: NSSpeechNumberModeProperty
-  - Name: NSSpeechRateProperty
-    SwiftName: NSSpeechRateProperty
-  - Name: NSSpeechPitchBaseProperty
-    SwiftName: NSSpeechPitchBaseProperty
-  - Name: NSSpeechPitchModProperty
-    SwiftName: NSSpeechPitchModProperty
-  - Name: NSSpeechVolumeProperty
-    SwiftName: NSSpeechVolumeProperty
-  - Name: NSSpeechSynthesizerInfoProperty
-    SwiftName: NSSpeechSynthesizerInfoProperty
-  - Name: NSSpeechRecentSyncProperty
-    SwiftName: NSSpeechRecentSyncProperty
-  - Name: NSSpeechPhonemeSymbolsProperty
-    SwiftName: NSSpeechPhonemeSymbolsProperty
-  - Name: NSSpeechCurrentVoiceProperty
-    SwiftName: NSSpeechCurrentVoiceProperty
-  - Name: NSSpeechCommandDelimiterProperty
-    SwiftName: NSSpeechCommandDelimiterProperty
-  - Name: NSSpeechResetProperty
-    SwiftName: NSSpeechResetProperty
-  - Name: NSSpeechOutputToFileURLProperty
-    SwiftName: NSSpeechOutputToFileURLProperty
+  - Name: NSAccessibilityMainWindowChangedNotification
+    SwiftName: NSAccessibilityMainWindowChangedNotification
+  - Name: NSAccessibilityFocusedWindowChangedNotification
+    SwiftName: NSAccessibilityFocusedWindowChangedNotification
+  - Name: NSAccessibilityFocusedUIElementChangedNotification
+    SwiftName: NSAccessibilityFocusedUIElementChangedNotification
+  - Name: NSAccessibilityApplicationActivatedNotification
+    SwiftName: NSAccessibilityApplicationActivatedNotification
+  - Name: NSAccessibilityApplicationDeactivatedNotification
+    SwiftName: NSAccessibilityApplicationDeactivatedNotification
+  - Name: NSAccessibilityApplicationHiddenNotification
+    SwiftName: NSAccessibilityApplicationHiddenNotification
+  - Name: NSAccessibilityApplicationShownNotification
+    SwiftName: NSAccessibilityApplicationShownNotification
+  - Name: NSAccessibilityWindowCreatedNotification
+    SwiftName: NSAccessibilityWindowCreatedNotification
+  - Name: NSAccessibilityWindowMovedNotification
+    SwiftName: NSAccessibilityWindowMovedNotification
+  - Name: NSAccessibilityWindowResizedNotification
+    SwiftName: NSAccessibilityWindowResizedNotification
+  - Name: NSAccessibilityWindowMiniaturizedNotification
+    SwiftName: NSAccessibilityWindowMiniaturizedNotification
+  - Name: NSAccessibilityWindowDeminiaturizedNotification
+    SwiftName: NSAccessibilityWindowDeminiaturizedNotification
+  - Name: NSAccessibilityDrawerCreatedNotification
+    SwiftName: NSAccessibilityDrawerCreatedNotification
+  - Name: NSAccessibilitySheetCreatedNotification
+    SwiftName: NSAccessibilitySheetCreatedNotification
+  - Name: NSAccessibilityUIElementDestroyedNotification
+    SwiftName: NSAccessibilityUIElementDestroyedNotification
+  - Name: NSAccessibilityValueChangedNotification
+    SwiftName: NSAccessibilityValueChangedNotification
+  - Name: NSAccessibilityTitleChangedNotification
+    SwiftName: NSAccessibilityTitleChangedNotification
+  - Name: NSAccessibilityResizedNotification
+    SwiftName: NSAccessibilityResizedNotification
+  - Name: NSAccessibilityMovedNotification
+    SwiftName: NSAccessibilityMovedNotification
+  - Name: NSAccessibilityCreatedNotification
+    SwiftName: NSAccessibilityCreatedNotification
+  - Name: NSAccessibilityLayoutChangedNotification
+    SwiftName: NSAccessibilityLayoutChangedNotification
+  - Name: NSAccessibilityHelpTagCreatedNotification
+    SwiftName: NSAccessibilityHelpTagCreatedNotification
+  - Name: NSAccessibilitySelectedTextChangedNotification
+    SwiftName: NSAccessibilitySelectedTextChangedNotification
+  - Name: NSAccessibilityRowCountChangedNotification
+    SwiftName: NSAccessibilityRowCountChangedNotification
+  - Name: NSAccessibilitySelectedChildrenChangedNotification
+    SwiftName: NSAccessibilitySelectedChildrenChangedNotification
+  - Name: NSAccessibilitySelectedRowsChangedNotification
+    SwiftName: NSAccessibilitySelectedRowsChangedNotification
+  - Name: NSAccessibilitySelectedColumnsChangedNotification
+    SwiftName: NSAccessibilitySelectedColumnsChangedNotification
+  - Name: NSAccessibilityRowExpandedNotification
+    SwiftName: NSAccessibilityRowExpandedNotification
+  - Name: NSAccessibilityRowCollapsedNotification
+    SwiftName: NSAccessibilityRowCollapsedNotification
+  - Name: NSAccessibilitySelectedCellsChangedNotification
+    SwiftName: NSAccessibilitySelectedCellsChangedNotification
+  - Name: NSAccessibilityUnitsChangedNotification
+    SwiftName: NSAccessibilityUnitsChangedNotification
+  - Name: NSAccessibilitySelectedChildrenMovedNotification
+    SwiftName: NSAccessibilitySelectedChildrenMovedNotification
+  - Name: NSAccessibilityAnnouncementRequestedNotification
+    SwiftName: NSAccessibilityAnnouncementRequestedNotification
   - Name: NSAccessibilityUIElementsKey
     SwiftName: NSAccessibilityUIElementsKey
   - Name: NSAccessibilityPriorityKey
     SwiftName: NSAccessibilityPriorityKey
   - Name: NSAccessibilityAnnouncementKey
     SwiftName: NSAccessibilityAnnouncementKey
-  - Name: NSWorkspaceDesktopImageScalingKey
-    SwiftName: NSWorkspaceDesktopImageScalingKey
-  - Name: NSWorkspaceDesktopImageAllowClippingKey
-    SwiftName: NSWorkspaceDesktopImageAllowClippingKey
-  - Name: NSWorkspaceDesktopImageFillColorKey
-    SwiftName: NSWorkspaceDesktopImageFillColorKey
-  - Name: NSFontCollectionActionKey
-    SwiftName: NSFontCollectionActionKey
-  - Name: NSFontCollectionNameKey
-    SwiftName: NSFontCollectionNameKey
-  - Name: NSFontCollectionOldNameKey
-    SwiftName: NSFontCollectionOldNameKey
-  - Name: NSFontCollectionVisibilityKey
-    SwiftName: NSFontCollectionVisibilityKey
-  - Name: NSFontCollectionWasShown
-    SwiftName: NSFontCollectionWasShown
-  - Name: NSFontCollectionWasHidden
-    SwiftName: NSFontCollectionWasHidden
-  - Name: NSFontCollectionWasRenamed
-    SwiftName: NSFontCollectionWasRenamed
-  - Name: NSFontFamilyAttribute
-    SwiftName: NSFontFamilyAttribute
-  - Name: NSFontNameAttribute
-    SwiftName: NSFontNameAttribute
-  - Name: NSFontFaceAttribute
-    SwiftName: NSFontFaceAttribute
-  - Name: NSFontSizeAttribute
-    SwiftName: NSFontSizeAttribute
-  - Name: NSFontVisibleNameAttribute
-    SwiftName: NSFontVisibleNameAttribute
-  - Name: NSFontMatrixAttribute
-    SwiftName: NSFontMatrixAttribute
-  - Name: NSFontVariationAttribute
-    SwiftName: NSFontVariationAttribute
-  - Name: NSFontCharacterSetAttribute
-    SwiftName: NSFontCharacterSetAttribute
-  - Name: NSFontCascadeListAttribute
-    SwiftName: NSFontCascadeListAttribute
-  - Name: NSFontTraitsAttribute
-    SwiftName: NSFontTraitsAttribute
-  - Name: NSFontFixedAdvanceAttribute
-    SwiftName: NSFontFixedAdvanceAttribute
-  - Name: NSFontFeatureSettingsAttribute
-    SwiftName: NSFontFeatureSettingsAttribute
-  - Name: NSFontSymbolicTrait
-    SwiftName: NSFontSymbolicTrait
-  - Name: NSFontWeightTrait
-    SwiftName: NSFontWeightTrait
-  - Name: NSFontWidthTrait
-    SwiftName: NSFontWidthTrait
-  - Name: NSFontSlantTrait
-    SwiftName: NSFontSlantTrait
-  - Name: NSFontVariationAxisIdentifierKey
-    SwiftName: NSFontVariationAxisIdentifierKey
-  - Name: NSFontVariationAxisMinimumValueKey
-    SwiftName: NSFontVariationAxisMinimumValueKey
-  - Name: NSFontVariationAxisMaximumValueKey
-    SwiftName: NSFontVariationAxisMaximumValueKey
-  - Name: NSFontVariationAxisDefaultValueKey
-    SwiftName: NSFontVariationAxisDefaultValueKey
-  - Name: NSFontVariationAxisNameKey
-    SwiftName: NSFontVariationAxisNameKey
-  - Name: NSFontFeatureTypeIdentifierKey
-    SwiftName: NSFontFeatureTypeIdentifierKey
-  - Name: NSFontFeatureSelectorIdentifierKey
-    SwiftName: NSFontFeatureSelectorIdentifierKey
-  - Name: NSFontWeightUltraLight
-    SwiftName: NSFontWeightUltraLight
-  - Name: NSFontWeightThin
-    SwiftName: NSFontWeightThin
-  - Name: NSFontWeightLight
-    SwiftName: NSFontWeightLight
-  - Name: NSFontWeightRegular
-    SwiftName: NSFontWeightRegular
-  - Name: NSFontWeightMedium
-    SwiftName: NSFontWeightMedium
-  - Name: NSFontWeightSemibold
-    SwiftName: NSFontWeightSemibold
-  - Name: NSFontWeightBold
-    SwiftName: NSFontWeightBold
-  - Name: NSFontWeightHeavy
-    SwiftName: NSFontWeightHeavy
-  - Name: NSFontWeightBlack
-    SwiftName: NSFontWeightBlack
-  - Name: NSFontAttributeName
-    SwiftName: NSFontAttributeName
-  - Name: NSParagraphStyleAttributeName
-    SwiftName: NSParagraphStyleAttributeName
-  - Name: NSForegroundColorAttributeName
-    SwiftName: NSForegroundColorAttributeName
-  - Name: NSBackgroundColorAttributeName
-    SwiftName: NSBackgroundColorAttributeName
-  - Name: NSLigatureAttributeName
-    SwiftName: NSLigatureAttributeName
-  - Name: NSKernAttributeName
-    SwiftName: NSKernAttributeName
-  - Name: NSStrikethroughStyleAttributeName
-    SwiftName: NSStrikethroughStyleAttributeName
-  - Name: NSUnderlineStyleAttributeName
-    SwiftName: NSUnderlineStyleAttributeName
-  - Name: NSStrokeColorAttributeName
-    SwiftName: NSStrokeColorAttributeName
-  - Name: NSStrokeWidthAttributeName
-    SwiftName: NSStrokeWidthAttributeName
-  - Name: NSShadowAttributeName
-    SwiftName: NSShadowAttributeName
-  - Name: NSTextEffectAttributeName
-    SwiftName: NSTextEffectAttributeName
-  - Name: NSAttachmentAttributeName
-    SwiftName: NSAttachmentAttributeName
-  - Name: NSLinkAttributeName
-    SwiftName: NSLinkAttributeName
-  - Name: NSBaselineOffsetAttributeName
-    SwiftName: NSBaselineOffsetAttributeName
-  - Name: NSUnderlineColorAttributeName
-    SwiftName: NSUnderlineColorAttributeName
-  - Name: NSStrikethroughColorAttributeName
-    SwiftName: NSStrikethroughColorAttributeName
-  - Name: NSObliquenessAttributeName
-    SwiftName: NSObliquenessAttributeName
-  - Name: NSExpansionAttributeName
-    SwiftName: NSExpansionAttributeName
-  - Name: NSWritingDirectionAttributeName
-    SwiftName: NSWritingDirectionAttributeName
-  - Name: NSVerticalGlyphFormAttributeName
-    SwiftName: NSVerticalGlyphFormAttributeName
-  - Name: NSPlainTextDocumentType
-    SwiftName: NSPlainTextDocumentType
-  - Name: NSRTFTextDocumentType
-    SwiftName: NSRTFTextDocumentType
-  - Name: NSRTFDTextDocumentType
-    SwiftName: NSRTFDTextDocumentType
-  - Name: NSHTMLTextDocumentType
-    SwiftName: NSHTMLTextDocumentType
-  - Name: NSDocumentTypeDocumentAttribute
-    SwiftName: NSDocumentTypeDocumentAttribute
-  - Name: NSCharacterEncodingDocumentAttribute
-    SwiftName: NSCharacterEncodingDocumentAttribute
-  - Name: NSDefaultAttributesDocumentAttribute
-    SwiftName: NSDefaultAttributesDocumentAttribute
-  - Name: NSPaperSizeDocumentAttribute
-    SwiftName: NSPaperSizeDocumentAttribute
-  - Name: NSViewSizeDocumentAttribute
-    SwiftName: NSViewSizeDocumentAttribute
-  - Name: NSViewZoomDocumentAttribute
-    SwiftName: NSViewZoomDocumentAttribute
-  - Name: NSViewModeDocumentAttribute
-    SwiftName: NSViewModeDocumentAttribute
-  - Name: NSReadOnlyDocumentAttribute
-    SwiftName: NSReadOnlyDocumentAttribute
-  - Name: NSBackgroundColorDocumentAttribute
-    SwiftName: NSBackgroundColorDocumentAttribute
-  - Name: NSHyphenationFactorDocumentAttribute
-    SwiftName: NSHyphenationFactorDocumentAttribute
-  - Name: NSDefaultTabIntervalDocumentAttribute
-    SwiftName: NSDefaultTabIntervalDocumentAttribute
-  - Name: NSTextLayoutSectionsAttribute
-    SwiftName: NSTextLayoutSectionsAttribute
-  - Name: NSTabColumnTerminatorsAttributeName
-    SwiftName: NSTabColumnTerminatorsAttributeName
-  - Name: NSTextEffectLetterpressStyle
-    SwiftName: NSTextEffectLetterpressStyle
-  - Name: NSCursorAttributeName
-    SwiftName: NSCursorAttributeName
-  - Name: NSToolTipAttributeName
-    SwiftName: NSToolTipAttributeName
-  - Name: NSTextAlternativesAttributeName
-    SwiftName: NSTextAlternativesAttributeName
-  - Name: NSMarkedClauseSegmentAttributeName
-    SwiftName: NSMarkedClauseSegmentAttributeName
-  - Name: NSTextAlternativeAttributeName
-    SwiftName: NSTextAlternativeAttributeName
-  - Name: NSSpellingStateAttributeName
-    SwiftName: NSSpellingStateAttributeName
-  - Name: NSSuperscriptAttributeName
-    SwiftName: NSSuperscriptAttributeName
-  - Name: NSGlyphInfoAttributeName
-    SwiftName: NSGlyphInfoAttributeName
-  - Name: NSMacSimpleTextDocumentType
-    SwiftName: NSMacSimpleTextDocumentType
-  - Name: NSDocFormatTextDocumentType
-    SwiftName: NSDocFormatTextDocumentType
-  - Name: NSWordMLTextDocumentType
-    SwiftName: NSWordMLTextDocumentType
-  - Name: NSWebArchiveTextDocumentType
-    SwiftName: NSWebArchiveTextDocumentType
-  - Name: NSOfficeOpenXMLTextDocumentType
-    SwiftName: NSOfficeOpenXMLTextDocumentType
-  - Name: NSOpenDocumentTextDocumentType
-    SwiftName: NSOpenDocumentTextDocumentType
-  - Name: NSConvertedDocumentAttribute
-    SwiftName: NSConvertedDocumentAttribute
-  - Name: NSCocoaVersionDocumentAttribute
-    SwiftName: NSCocoaVersionDocumentAttribute
-  - Name: NSFileTypeDocumentAttribute
-    SwiftName: NSFileTypeDocumentAttribute
-  - Name: NSTitleDocumentAttribute
-    SwiftName: NSTitleDocumentAttribute
-  - Name: NSCompanyDocumentAttribute
-    SwiftName: NSCompanyDocumentAttribute
-  - Name: NSCopyrightDocumentAttribute
-    SwiftName: NSCopyrightDocumentAttribute
-  - Name: NSSubjectDocumentAttribute
-    SwiftName: NSSubjectDocumentAttribute
-  - Name: NSAuthorDocumentAttribute
-    SwiftName: NSAuthorDocumentAttribute
-  - Name: NSKeywordsDocumentAttribute
-    SwiftName: NSKeywordsDocumentAttribute
-  - Name: NSCommentDocumentAttribute
-    SwiftName: NSCommentDocumentAttribute
-  - Name: NSEditorDocumentAttribute
-    SwiftName: NSEditorDocumentAttribute
-  - Name: NSCreationTimeDocumentAttribute
-    SwiftName: NSCreationTimeDocumentAttribute
-  - Name: NSModificationTimeDocumentAttribute
-    SwiftName: NSModificationTimeDocumentAttribute
-  - Name: NSManagerDocumentAttribute
-    SwiftName: NSManagerDocumentAttribute
-  - Name: NSCategoryDocumentAttribute
-    SwiftName: NSCategoryDocumentAttribute
-  - Name: NSLeftMarginDocumentAttribute
-    SwiftName: NSLeftMarginDocumentAttribute
-  - Name: NSRightMarginDocumentAttribute
-    SwiftName: NSRightMarginDocumentAttribute
-  - Name: NSTopMarginDocumentAttribute
-    SwiftName: NSTopMarginDocumentAttribute
-  - Name: NSBottomMarginDocumentAttribute
-    SwiftName: NSBottomMarginDocumentAttribute
-  - Name: NSExcludedElementsDocumentAttribute
-    SwiftName: NSExcludedElementsDocumentAttribute
-  - Name: NSTextEncodingNameDocumentAttribute
-    SwiftName: NSTextEncodingNameDocumentAttribute
-  - Name: NSPrefixSpacesDocumentAttribute
-    SwiftName: NSPrefixSpacesDocumentAttribute
-  - Name: NSDocumentTypeDocumentOption
-    SwiftName: NSDocumentTypeDocumentOption
-  - Name: NSDefaultAttributesDocumentOption
-    SwiftName: NSDefaultAttributesDocumentOption
-  - Name: NSCharacterEncodingDocumentOption
-    SwiftName: NSCharacterEncodingDocumentOption
-  - Name: NSTextEncodingNameDocumentOption
-    SwiftName: NSTextEncodingNameDocumentOption
-  - Name: NSBaseURLDocumentOption
-    SwiftName: NSBaseURLDocumentOption
-  - Name: NSTimeoutDocumentOption
-    SwiftName: NSTimeoutDocumentOption
-  - Name: NSWebPreferencesDocumentOption
-    SwiftName: NSWebPreferencesDocumentOption
-  - Name: NSWebResourceLoadDelegateDocumentOption
-    SwiftName: NSWebResourceLoadDelegateDocumentOption
-  - Name: NSTextSizeMultiplierDocumentOption
-    SwiftName: NSTextSizeMultiplierDocumentOption
-  - Name: NSFileTypeDocumentOption
-    SwiftName: NSFileTypeDocumentOption
-  - Name: NSWorkspaceAccessibilityDisplayOptionsDidChangeNotification
-    SwiftName: NSWorkspaceAccessibilityDisplayOptionsDidChange
-  - Name: NSAnimationProgressMarkNotification
-    SwiftName: NSAnimationProgressMark
-  - Name: NSApplicationDidBecomeActiveNotification
-    SwiftName: NSApplicationDidBecomeActive
-  - Name: NSApplicationDidHideNotification
-    SwiftName: NSApplicationDidHide
-  - Name: NSApplicationDidFinishLaunchingNotification
-    SwiftName: NSApplicationDidFinishLaunching
-  - Name: NSApplicationDidResignActiveNotification
-    SwiftName: NSApplicationDidResignActive
-  - Name: NSApplicationDidUnhideNotification
-    SwiftName: NSApplicationDidUnhide
-  - Name: NSApplicationDidUpdateNotification
-    SwiftName: NSApplicationDidUpdate
-  - Name: NSApplicationWillBecomeActiveNotification
-    SwiftName: NSApplicationWillBecomeActive
-  - Name: NSApplicationWillHideNotification
-    SwiftName: NSApplicationWillHide
-  - Name: NSApplicationWillFinishLaunchingNotification
-    SwiftName: NSApplicationWillFinishLaunching
-  - Name: NSApplicationWillResignActiveNotification
-    SwiftName: NSApplicationWillResignActive
-  - Name: NSApplicationWillUnhideNotification
-    SwiftName: NSApplicationWillUnhide
-  - Name: NSApplicationWillUpdateNotification
-    SwiftName: NSApplicationWillUpdate
-  - Name: NSApplicationWillTerminateNotification
-    SwiftName: NSApplicationWillTerminate
-  - Name: NSApplicationDidChangeOcclusionStateNotification
-    SwiftName: NSApplicationDidChangeOcclusionState
-  - Name: NSApplicationDidChangeScreenParametersNotification
-    SwiftName: NSApplicationDidChangeScreenParameters
-  - Name: NSBrowserColumnConfigurationDidChangeNotification
-    SwiftName: NSBrowserColumnConfigurationDidChange
-  - Name: NSControlTintDidChangeNotification
-    SwiftName: NSControlTintDidChange
-  - Name: NSSystemColorsDidChangeNotification
-    SwiftName: NSSystemColorsDidChange
-  - Name: NSColorListDidChangeNotification
-    SwiftName: NSColorListDidChange
-  - Name: NSColorPanelColorDidChangeNotification
-    SwiftName: NSColorPanelColorDidChange
-  - Name: NSComboBoxWillPopUpNotification
-    SwiftName: NSComboBoxWillPopUp
-  - Name: NSComboBoxWillDismissNotification
-    SwiftName: NSComboBoxWillDismiss
-  - Name: NSComboBoxSelectionDidChangeNotification
-    SwiftName: NSComboBoxSelectionDidChange
-  - Name: NSComboBoxSelectionIsChangingNotification
-    SwiftName: NSComboBoxSelectionIsChanging
-  - Name: NSControlTextDidBeginEditingNotification
-    SwiftName: NSControlTextDidBeginEditing
-  - Name: NSControlTextDidEndEditingNotification
-    SwiftName: NSControlTextDidEndEditing
-  - Name: NSControlTextDidChangeNotification
-    SwiftName: NSControlTextDidChange
-  - Name: NSDrawerWillOpenNotification
-    SwiftName: NSDrawerWillOpen
-  - Name: NSDrawerDidOpenNotification
-    SwiftName: NSDrawerDidOpen
-  - Name: NSDrawerWillCloseNotification
-    SwiftName: NSDrawerWillClose
-  - Name: NSDrawerDidCloseNotification
-    SwiftName: NSDrawerDidClose
-  - Name: NSAntialiasThresholdChangedNotification
-    SwiftName: NSAntialiasThresholdChanged
-  - Name: NSFontSetChangedNotification
-    SwiftName: NSFontSetChanged
-  - Name: NSFontCollectionDidChangeNotification
-    SwiftName: NSFontCollectionDidChange
-  - Name: NSContextHelpModeDidActivateNotification
-    SwiftName: NSContextHelpModeDidActivate
-  - Name: NSContextHelpModeDidDeactivateNotification
-    SwiftName: NSContextHelpModeDidDeactivate
-  - Name: NSImageRepRegistryDidChangeNotification
-    SwiftName: NSImageRepRegistryDidChange
-  - Name: NSMenuWillSendActionNotification
-    SwiftName: NSMenuWillSendAction
-  - Name: NSMenuDidSendActionNotification
-    SwiftName: NSMenuDidSendAction
-  - Name: NSMenuDidAddItemNotification
-    SwiftName: NSMenuDidAddItem
-  - Name: NSMenuDidRemoveItemNotification
-    SwiftName: NSMenuDidRemoveItem
-  - Name: NSMenuDidChangeItemNotification
-    SwiftName: NSMenuDidChangeItem
-  - Name: NSMenuDidBeginTrackingNotification
-    SwiftName: NSMenuDidBeginTracking
-  - Name: NSMenuDidEndTrackingNotification
-    SwiftName: NSMenuDidEndTracking
-  - Name: NSOutlineViewSelectionDidChangeNotification
-    SwiftName: NSOutlineViewSelectionDidChange
-  - Name: NSOutlineViewColumnDidMoveNotification
-    SwiftName: NSOutlineViewColumnDidMove
-  - Name: NSOutlineViewColumnDidResizeNotification
-    SwiftName: NSOutlineViewColumnDidResize
-  - Name: NSOutlineViewSelectionIsChangingNotification
-    SwiftName: NSOutlineViewSelectionIsChanging
-  - Name: NSOutlineViewItemWillExpandNotification
-    SwiftName: NSOutlineViewItemWillExpand
-  - Name: NSOutlineViewItemDidExpandNotification
-    SwiftName: NSOutlineViewItemDidExpand
-  - Name: NSOutlineViewItemWillCollapseNotification
-    SwiftName: NSOutlineViewItemWillCollapse
-  - Name: NSOutlineViewItemDidCollapseNotification
-    SwiftName: NSOutlineViewItemDidCollapse
-  - Name: NSPopoverWillShowNotification
-    SwiftName: NSPopoverWillShow
-  - Name: NSPopoverDidShowNotification
-    SwiftName: NSPopoverDidShow
-  - Name: NSPopoverWillCloseNotification
-    SwiftName: NSPopoverWillClose
-  - Name: NSPopoverDidCloseNotification
-    SwiftName: NSPopoverDidClose
-  - Name: NSPopUpButtonWillPopUpNotification
-    SwiftName: NSPopUpButtonWillPopUp
-  - Name: NSPopUpButtonCellWillPopUpNotification
-    SwiftName: NSPopUpButtonCellWillPopUp
-  - Name: NSRuleEditorRowsDidChangeNotification
-    SwiftName: NSRuleEditorRowsDidChange
-  - Name: NSScreenColorSpaceDidChangeNotification
-    SwiftName: NSScreenColorSpaceDidChange
-  - Name: NSPreferredScrollerStyleDidChangeNotification
-    SwiftName: NSPreferredScrollerStyleDidChange
-  - Name: NSScrollViewWillStartLiveMagnifyNotification
-    SwiftName: NSScrollViewWillStartLiveMagnify
-  - Name: NSScrollViewDidEndLiveMagnifyNotification
-    SwiftName: NSScrollViewDidEndLiveMagnify
-  - Name: NSScrollViewWillStartLiveScrollNotification
-    SwiftName: NSScrollViewWillStartLiveScroll
-  - Name: NSScrollViewDidLiveScrollNotification
-    SwiftName: NSScrollViewDidLiveScroll
-  - Name: NSScrollViewDidEndLiveScrollNotification
-    SwiftName: NSScrollViewDidEndLiveScroll
-  - Name: NSSpellCheckerDidChangeAutomaticSpellingCorrectionNotification
-    SwiftName: NSSpellCheckerDidChangeAutomaticSpellingCorrection
-  - Name: NSSpellCheckerDidChangeAutomaticTextReplacementNotification
-    SwiftName: NSSpellCheckerDidChangeAutomaticTextReplacement
-  - Name: NSSpellCheckerDidChangeAutomaticQuoteSubstitutionNotification
-    SwiftName: NSSpellCheckerDidChangeAutomaticQuoteSubstitution
-  - Name: NSSpellCheckerDidChangeAutomaticDashSubstitutionNotification
-    SwiftName: NSSpellCheckerDidChangeAutomaticDashSubstitution
-  - Name: NSSpellCheckerDidChangeAutomaticCapitalizationNotification
-    SwiftName: NSSpellCheckerDidChangeAutomaticCapitalization
-  - Name: NSSpellCheckerDidChangeAutomaticPeriodSubstitutionNotification
-    SwiftName: NSSpellCheckerDidChangeAutomaticPeriodSubstitution
-  - Name: NSSpellCheckerDidChangeAutomaticTextCompletionNotification
-    SwiftName: NSSpellCheckerDidChangeAutomaticTextCompletion
-  - Name: NSSplitViewWillResizeSubviewsNotification
-    SwiftName: NSSplitViewWillResizeSubviews
-  - Name: NSSplitViewDidResizeSubviewsNotification
-    SwiftName: NSSplitViewDidResizeSubviews
-  - Name: NSTableViewSelectionDidChangeNotification
-    SwiftName: NSTableViewSelectionDidChange
-  - Name: NSTableViewColumnDidMoveNotification
-    SwiftName: NSTableViewColumnDidMove
-  - Name: NSTableViewColumnDidResizeNotification
-    SwiftName: NSTableViewColumnDidResize
-  - Name: NSTableViewSelectionIsChangingNotification
-    SwiftName: NSTableViewSelectionIsChanging
-  - Name: NSTextDidBeginEditingNotification
-    SwiftName: NSTextDidBeginEditing
-  - Name: NSTextDidEndEditingNotification
-    SwiftName: NSTextDidEndEditing
-  - Name: NSTextDidChangeNotification
-    SwiftName: NSTextDidChange
-  - Name: NSTextAlternativesSelectedAlternativeStringNotification
-    SwiftName: NSTextAlternativesSelectedAlternativeString
-  - Name: NSTextInputContextKeyboardSelectionDidChangeNotification
-    SwiftName: NSTextInputContextKeyboardSelectionDidChange
-  - Name: NSTextStorageWillProcessEditingNotification
-    SwiftName: NSTextStorageWillProcessEditing
-  - Name: NSTextStorageDidProcessEditingNotification
-    SwiftName: NSTextStorageDidProcessEditing
-  - Name: NSTextViewWillChangeNotifyingTextViewNotification
-    SwiftName: NSTextViewWillChangeNotifyingTextView
-  - Name: NSTextViewDidChangeSelectionNotification
-    SwiftName: NSTextViewDidChangeSelection
-  - Name: NSTextViewDidChangeTypingAttributesNotification
-    SwiftName: NSTextViewDidChangeTypingAttributes
-  - Name: NSToolbarWillAddItemNotification
-    SwiftName: NSToolbarWillAddItem
-  - Name: NSToolbarDidRemoveItemNotification
-    SwiftName: NSToolbarDidRemoveItem
-  - Name: NSViewFrameDidChangeNotification
-    SwiftName: NSViewFrameDidChange
-  - Name: NSViewFocusDidChangeNotification
-    SwiftName: NSViewFocusDidChange
-  - Name: NSViewBoundsDidChangeNotification
-    SwiftName: NSViewBoundsDidChange
-  - Name: NSViewGlobalFrameDidChangeNotification
-    SwiftName: NSViewGlobalFrameDidChange
-  - Name: NSViewDidUpdateTrackingAreasNotification
-    SwiftName: NSViewDidUpdateTrackingAreas
-  - Name: NSWindowDidBecomeKeyNotification
-    SwiftName: NSWindowDidBecomeKey
-  - Name: NSWindowDidBecomeMainNotification
-    SwiftName: NSWindowDidBecomeMain
-  - Name: NSWindowDidChangeScreenNotification
-    SwiftName: NSWindowDidChangeScreen
-  - Name: NSWindowDidDeminiaturizeNotification
-    SwiftName: NSWindowDidDeminiaturize
-  - Name: NSWindowDidExposeNotification
-    SwiftName: NSWindowDidExpose
-  - Name: NSWindowDidMiniaturizeNotification
-    SwiftName: NSWindowDidMiniaturize
-  - Name: NSWindowDidMoveNotification
-    SwiftName: NSWindowDidMove
-  - Name: NSWindowDidResignKeyNotification
-    SwiftName: NSWindowDidResignKey
-  - Name: NSWindowDidResignMainNotification
-    SwiftName: NSWindowDidResignMain
-  - Name: NSWindowDidResizeNotification
-    SwiftName: NSWindowDidResize
-  - Name: NSWindowDidUpdateNotification
-    SwiftName: NSWindowDidUpdate
-  - Name: NSWindowWillCloseNotification
-    SwiftName: NSWindowWillClose
-  - Name: NSWindowWillMiniaturizeNotification
-    SwiftName: NSWindowWillMiniaturize
-  - Name: NSWindowWillMoveNotification
-    SwiftName: NSWindowWillMove
-  - Name: NSWindowWillBeginSheetNotification
-    SwiftName: NSWindowWillBeginSheet
-  - Name: NSWindowDidEndSheetNotification
-    SwiftName: NSWindowDidEndSheet
-  - Name: NSWindowDidChangeBackingPropertiesNotification
-    SwiftName: NSWindowDidChangeBackingProperties
-  - Name: NSWindowDidChangeScreenProfileNotification
-    SwiftName: NSWindowDidChangeScreenProfile
-  - Name: NSWindowWillStartLiveResizeNotification
-    SwiftName: NSWindowWillStartLiveResize
-  - Name: NSWindowDidEndLiveResizeNotification
-    SwiftName: NSWindowDidEndLiveResize
-  - Name: NSWindowWillEnterFullScreenNotification
-    SwiftName: NSWindowWillEnterFullScreen
-  - Name: NSWindowDidEnterFullScreenNotification
-    SwiftName: NSWindowDidEnterFullScreen
-  - Name: NSWindowWillExitFullScreenNotification
-    SwiftName: NSWindowWillExitFullScreen
-  - Name: NSWindowDidExitFullScreenNotification
-    SwiftName: NSWindowDidExitFullScreen
-  - Name: NSWindowWillEnterVersionBrowserNotification
-    SwiftName: NSWindowWillEnterVersionBrowser
-  - Name: NSWindowDidEnterVersionBrowserNotification
-    SwiftName: NSWindowDidEnterVersionBrowser
-  - Name: NSWindowWillExitVersionBrowserNotification
-    SwiftName: NSWindowWillExitVersionBrowser
-  - Name: NSWindowDidExitVersionBrowserNotification
-    SwiftName: NSWindowDidExitVersionBrowser
-  - Name: NSWindowDidChangeOcclusionStateNotification
-    SwiftName: NSWindowDidChangeOcclusionState
-  - Name: NSApplicationDidFinishRestoringWindowsNotification
-    SwiftName: NSApplicationDidFinishRestoringWindows
-  - Name: NSWorkspaceWillLaunchApplicationNotification
-    SwiftName: NSWorkspaceWillLaunchApplication
-  - Name: NSWorkspaceDidLaunchApplicationNotification
-    SwiftName: NSWorkspaceDidLaunchApplication
-  - Name: NSWorkspaceDidTerminateApplicationNotification
-    SwiftName: NSWorkspaceDidTerminateApplication
-  - Name: NSWorkspaceDidHideApplicationNotification
-    SwiftName: NSWorkspaceDidHideApplication
-  - Name: NSWorkspaceDidUnhideApplicationNotification
-    SwiftName: NSWorkspaceDidUnhideApplication
-  - Name: NSWorkspaceDidActivateApplicationNotification
-    SwiftName: NSWorkspaceDidActivateApplication
-  - Name: NSWorkspaceDidDeactivateApplicationNotification
-    SwiftName: NSWorkspaceDidDeactivateApplication
-  - Name: NSWorkspaceDidMountNotification
-    SwiftName: NSWorkspaceDidMount
-  - Name: NSWorkspaceDidUnmountNotification
-    SwiftName: NSWorkspaceDidUnmount
-  - Name: NSWorkspaceWillUnmountNotification
-    SwiftName: NSWorkspaceWillUnmount
-  - Name: NSWorkspaceDidRenameVolumeNotification
-    SwiftName: NSWorkspaceDidRenameVolume
-  - Name: NSWorkspaceWillPowerOffNotification
-    SwiftName: NSWorkspaceWillPowerOff
-  - Name: NSWorkspaceWillSleepNotification
-    SwiftName: NSWorkspaceWillSleep
-  - Name: NSWorkspaceDidWakeNotification
-    SwiftName: NSWorkspaceDidWake
-  - Name: NSWorkspaceScreensDidSleepNotification
-    SwiftName: NSWorkspaceScreensDidSleep
-  - Name: NSWorkspaceScreensDidWakeNotification
-    SwiftName: NSWorkspaceScreensDidWake
-  - Name: NSWorkspaceSessionDidBecomeActiveNotification
-    SwiftName: NSWorkspaceSessionDidBecomeActive
-  - Name: NSWorkspaceSessionDidResignActiveNotification
-    SwiftName: NSWorkspaceSessionDidResignActive
-  - Name: NSWorkspaceDidChangeFileLabelsNotification
-    SwiftName: NSWorkspaceDidChangeFileLabels
-  - Name: NSWorkspaceActiveSpaceDidChangeNotification
-    SwiftName: NSWorkspaceActiveSpaceDidChange
-  - Name: NSWorkspaceDidPerformFileOperationNotification
-    SwiftName: NSWorkspaceDidPerformFileOperation
-  Functions:
-  - Name: NSApplicationLoad
-    SwiftPrivate: false
-  - Name: NSEventMaskFromType
-    SwiftName: NSEventMaskFromType
-  - Name: NSTouchTypeMaskFromType
-    SwiftName: NSTouchTypeMaskFromType
-  - Name: NSNumberOfColorComponents
-    SwiftName: NSNumberOfColorComponents
-  - Name: NSBeep
-    SwiftPrivate: false
-  - Name: NSSetFocusRingStyle
-    SwiftName: NSSetFocusRingStyle
-  - Name: NSShowAnimationEffect
-    SwiftPrivate: false
-  - Name: NSRectFill
-    SwiftPrivate: false
-  - Name: NSRectFillUsingOperation
-    SwiftPrivate: false
-  - Name: NSFrameRect
-    SwiftPrivate: false
-  - Name: NSFrameRectWithWidth
-    SwiftPrivate: false
-  - Name: NSFrameRectWithWidthUsingOperation
-    SwiftPrivate: false
-  - Name: NSRectClip
-    SwiftPrivate: false
-  - Name: NSRectFillList
-    SwiftPrivate: false
-  - Name: NSRectFillListUsingOperation
-    SwiftPrivate: false
-  - Name: NSRectClipList
-    SwiftPrivate: false
-  - Name: NSRectFillListWithColors
-    SwiftPrivate: false
-  - Name: NSRectFillListWithColorsUsingOperation
-    SwiftPrivate: false
-  - Name: NSRectFillListWithGrays
-    SwiftPrivate: false
-  - Name: NSOpenGLSetOption
-    SwiftPrivate: false
-  - Name: NSOpenGLGetOption
-    SwiftPrivate: false
-  - Name: NSOpenGLGetVersion
-    SwiftPrivate: false
-  - Name: NSBestDepth
-    SwiftPrivate: false
-  - Name: NSPlanarFromDepth
-    SwiftName: NSPlanarFromDepth
-  - Name: NSBitsPerSampleFromDepth
-    SwiftName: NSBitsPerSampleFromDepth
-  - Name: NSBitsPerPixelFromDepth
-    SwiftName: NSBitsPerPixelFromDepth
-  - Name: NSColorSpaceFromDepth
-    SwiftName: NSColorSpaceFromDepth
-  - Name: NSAvailableWindowDepths
-    SwiftPrivate: false
-  - Name: NSAccessibilityRoleDescription
-    SwiftName: NSAccessibilityRoleDescription
-  - Name: NSAccessibilityRoleDescriptionForUIElement
-    SwiftName: NSAccessibilityRoleDescriptionForUIElement
-  - Name: NSAccessibilityActionDescription
-    SwiftName: NSAccessibilityActionDescription
-  - Name: NSCreateFilenamePboardType
-    SwiftName: NSCreateFilenamePboardType
-  - Name: NSCreateFileContentsPboardType
-    SwiftName: NSCreateFileContentsPboardType
-  - Name: NSGetFileType
-    SwiftName: NSGetFileType
-  - Name: NSGetFileTypes
-    SwiftName: NSGetFileTypes
-  - Name: NSDrawBitmap
-    Parameters:
-    - Position: 10
-      Nullability: U
-  - Name: NSAccessibilityPostNotificationWithUserInfo
-    Parameters:
-    - Position: 2
-      Nullability: N
-      Type: "NSDictionary *"
-Classes:
-- Name: NSView
-  Methods:
-  - Selector: "print:"
-    MethodKind: Instance
-    SwiftName: printView(_:)
-  - Selector: 'registerForDraggedTypes:'
-    MethodKind: Instance
-    SwiftName: registerForDraggedTypes(_:)
-  - Selector: 'needsToDrawRect:'
-    MethodKind: Instance
-    SwiftName: needsToDraw(_:)
-  - Selector: 'viewWillMoveToWindow:'
-    MethodKind: Instance
-    SwiftName: viewWillMove(toWindow:)
-  - Selector: 'rotateByAngle:'
-    MethodKind: Instance
-    SwiftName: rotate(byDegrees:)
-  - Selector: 'convertPointToBacking:'
-    MethodKind: Instance
-    SwiftName: convertToBacking(_:)
-  - Selector: 'convertPointFromBacking:'
-    MethodKind: Instance
-    SwiftName: convertFromBacking(_:)
-  - Selector: 'convertSizeToBacking:'
-    MethodKind: Instance
-    SwiftName: convertToBacking(_:)
-  - Selector: 'convertSizeFromBacking:'
-    MethodKind: Instance
-    SwiftName: convertFromBacking(_:)
-  - Selector: 'convertRectToBacking:'
-    MethodKind: Instance
-    SwiftName: convertToBacking(_:)
-  - Selector: 'convertRectFromBacking:'
-    MethodKind: Instance
-    SwiftName: convertFromBacking(_:)
-  - Selector: 'convertPointToLayer:'
-    MethodKind: Instance
-    SwiftName: convertToLayer(_:)
-  - Selector: 'convertPointFromLayer:'
-    MethodKind: Instance
-    SwiftName: convertFromLayer(_:)
-  - Selector: 'convertSizeToLayer:'
-    MethodKind: Instance
-    SwiftName: convertToLayer(_:)
-  - Selector: 'convertSizeFromLayer:'
-    MethodKind: Instance
-    SwiftName: convertFromLayer(_:)
-  - Selector: 'convertRectToLayer:'
-    MethodKind: Instance
-    SwiftName: convertToLayer(_:)
-  - Selector: 'convertRectFromLayer:'
-    MethodKind: Instance
-    SwiftName: convertFromLayer(_:)
-  - Selector: 'setNeedsDisplayInRect:'
-    MethodKind: Instance
-    SwiftName: setNeedsDisplay(_:)
-  - Selector: focusView
-    MethodKind: Class
-    SwiftName: focusView()
-  - Selector: 'displayIfNeededInRect:'
-    MethodKind: Instance
-    SwiftName: displayIfNeeded(_:)
-  - Selector: 'displayRectIgnoringOpacity:'
-    MethodKind: Instance
-    SwiftName: displayIgnoringOpacity(_:)
-  - Selector: 'displayIfNeededInRectIgnoringOpacity:'
-    MethodKind: Instance
-    SwiftName: displayIfNeededIgnoringOpacity(_:)
-  - Selector: 'displayRectIgnoringOpacity:inContext:'
-    MethodKind: Instance
-    SwiftName: displayIgnoringOpacity(_:in:)
-  - Selector: 'scrollRectToVisible:'
-    MethodKind: Instance
-    SwiftName: scrollToVisible(_:)
-  - Selector: 'viewWithTag:'
-    MethodKind: Instance
-    SwiftName: viewWithTag(_:)
-  - Selector: 'setKeyboardFocusRingNeedsDisplayInRect:'
-    MethodKind: Instance
-    SwiftName: setKeyboardFocusRingNeedsDisplay(_:)
-  - Selector: 'rectForPage:'
-    MethodKind: Instance
-    SwiftName: rectForPage(_:)
-  - Selector: 'locationOfPrintRect:'
-    MethodKind: Instance
-    SwiftName: locationOfPrintRect(_:)
-  - Selector: 'autoscroll:'
-    MethodKind: Instance
-    SwiftName: autoscroll(with:)
-  - Selector: 'performKeyEquivalent:'
-    MethodKind: Instance
-    SwiftName: performKeyEquivalent(with:)
-  - Selector: 'acceptsFirstMouse:'
-    MethodKind: Instance
-    SwiftName: acceptsFirstMouse(for:)
-  - Selector: 'rulerView:handleMouseDown:'
-    MethodKind: Instance
-    SwiftName: rulerView(_:handleMouseDownWith:)
-  Properties:
-  - Name: focusView
-    PropertyKind: Class
-    SwiftName: focusView
-  - Name: nextKeyView
-    PropertyKind: Instance
-    SwiftName: nextKeyView
-  - Name: previousKeyView
-    PropertyKind: Instance
-    SwiftName: previousKeyView
-  - Name: nextValidKeyView
-    PropertyKind: Instance
-    SwiftName: nextValidKeyView
-  - Name: previousValidKeyView
-    PropertyKind: Instance
-    SwiftName: previousValidKeyView
-- Name: NSWindow
-  Methods:
-  - Selector: "print:"
-    MethodKind: Instance
-    SwiftName: printWindow(_:)
-  - Selector: 'initWithContentRect:styleMask:backing:defer:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: disableFlushWindow
-    MethodKind: Instance
-    SwiftName: disableFlushing()
-  - Selector: enableFlushWindow
-    MethodKind: Instance
-    SwiftName: enableFlushing()
-  - Selector: flushWindow
-    MethodKind: Instance
-    SwiftName: flush()
-  - Selector: flushWindowIfNeeded
-    MethodKind: Instance
-    SwiftName: flushIfNeeded()
-  - Selector: makeKeyWindow
-    MethodKind: Instance
-    SwiftName: makeKey()
-  - Selector: makeMainWindow
-    MethodKind: Instance
-    SwiftName: makeMain()
-  - Selector: becomeKeyWindow
-    MethodKind: Instance
-    SwiftName: becomeKey()
-  - Selector: resignKeyWindow
-    MethodKind: Instance
-    SwiftName: resignKey()
-  - Selector: becomeMainWindow
-    MethodKind: Instance
-    SwiftName: becomeMain()
-  - Selector: resignMainWindow
-    MethodKind: Instance
-    SwiftName: resignMain()
-  - Selector: 'convertRectToScreen:'
-    MethodKind: Instance
-    SwiftName: convertToScreen(_:)
-  - Selector: 'convertRectFromScreen:'
-    MethodKind: Instance
-    SwiftName: convertFromScreen(_:)
-  - Selector: 'convertRectToBacking:'
-    MethodKind: Instance
-    SwiftName: convertToBacking(_:)
-  - Selector: 'convertRectFromBacking:'
-    MethodKind: Instance
-    SwiftName: convertFromBacking(_:)
-  - Selector: 'postEvent:atStart:'
-    MethodKind: Instance
-    SwiftName: postEvent(_:atStart:)
-  - Selector: 'sendEvent:'
-    MethodKind: Instance
-    SwiftName: sendEvent(_:)
-  - Selector: 'selectKeyViewPrecedingView:'
-    MethodKind: Instance
-    SwiftName: selectKeyView(preceding:)
-  - Selector: 'registerForDraggedTypes:'
-    MethodKind: Instance
-    SwiftName: registerForDraggedTypes(_:)
-  - Selector: 'handleCloseScriptCommand:'
-    MethodKind: Instance
-    SwiftName: handleClose(_:)
-  - Selector: 'keyDown:'
-    MethodKind: Instance
-    SwiftName: keyDown(with:)
-  Properties:
-  - Name: isFlushWindowDisabled
-    PropertyKind: Instance
-    SwiftName: isFlushingDisabled
-  - Name: isAutodisplay
-    PropertyKind: Instance
-    SwiftName: isAutodisplaying
-  - Name: isKeyWindow
-    PropertyKind: Instance
-    SwiftName: isKey
-  - Name: isMainWindow
-    PropertyKind: Instance
-    SwiftName: isMain
-  - Name: canBecomeKeyWindow
-    PropertyKind: Instance
-    SwiftName: canBecomeKey
-  - Name: canBecomeMainWindow
-    PropertyKind: Instance
-    SwiftName: canBecomeMain
-- Name: NSDocument
-  Methods:
-  - Selector: "printDocument:"
-    MethodKind: Instance
-    SwiftName: printDocument(_:)
-  - Selector: init
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'revertDocumentToSaved:'
-    MethodKind: Instance
-    SwiftName: revertToSaved(_:)
-  - Selector: 'prepareSavePanel:'
-    MethodKind: Instance
-    SwiftName: prepareSavePanel(_:)
-  - Selector: 'browseDocumentVersions:'
-    MethodKind: Instance
-    SwiftName: browseVersions(_:)
-  - Selector: 'renameDocument:'
-    MethodKind: Instance
-    SwiftName: rename(_:)
-  - Selector: 'preparePageLayout:'
-    MethodKind: Instance
-    SwiftName: preparePageLayout(_:)
-  - Selector: 'handleCloseScriptCommand:'
-    MethodKind: Instance
-    SwiftName: handleClose(_:)
-- Name: NSTypesetter
-  Methods:
-  - Selector: 'beginLineWithGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: beginLine(withGlyphAt:)
-  - Selector: 'lineSpacingAfterGlyphAtIndex:withProposedLineFragmentRect:'
-    MethodKind: Instance
-    SwiftName: lineSpacing(afterGlyphAt:withProposedLineFragmentRect:)
-  - Selector: 'paragraphSpacingBeforeGlyphAtIndex:withProposedLineFragmentRect:'
-    MethodKind: Instance
-    SwiftName: paragraphSpacing(beforeGlyphAt:withProposedLineFragmentRect:)
-  - Selector: 'paragraphSpacingAfterGlyphAtIndex:withProposedLineFragmentRect:'
-    MethodKind: Instance
-    SwiftName: paragraphSpacing(afterGlyphAt:withProposedLineFragmentRect:)
-  - Selector: 'shouldBreakLineByWordBeforeCharacterAtIndex:'
-    MethodKind: Instance
-    SwiftName: shouldBreakLine(byWordBeforeCharacterAt:)
-  - Selector: 'shouldBreakLineByHyphenatingBeforeCharacterAtIndex:'
-    MethodKind: Instance
-    SwiftName: shouldBreakLine(byHyphenatingBeforeCharacterAt:)
-  - Selector: 'hyphenationFactorForGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: hyphenationFactor(forGlyphAt:)
-  - Selector: 'hyphenCharacterForGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: hyphenCharacter(forGlyphAt:)
-  - Selector: 'boundingBoxForControlGlyphAtIndex:forTextContainer:proposedLineFragment:glyphPosition:characterIndex:'
-    MethodKind: Instance
-    SwiftName: boundingBox(forControlGlyphAt:for:proposedLineFragment:glyphPosition:characterIndex:)
-  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:'
-    MethodKind: Instance
-    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:)
-  Properties:
-  - Name: sharedSystemTypesetter
-    PropertyKind: Class
-    SwiftName: sharedSystemTypesetter
-- Name: NSFont
-  Methods:
-  - Selector: 'labelFontOfSize:'
-    MethodKind: Class
-    SwiftName: labelFont(ofSize:)
-  - Selector: labelFontSize
-    MethodKind: Class
-    SwiftName: labelFontSize()
-  - Selector: 'setInContext:'
-    MethodKind: Instance
-    SwiftName: set(in:)
-  Properties:
-  - Name: labelFontSize
-    PropertyKind: Class
-    SwiftName: labelFontSize
-- Name: NSImageRep
-  Methods:
-  - Selector: 'unregisterImageRepClass:'
-    MethodKind: Class
-    SwiftName: unregisterClass(_:)
-  - Selector: registeredImageRepClasses
-    MethodKind: Class
-    SwiftName: registeredClasses()
-  - Selector: 'imageRepClassForFileType:'
-    MethodKind: Class
-    SwiftName: class(forFileType:)
-  - Selector: 'imageRepClassForPasteboardType:'
-    MethodKind: Class
-    SwiftName: class(forPasteboardType:)
-  - Selector: 'imageRepClassForType:'
-    MethodKind: Class
-    SwiftName: class(forType:)
-  - Selector: 'imageRepClassForData:'
-    MethodKind: Class
-    SwiftName: class(for:)
-  Properties:
-  - Name: registeredImageRepClasses
-    PropertyKind: Class
-    SwiftName: registeredClasses
-- Name: NSTableView
-  Methods:
-  - Selector: 'makeViewWithIdentifier:owner:'
-    MethodKind: Instance
-    SwiftName: 'makeView(withIdentifier:owner:)'
-- Name: NSFontAssetRequest
-  Methods:
-  - Selector: 'downloadFontAssetsWithCompletionHandler:'
-    MethodKind: Instance
-    SwiftName: download(withCompletionHandler:)
-- Name: NSButton
-  Methods:
-  - Selector: 'mouseEntered:'
-    MethodKind: Instance
-    SwiftName: mouseEntered(with:)
-  - Selector: 'mouseExited:'
-    MethodKind: Instance
-    SwiftName: mouseExited(with:)
-  - Selector: 'checkboxWithTitle:target:action:'
-    MethodKind: Class
-    SwiftName: init(checkboxWithTitle:target:action:)
-  - Selector: 'radioButtonWithTitle:target:action:'
-    MethodKind: Class
-    SwiftName: init(radioButtonWithTitle:target:action:)
-- Name: NSButtonCell
-  Methods:
-  - Selector: 'mouseEntered:'
-    MethodKind: Instance
-    SwiftName: mouseEntered(with:)
-  - Selector: 'mouseExited:'
-    MethodKind: Instance
-    SwiftName: mouseExited(with:)
-- Name: NSCell
-  Methods:
-  - Selector: 'initImageCell:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'initTextCell:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'continueTracking:at:inView:'
-    MethodKind: Instance
-    SwiftName: continueTracking(last:current:in:)
-  - Selector: 'stopTracking:at:inView:mouseIsUp:'
-    MethodKind: Instance
-    SwiftName: stopTracking(last:current:in:mouseIsUp:)
-  - Selector: 'trackMouse:inRect:ofView:untilMouseUp:'
-    MethodKind: Instance
-    SwiftName: trackMouse(with:in:of:untilMouseUp:)
-- Name: NSClipView
-  Methods:
-  - Selector: 'autoscroll:'
-    MethodKind: Instance
-    SwiftName: autoscroll(with:)
-- Name: NSControl
-  Methods:
-  - Selector: 'initWithFrame:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'updateCellInside:'
-    MethodKind: Instance
-    SwiftName: updateCellInside(_:)
-  - Selector: 'drawCellInside:'
-    MethodKind: Instance
-    SwiftName: drawCellInside(_:)
-  - Selector: 'mouseDown:'
-    MethodKind: Instance
-    SwiftName: mouseDown(with:)
-- Name: NSCursor
-  Methods:
-  - Selector: 'initWithImage:hotSpot:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'mouseEntered:'
-    MethodKind: Instance
-    SwiftName: mouseEntered(with:)
-  - Selector: 'mouseExited:'
-    MethodKind: Instance
-    SwiftName: mouseExited(with:)
-- Name: NSDocumentController
-  Methods:
-  - Selector: init
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'beginOpenPanel:forTypes:completionHandler:'
-    MethodKind: Instance
-    SwiftName: beginOpenPanel(_:forTypes:completionHandler:)
-- Name: NSDraggingImageComponent
-  Methods:
-  - Selector: 'initWithKey:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSDraggingItem
-  Methods:
-  - Selector: 'initWithPasteboardWriter:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSFormCell
-  Methods:
-  - Selector: 'initTextCell:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSGestureRecognizer
-  Methods:
-  - Selector: 'mouseDown:'
-    MethodKind: Instance
-    SwiftName: mouseDown(with:)
-  - Selector: 'rightMouseDown:'
-    MethodKind: Instance
-    SwiftName: rightMouseDown(with:)
-  - Selector: 'otherMouseDown:'
-    MethodKind: Instance
-    SwiftName: otherMouseDown(with:)
-  - Selector: 'mouseUp:'
-    MethodKind: Instance
-    SwiftName: mouseUp(with:)
-  - Selector: 'rightMouseUp:'
-    MethodKind: Instance
-    SwiftName: rightMouseUp(with:)
-  - Selector: 'otherMouseUp:'
-    MethodKind: Instance
-    SwiftName: otherMouseUp(with:)
-  - Selector: 'mouseDragged:'
-    MethodKind: Instance
-    SwiftName: mouseDragged(with:)
-  - Selector: 'rightMouseDragged:'
-    MethodKind: Instance
-    SwiftName: rightMouseDragged(with:)
-  - Selector: 'otherMouseDragged:'
-    MethodKind: Instance
-    SwiftName: otherMouseDragged(with:)
-  - Selector: 'keyDown:'
-    MethodKind: Instance
-    SwiftName: keyDown(with:)
-  - Selector: 'keyUp:'
-    MethodKind: Instance
-    SwiftName: keyUp(with:)
-  - Selector: 'flagsChanged:'
-    MethodKind: Instance
-    SwiftName: flagsChanged(with:)
-  - Selector: 'tabletPoint:'
-    MethodKind: Instance
-    SwiftName: tabletPoint(with:)
-- Name: NSGradient
-  Methods:
-  - Selector: 'initWithColors:atLocations:colorSpace:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSLayoutManager
-  Methods:
-  - Selector: init
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'getGlyphsInRange:glyphs:properties:characterIndexes:bidiLevels:'
-    MethodKind: Instance
-    SwiftName: getGlyphs(in:glyphs:properties:characterIndexes:bidiLevels:)
-  - Selector: 'textContainerForGlyphAtIndex:effectiveRange:'
-    MethodKind: Instance
-    SwiftName: textContainer(forGlyphAt:effectiveRange:)
-  - Selector: 'textContainerForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
-    MethodKind: Instance
-    SwiftName: textContainer(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
-  - Selector: 'lineFragmentRectForGlyphAtIndex:effectiveRange:'
-    MethodKind: Instance
-    SwiftName: lineFragmentRect(forGlyphAt:effectiveRange:)
-  - Selector: 'lineFragmentRectForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
-    MethodKind: Instance
-    SwiftName: lineFragmentRect(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
-  - Selector: 'lineFragmentUsedRectForGlyphAtIndex:effectiveRange:'
-    MethodKind: Instance
-    SwiftName: lineFragmentUsedRect(forGlyphAt:effectiveRange:)
-  - Selector: 'lineFragmentUsedRectForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
-    MethodKind: Instance
-    SwiftName: lineFragmentUsedRect(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
-  - Selector: 'locationForGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: location(forGlyphAt:)
-  - Selector: 'notShownAttributeForGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: notShownAttribute(forGlyphAt:)
-  - Selector: 'drawsOutsideLineFragmentForGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: drawsOutsideLineFragment(forGlyphAt:)
-  - Selector: 'attachmentSizeForGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: attachmentSize(forGlyphAt:)
-  - Selector: 'truncatedGlyphRangeInLineFragmentForGlyphAtIndex:'
-    MethodKind: Instance
-    SwiftName: truncatedGlyphRange(inLineFragmentForGlyphAt:)
-  - Selector: 'getLineFragmentInsertionPointsForCharacterAtIndex:alternatePositions:inDisplayOrder:positions:characterIndexes:'
-    MethodKind: Instance
-    SwiftName: getLineFragmentInsertionPoints(forCharacterAt:alternatePositions:inDisplayOrder:positions:characterIndexes:)
-  - Selector: 'invalidateGlyphsOnLayoutInvalidationForGlyphRange:'
-    MethodKind: Instance
-    SwiftName: invalidateGlyphs(onLayoutInvalidationForGlyphRange:)
-  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:'
-    MethodKind: Instance
-    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:)
-  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:'
-    MethodKind: Instance
-    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:)
-- Name: NSMatrix
-  Methods:
-  - Selector: 'initWithFrame:mode:cellClass:numberOfRows:numberOfColumns:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'initWithFrame:mode:prototype:numberOfRows:numberOfColumns:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'sortUsingFunction:context:'
-    MethodKind: Instance
-    SwiftName: sort(using:context:)
-  - Selector: 'mouseDown:'
-    MethodKind: Instance
-    SwiftName: mouseDown(with:)
-  - Selector: 'performKeyEquivalent:'
-    MethodKind: Instance
-    SwiftName: performKeyEquivalent(with:)
-  - Selector: 'acceptsFirstMouse:'
-    MethodKind: Instance
-    SwiftName: acceptsFirstMouse(for:)
-- Name: NSMenu
-  Methods:
-  - Selector: 'initWithTitle:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'popUpMenuPositioningItem:atLocation:inView:'
-    MethodKind: Instance
-    SwiftName: popUp(positioning:at:in:)
-  - Selector: 'insertItem:atIndex:'
-    MethodKind: Instance
-    SwiftName: insertItem(_:at:)
-  - Selector: 'addItem:'
-    MethodKind: Instance
-    SwiftName: addItem(_:)
-  - Selector: 'removeItem:'
-    MethodKind: Instance
-    SwiftName: removeItem(_:)
-  - Selector: 'performKeyEquivalent:'
-    MethodKind: Instance
-    SwiftName: performKeyEquivalent(with:)
-  - Selector: 'helpRequested:'
-    MethodKind: Instance
-    SwiftName: helpRequested(with:)
-  Properties:
-  - Name: itemArray
-    PropertyKind: Instance
-    SwiftName: items
-- Name: NSMenuView
-  Methods:
-  - Selector: 'initWithFrame:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSPathCell
-  Methods:
-  - Selector: 'mouseEntered:withFrame:inView:'
-    MethodKind: Instance
-    SwiftName: mouseEntered(with:frame:in:)
-  - Selector: 'mouseExited:withFrame:inView:'
-    MethodKind: Instance
-    SwiftName: mouseExited(with:frame:in:)
-- Name: NSPopUpButtonCell
-  Methods:
-  - Selector: 'initTextCell:pullsDown:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSPrintInfo
-  Methods:
-  - Selector: 'initWithDictionary:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'setSharedPrintInfo:'
-    MethodKind: Class
-    SwiftName: setShared(_:)
-- Name: NSRulerMarker
-  Methods:
-  - Selector: 'initWithRulerView:markerLocation:image:imageOrigin:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'trackMouse:adding:'
-    MethodKind: Instance
-    SwiftName: trackMouse(with:adding:)
-- Name: NSRulerView
-  Methods:
-  - Selector: 'initWithScrollView:orientation:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSTableColumn
-  Methods:
-  - Selector: 'initWithIdentifier:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSTextBlock
-  Methods:
-  - Selector: init
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSTextFinder
-  Methods:
-  - Selector: init
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'performAction:'
-    MethodKind: Instance
-    SwiftName: performAction(_:)
-  - Selector: 'validateAction:'
-    MethodKind: Instance
-    SwiftName: validateAction(_:)
-- Name: NSTextInputContext
-  Methods:
-  - Selector: 'initWithClient:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'handleEvent:'
-    MethodKind: Instance
-    SwiftName: handleEvent(_:)
-- Name: NSTextTableBlock
-  Methods:
-  - Selector: 'initWithTable:startingRow:rowSpan:startingColumn:columnSpan:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSTextView
-  Methods:
-  - Selector: 'initWithFrame:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'initWithFrame:textContainer:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'setNeedsDisplayInRect:avoidAdditionalLayout:'
-    MethodKind: Instance
-    SwiftName: setNeedsDisplay(_:avoidAdditionalLayout:)
-  - Selector: 'smartInsertBeforeStringForString:replacingRange:'
-    MethodKind: Instance
-    SwiftName: smartInsert(beforeStringFor:replacing:)
-  - Selector: 'smartInsertAfterStringForString:replacingRange:'
-    MethodKind: Instance
-    SwiftName: smartInsert(afterStringFor:replacing:)
-  - Selector: 'handleTextCheckingResults:forRange:types:options:orthography:wordCount:'
-    MethodKind: Instance
-    SwiftName: handleTextCheckingResults(_:forRange:types:options:orthography:wordCount:)
-  - Selector: 'rulerView:handleMouseDown:'
-    MethodKind: Instance
-    SwiftName: rulerView(_:handleMouseDownWith:)
-- Name: NSUserDefaultsController
-  Methods:
-  - Selector: 'initWithDefaults:initialValues:'
-    MethodKind: Instance
-    DesignatedInit: true
-- Name: NSWindowController
-  Methods:
-  - Selector: 'initWithWindow:'
-    MethodKind: Instance
-    DesignatedInit: true
-  - Selector: 'dismissController:'
-    MethodKind: Instance
-    SwiftName: 'dismissController(_:)'
-- Name: NSATSTypesetter
-  Methods:
-  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:'
-    MethodKind: Instance
-    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:)
-- Name: NSAccessibilityElement
-  Methods:
-  - Selector: 'accessibilityElementWithRole:frame:label:parent:'
-    MethodKind: Class
-    SwiftName: element(withRole:frame:label:parent:)
-- Name: NSAppearance
-  Methods:
-  - Selector: 'setCurrentAppearance:'
-    MethodKind: Class
-    SwiftName: setCurrent(_:)
-- Name: NSApplication
-  Methods:
-  - Selector: 'activateIgnoringOtherApps:'
-    MethodKind: Instance
-    SwiftName: activate(ignoringOtherApps:)
-  - Selector: 'runModalSession:'
-    MethodKind: Instance
-    SwiftName: runModalSession(_:)
-  - Selector: 'endModalSession:'
-    MethodKind: Instance
-    SwiftName: endModalSession(_:)
-  - Selector: 'reportException:'
-    MethodKind: Instance
-    SwiftName: reportException(_:)
-  - Selector: 'sendEvent:'
-    MethodKind: Instance
-    SwiftName: sendEvent(_:)
-  - Selector: 'postEvent:atStart:'
-    MethodKind: Instance
-    SwiftName: postEvent(_:atStart:)
-  - Selector: 'registerForRemoteNotificationTypes:'
-    MethodKind: Instance
-    SwiftName: registerForRemoteNotifications(matching:)
-  - Selector: 'searchString:inUserInterfaceItemString:searchRange:foundRange:'
-    MethodKind: Instance
-    SwiftName: searchString(_:inUserInterfaceItemString:range:found:)
-- Name: NSArrayController
-  Methods:
-  - Selector: 'addObjects:'
-    MethodKind: Instance
-    SwiftName: add(contentsOf:)
-  - Selector: 'insertObjects:atArrangedObjectIndexes:'
-    MethodKind: Instance
-    SwiftName: insert(contentsOf:atArrangedObjectIndexes:)
-  - Selector: 'removeObjectAtArrangedObjectIndex:'
-    MethodKind: Instance
-    SwiftName: remove(atArrangedObjectIndex:)
-  - Selector: 'removeObjectsAtArrangedObjectIndexes:'
-    MethodKind: Instance
-    SwiftName: remove(atArrangedObjectIndexes:)
-  - Selector: 'removeObjects:'
-    MethodKind: Instance
-    SwiftName: remove(contentsOf:)
-- Name: NSBezierPath
-  Methods:
-  - Selector: 'clipRect:'
-    MethodKind: Class
-    SwiftName: clip(_:)
-  - Selector: 'appendBezierPathWithRect:'
-    MethodKind: Instance
-    SwiftName: appendRect(_:)
-  - Selector: 'appendBezierPathWithPoints:count:'
-    MethodKind: Instance
-    SwiftName: appendPoints(_:count:)
-  - Selector: 'appendBezierPathWithOvalInRect:'
-    MethodKind: Instance
-    SwiftName: appendOval(in:)
-  - Selector: 'appendBezierPathWithArcWithCenter:radius:startAngle:endAngle:clockwise:'
-    MethodKind: Instance
-    SwiftName: appendArc(withCenter:radius:startAngle:endAngle:clockwise:)
-  - Selector: 'appendBezierPathWithArcWithCenter:radius:startAngle:endAngle:'
-    MethodKind: Instance
-    SwiftName: appendArc(withCenter:radius:startAngle:endAngle:)
-  - Selector: 'appendBezierPathWithArcFromPoint:toPoint:radius:'
-    MethodKind: Instance
-    SwiftName: appendArc(from:to:radius:)
-  - Selector: 'appendBezierPathWithGlyph:inFont:'
-    MethodKind: Instance
-    SwiftName: appendGlyph(_:in:)
-  - Selector: 'appendBezierPathWithGlyphs:count:inFont:'
-    MethodKind: Instance
-    SwiftName: appendGlyphs(_:count:in:)
-  - Selector: 'appendBezierPathWithPackedGlyphs:'
-    MethodKind: Instance
-    SwiftName: appendPackedGlyphs(_:)
-  - Selector: 'appendBezierPathWithRoundedRect:xRadius:yRadius:'
-    MethodKind: Instance
-    SwiftName: appendRoundedRect(_:xRadius:yRadius:)
-  Properties:
-  - Name: bezierPathByFlatteningPath
-    PropertyKind: Instance
-    SwiftName: flattened
-  - Name: bezierPathByReversingPath
-    PropertyKind: Instance
-    SwiftName: reversed
-- Name: NSBrowser
-  Methods:
-  - Selector: 'frameOfInsideOfColumn:'
-    MethodKind: Instance
-    SwiftName: frame(ofInsideOfColumn:)
-  - Selector: 'noteHeightOfRowsWithIndexesChanged:inColumn:'
-    MethodKind: Instance
-    SwiftName: noteHeightOfRowsWithIndexesChanged(_:inColumn:)
-- Name: NSColor
-  Methods:
-  - Selector: 'colorWithSRGBRed:green:blue:alpha:'
-    MethodKind: Instance
-    SwiftName: init(sRGBRed:green:blue:alpha:)
-  - Selector: 'blendedColorWithFraction:ofColor:'
-    MethodKind: Instance
-    SwiftName: blended(withFraction:of:)
-  Properties:
-  - Name: controlShadowColor
-    PropertyKind: Class
-    SwiftName: controlShadowColor
-  - Name: controlDarkShadowColor
-    PropertyKind: Class
-    SwiftName: controlDarkShadowColor
-  - Name: controlColor
-    PropertyKind: Class
-    SwiftName: controlColor
-  - Name: controlHighlightColor
-    PropertyKind: Class
-    SwiftName: controlHighlightColor
-  - Name: controlLightHighlightColor
-    PropertyKind: Class
-    SwiftName: controlLightHighlightColor
-  - Name: controlTextColor
-    PropertyKind: Class
-    SwiftName: controlTextColor
-  - Name: controlBackgroundColor
-    PropertyKind: Class
-    SwiftName: controlBackgroundColor
-  - Name: selectedControlColor
-    PropertyKind: Class
-    SwiftName: selectedControlColor
-  - Name: secondarySelectedControlColor
-    PropertyKind: Class
-    SwiftName: secondarySelectedControlColor
-  - Name: selectedControlTextColor
-    PropertyKind: Class
-    SwiftName: selectedControlTextColor
-  - Name: disabledControlTextColor
-    PropertyKind: Class
-    SwiftName: disabledControlTextColor
-  - Name: textColor
-    PropertyKind: Class
-    SwiftName: textColor
-  - Name: textBackgroundColor
-    PropertyKind: Class
-    SwiftName: textBackgroundColor
-  - Name: selectedTextColor
-    PropertyKind: Class
-    SwiftName: selectedTextColor
-  - Name: selectedTextBackgroundColor
-    PropertyKind: Class
-    SwiftName: selectedTextBackgroundColor
-  - Name: gridColor
-    PropertyKind: Class
-    SwiftName: gridColor
-  - Name: keyboardFocusIndicatorColor
-    PropertyKind: Class
-    SwiftName: keyboardFocusIndicatorColor
-  - Name: windowBackgroundColor
-    PropertyKind: Class
-    SwiftName: windowBackgroundColor
-  - Name: underPageBackgroundColor
-    PropertyKind: Class
-    SwiftName: underPageBackgroundColor
-  - Name: labelColor
-    PropertyKind: Class
-    SwiftName: labelColor
-  - Name: secondaryLabelColor
-    PropertyKind: Class
-    SwiftName: secondaryLabelColor
-  - Name: tertiaryLabelColor
-    PropertyKind: Class
-    SwiftName: tertiaryLabelColor
-  - Name: quaternaryLabelColor
-    PropertyKind: Class
-    SwiftName: quaternaryLabelColor
-  - Name: scrollBarColor
-    PropertyKind: Class
-    SwiftName: scrollBarColor
-  - Name: knobColor
-    PropertyKind: Class
-    SwiftName: knobColor
-  - Name: selectedKnobColor
-    PropertyKind: Class
-    SwiftName: selectedKnobColor
-  - Name: windowFrameColor
-    PropertyKind: Class
-    SwiftName: windowFrameColor
-  - Name: windowFrameTextColor
-    PropertyKind: Class
-    SwiftName: windowFrameTextColor
-  - Name: selectedMenuItemColor
-    PropertyKind: Class
-    SwiftName: selectedMenuItemColor
-  - Name: selectedMenuItemTextColor
-    PropertyKind: Class
-    SwiftName: selectedMenuItemTextColor
-  - Name: highlightColor
-    PropertyKind: Class
-    SwiftName: highlightColor
-  - Name: shadowColor
-    PropertyKind: Class
-    SwiftName: shadowColor
-  - Name: headerColor
-    PropertyKind: Class
-    SwiftName: headerColor
-  - Name: headerTextColor
-    PropertyKind: Class
-    SwiftName: headerTextColor
-  - Name: alternateSelectedControlColor
-    PropertyKind: Class
-    SwiftName: alternateSelectedControlColor
-  - Name: alternateSelectedControlTextColor
-    PropertyKind: Class
-    SwiftName: alternateSelectedControlTextColor
-- Name: NSColorList
-  Methods:
-  - Selector: 'insertColor:key:atIndex:'
-    MethodKind: Instance
-    SwiftName: insertColor(_:key:at:)
-- Name: NSColorPanel
-  Methods:
-  - Selector: 'dragColor:withEvent:fromView:'
-    MethodKind: Class
-    SwiftName: dragColor(_:with:from:)
-  - Selector: 'attachColorList:'
-    MethodKind: Instance
-    SwiftName: attachColorList(_:)
-  - Selector: 'detachColorList:'
-    MethodKind: Instance
-    SwiftName: detachColorList(_:)
-- Name: NSColorWell
-  Methods:
-  - Selector: 'drawWellInside:'
-    MethodKind: Instance
-    SwiftName: drawWell(inside:)
-- Name: NSComboBox
-  Methods:
-  - Selector: 'scrollItemAtIndexToTop:'
-    MethodKind: Instance
-    SwiftName: scrollItemAtIndexToTop(_:)
-  - Selector: 'addItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: addItem(withObjectValue:)
-  - Selector: 'addItemsWithObjectValues:'
-    MethodKind: Instance
-    SwiftName: addItems(withObjectValues:)
-  - Selector: 'insertItemWithObjectValue:atIndex:'
-    MethodKind: Instance
-    SwiftName: insertItem(withObjectValue:at:)
-  - Selector: 'removeItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: removeItem(withObjectValue:)
-  - Selector: 'selectItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: selectItem(withObjectValue:)
-  - Selector: 'indexOfItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: indexOfItem(withObjectValue:)
-- Name: NSComboBoxCell
-  Methods:
-  - Selector: 'scrollItemAtIndexToTop:'
-    MethodKind: Instance
-    SwiftName: scrollItemAtIndexToTop(_:)
-  - Selector: 'addItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: addItem(withObjectValue:)
-  - Selector: 'addItemsWithObjectValues:'
-    MethodKind: Instance
-    SwiftName: addItems(withObjectValues:)
-  - Selector: 'insertItemWithObjectValue:atIndex:'
-    MethodKind: Instance
-    SwiftName: insertItem(withObjectValue:at:)
-  - Selector: 'removeItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: removeItem(withObjectValue:)
-  - Selector: 'selectItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: selectItem(withObjectValue:)
-  - Selector: 'indexOfItemWithObjectValue:'
-    MethodKind: Instance
-    SwiftName: indexOfItem(withObjectValue:)
-- Name: NSFontCollection
-  Methods:
-  - Selector: 'renameFontCollectionWithName:visibility:toName:error:'
-    MethodKind: Class
-    SwiftName: rename(fromName:visibility:toName:)
-- Name: NSFontManager
-  Methods:
-  - Selector: 'removeFontDescriptor:fromCollection:'
-    MethodKind: Instance
-    SwiftName: removeFontDescriptor(_:fromCollection:)
-  - Selector: 'availableFontNamesWithTraits:'
-    MethodKind: Instance
-    SwiftName: availableFontNames(with:)
-- Name: NSObject
-  Methods:
-  - Selector: 'validModesForFontPanel:'
-    MethodKind: Class
-    SwiftName: validModesForFontPanel(_:)
-  - Selector: 'validModesForFontPanel:'
-    MethodKind: Instance
-    SwiftName: validModesForFontPanel(_:)
-  - Selector: 'valueClassForBinding:'
-    MethodKind: Class
-    SwiftName: valueClassForBinding(_:)
-  - Selector: 'valueClassForBinding:'
-    MethodKind: Instance
-    SwiftName: valueClassForBinding(_:)
-  - Selector: 'infoForBinding:'
-    MethodKind: Class
-    SwiftName: infoForBinding(_:)
-  - Selector: 'infoForBinding:'
-    MethodKind: Instance
-    SwiftName: infoForBinding(_:)
-  - Selector: 'optionDescriptionsForBinding:'
-    MethodKind: Class
-    SwiftName: optionDescriptionsForBinding(_:)
-  - Selector: 'optionDescriptionsForBinding:'
-    MethodKind: Instance
-    SwiftName: optionDescriptionsForBinding(_:)
-  - Selector: 'validateMenuItem:'
-    MethodKind: Class
-    SwiftName: validateMenuItem(_:)
-  - Selector: 'validateMenuItem:'
-    MethodKind: Instance
-    SwiftName: validateMenuItem(_:)
-  - Selector: 'validateToolbarItem:'
-    MethodKind: Class
-    SwiftName: validateToolbarItem(_:)
-  - Selector: 'validateToolbarItem:'
-    MethodKind: Instance
-    SwiftName: validateToolbarItem(_:)
-- Name: NSFontPanel
-  Methods:
-  - Selector: 'panelConvertFont:'
-    MethodKind: Instance
-    SwiftName: convert(_:)
-- Name: NSGraphicsContext
-  Methods:
-  - Selector: 'setCurrentContext:'
-    MethodKind: Class
-    SwiftName: setCurrent(_:)
-- Name: NSImage
-  Methods:
-  - Selector: 'initByReferencingURL:'
-    MethodKind: Instance
-    SwiftName: init(byReferencing:)
-  - Selector: 'hitTestRect:withImageDestinationRect:context:hints:flipped:'
-    MethodKind: Instance
-    SwiftName: hitTest(_:withDestinationRect:context:hints:flipped:)
-- Name: NSBundle
-  Methods:
-  - Selector: 'pathForImageResource:'
-    MethodKind: Instance
-    SwiftName: pathForImageResource(_:)
-  - Selector: 'URLForImageResource:'
-    MethodKind: Instance
-    SwiftName: urlForImageResource(_:)
-  - Selector: 'loadNibNamed:owner:topLevelObjects:'
-    MethodKind: Instance
-    SwiftName: loadNibNamed(_:owner:topLevelObjects:)
-- Name: NSLayoutAnchor
-  Methods:
-  - Selector: 'constraintEqualToAnchor:'
-    MethodKind: Instance
-    SwiftName: constraint(equalTo:)
-  - Selector: 'constraintGreaterThanOrEqualToAnchor:'
-    MethodKind: Instance
-    SwiftName: constraint(greaterThanOrEqualTo:)
-  - Selector: 'constraintLessThanOrEqualToAnchor:'
-    MethodKind: Instance
-    SwiftName: constraint(lessThanOrEqualTo:)
-  - Selector: 'constraintEqualToAnchor:constant:'
-    MethodKind: Instance
-    SwiftName: constraint(equalTo:constant:)
-  - Selector: 'constraintGreaterThanOrEqualToAnchor:constant:'
-    MethodKind: Instance
-    SwiftName: constraint(greaterThanOrEqualTo:constant:)
-  - Selector: 'constraintLessThanOrEqualToAnchor:constant:'
-    MethodKind: Instance
-    SwiftName: constraint(lessThanOrEqualTo:constant:)
-- Name: NSLayoutDimension
-  Methods:
-  - Selector: 'constraintEqualToConstant:'
-    MethodKind: Instance
-    SwiftName: constraint(equalToConstant:)
-  - Selector: 'constraintGreaterThanOrEqualToConstant:'
-    MethodKind: Instance
-    SwiftName: constraint(greaterThanOrEqualToConstant:)
-  - Selector: 'constraintLessThanOrEqualToConstant:'
-    MethodKind: Instance
-    SwiftName: constraint(lessThanOrEqualToConstant:)
-  - Selector: 'constraintEqualToAnchor:multiplier:'
-    MethodKind: Instance
-    SwiftName: constraint(equalTo:multiplier:)
-  - Selector: 'constraintGreaterThanOrEqualToAnchor:multiplier:'
-    MethodKind: Instance
-    SwiftName: constraint(greaterThanOrEqualTo:multiplier:)
-  - Selector: 'constraintLessThanOrEqualToAnchor:multiplier:'
-    MethodKind: Instance
-    SwiftName: constraint(lessThanOrEqualTo:multiplier:)
-  - Selector: 'constraintEqualToAnchor:multiplier:constant:'
-    MethodKind: Instance
-    SwiftName: constraint(equalTo:multiplier:constant:)
-  - Selector: 'constraintGreaterThanOrEqualToAnchor:multiplier:constant:'
-    MethodKind: Instance
-    SwiftName: constraint(greaterThanOrEqualTo:multiplier:constant:)
-  - Selector: 'constraintLessThanOrEqualToAnchor:multiplier:constant:'
-    MethodKind: Instance
-    SwiftName: constraint(lessThanOrEqualTo:multiplier:constant:)
-- Name: NSMenuItem
-  Properties:
-  - Name: isSeparatorItem
-    PropertyKind: Instance
-    SwiftName: isSeparator
-- Name: NSNib
-  Methods:
-  - Selector: 'instantiateWithOwner:topLevelObjects:'
-    MethodKind: Instance
-    SwiftName: instantiate(withOwner:topLevelObjects:)
-- Name: NSObjectController
-  Methods:
-  - Selector: 'validateUserInterfaceItem:'
-    MethodKind: Instance
-    SwiftName: validateUserInterfaceItem(_:)
-  - Selector: 'addObject:'
-    MethodKind: Instance
-    SwiftName: 'addObject(_:)'
-  - Selector: 'removeObject:'
-    MethodKind: Instance
-    SwiftName: 'removeObject(_:)'
-- Name: NSOpenGLContext
-  Methods:
-  - Selector: 'initWithFormat:shareContext:'
-    MethodKind: Instance
-    SwiftName: init?(format:shareWith:)
-- Name: NSPasteboard
-  Methods:
-  - Selector: 'canReadItemWithDataConformingToTypes:'
-    MethodKind: Instance
-    SwiftName: canReadItem(withDataConformingToTypes:)
-  - Selector: 'typesFilterableTo:'
-    MethodKind: Class
-    SwiftName: types(filterableTo:)
-  - Selector: 'prepareForNewContentsWithOptions:'
-    MethodKind: Instance
-    SwiftName: prepareForNewContents(with:)
-- Name: NSPopover
-  Methods:
-  - Selector: 'showRelativeToRect:ofView:preferredEdge:'
-    MethodKind: Instance
-    SwiftName: show(relativeTo:of:preferredEdge:)
-- Name: NSPrintOperation
-  Methods:
-  - Selector: 'setCurrentOperation:'
-    MethodKind: Class
-    SwiftName: setCurrent(_:)
-- Name: NSResponder
-  Methods:
-  - Selector: 'shouldBeTreatedAsInkEvent:'
-    MethodKind: Instance
-    SwiftName: shouldBeTreatedAsInkEvent(_:)
-  - Selector: 'performKeyEquivalent:'
-    MethodKind: Instance
-    SwiftName: performKeyEquivalent(with:)
-  - Selector: 'mouseDown:'
-    MethodKind: Instance
-    SwiftName: mouseDown(with:)
-  - Selector: 'rightMouseDown:'
-    MethodKind: Instance
-    SwiftName: rightMouseDown(with:)
-  - Selector: 'otherMouseDown:'
-    MethodKind: Instance
-    SwiftName: otherMouseDown(with:)
-  - Selector: 'mouseUp:'
-    MethodKind: Instance
-    SwiftName: mouseUp(with:)
-  - Selector: 'rightMouseUp:'
-    MethodKind: Instance
-    SwiftName: rightMouseUp(with:)
-  - Selector: 'otherMouseUp:'
-    MethodKind: Instance
-    SwiftName: otherMouseUp(with:)
-  - Selector: 'mouseMoved:'
-    MethodKind: Instance
-    SwiftName: mouseMoved(with:)
-  - Selector: 'mouseDragged:'
-    MethodKind: Instance
-    SwiftName: mouseDragged(with:)
-  - Selector: 'scrollWheel:'
-    MethodKind: Instance
-    SwiftName: scrollWheel(with:)
-  - Selector: 'rightMouseDragged:'
-    MethodKind: Instance
-    SwiftName: rightMouseDragged(with:)
-  - Selector: 'otherMouseDragged:'
-    MethodKind: Instance
-    SwiftName: otherMouseDragged(with:)
-  - Selector: 'mouseEntered:'
-    MethodKind: Instance
-    SwiftName: mouseEntered(with:)
-  - Selector: 'mouseExited:'
-    MethodKind: Instance
-    SwiftName: mouseExited(with:)
-  - Selector: 'keyDown:'
-    MethodKind: Instance
-    SwiftName: keyDown(with:)
-  - Selector: 'keyUp:'
-    MethodKind: Instance
-    SwiftName: keyUp(with:)
-  - Selector: 'flagsChanged:'
-    MethodKind: Instance
-    SwiftName: flagsChanged(with:)
-  - Selector: 'tabletPoint:'
-    MethodKind: Instance
-    SwiftName: tabletPoint(with:)
-  - Selector: 'tabletProximity:'
-    MethodKind: Instance
-    SwiftName: tabletProximity(with:)
-  - Selector: 'cursorUpdate:'
-    MethodKind: Instance
-    SwiftName: cursorUpdate(with:)
-  Properties:
-  - Name: nextResponder
-    PropertyKind: Instance
-    SwiftName: nextResponder
-- Name: NSScroller
-  Methods:
-  - Selector: 'drawArrow:highlight:'
-    MethodKind: Instance
-    SwiftName: drawArrow(_:highlight:)
-  - Selector: 'trackKnob:'
-    MethodKind: Instance
-    SwiftName: trackKnob(with:)
-  - Selector: 'trackScrollButtons:'
-    MethodKind: Instance
-    SwiftName: trackScrollButtons(with:)
-  - Selector: 'scrollWheel:'
-    MethodKind: Instance
-    SwiftName: scrollWheel(with:)
-- Name: NSSharingServicePicker
-  Methods:
-  - Selector: 'showRelativeToRect:ofView:preferredEdge:'
-    MethodKind: Instance
-    SwiftName: show(relativeTo:of:preferredEdge:)
-- Name: NSSlider
-  Methods:
-  - Selector: 'acceptsFirstMouse:'
-    MethodKind: Instance
-    SwiftName: acceptsFirstMouse(for:)
-- Name: NSSliderCell
-  Methods:
-  - Selector: 'knobRectFlipped:'
-    MethodKind: Instance
-    SwiftName: knobRect(flipped:)
-  - Selector: 'barRectFlipped:'
-    MethodKind: Instance
-    SwiftName: barRect(flipped:)
-- Name: NSSpeechSynthesizer
-  Methods:
-  - Selector: 'phonemesFromText:'
-    MethodKind: Instance
-    SwiftName: phonemes(from:)
-- Name: NSSpellChecker
-  Methods:
-  - Selector: 'ignoredWordsInSpellDocumentWithTag:'
-    MethodKind: Instance
-    SwiftName: ignoredWords(inSpellDocumentWithTag:)
-- Name: NSStatusBar
-  Methods:
-  - Selector: 'removeStatusItem:'
-    MethodKind: Instance
-    SwiftName: removeStatusItem(_:)
-- Name: NSString
-  Methods:
-  - Selector: 'sizeWithAttributes:'
-    MethodKind: Instance
-    SwiftName: size(withAttributes:)
-- Name: NSTabView
-  Methods:
-  - Selector: 'selectTabViewItemAtIndex:'
-    MethodKind: Instance
-    SwiftName: selectTabViewItem(at:)
-  - Selector: 'selectTabViewItemWithIdentifier:'
-    MethodKind: Instance
-    SwiftName: selectTabViewItem(withIdentifier:)
-  - Selector: 'addTabViewItem:'
-    MethodKind: Instance
-    SwiftName: addTabViewItem(_:)
-  - Selector: 'indexOfTabViewItem:'
-    MethodKind: Instance
-    SwiftName: indexOfTabViewItem(_:)
-- Name: NSTabViewItem
-  Methods:
-  - Selector: 'sizeOfLabel:'
-    MethodKind: Instance
-    SwiftName: sizeOfLabel(_:)
-- Name: NSToolbar
-  Methods:
-  - Selector: 'setConfigurationFromDictionary:'
-    MethodKind: Instance
-    SwiftName: setConfiguration(_:)
-  Properties:
-  - Name: configurationDictionary
-    PropertyKind: Instance
-    SwiftName: configuration
-- Name: NSTreeNode
-  Methods:
-  - Selector: 'descendantNodeAtIndexPath:'
-    MethodKind: Instance
-    SwiftName: descendant(at:)
-  Properties:
-  - Name: childNodes
-    PropertyKind: Instance
-    SwiftName: children
-  - Name: mutableChildNodes
-    PropertyKind: Instance
-    SwiftName: mutableChildren
-- Name: NSViewController
-  Methods:
-  - Selector: 'dismissViewController:'
-    MethodKind: Instance
-    SwiftName: 'dismissViewController(_:)'
-  - Selector: 'dismissController:'
-    MethodKind: Instance
-    SwiftName: 'dismissController:(_:)'
-  - Selector: 'presentViewController:animator:'
-    MethodKind: Instance
-    SwiftName: 'presentViewController(_:animator:)'
-  - Selector: 'presentViewControllerAsSheet:'
-    MethodKind: Instance
-    SwiftName: 'presentViewControllerAsSheet(_:)'
-  - Selector: 'presentViewControllerAsModalWindow:'
-    MethodKind: Instance
-    SwiftName: 'presentViewControllerAsModalWindow(_:)'
-  - Selector: 'presentViewController:asPopoverRelativeToRect:ofView:preferredEdge:behavior:'
-    MethodKind: Instance
-    SwiftName: 'presentViewController(_:asPopoverRelativeTo:of:preferredEdge:behavior:)'
-- Name: NSWorkspace
-  Methods:
-  - Selector: 'absolutePathForAppBundleWithIdentifier:'
-    MethodKind: Instance
-    SwiftName: absolutePathForApplication(withBundleIdentifier:)
-  - Selector: 'launchAppWithBundleIdentifier:options:additionalEventParamDescriptor:launchIdentifier:'
-    MethodKind: Instance
-    SwiftName: launchApplication(withBundleIdentifier:options:additionalEventParamDescriptor:launchIdentifier:)
-- Name: NSAccessibilityCustomRotorSearchParameters
-  SwiftName: NSAccessibilityCustomRotor.SearchParameters
-- Name: NSAccessibilityCustomRotorItemResult
-  SwiftName: NSAccessibilityCustomRotor.ItemResult
-- Name: NSGroupTouchBarItem
-  Methods:
-  - Selector: 'groupItemWithIdentifier:items:'
-    MethodKind: Class
-    SwiftName: init(identifier:items:)
-  - Selector: 'groupItemWithIdentifier:items:allowedCompressionOptions:'
-    MethodKind: Class
-    SwiftName: init(identifier:items:allowedCompressionOptions:)
-  - Selector: 'alertStyleGroupItemWithIdentifier:'
-    MethodKind: Class
-    SwiftName: init(alertStyleWithIdentifier:)
-- Name: NSUserInterfaceCompressionOptions
-  Methods:
-  - Selector: 'initWithCompressionOptions:'
-    MethodKind: Instance
-    SwiftName: init(options:)
-  - Selector: 'optionsByAddingOptions:'
-    MethodKind: Instance
-    SwiftName: union(_:)
-  - Selector: 'optionsByRemovingOptions:'
-    MethodKind: Instance
-    SwiftName: subtracting(_:)
-  Properties:
-  - Name: hideImagesOption
-    PropertyKind: Class
-    SwiftName: hideImages
-  - Name: hideTextOption
-    PropertyKind: Class
-    SwiftName: hideText
-  - Name: reduceMetricsOption
-    PropertyKind: Class
-    SwiftName: reduceMetrics
-  - Name: breakEqualWidthsOption
-    PropertyKind: Class
-    SwiftName: breakEqualWidths
-  - Name: standardOptions
-    PropertyKind: Class
-    SwiftName: standardOptions
-- Name: NSCompressionGroupTouchBarItem
-  Methods:
-  - Selector: 'alertCompressionGroupItemWithIdentifier:'
-    MethodKind: Class
-    SwiftName: init(alertGroupWithIdentifier:)
-  - Selector: 'compressionGroupItemWithIdentifier:allowedOptions:'
-    MethodKind: Class
-    SwiftName: init(identifier:allowedOptions:)
-- Name: NSTextField
-  Methods:
-  - Selector: 'labelWithString:'
-    MethodKind: Class
-    SwiftName: init(labelWithString:)
-  - Selector: 'wrappingLabelWithString:'
-    MethodKind: Class
-    SwiftName: init(wrappingLabelWithString:)
-  - Selector: 'labelWithAttributedString:'
-    MethodKind: Class
-    SwiftName: init(labelWithAttributedString:)
-- Name: NSSliderAccessoryBehavior
-  Properties:
-  - Name: 'automaticBehavior'
-    PropertyKind: Class
-    SwiftName: automatic
-  - Name: 'valueStepBehavior'
-    PropertyKind: Class
-    SwiftName: valueStep
-  - Name: 'valueResetBehavior'
-    PropertyKind: Class
-    SwiftName: valueReset
-- Name: NSSplitViewItem
-  Methods:
-  - Selector: 'sidebarWithViewController:'
-    MethodKind: Class
-    SwiftName: init(sidebarWithViewController:)
-  - Selector: 'contentListWithViewController:'
-    MethodKind: Class
-    SwiftName: init(contentListWithViewController:)
-Protocols:
-- Name: NSAccessibility
-  Methods:
-  - Selector: 'accessibilityRangeForPosition:'
-    MethodKind: Instance
-    SwiftName: accessibilityRange(for:)
-- Name: NSApplicationDelegate
-  Methods:
-  - Selector: 'applicationShouldTerminateAfterLastWindowClosed:'
-    MethodKind: Instance
-    SwiftName: applicationShouldTerminateAfterLastWindowClosed(_:)
-- Name: NSColorPickingDefault
-  Methods:
-  - Selector: 'attachColorList:'
-    MethodKind: Instance
-    SwiftName: attachColorList(_:)
-  - Selector: 'detachColorList:'
-    MethodKind: Instance
-    SwiftName: detachColorList(_:)
-- Name: NSDraggingDestination
-  Methods:
-  - Selector: 'prepareForDragOperation:'
-    MethodKind: Instance
-    SwiftName: prepareForDragOperation(_:)
-  - Selector: 'updateDraggingItemsForDrag:'
-    MethodKind: Instance
-    SwiftName: updateDraggingItemsForDrag(_:)
-- Name: NSPasteboardItemDataProvider
-  Methods:
-  - Selector: 'pasteboardFinishedWithDataProvider:'
-    MethodKind: Instance
-    SwiftName: pasteboardFinishedWithDataProvider(_:)
-- Name: NSTabViewDelegate
-  Methods:
-  - Selector: 'tabViewDidChangeNumberOfTabViewItems:'
-    MethodKind: Instance
-    SwiftName: tabViewDidChangeNumberOfTabViewItems(_:)
-- Name: NSTextAttachmentCell
-  Methods:
-  - Selector: 'trackMouse:inRect:ofView:untilMouseUp:'
-    MethodKind: Instance
-    SwiftName: trackMouse(with:in:of:untilMouseUp:)
-  - Selector: 'trackMouse:inRect:ofView:atCharacterIndex:untilMouseUp:'
-    MethodKind: Instance
-    SwiftName: trackMouse(with:in:of:atCharacterIndex:untilMouseUp:)
-- Name: NSUserInterfaceValidations
-  Methods:
-  - Selector: 'validateUserInterfaceItem:'
-    MethodKind: Instance
-    SwiftName: validateUserInterfaceItem(_:)
-- Name: NSWindowDelegate
-  Methods:
-  - Selector: 'windowDidFailToEnterFullScreen:'
-    MethodKind: Instance
-    SwiftName: windowDidFailToEnterFullScreen(_:)
-  - Selector: 'windowDidFailToExitFullScreen:'
-    MethodKind: Instance
-    SwiftName: windowDidFailToExitFullScreen(_:)
-- Name: NSUserInterfaceCompression
-  Methods:
-  - Selector: 'compressWithPrioritizedCompressionOptions:'
-    MethodKind: Instance
-    SwiftName: compress(withPrioritizedCompressionOptions:)
-  - Selector: 'minimumSizeWithPrioritizedCompressionOptions:'
-    MethodKind: Instance
-    SwiftName: minimumSize(withPrioritizedCompressionOptions:)
-Tags:
-- Name: NSLevelIndicatorPlaceholderVisibility
-  SwiftName: NSLevelIndicator.PlaceholderVisibility
-- Name: NSProgressIndicatorThickness
-  SwiftName: NSProgressIndicator.Thickness
-  Availability: nonswift
-  AvailabilityMsg: "Use 'NSProgressIndicator.sizeToFit()' instead"
-- Name: __aFlags
-  Availability: nonswift
-- Name: __aSettings
-  Availability: nonswift
-- Name: __appFlags
-  Availability: nonswift
-- Name: __arrayControllerFlags
-  Availability: nonswift
-- Name: __bitmapRepFlags
-  Availability: nonswift
-- Name: __bFlags
-  Availability: nonswift
-- Name: __Brflags
-  Availability: nonswift
-- Name: __BCFlags
-  Availability: nonswift
-- Name: __BCFlags2
-  Availability: nonswift
-- Name: __CFlags
-  Availability: nonswift
-- Name: __cvFlags
-  Availability: nonswift
-- Name: __cwFlags
-  Availability: nonswift
-- Name: __cbcFlags
-  Availability: nonswift
-- Name: __conFlags
-  Availability: nonswift
-- Name: __bindingsControllerFlags
-  Availability: nonswift
-- Name: __dateCellFlags
-  Availability: nonswift
-- Name: __dictionaryControllerFlags
-  Availability: nonswift
-- Name: __docFlags
-  Availability: nonswift
-- Name: __fFlags
-  Availability: nonswift
-- Name: __fpFlags
-  Availability: nonswift
-- Name: __imageFlags
-  Availability: nonswift
-- Name: __ICFlags
-  Availability: nonswift
-- Name: __repFlags
-  Availability: nonswift
-- Name: __IVFlags
-  Availability: nonswift
-- Name: __lmFlags
-  Availability: nonswift
-- Name: __MFlags
-  Availability: nonswift
-- Name: __mFlags
-  Availability: nonswift
-- Name: __miFlags
-  Availability: nonswift
-- Name: __micFlags
-  Availability: nonswift
-- Name: __objectControllerFlags
-  Availability: nonswift
-- Name: __OvFlags
-  Availability: nonswift
-- Name: __pcDelegateFlags
-  Availability: nonswift
-- Name: __pcFlags
-  Availability: nonswift
-- Name: __pgrFlags
-  Availability: nonswift
-- Name: __pbFlags
-  Availability: nonswift
-- Name: __pbcFlags
-  Availability: nonswift
-- Name: __progressIndicatorFlags
-  Availability: nonswift
-- Name: __rFlags
-  Availability: nonswift
-- Name: __SPFlags
-  Availability: nonswift
-- Name: __sFlags2
-  Availability: nonswift
-- Name: __SFlags
-  Availability: nonswift
-- Name: __sfFlags
-  Availability: nonswift
-- Name: __sliderCellFlags
-  Availability: nonswift
-- Name: __scFlags
-  Availability: nonswift
-- Name: __colFlags
-  Availability: nonswift
-- Name: __TvFlags
-  Availability: nonswift
-- Name: __NSTabViewTypeFlags
-  Availability: nonswift
-- Name: __NSTabViewDelegateRespondTo
-  Availability: nonswift
-- Name: __NSTabViewFlags
-  Availability: nonswift
-- Name: __tviFlags
-  Availability: nonswift
-- Name: __tcFlags
-  Availability: nonswift
-- Name: __tfFlags
-  Availability: nonswift
-- Name: __tbFlags
-  Availability: nonswift
-- Name: __tbiFlags
-  Availability: nonswift
-- Name: __treeControllerFlags
-  Availability: nonswift
-- Name: __NSTreeNodeFlags
-  Availability: nonswift
-- Name: __userDefaultsControllerFlags
-  Availability: nonswift
-- Name: __VFlags
-  Availability: nonswift
-- Name: __VFlags2
-  Availability: nonswift
-- Name: __wFlags
-  Availability: nonswift
-- Name: __wcFlags
-  Availability: nonswift
-- Name: _colorListFlags
-  Availability: nonswift
-- Name: _cursorFlags
-  Availability: nonswift
-- Name: _fmFlags
-  Availability: nonswift
-- Name: _NSNibFlags
-  Availability: nonswift
-- Name: _sFlags
-  Availability: nonswift
-- Name: _storyboardFlags
-  Availability: nonswift
-- Name: __gtbiFlags
-  Availability: nonswift
-- Name: NSFontAssetRequestOptions
-  SwiftName: NSFontAssetRequest.Options
-- Name: NSSpellingState
-  SwiftName: NSAttributedString.SpellingState
-- Name: NSFontDescriptorSymbolicTraits
-  SwiftName: NSFontDescriptor.SymbolicTraits
-- Name: NSFontPanelModeMask
-  SwiftName: NSFontPanel.ModeMask
-- Name: NSAccessibilityCustomRotorSearchDirection
-  SwiftName: NSAccessibilityCustomRotor.SearchDirection
-- Name: NSAccessibilityCustomRotorType
-  SwiftName: NSAccessibilityCustomRotor.RotorType
-- Name: NSAlertStyle
-  SwiftName: NSAlert.Style
-- Name: NSAnimationBlockingMode
-  SwiftName: NSAnimation.BlockingMode
-- Name: NSAnimationCurve
-  SwiftName: NSAnimation.Curve
-- Name: NSApplicationActivationPolicy
-  SwiftName: NSApplication.ActivationPolicy
-- Name: NSApplicationActivationOptions
-  SwiftName: NSApplication.ActivationOptions
-- Name: NSApplicationDelegateReply
-  SwiftName: NSApplication.DelegateReply
-- Name: NSApplicationOcclusionState
-  SwiftName: NSApplication.OcclusionState
-- Name: NSApplicationPrintReply
-  SwiftName: NSApplication.PrintReply
-- Name: NSApplicationPresentationOptions
-  SwiftName: NSApplication.PresentationOptions
-- Name: NSRemoteNotificationType
-  SwiftName: NSApplication.RemoteNotificationType
-- Name: NSRequestUserAttentionType
-  SwiftName: NSApplication.RequestUserAttentionType
-- Name: NSApplicationTerminateReply
-  SwiftName: NSApplication.TerminateReply
-- Name: NSWindowListOptions
-  SwiftName: NSApplication.WindowListOptions
-- Name: NSBezierPathElement
-  SwiftName: NSBezierPath.ElementType
-- Name: NSLineCapStyle
-  SwiftName: NSBezierPath.LineCapStyle
-- Name: NSLineJoinStyle
-  SwiftName: NSBezierPath.LineJoinStyle
-- Name: NSWindingRule
-  SwiftName: NSBezierPath.WindingRule
-- Name: NSBitmapImageFileType
-  SwiftName: NSBitmapImageRep.FileType
-- Name: NSBitmapFormat
-  SwiftName: NSBitmapImageRep.Format
-- Name: NSImageRepLoadStatus
-  SwiftName: NSBitmapImageRep.LoadStatus
-- Name: NSTIFFCompression
-  SwiftName: NSBitmapImageRep.TIFFCompression
-- Name: NSTitlePosition
-  SwiftName: NSBox.TitlePosition
-- Name: NSBoxType
-  SwiftName: NSBox.BoxType
-- Name: NSBrowserColumnResizingType
-  SwiftName: NSBrowser.ColumnResizingType
-- Name: NSBrowserDropOperation
-  SwiftName: NSBrowser.DropOperation
-- Name: NSButtonType
-  SwiftName: NSButton.ButtonType
-- Name: NSBezelStyle
-  SwiftName: NSButton.BezelStyle
-- Name: NSGradientType
-  SwiftName: NSButton.GradientType
-- Name: NSCellAttribute
-  SwiftName: NSCell.Attribute
-- Name: NSCellHitResult
-  SwiftName: NSCell.HitResult
-- Name: NSCellStyleMask
-  SwiftName: NSCell.StyleMask
-- Name: NSCellType
-  SwiftName: NSCell.CellType
-- Name: NSCellImagePosition
-  SwiftName: NSControl.ImagePosition
-- Name: NSControlSize
-  SwiftName: NSControl.ControlSize
-- Name: NSCollectionViewDropOperation
-  SwiftName: NSCollectionView.DropOperation
-- Name: NSCollectionViewScrollDirection
-  SwiftName: NSCollectionView.ScrollDirection
-- Name: NSCollectionViewScrollPosition
-  SwiftName: NSCollectionView.ScrollPosition
-- Name: NSCollectionUpdateAction
-  SwiftName: NSCollectionView.UpdateAction
-- Name: NSCollectionViewItemHighlightState
-  SwiftName: NSCollectionViewItem.HighlightState
-- Name: NSColorPanelMode
-  SwiftName: NSColorPanel.Mode
-- Name: NSColorPanelOptions
-  SwiftName: NSColorPanel.Options
-- Name: NSColorSpaceModel
-  SwiftName: NSColorSpace.Model
-- Name: NSDatePickerElementFlags
-  SwiftName: NSDatePicker.ElementFlags
-- Name: NSDatePickerMode
-  SwiftName: NSDatePicker.Mode
-- Name: NSDatePickerStyle
-  SwiftName: NSDatePicker.Style
-- Name: NSDocumentChangeType
-  SwiftName: NSDocument.ChangeType
-- Name: NSSaveOperationType
-  SwiftName: NSDocument.SaveOperationType
-- Name: NSDrawerState
-  SwiftName: NSDrawer.State
-- Name: NSEventButtonMask
-  SwiftName: NSEvent.ButtonMask
-- Name: NSEventType
-  SwiftName: NSEvent.EventType
-- Name: NSEventMask
-  SwiftName: NSEvent.EventTypeMask
-- Name: NSEventGestureAxis
-  SwiftName: NSEvent.GestureAxis
-- Name: NSEventModifierFlags
-  SwiftName: NSEvent.ModifierFlags
-- Name: NSEventPhase
-  SwiftName: NSEvent.Phase
-- Name: NSPointingDeviceType
-  SwiftName: NSEvent.PointingDeviceType
-- Name: NSPressureBehavior
-  SwiftName: NSEvent.PressureBehavior
-- Name: NSEventSubtype
-  SwiftName: NSEvent.EventSubtype
-- Name: NSEventSwipeTrackingOptions
-  SwiftName: NSEvent.SwipeTrackingOptions
-- Name: NSFontCollectionMatchingOptionKey
-  SwiftName: NSFontCollection.MatchingOptionKey
-- Name: NSFontCollectionVisibility
-  SwiftName: NSFontCollection.Visibility
-- Name: NSFontManagerCollectionOptions
-  SwiftName: NSFontManager.CollectionOptions
-- Name: NSFontManagerFontAction
-  SwiftName: NSFontManager.FontAction
-- Name: NSFontManagerTraitMask
-  SwiftName: NSFontManager.TraitMask
-- Name: NSGestureRecognizerState
-  SwiftName: NSGestureRecognizer.State
-- Name: NSGradientDrawingOptions
-  SwiftName: NSGradient.DrawingOptions
-- Name: NSGridCellPlacement
-  SwiftName: NSGridCell.Placement
-- Name: NSGridRowAlignment
-  SwiftName: NSGridRow.Alignment
-- Name: NSHapticFeedbackPattern
-  SwiftName: NSHapticFeedbackManager.FeedbackPattern
-- Name: NSHapticFeedbackPerformanceTime
-  SwiftName: NSHapticFeedbackManager.PerformanceTime
-- Name: NSImageCacheMode
-  SwiftName: NSImage.CacheMode
-- Name: NSImageInteroplation
-  SwiftName: NSImage.Interpolation
-- Name: NSImageLayoutDirection
-  SwiftName: NSImage.LayoutDirection
-- Name: NSImageLoadStatus
-  SwiftName: NSImage.LoadStatus
-- Name: NSImageResizingMode
-  SwiftName: NSImage.ResizingMode
-- Name: NSImageFrameStyle
-  SwiftName: NSImageView.FrameStyle
-- Name: NSLayoutAttribute
-  SwiftName: NSLayoutConstraint.Attribute
-- Name: NSLayoutFormatOptions
-  SwiftName: NSLayoutConstraint.FormatOptions
-- Name: NSLayoutConstraintOrientation
-  SwiftName: NSLayoutConstraint.Orientation
-- Name: NSLayoutRelation
-  SwiftName: NSLayoutConstraint.Relation
-- Name: NSLevelIndicatorStyle
-  SwiftName: NSLevelIndicator.Style
-- Name: NSMatrixMode
-  SwiftName: NSMatrix.Mode
-- Name: NSMediaLibrary
-  SwiftName: NSMediaLibraryBrowserController.Library
-- Name: NSMenuProperties
-  SwiftName: NSMenu.Properties
-- Name: NSOpenGLContextParameter
-  SwiftName: NSOpenGLContext.Parameter
-- Name: NSPageControllerTransitionStyle
-  SwiftName: NSPageController.TransitionStyle
-- Name: NSPasteboardContentsOptions
-  SwiftName: NSPasteboard.ContentsOptions
-- Name: NSPasteboardReadingOptions
-  SwiftName: NSPasteboard.ReadingOptions
-- Name: NSPasteboardWritingOptions
-  SwiftName: NSPasteboard.WritingOptions
-- Name: NSLineBreakMode
-  SwiftName: NSParagraphStyle.LineBreakMode
-- Name: NSTextTabType
-  SwiftName: NSParagraphStyle.TextTabType
-- Name: NSPathStyle
-  SwiftName: NSPathControl.Style
-- Name: NSPDFPanelOptions
-  SwiftName: NSPDFPanel.Options
-- Name: NSPopoverAppearance
-  SwiftName: NSPopover.Appearance
-- Name: NSPopoverBehavior
-  SwiftName: NSPopover.Behavior
-- Name: NSPopUpArrowPosition
-  SwiftName: NSPopUpButton.ArrowPosition
-- Name: NSPrinterTableStatus
-  SwiftName: NSPrinter.TableStatus
-- Name: NSPaperOrientation
-  SwiftName: NSPrintInfo.PaperOrientation
-- Name: NSPrintingPaginationMode
-  SwiftName: NSPrintInfo.PaginationMode
-- Name: NSPrintingOrientation
-  SwiftName: NSPrintInfo.Orientation
-- Name: NSPrintingPageOrder
-  SwiftName: NSPrintOperation.PageOrder
-- Name: NSPrintRenderingQuality
-  SwiftName: NSPrintOperation.RenderingQuality
-- Name: NSPrintPanelOptions
-  SwiftName: NSPrintPanel.Options
-- Name: NSProgressIndicatorStyle
-  SwiftName: NSProgressIndicator.Style
-- Name: NSRuleEditorNestingMode
-  SwiftName: NSRuleEditor.NestingMode
-- Name: NSRuleEditorRowType
-  SwiftName: NSRuleEditor.RowType
-- Name: NSRulerOrientation
-  SwiftName: NSRulerView.Orientation
-- Name: NSScrollerArrow
-  SwiftName: NSScroller.Arrow
-- Name: NSScrollArrowPosition
-  SwiftName: NSScroller.ArrowPosition
-- Name: NSScrollerKnobStyle
-  SwiftName: NSScroller.KnobStyle
-- Name: NSScrollerPart
-  SwiftName: NSScroller.Part
-- Name: NSScrollerStyle
-  SwiftName: NSScroller.Style
-- Name: NSUsableScrollerParts
-  SwiftName: NSScroller.UsableParts
-- Name: NSScrollElasticity
-  SwiftName: NSScrollView.Elasticity
-- Name: NSScrollViewFindBarPosition
-  SwiftName: NSScrollView.FindBarPosition
-- Name: NSScrubberAlignment
-  SwiftName: NSScrubber.Alignment
-- Name: NSScrubberMode
-  SwiftName: NSScrubber.Mode
-- Name: NSSegmentStyle
-  SwiftName: NSSegmentedControl.Style
-- Name: NSSegmentSwitchTracking
-  SwiftName: NSSegmentedControl.SwitchTracking
-- Name: NSCloudKitSharingServiceOptions
-  SwiftName: NSSharingService.CloudKitOptions
-- Name: NSSharingContentScope
-  SwiftName: NSSharingService.SharingContentScope
-- Name: NSTickMarkPosition
-  SwiftName: NSSlider.TickMarkPosition
-- Name: NSSliderType
-  SwiftName: NSSlider.SliderType
-- Name: NSSpeechBoundary
-  SwiftName: NSSpeechSynthesizer.Boundary
-- Name: NSCorrectionResponse
-  SwiftName: NSSpellChecker.CorrectionResponse
-- Name: NSCorrectionIndicatorType
-  SwiftName: NSSpellChecker.CorrectionIndicatorType
-- Name: NSSplitViewDividerStyle
-  SwiftName: NSSplitView.DividerStyle
-- Name: NSSplitViewItemBehavior
-  SwiftName: NSSplitViewItem.Behavior
-- Name: NSSplitViewItemCollapseBehavior
-  SwiftName: NSSplitViewItem.CollapseBehavior
-- Name: NSStackViewGravity
-  SwiftName: NSStackView.Gravity
-- Name: NSStackViewDistribution
-  SwiftName: NSStackView.Distribution
-- Name: NSSegmentDistribution
-  SwiftName: NSSegmentedControl.Distribution
-- Name: NSStatusItemBehavior
-  SwiftName: NSStatusItem.Behavior
-- Name: NSStringDrawingOptions
-  SwiftName: NSString.DrawingOptions
-- Name: NSTableColumnResizingOptions
-  SwiftName: NSTableColumn.ResizingOptions
-- Name: NSTableViewAnimationOptions
-  SwiftName: NSTableView.AnimationOptions
-- Name: NSTableViewColumnAutoresizingStyle
-  SwiftName: NSTableView.ColumnAutoresizingStyle
-- Name: NSTableViewDraggingDestinationFeedbackStyle
-  SwiftName: NSTableView.DraggingDestinationFeedbackStyle
-- Name: NSTableViewDropOperation
-  SwiftName: NSTableView.DropOperation
-- Name: NSTableViewGridLineStyle
-  SwiftName: NSTableView.GridLineStyle
-- Name: NSTableRowActionEdge
-  SwiftName: NSTableView.RowActionEdge
-- Name: NSTableViewRowSizeStyle
-  SwiftName: NSTableView.RowSizeStyle
-- Name: NSTableViewSelectionHighlightStyle
-  SwiftName: NSTableView.SelectionHighlightStyle
-- Name: NSTableViewRowActionStyle
-  SwiftName: NSTableViewRowAction.Style
-- Name: NSTabPosition
-  SwiftName: NSTabView.TabPosition
-- Name: NSTabViewBorderType
-  SwiftName: NSTabView.TabViewBorderType
-- Name: NSTabViewType
-  SwiftName: NSTabView.TabType
-- Name: NSTabViewControllerTabStyle
-  SwiftName: NSTabViewController.TabStyle
-- Name: NSTabState
-  SwiftName: NSTabViewItem.State
-- Name: NSTextFieldBezelStyle
-  SwiftName: NSTextField.BezelStyle
-- Name: NSTextFinderAction
-  SwiftName: NSTextFinder.Action
-- Name: NSTextFinderMatchingType
-  SwiftName: NSTextFinder.MatchingType
-- Name: NSTextListOptions
-  SwiftName: NSTextList.Options
-- Name: NSTextViewFindPanelAction
-  SwiftName: NSTextView.FindPanelAction
-- Name: NSTextViewFindPanelSubstringMatchType
-  SwiftName: NSTextView.FindPanelSubstringMatchType
-- Name: NSTextViewSelectionAffinity
-  SwiftName: NSTextView.SelectionAffinity
-- Name: NSTextViewSelectionGranularity
-  SwiftName: NSTextView.SelectionGranularity
-- Name: NSTokenStyle
-  SwiftName: NSTokenField.TokenStyle
-- Name: NSToolbarDisplayMode
-  SwiftName: NSToolbar.DisplayMode
-- Name: NSToolbarSizeMode
-  SwiftName: NSToolbar.SizeMode
-- Name: NSTouchPhase
-  SwiftName: NSTouch.Phase
-- Name: NSTouchType
-  SwiftName: NSTouch.TouchType
-- Name: NSTouchTypeMask
-  SwiftName: NSTouch.TouchTypeMask
-- Name: NSTrackingAreaOptions
-  SwiftName: NSTrackingArea.Options
-- Name: NSAutoresizingMaskOptions
-  SwiftName: NSView.AutoresizingMask
-- Name: NSBackgroundStyle
-  SwiftName: NSView.BackgroundStyle
-- Name: NSViewLayerContentsRedrawPolicy
-  SwiftName: NSView.LayerContentsRedrawPolicy
-- Name: NSViewLayerContentsPlacement
-  SwiftName: NSView.LayerContentsPlacement
-- Name: NSViewControllerTransitionOptions
-  SwiftName: NSViewController.TransitionOptions
-- Name: NSVisualEffectBlendingMode
-  SwiftName: NSVisualEffectView.BlendingMode
-- Name: NSVisualEffectMaterial
-  SwiftName: NSVisualEffectView.Material
-- Name: NSVisualEffectState
-  SwiftName: NSVisualEffectView.State
-- Name: NSWindowAnimationBehavior
-  SwiftName: NSWindow.AnimationBehavior
-- Name: NSWindowBackingLocation
-  SwiftName: NSWindow.BackingLocation
-- Name: NSBackingStoreType
-  SwiftName: NSWindow.BackingStoreType
-- Name: NSWindowButton
-  SwiftName: NSWindow.ButtonType
-- Name: NSWindowDepth
-  SwiftName: NSWindow.Depth
-- Name: NSWindowCollectionBehavior
-  SwiftName: NSWindow.CollectionBehavior
-- Name: NSWindowOcclusionState
-  SwiftName: NSWindow.OcclusionState
-- Name: NSWindowOrderingMode
-  SwiftName: NSWindow.OrderingMode
-- Name: NSSelectionDirection
-  SwiftName: NSWindow.SelectionDirection
-- Name: NSWindowNumberListOptions
-  SwiftName: NSWindow.NumberListOptions
-- Name: NSWindowSharingType
-  SwiftName: NSWindow.SharingType
-- Name: NSWindowStyleMask
-  SwiftName: NSWindow.StyleMask
-- Name: NSWindowTabbingMode
-  SwiftName: NSWindow.TabbingMode
-- Name: NSWindowTitleVisibility
-  SwiftName: NSWindow.TitleVisibility
-- Name: NSWindowUserTabbingPreference
-  SwiftName: NSWindow.UserTabbingPreference
-- Name: NSWorkspaceLaunchOptions
-  SwiftName: NSWorkspace.LaunchOptions
-- Name: NSWorkspaceIconCreationOptions
-  SwiftName: NSWorkspace.IconCreationOptions
-- Name: NSTextLayoutOrientation
-  SwiftName: NSLayoutManager.TextLayoutOrientation
-- Name: NSGlyphProperty
-  SwiftName: NSLayoutManager.GlyphProperty
-- Name: NSControlCharacterAction
-  SwiftName: NSLayoutManager.ControlCharacterAction
-- Name: NSTypesetterBehavior
-  SwiftName: NSLayoutManager.TypesetterBehavior
-- Name: NSTextTableLayoutAlgorithm
-  SwiftName: NSTextTable.LayoutAlgorithm
-- Name: NSTextBlockValueType
-  SwiftName: NSTextBlock.ValueType
-- Name: NSTextBlockDimension
-  SwiftName: NSTextBlock.Dimension
-- Name: NSTextBlockLayer
-  SwiftName: NSTextBlock.Layer
-- Name: NSTextBlockVerticalAlignment
-  SwiftName: NSTextBlock.VerticalAlignment
-- Name: NSGlyphInscription
-  Availability: nonswift
-- Name: NSLineSweepDirection
-  Availability: nonswift
-- Name: NSLineMovementDirection
-  Availability: nonswift
-- Name: NSColorType
-  SwiftName: NSColor.ColorType
-Typedefs:
-- Name: _Brflags
-  Availability: nonswift
-- Name: _BCFlags
-  Availability: nonswift
-- Name: _BCFlags2
-  Availability: nonswift
-- Name: _CFlags
-  Availability: nonswift
-- Name: _MFlags
-  Availability: nonswift
-- Name: _OVFlags
-  Availability: nonswift
-- Name: _SPFlags
-  Availability: nonswift
-- Name: _SFlags
-  Availability: nonswift
-- Name: _TvFlags
-  Availability: nonswift
-- Name: _VFlags
-  Availability: nonswift
-- Name: NSPasteboardType
-  SwiftName: NSPasteboard.PasteboardType
-- Name: NSPasteboardTypeFindPanelSearchOptionKey
-  SwiftName: NSPasteboardType.FindPanelSearchOptionKey
-- Name: NSPasteboardTypeTextFinderOptionKey
-  SwiftName: NSPasteboardType.TextFinderOptionKey
-- Name: NSFontCollectionUserInfoKey
-  SwiftName: NSFontCollection.UserInfoKey
-- Name: NSFontCollectionActionTypeKey
-  SwiftName: NSFontCollection.ActionTypeKey
-- Name: NSFontDescriptorAttributeName
-  SwiftName: NSFontDescriptor.AttributeName
-- Name: NSFontDescriptorTraitKey
-  SwiftName: NSFontDescriptor.TraitKey
-- Name: NSFontDescriptorVariationKey
-  SwiftName: NSFontDescriptor.VariationKey
-- Name: NSFontDescriptorFeatureKey
-  SwiftName: NSFontDescriptor.FeatureKey
-- Name: NSFontWeight
-  SwiftName: NSFont.Weight
-- Name: NSAppearanceName
-  SwiftName: NSAppearance.Name
-- Name: NSAnimationProgress
-  SwiftName: NSAnimation.Progress
-- Name: NSModalSession
-  SwiftName: NSApplication.ModalSession
-- Name: NSOpenGLContextAuxiliary
-  SwiftName: NSOpenGLContext.Auxiliary
-- Name: NSToolTipTag
-  SwiftName: NSView.ToolTipTag
-- Name: NSTrackingRectTag
-  SwiftName: NSView.TrackingRectTag
-- Name: NSModalResponse
-  SwiftName: NSApplication.ModalResponse
-- Name: NSAboutPanelOptionKey
-  SwiftName: NSApplication.AboutPanelOptionKey
-- Name: NSBitmapImageRepPropertyKey
-  SwiftName: NSBitmapImageRep.PropertyKey
-- Name: NSBrowserColumnsAutosaveName
-  SwiftName: NSBrowser.ColumnsAutosaveName
-- Name: NSControlStateValue
-  SwiftName: NSControl.StateValue
-- Name: NSCollectionViewSupplementaryElementKind
-  SwiftName: NSCollectionView.SupplementaryElementKind
-- Name: NSCollectionViewDecorationElementKind
-  SwiftName: NSCollectionView.DecorationElementKind
-- Name: NSCollectionViewReusableItemIdentifier
-  SwiftName: NSCollectionView.ReusableItemIdentifier
-- Name: NSCollectionViewReusableSupplementaryViewIdentifier
-  SwiftName: NSCollectionView.ReusableSupplementaryViewIdentifier
-- Name: NSCollectionViewTransitionLayoutAnimatedKey
-  SwiftName: NSCollectionViewTransitionLayout.AnimatedKey
-- Name: NSColorName
-  SwiftName: NSColor.Name
-- Name: NSColorListName
-  SwiftName: NSColorList.Name
-- Name: NSDataAssetName
-  SwiftName: NSDataAsset.Name
-- Name: NSDraggingImageComponentKey
-  SwiftName: NSDraggingItem.ImageComponentKey
-- Name: NSFontCollectionName
-  SwiftName: NSFontCollection.Name
-- Name: NSGraphicsContextAttributeKey
-  SwiftName: NSGraphicsContext.AttributeKey
-- Name: NSGraphicsContextRepresentationFormatName
-  SwiftName: NSGraphicsContext.RepresentationFormatName
-- Name: NSHelpAnchorName
-  SwiftName: NSHelpManager.AnchorName
-- Name: NSHelpBookName
-  SwiftName: NSHelpManager.BookName
-- Name: NSHelpManagerContextHelpKey
-  SwiftName: NSHelpManager.ContextHelpKey
-- Name: NSImageName
-  SwiftName: NSImage.Name
-- Name: NSImageHintKey
-  SwiftName: NSImageRep.HintKey
-- Name: NSLayoutConstraintIdentifier
-  SwiftName: NSLayoutConstraint.Identifier
-- Name: NSNibName
-  SwiftName: NSNib.Name
-- Name: NSPageControllerObjectIdentifier
-  SwiftName: NSPageController.ObjectIdentifier
-- Name: NSPasteboardName
-  SwiftName: NSPasteboard.Name
-- Name: NSPasteboardReadingOptionKey
-  SwiftName: NSPasteboard.ReadingOptionKey
-- Name: NSPopoverCloseReasonValue
-  SwiftName: NSPopover.CloseReason
-- Name: NSPrinterPaperName
-  SwiftName: NSPrinter.PaperName
-- Name: NSPrinterTypeName
-  SwiftName: NSPrinter.TypeName
-- Name: NSPrintInfoAttributeKey
-  SwiftName: NSPrintInfo.AttributeKey
-- Name: NSPrintJobDispositionValue
-  SwiftName: NSPrintInfo.JobDisposition
-- Name: NSPrintInfoSettingKey
-  SwiftName: NSPrintInfo.SettingKey
-- Name: NSPrintPanelJobStyleHint
-  SwiftName: NSPrintPanel.JobStyleHint
-- Name: NSPrintPanelAccessorySummaryKey
-  SwiftName: NSPrintPanel.AccessorySummaryKey
-- Name: NSRuleEditorPredicatePartKey
-  SwiftName: NSRuleEditor.PredicatePartKey
-- Name: NSRulerViewUnitName
-  SwiftName: NSRulerView.UnitName
-- Name: NSScrubberReusableViewIdentifier
-  SwiftName: NSScrubber.ReusableViewIdentifier
-- Name: NSSearchFieldRecentsAutosaveName
-  SwiftName: NSSearchField.RecentsAutosaveName
-- Name: NSSharingServiceName
-  SwiftName: NSSharingService.Name
-- Name: NSSliderAccessoryWidth
-  SwiftName: NSSliderAccessory.Width
-- Name: NSSoundName
-  SwiftName: NSSound.Name
-- Name: NSSoundPlaybackDeviceIdentifier
-  SwiftName: NSSound.PlaybackDeviceIdentifier
-- Name: NSSpeechDictionaryKey
-  SwiftName: NSSpeechSynthesizer.DictionaryKey
-- Name: NSSpeechSynthesizerVoiceName
-  SwiftName: NSSpeechSynthesizer.VoiceName
-- Name: NSVoiceGenderName
-  SwiftName: NSSpeechSynthesizer.VoiceGender
-- Name: NSVoiceAttributeKey
-  SwiftName: NSSpeechSynthesizer.VoiceAttributeKey
-- Name: NSSpeechPropertyKey
-  SwiftName: NSSpeechSynthesizer.SpeechPropertyKey
-- Name: NSSpeechCommandDelimiterKey
-  SwiftName: NSSpeechPropertyKey.CommandDelimiterKey
-- Name: NSSpeechErrorKey
-  SwiftName: NSSpeechPropertyKey.ErrorKey
-- Name: NSSpeechMode
-  SwiftName: NSSpeechPropertyKey.Mode
-- Name: NSSpeechPhonemeInfoKey
-  SwiftName: NSSpeechPropertyKey.PhonemeInfoKey
-- Name: NSSpeechStatusKey
-  SwiftName: NSSpeechPropertyKey.StatusKey
-- Name: NSSpeechSynthesizerInfoKey
-  SwiftName: NSSpeechPropertyKey.SynthesizerInfoKey
-- Name: NSTextCheckingOptionKey
-  SwiftName: NSSpellChecker.OptionKey
-- Name: NSSplitViewAutosaveName
-  SwiftName: NSSplitView.AutosaveName
-- Name: NSStatusItemAutosaveName
-  SwiftName: NSStatusItem.AutosaveName
-- Name: NSStoryboardName
-  SwiftName: NSStoryboard.Name
-- Name: NSStoryboardSceneIdentifier
-  SwiftName: NSStoryboard.SceneIdentifier
-- Name: NSStoryboardSegueIdentifier
-  SwiftName: NSStoryboardSegue.Identifier
-- Name: NSTableViewAutosaveName
-  SwiftName: NSTableView.AutosaveName
-- Name: NSTableViewReusableViewIdentifier
-  SwiftName: NSTableView.ReusableViewIdentifier
-- Name: NSTextListMarkerFormat
-  SwiftName: NSTextList.MarkerFormat
-- Name: NSToolbarIdentifier
-  SwiftName: NSToolbar.Identifier
-- Name: NSToolbarItemIdentifier
-  SwiftName: NSToolbarItem.Identifier
-- Name: NSToolbarItemVisibilityPriority
-  SwiftName: NSToolbarItem.VisibilityPriority
-- Name: NSTouchBarCustomizationIdentifier
-  SwiftName: NSTouchBar.CustomizationIdentifier
-- Name: NSTouchBarItemIdentifier
-  SwiftName: NSTouchBarItem.Identifier
-- Name: NSViewFullScreenModeOptionKey
-  SwiftName: NSView.FullScreenModeOptionKey
-- Name: NSDefinitionOptionKey
-  SwiftName: NSView.DefinitionOptionKey
-- Name: NSDefinitionPresentationType
-  SwiftName: NSView.DefinitionPresentationType
-- Name: NSWindowFrameAutosaveName
-  SwiftName: NSWindow.FrameAutosaveName
-- Name: NSWindowTabbingIdentifier
-  SwiftName: NSWindow.TabbingIdentifier
-- Name: NSWindowLevel
-  SwiftName: NSWindow.Level
-- Name: NSWorkspaceLaunchConfigurationKey
-  SwiftName: NSWorkspace.LaunchConfigurationKey
-- Name: NSWorkspaceDesktopImageOptionKey
-  SwiftName: NSWorkspace.DesktopImageOptionKey
-- Name: NSWorkspaceFileOperationName
-  SwiftName: NSWorkspace.FileOperationName
-- Name: NSTouchBarItemPriority
-  SwiftName: NSTouchBarItem.Priority
-- Name: NSViewAnimationKey
-  SwiftName: NSViewAnimation.Key
-- Name: NSViewAnimationEffectName
-  SwiftName: NSViewAnimation.EffectName
-- Name: NSStackViewVisibilityPriority
-  SwiftName: NSStackView.VisibilityPriority
-- Name: NSLayoutPriority
-  SwiftName: NSLayoutConstraint.Priority
-- Name: NSCellStateValue
-  SwiftName: NSCell.StateValue
-- Name: NSAttributedStringDocumentAttributeKey
-  SwiftName: NSAttributedString.DocumentAttributeKey
-- Name: NSAttributedStringDocumentReadingOptionKey
-  SwiftName: NSAttributedString.DocumentReadingOptionKey
-- Name: NSAttributedStringDocumentType
-  SwiftName: NSAttributedString.DocumentType
-- Name: NSTextEffectStyle
-  SwiftName: NSAttributedString.TextEffectStyle
-- Name: NSTextLayoutSectionKey
-  SwiftName: NSAttributedString.TextLayoutSectionKey
-- Name: NSTextTabOptionKey
-  SwiftName: NSTextTab.OptionKey
-- Name: NSTextStorageEditedOptions
-  Availability: nonswift
-Enumerators:
-- Name: NSTIFFCompressionCCITTFAX3
-  SwiftName: ccittfax3
-- Name: NSTIFFCompressionCCITTFAX4
-  SwiftName: ccittfax4
-- Name: NSTIFFCompressionLZW
-  SwiftName: lzw
-- Name: NSTIFFCompressionJPEG
-  SwiftName: jpeg
-- Name: NSTIFFCompressionNEXT
-  SwiftName: next
-- Name: NSBitmapImageFileTypeTIFF
-  SwiftName: tiff
-- Name: NSBitmapImageFileTypeBMP
-  SwiftName: bmp
-- Name: NSBitmapImageFileTypeGIF
-  SwiftName: gif
-- Name: NSBitmapImageFileTypeJPEG
-  SwiftName: jpeg
-- Name: NSBitmapImageFileTypePNG
-  SwiftName: png
-- Name: NSBitmapImageFileTypeJPEG2000
-  SwiftName: jpeg2000
-- Name: NSUpdateWindowsRunLoopOrdering
-  SwiftName: NSApplication.updateWindowsRunLoopOrdering
-- Name: NSDisplayWindowRunLoopOrdering
-  SwiftName: NSApplication.displayWindowRunLoopOrdering
-- Name: NSResetCursorRectsRunLoopOrdering
-  SwiftName: NSApplication.resetCursorRectsRunLoopOrdering
-- Name: NSViewNotSizable
-  SwiftName: none
-- Name: NSViewMinXMargin
-  SwiftName: minXMargin
-- Name: NSViewWidthSizable
-  SwiftName: width
-- Name: NSViewMaxXMargin
-  SwiftName: maxXMargin
-- Name: NSViewMinYMargin
-  SwiftName: minYMargin
-- Name: NSViewHeightSizable
-  SwiftName: height
-- Name: NSViewMaxYMargin
-  SwiftName: maxYMargin
-- Name: NSFontAssetDownloadError
-  SwiftPrivate: true
-- Name: NSFontErrorMinimum
-  SwiftPrivate: true
-- Name: NSFontErrorMaximum
-  SwiftPrivate: true
-- Name: NSTextReadInapplicableDocumentTypeError
-  SwiftPrivate: true
-- Name: NSTextWriteInapplicableDocumentTypeError
-  SwiftPrivate: true
-- Name: NSTextReadWriteErrorMinimum
-  SwiftPrivate: true
-- Name: NSTextReadWriteErrorMaximum
-  SwiftPrivate: true
-- Name: NSServiceApplicationNotFoundError
-  SwiftPrivate: true
-- Name: NSServiceApplicationLaunchFailedError
-  SwiftPrivate: true
-- Name: NSServiceRequestTimedOutError
-  SwiftPrivate: true
-- Name: NSServiceInvalidPasteboardDataError
-  SwiftPrivate: true
-- Name: NSServiceMalformedServiceDictionaryError
-  SwiftPrivate: true
-- Name: NSServiceMiscellaneousError
-  SwiftPrivate: true
-- Name: NSServiceErrorMinimum
-  SwiftPrivate: true
-- Name: NSServiceErrorMaximum
-  SwiftPrivate: true
-- Name: NSSharingServiceNotConfiguredError
-  SwiftPrivate: true
-- Name: NSSharingServiceErrorMinimum
-  SwiftPrivate: true
-- Name: NSSharingServiceErrorMaximum
-  SwiftPrivate: true
-- Name: NSSpellingStateSpellingFlag
-  SwiftName: spelling
-- Name: NSSpellingStateGrammarFlag
-  SwiftName: grammar
-- Name: NSFontDescriptorTraitItalic
-  SwiftName: italic
-- Name: NSFontDescriptorTraitBold
-  SwiftName: bold
-- Name: NSFontDescriptorTraitExpanded
-  SwiftName: expanded
-- Name: NSFontDescriptorTraitCondensed
-  SwiftName: condensed
-- Name: NSFontDescriptorTraitMonoSpace
-  SwiftName: monoSpace
-- Name: NSFontDescriptorTraitVertical
-  SwiftName: vertical
-- Name: NSFontDescriptorTraitUIOptimized
-  SwiftName: UIOptimized
-- Name: NSFontDescriptorTraitTightLeading
-  SwiftName: tightLeading
-- Name: NSFontDescriptorTraitLooseLeading
-  SwiftName: looseLeading
-- Name: NSTextMovementReturn
-  SwiftName: return
-- Name: NSTextMovementTab
-  SwiftName: tab
-- Name: NSTextMovementBacktab
-  SwiftName: backtab
-- Name: NSTextMovementLeft
-  SwiftName: left
-- Name: NSTextMovementRight
-  SwiftName: right
-- Name: NSTextMovementUp
-  SwiftName: up
-- Name: NSTextMovementDown
-  SwiftName: down
-- Name: NSTextMovementCancel
-  SwiftName: cancel
-- Name: NSTextMovementOther
-  SwiftName: other
-- Name: NSFontPanelModeMaskFace
-  SwiftName: face
-- Name: NSFontPanelModeMaskSize
-  SwiftName: size
-- Name: NSFontPanelModeMaskCollection
-  SwiftName: collection
-- Name: NSFontPanelModeMaskUnderlineEffect
-  SwiftName: underlineEffect
-- Name: NSFontPanelModeMaskStrikethroughEffect
-  SwiftName: strikethroughEffect
-- Name: NSFontPanelModeMaskTextColorEffect
-  SwiftName: textColorEffect
-- Name: NSFontPanelModeMaskDocumentColorEffect
-  SwiftName: documentColorEffect
-- Name: NSFontPanelModeMaskShadowEffect
-  SwiftName: shadowEffect
-- Name: NSFontPanelModeMaskAllEffects
-  SwiftName: allEffects
-- Name: NSFontPanelModesMaskStandardModes
-  SwiftName: standardModes
-- Name: NSFontPanelModesMaskAllModes
-  SwiftName: allModes
-- Name: NSFPPreviewButton
-  Availability: nonswift
-- Name: NSFPRevertButton
-  Availability: nonswift
-- Name: NSFPSetButton
-  Availability: nonswift
-- Name: NSFPPreviewField
-  Availability: nonswift
-- Name: NSFPSizeField
-  Availability: nonswift
-- Name: NSFPSizeTitle
-  Availability: nonswift
-- Name: NSFPCurrentField
-  Availability: nonswift
-- Name: NSLayoutFormatDirectionLeadingToTrailing
-  SwiftName: directionLeadingToTrailing
-- Name: NSPasteboardReadingAsData
-  SwiftName: asData
-- Name: NSSpringLoadingDisabled
-  SwiftName: disabled
-- Name: NSCloudKitSharingServiceStandard
-  SwiftName: standard
-- Name: NSWindowStyleMaskBorderless
-  SwiftName: borderless
-- Name: NSDisplayGamutSRGB
-  SwiftName: sRGB
-- Name: NSDisplayGamutP3
-  SwiftName: p3
-- Name: NSLayoutAttributeBaseline
-  Availability: nonswift
-  AvailabilityMsg: "Use '.lastBaseline' instead"
-- Name: NSLayoutFormatAlignAllBaseline
-  Availability: nonswift
-  AvailabilityMsg: "Use '.alignAllLastBaseline' instead"
-Globals:
-- Name: NSAppKitVersionNumber
-  SwiftName: current
-- Name: NSAppKitVersionNumber10_0
-  SwiftName: macOS10_0
-- Name: NSAppKitVersionNumber10_1
-  SwiftName: macOS10_1
-- Name: NSAppKitVersionNumber10_2
-  SwiftName: macOS10_2
-- Name: NSAppKitVersionNumber10_2_3
-  SwiftName: macOS10_2_3
-- Name: NSAppKitVersionNumber10_3
-  SwiftName: macOS10_3
-- Name: NSAppKitVersionNumber10_3_2
-  SwiftName: macOS10_3_2
-- Name: NSAppKitVersionNumber10_3_3
-  SwiftName: macOS10_3_3
-- Name: NSAppKitVersionNumber10_3_5
-  SwiftName: macOS10_3_5
-- Name: NSAppKitVersionNumber10_3_7
-  SwiftName: macOS10_3_7
-- Name: NSAppKitVersionNumber10_3_9
-  SwiftName: macOS10_3_9
-- Name: NSAppKitVersionNumber10_4
-  SwiftName: macOS10_4
-- Name: NSAppKitVersionNumber10_4_1
-  SwiftName: macOS10_4_1
-- Name: NSAppKitVersionNumber10_4_3
-  SwiftName: macOS10_4_3
-- Name: NSAppKitVersionNumber10_4_4
-  SwiftName: macOS10_4_4
-- Name: NSAppKitVersionNumber10_4_7
-  SwiftName: macOS10_4_7
-- Name: NSAppKitVersionNumber10_5
-  SwiftName: macOS10_5
-- Name: NSAppKitVersionNumber10_5_2
-  SwiftName: macOS10_5_2
-- Name: NSAppKitVersionNumber10_5_3
-  SwiftName: macOS10_5_3
-- Name: NSAppKitVersionNumber10_6
-  SwiftName: macOS10_6
-- Name: NSAppKitVersionNumber10_7
-  SwiftName: macOS10_7
-- Name: NSAppKitVersionNumber10_7_2
-  SwiftName: macOS10_7_2
-- Name: NSAppKitVersionNumber10_7_3
-  SwiftName: macOS10_7_3
-- Name: NSAppKitVersionNumber10_7_4
-  SwiftName: macOS10_7_4
-- Name: NSAppKitVersionNumber10_8
-  SwiftName: macOS10_8
-- Name: NSAppKitVersionNumber10_9
-  SwiftName: macOS10_9
-- Name: NSAppKitVersionNumber10_10
-  SwiftName: macOS10_10
-- Name: NSAppKitVersionNumber10_10_2
-  SwiftName: macOS10_10_2
-- Name: NSAppKitVersionNumber10_10_3
-  SwiftName: macOS10_10_3
-- Name: NSAppKitVersionNumber10_10_4
-  SwiftName: macOS10_10_4
-- Name: NSAppKitVersionNumber10_10_5
-  SwiftName: macOS10_10_5
-- Name: NSAppKitVersionNumber10_10_Max
-  SwiftName: macOS10_10_Max
-- Name: NSAppKitVersionNumber10_11
-  SwiftName: macOS10_11
-- Name: NSAppKitVersionNumber10_11_1
-  SwiftName: macOS10_11_1
-- Name: NSAppKitVersionNumber10_11_2
-  SwiftName: macOS10_11_2
-- Name: NSAppKitVersionNumber10_11_3
-  SwiftName: macOS10_11_3
-- Name: NSAppKitVersionNumber10_12
-  SwiftName: macOS10_12
-- Name: NSAppKitVersionNumber10_12_1
-  SwiftName: macOS10_12_1
-- Name: NSAppKitVersionNumber10_12_2
-  SwiftName: macOS10_12_2
-- Name: NSAppKitVersionNumberWithContinuousScrollingBrowser
-  Availability: nonswift
-- Name: NSAppKitVersionNumberWithColumnResizingBrowser
-  Availability: nonswift
-- Name: NSAppKitVersionNumberWithPatternColorLeakFix
-  Availability: nonswift
-- Name: NSAppKitVersionNumberWithCursorSizeSupport
-  Availability: nonswift
-- Name: NSAppKitVersionNumberWithDockTilePlugInSupport
-  Availability: nonswift
-- Name: NSAppKitVersionNumberWithDirectionalTabs
-  Availability: nonswift
-- Name: NSAppKitVersionNumberWithCustomSheetPosition
-  Availability: nonswift
-- Name: NSAppKitVersionNumberWithDeferredWindowDisplaySupport
-  Availability: nonswift
-- Name: NSAnimationProgressMark
-  SwiftName: NSAnimation.progressMarkUserInfoKey
-- Name: NSApplicationLaunchIsDefaultLaunchKey
-  SwiftName: NSApplication.launchIsDefaultUserInfoKey
-- Name: NSApplicationLaunchUserNotificationKey
-  SwiftName: NSApplication.launchUserNotificationUserInfoKey
-- Name: NSPopoverCloseReasonKey
-  SwiftName: NSPopover.closeReasonUserInfoKey
-- Name: NSBackingPropertyOldScaleFactorKey
-  SwiftName: NSWindow.oldScaleFactorUserInfoKey
-- Name: NSBackingPropertyOldColorSpaceKey
-  SwiftName: NSWindow.oldColorSpaceUserInfoKey
-- Name: NSWorkspaceApplicationKey
-  SwiftName: NSWorkspace.applicationUserInfoKey
-- Name: NSWorkspaceVolumeLocalizedNameKey
-  SwiftName: NSWorkspace.localizedVolumeNameUserInfoKey
-- Name: NSWorkspaceVolumeOldLocalizedNameKey
-  SwiftName: NSWorkspace.oldLocalizedVolumeNameUserInfoKey
-- Name: NSWorkspaceVolumeURLKey
-  SwiftName: NSWorkspace.volumeURLUserInfoKey
-- Name: NSWorkspaceVolumeOldURLKey
-  SwiftName: NSWorkspace.oldVolumeURLUserInfoKey
-- Name: NSProgressIndicatorBarStyle
-  Availability: nonswift
-  AvailabilityMsg: "Use '.bar' instead"
-- Name: NSProgressIndicatorSpinningStyle
-  Availability: nonswift
-  AvailabilityMsg: "Use '.spinning' instead"
-- Name: NSEventDurationForever
-  SwiftName: NSEvent.foreverDuration
-- Name: NSFontIdentityMatrix
-  SwiftName: NSFont.identityMatrix
-- Name: NSGridViewSizeForContent
-  SwiftName: NSGridView.sizedForContent
-- Name: NSImageRepMatchesDevice
-  SwiftName: NSImageRep.matchesDevice
-- Name: NSOutlineViewDropOnItemIndex
-  SwiftName: NSOutlineView.dropOnItemIndex
-- Name: NSSplitViewControllerAutomaticDimension
-  SwiftName: NSSplitViewController.automaticDimension
-- Name: NSSplitViewItemUnspecifiedDimension
-  SwiftName: NSSplitViewItem.unspecifiedDimension
-- Name: NSStackViewSpacingUseDefault
-  SwiftName: NSStackView.useDefaultSpacing
-- Name: NSVariableStatusItemLength
-  SwiftName: NSStatusItem.variableLength
-- Name: NSSquareStatusItemLength
-  SwiftName: NSStatusItem.squareLength
-- Name: NSViewNoIntrinsicMetric
-  SwiftName: NSView.noIntrinsicMetric
-- Name: NSSearchFieldRecentsTitleMenuItemTag
-  SwiftName: NSSearchField.recentsTitleMenuItemTag
-- Name: NSSearchFieldRecentsMenuItemTag
-  SwiftName: NSSearchField.recentsMenuItemTag
-- Name: NSSearchFieldClearRecentsMenuItemTag
-  SwiftName: NSSearchField.clearRecentsMenuItemTag
-- Name: NSSearchFieldNoRecentsMenuItemTag
-  SwiftName: NSSearchField.noRecentsMenuItemTag
-- Name: NSWhite
-  Availability: nonswift
-- Name: NSLightGray
-  Availability: nonswift
-- Name: NSDarkGray
-  Availability: nonswift
-- Name: NSBlack
-  Availability: nonswift
-- Name: NSPasteboardTypePDF
-  SwiftName: pdf
-- Name: NSPasteboardTypeTIFF
-  SwiftName: tiff
-- Name: NSPasteboardTypePNG
-  SwiftName: png
-- Name: NSPasteboardTypeRTF
-  SwiftName: rtf
-- Name: NSPasteboardTypeRTFD
-  SwiftName: rtfd
-- Name: NSPasteboardTypeHTML
-  SwiftName: html
-- Name: NSStringPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.string'"
-- Name: NSFilenamesPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'NSPasteboard.writeObjects(_:)' with file URLs"
-- Name: NSTIFFPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.tiff'"
-- Name: NSRTFPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.rtf'"
-- Name: NSTabularTextPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.tabularText'"
-- Name: NSFontPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.font'"
-- Name: NSRulerPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.ruler'"
-- Name: NSColorPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.color'"
-- Name: NSRTFDPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.rtfd'"
-- Name: NSHTMLPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.html'"
-- Name: NSURLPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'NSPasteboard.writeObjects(_:)' with the URL"
-- Name: NSPDFPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.pdf'"
-- Name: NSMultipleTextSelectionPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.multipleTextSelection'"
-- Name: NSFileContentsPboardType
-  SwiftName: fileContents
-- Name: NSPostScriptPboardType
-  SwiftName: postScript
-- Name: NSVCardPboardType
-  SwiftName: vCard
-- Name: NSInkTextPboardType
-  SwiftName: inkText
-- Name: NSFilesPromisePboardType
-  SwiftName: filePromise
-- Name: NSPasteboardTypeFindPanelSearchOptions
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.textFinderOptions'"
-- Name: NSSoundPboardType
-  Availability: nonswift
-  AvailabilityMsg: "use 'PasteboardType.sound'"
-- Name: NSFindPanelSearchOptionsPboardType
-  SwiftName: findPanelSearchOptions
-- Name: NSWarningAlertStyle
-  Availability: nonswift
-- Name: NSInformationalAlertStyle
-  Availability: nonswift
-- Name: NSCriticalAlertStyle
-  Availability: nonswift
-- Name: NSTIFFFileType
-  Availability: nonswift
-- Name: NSBMPFileType
-  Availability: nonswift
-- Name: NSGIFFileType
-  Availability: nonswift
-- Name: NSJPEGFileType
-  Availability: nonswift
-- Name: NSPNGFileType
-  Availability: nonswift
-- Name: NSJPEG2000FileType
-  Availability: nonswift
-- Name: NSAlphaFirstBitmapFormat
-  Availability: nonswift
-- Name: NSAlphaNonpremultipliedBitmapFormat
-  Availability: nonswift
-- Name: NSFloatingPointSamplesBitmapFormat
-  Availability: nonswift
-- Name: NS16BitLittleEndianBitmapFormat
-  Availability: nonswift
-- Name: NS32BitLittleEndianBitmapFormat
-  Availability: nonswift
-- Name: NS16BitBigEndianBitmapFormat
-  Availability: nonswift
-- Name: NS32BitBigEndianBitmapFormat
-  Availability: nonswift
-- Name: NSMomentaryLightButton
-  Availability: nonswift
-- Name: NSPushOnPushOffButton
-  Availability: nonswift
-- Name: NSToggleButton
-  Availability: nonswift
-- Name: NSSwitchButton
-  Availability: nonswift
-- Name: NSRadioButton
-  Availability: nonswift
-- Name: NSMomentaryChangeButton
-  Availability: nonswift
-- Name: NSOnOffButton
-  Availability: nonswift
-- Name: NSMomentaryPushInButton
-  Availability: nonswift
-- Name: NSAcceleratorButton
-  Availability: nonswift
-- Name: NSMultiLevelAcceleratorButton
-  Availability: nonswift
-- Name: NSRoundedBezelStyle
-  Availability: nonswift
-- Name: NSRegularSquareBezelStyle
-  Availability: nonswift
-- Name: NSDisclosureBezelStyle
-  Availability: nonswift
-- Name: NSShadowlessSquareBezelStyle
-  Availability: nonswift
-- Name: NSCircularBezelStyle
-  Availability: nonswift
-- Name: NSTexturedSquareBezelStyle
-  Availability: nonswift
-- Name: NSHelpButtonBezelStyle
-  Availability: nonswift
-- Name: NSSmallSquareBezelStyle
-  Availability: nonswift
-- Name: NSTexturedRoundedBezelStyle
-  Availability: nonswift
-- Name: NSRoundRectBezelStyle
-  Availability: nonswift
-- Name: NSRecessedBezelStyle
-  Availability: nonswift
-- Name: NSRoundedDisclosureBezelStyle
-  Availability: nonswift
-- Name: NSInlineBezelStyle
-  Availability: nonswift
-- Name: NSThickSquareBezelStyle
-  Availability: nonswift
-- Name: NSThickerSquareBezelStyle
-  Availability: nonswift
-- Name: NSRegularControlSize
-  Availability: nonswift
-- Name: NSSmallControlSize
-  Availability: nonswift
-- Name: NSMiniControlSize
-  Availability: nonswift
-- Name: NSNoModeColorPanel
-  Availability: nonswift
-- Name: NSGrayModeColorPanel
-  Availability: nonswift
-- Name: NSRGBModeColorPanel
-  Availability: nonswift
-- Name: NSCMYKModeColorPanel
-  Availability: nonswift
-- Name: NSHSBModeColorPanel
-  Availability: nonswift
-- Name: NSCustomPaletteModeColorPanel
-  Availability: nonswift
-- Name: NSColorListModeColorPanel
-  Availability: nonswift
-- Name: NSWheelModeColorPanel
-  Availability: nonswift
-- Name: NSCrayonModeColorPanel
-  Availability: nonswift
-- Name: NSUnknownColorSpaceModel
-  Availability: nonswift
-- Name: NSGrayColorSpaceModel
-  Availability: nonswift
-- Name: NSRGBColorSpaceModel
-  Availability: nonswift
-- Name: NSCMYKColorSpaceModel
-  Availability: nonswift
-- Name: NSLABColorSpaceModel
-  Availability: nonswift
-- Name: NSDeviceNColorSpaceModel
-  Availability: nonswift
-- Name: NSIndexedColorSpaceModel
-  Availability: nonswift
-- Name: NSPatternColorSpaceModel
-  Availability: nonswift
-- Name: NSLeftMouseDown
-  Availability: nonswift
-- Name: NSLeftMouseUp
-  Availability: nonswift
-- Name: NSRightMouseDown
-  Availability: nonswift
-- Name: NSRightMouseUp
-  Availability: nonswift
-- Name: NSMouseMoved
-  Availability: nonswift
-- Name: NSLeftMouseDragged
-  Availability: nonswift
-- Name: NSRightMouseDragged
-  Availability: nonswift
-- Name: NSMouseEntered
-  Availability: nonswift
-- Name: NSMouseExited
-  Availability: nonswift
-- Name: NSKeyDown
-  Availability: nonswift
-- Name: NSKeyUp
-  Availability: nonswift
-- Name: NSFlagsChanged
-  Availability: nonswift
-- Name: NSAppKitDefined
-  Availability: nonswift
-- Name: NSSystemDefined
-  Availability: nonswift
-- Name: NSApplicationDefined
-  Availability: nonswift
-- Name: NSPeriodic
-  Availability: nonswift
-- Name: NSCursorUpdate
-  Availability: nonswift
-- Name: NSScrollWheel
-  Availability: nonswift
-- Name: NSTabletPoint
-  Availability: nonswift
-- Name: NSTabletProximity
-  Availability: nonswift
-- Name: NSOtherMouseDown
-  Availability: nonswift
-- Name: NSOtherMouseUp
-  Availability: nonswift
-- Name: NSOtherMouseDragged
-  Availability: nonswift
-- Name: NSLeftMouseDownMask
-  Availability: nonswift
-- Name: NSLeftMouseUpMask
-  Availability: nonswift
-- Name: NSRightMouseDownMask
-  Availability: nonswift
-- Name: NSRightMouseUpMask
-  Availability: nonswift
-- Name: NSMouseMovedMask
-  Availability: nonswift
-- Name: NSLeftMouseDraggedMask
-  Availability: nonswift
-- Name: NSRightMouseDraggedMask
-  Availability: nonswift
-- Name: NSMouseEnteredMask
-  Availability: nonswift
-- Name: NSMouseExitedMask
-  Availability: nonswift
-- Name: NSKeyDownMask
-  Availability: nonswift
-- Name: NSKeyUpMask
-  Availability: nonswift
-- Name: NSFlagsChangedMask
-  Availability: nonswift
-- Name: NSAppKitDefinedMask
-  Availability: nonswift
-- Name: NSSystemDefinedMask
-  Availability: nonswift
-- Name: NSApplicationDefinedMask
-  Availability: nonswift
-- Name: NSPeriodicMask
-  Availability: nonswift
-- Name: NSCursorUpdateMask
-  Availability: nonswift
-- Name: NSScrollWheelMask
-  Availability: nonswift
-- Name: NSTabletPointMask
-  Availability: nonswift
-- Name: NSTabletProximityMask
-  Availability: nonswift
-- Name: NSOtherMouseDownMask
-  Availability: nonswift
-- Name: NSOtherMouseUpMask
-  Availability: nonswift
-- Name: NSOtherMouseDraggedMask
-  Availability: nonswift
-- Name: NSAnyEventMask
-  Availability: nonswift
-- Name: NSAlphaShiftKeyMask
-  Availability: nonswift
-- Name: NSShiftKeyMask
-  Availability: nonswift
-- Name: NSControlKeyMask
-  Availability: nonswift
-- Name: NSAlternateKeyMask
-  Availability: nonswift
-- Name: NSCommandKeyMask
-  Availability: nonswift
-- Name: NSNumericPadKeyMask
-  Availability: nonswift
-- Name: NSHelpKeyMask
-  Availability: nonswift
-- Name: NSFunctionKeyMask
-  Availability: nonswift
-- Name: NSDeviceIndependentModifierFlagsMask
-  Availability: nonswift
-- Name: NSUnknownPointingDevice
-  Availability: nonswift
-- Name: NSPenPointingDevice
-  Availability: nonswift
-- Name: NSCursorPointingDevice
-  Availability: nonswift
-- Name: NSEraserPointingDevice
-  Availability: nonswift
-- Name: NSPenTipMask
-  Availability: nonswift
-- Name: NSPenLowerSideMask
-  Availability: nonswift
-- Name: NSPenUpperSideMask
-  Availability: nonswift
-- Name: NSWindowExposedEventType
-  Availability: nonswift
-- Name: NSApplicationActivatedEventType
-  Availability: nonswift
-- Name: NSApplicationDeactivatedEventType
-  Availability: nonswift
-- Name: NSWindowMovedEventType
-  Availability: nonswift
-- Name: NSScreenChangedEventType
-  Availability: nonswift
-- Name: NSAWTEventType
-  Availability: nonswift
-- Name: NSPowerOffEventType
-  Availability: nonswift
-- Name: NSMouseEventSubtype
-  Availability: nonswift
-- Name: NSTabletPointEventSubtype
-  Availability: nonswift
-- Name: NSTabletProximityEventSubtype
-  Availability: nonswift
-- Name: NSTouchEventSubtype
-  Availability: nonswift
-- Name: NSCompositeClear
-  Availability: nonswift
-- Name: NSCompositeCopy
-  Availability: nonswift
-- Name: NSCompositeSourceOver
-  Availability: nonswift
-- Name: NSCompositeSourceIn
-  Availability: nonswift
-- Name: NSCompositeSourceOut
-  Availability: nonswift
-- Name: NSCompositeSourceAtop
-  Availability: nonswift
-- Name: NSCompositeDestinationOver
-  Availability: nonswift
-- Name: NSCompositeDestinationIn
-  Availability: nonswift
-- Name: NSCompositeDestinationOut
-  Availability: nonswift
-- Name: NSCompositeDestinationAtop
-  Availability: nonswift
-- Name: NSCompositeXOR
-  Availability: nonswift
-- Name: NSCompositePlusDarker
-  Availability: nonswift
-- Name: NSCompositePlusLighter
-  Availability: nonswift
-- Name: NSCompositeMultiply
-  Availability: nonswift
-- Name: NSCompositeScreen
-  Availability: nonswift
-- Name: NSCompositeOverlay
-  Availability: nonswift
-- Name: NSCompositeDarken
-  Availability: nonswift
-- Name: NSCompositeLighten
-  Availability: nonswift
-- Name: NSCompositeColorDodge
-  Availability: nonswift
-- Name: NSCompositeColorBurn
-  Availability: nonswift
-- Name: NSCompositeSoftLight
-  Availability: nonswift
-- Name: NSCompositeHardLight
-  Availability: nonswift
-- Name: NSCompositeDifference
-  Availability: nonswift
-- Name: NSCompositeExclusion
-  Availability: nonswift
-- Name: NSCompositeHue
-  Availability: nonswift
-- Name: NSCompositeSaturation
-  Availability: nonswift
-- Name: NSCompositeColor
-  Availability: nonswift
-- Name: NSCompositeLuminosity
-  Availability: nonswift
-- Name: NSOpenGLCPSwapInterval
-  Availability: nonswift
-- Name: NSOpenGLCPSurfaceOrder
-  Availability: nonswift
-- Name: NSOpenGLCPSurfaceOpacity
-  Availability: nonswift
-- Name: NSOpenGLCPSurfaceBackingSize
-  Availability: nonswift
-- Name: NSOpenGLCPReclaimResources
-  Availability: nonswift
-- Name: NSOpenGLCPCurrentRendererID
-  Availability: nonswift
-- Name: NSOpenGLCPGPUVertexProcessing
-  Availability: nonswift
-- Name: NSOpenGLCPGPUFragmentProcessing
-  Availability: nonswift
-- Name: NSOpenGLCPHasDrawable
-  Availability: nonswift
-- Name: NSOpenGLCPMPSwapsInFlight
-  Availability: nonswift
-- Name: NSOpenGLCPSwapRectangle
-  Availability: nonswift
-- Name: NSOpenGLCPSwapRectangleEnable
-  Availability: nonswift
-- Name: NSOpenGLCPRasterizationEnable
-  Availability: nonswift
-- Name: NSOpenGLCPStateValidation
-  Availability: nonswift
-- Name: NSOpenGLCPSurfaceSurfaceVolatile
-  Availability: nonswift
-- Name: NSTickMarkBelow
-  Availability: nonswift
-- Name: NSTickMarkAbove
-  Availability: nonswift
-- Name: NSTickMarkLeft
-  Availability: nonswift
-- Name: NSTickMarkRight
-  Availability: nonswift
-- Name: NSLinearSlider
-  Availability: nonswift
-- Name: NSCircularSlider
-  Availability: nonswift
-- Name: NSLeftTextAlignment
-  Availability: nonswift
-- Name: NSRightTextAlignment
-  Availability: nonswift
-- Name: NSCenterTextAlignment
-  Availability: nonswift
-- Name: NSJustifiedTextAlignment
-  Availability: nonswift
-- Name: NSNaturalTextAlignment
-  Availability: nonswift
-- Name: NSDefaultTokenStyle
-  Availability: nonswift
-- Name: NSPlainTextTokenStyle
-  Availability: nonswift
-- Name: NSRoundedTokenStyle
-  Availability: nonswift
-- Name: NSBorderlessWindowMask
-  Availability: nonswift
-- Name: NSTitledWindowMask
-  Availability: nonswift
-- Name: NSClosableWindowMask
-  Availability: nonswift
-- Name: NSMiniaturizableWindowMask
-  Availability: nonswift
-- Name: NSResizableWindowMask
-  Availability: nonswift
-- Name: NSTexturedBackgroundWindowMask
-  Availability: nonswift
-- Name: NSUnifiedTitleAndToolbarWindowMask
-  Availability: nonswift
-- Name: NSFullScreenWindowMask
-  Availability: nonswift
-- Name: NSFullSizeContentViewWindowMask
-  Availability: nonswift
-- Name: NSUtilityWindowMask
-  Availability: nonswift
-- Name: NSDocModalWindowMask
-  Availability: nonswift
-- Name: NSNonactivatingPanelMask
-  Availability: nonswift
-- Name: NSHUDWindowMask
-  Availability: nonswift
-- Name: NSUnderlineByWordMask
-  Availability: nonswift
-- Name: NSTextWritingDirectionEmbedding
-  Availability: nonswift
-- Name: NSTextWritingDirectionOverride
-  Availability: nonswift
-- Name: NSViewAnimationTargetKey
-  SwiftName: target
-- Name: NSViewAnimationStartFrameKey
-  SwiftName: startFrame
-- Name: NSViewAnimationEndFrameKey
-  SwiftName: endFrame
-- Name: NSViewAnimationEffectKey
-  SwiftName: effect
-- Name: NSViewAnimationFadeInEffect
-  SwiftName: fadeIn
-- Name: NSViewAnimationFadeOutEffect
-  SwiftName: fadeOut
-- Name: NSAccessibilityUnknownRole
-  SwiftName: unknown
-- Name: NSAccessibilityButtonRole
-  SwiftName: button
-- Name: NSAccessibilityRadioButtonRole
-  SwiftName: radioButton
-- Name: NSAccessibilityCheckBoxRole
-  SwiftName: checkBox
-- Name: NSAccessibilitySliderRole
-  SwiftName: slider
-- Name: NSAccessibilityTabGroupRole
-  SwiftName: tabGroup
-- Name: NSAccessibilityTextFieldRole
-  SwiftName: textField
-- Name: NSAccessibilityStaticTextRole
-  SwiftName: staticText
-- Name: NSAccessibilityTextAreaRole
-  SwiftName: textArea
-- Name: NSAccessibilityScrollAreaRole
-  SwiftName: scrollArea
-- Name: NSAccessibilityPopUpButtonRole
-  SwiftName: popUpButton
-- Name: NSAccessibilityMenuButtonRole
-  SwiftName: menuButton
-- Name: NSAccessibilityTableRole
-  SwiftName: table
-- Name: NSAccessibilityApplicationRole
-  SwiftName: application
-- Name: NSAccessibilityGroupRole
-  SwiftName: group
-- Name: NSAccessibilityRadioGroupRole
-  SwiftName: radioGroup
-- Name: NSAccessibilityListRole
-  SwiftName: list
-- Name: NSAccessibilityScrollBarRole
-  SwiftName: scrollBar
-- Name: NSAccessibilityValueIndicatorRole
-  SwiftName: valueIndicator
-- Name: NSAccessibilityImageRole
-  SwiftName: image
-- Name: NSAccessibilityMenuBarRole
-  SwiftName: menuBar
-- Name: NSAccessibilityMenuBarItemRole
-  SwiftName: menuBarItem
-- Name: NSAccessibilityMenuRole
-  SwiftName: menu
-- Name: NSAccessibilityMenuItemRole
-  SwiftName: menuItem
-- Name: NSAccessibilityColumnRole
-  SwiftName: column
-- Name: NSAccessibilityRowRole
-  SwiftName: row
-- Name: NSAccessibilityToolbarRole
-  SwiftName: toolbar
-- Name: NSAccessibilityBusyIndicatorRole
-  SwiftName: busyIndicator
-- Name: NSAccessibilityProgressIndicatorRole
-  SwiftName: progressIndicator
-- Name: NSAccessibilityWindowRole
-  SwiftName: window
-- Name: NSAccessibilityDrawerRole
-  SwiftName: drawer
-- Name: NSAccessibilitySystemWideRole
-  SwiftName: systemWide
-- Name: NSAccessibilityOutlineRole
-  SwiftName: outline
-- Name: NSAccessibilityIncrementorRole
-  SwiftName: incrementor
-- Name: NSAccessibilityBrowserRole
-  SwiftName: browser
-- Name: NSAccessibilityComboBoxRole
-  SwiftName: comboBox
-- Name: NSAccessibilitySplitGroupRole
-  SwiftName: splitGroup
-- Name: NSAccessibilitySplitterRole
-  SwiftName: splitter
-- Name: NSAccessibilityColorWellRole
-  SwiftName: colorWell
-- Name: NSAccessibilityGrowAreaRole
-  SwiftName: growArea
-- Name: NSAccessibilitySheetRole
-  SwiftName: sheet
-- Name: NSAccessibilityHelpTagRole
-  SwiftName: helpTag
-- Name: NSAccessibilityMatteRole
-  SwiftName: matte
-- Name: NSAccessibilityRulerRole
-  SwiftName: ruler
-- Name: NSAccessibilityRulerMarkerRole
-  SwiftName: rulerMarker
-- Name: NSAccessibilityLinkRole
-  SwiftName: link
-- Name: NSAccessibilityDisclosureTriangleRole
-  SwiftName: disclosureTriangle
-- Name: NSAccessibilityGridRole
-  SwiftName: grid
-- Name: NSAccessibilityRelevanceIndicatorRole
-  SwiftName: relevanceIndicator
-- Name: NSAccessibilityLevelIndicatorRole
-  SwiftName: levelIndicator
-- Name: NSAccessibilityCellRole
-  SwiftName: cell
-- Name: NSAccessibilityPopoverRole
-  SwiftName: popover
-- Name: NSAccessibilityLayoutAreaRole
-  SwiftName: layoutArea
-- Name: NSAccessibilityLayoutItemRole
-  SwiftName: layoutItem
-- Name: NSAccessibilityHandleRole
-  SwiftName: handle
-- Name: NSAccessibilityUnknownSubrole
-  SwiftName: unknown
-- Name: NSAccessibilityCloseButtonSubrole
-  SwiftName: closeButton
-- Name: NSAccessibilityZoomButtonSubrole
-  SwiftName: zoomButton
-- Name: NSAccessibilityMinimizeButtonSubrole
-  SwiftName: minimizeButton
-- Name: NSAccessibilityToolbarButtonSubrole
-  SwiftName: toolbarButton
-- Name: NSAccessibilityTableRowSubrole
-  SwiftName: tableRow
-- Name: NSAccessibilityOutlineRowSubrole
-  SwiftName: outlineRow
-- Name: NSAccessibilitySecureTextFieldSubrole
-  SwiftName: secureTextField
-- Name: NSAccessibilityStandardWindowSubrole
-  SwiftName: standardWindow
-- Name: NSAccessibilityDialogSubrole
-  SwiftName: dialog
-- Name: NSAccessibilitySystemDialogSubrole
-  SwiftName: systemDialog
-- Name: NSAccessibilityFloatingWindowSubrole
-  SwiftName: floatingWindow
-- Name: NSAccessibilitySystemFloatingWindowSubrole
-  SwiftName: systemFloatingWindow
-- Name: NSAccessibilityIncrementArrowSubrole
-  SwiftName: incrementArrow
-- Name: NSAccessibilityDecrementArrowSubrole
-  SwiftName: decrementArrow
-- Name: NSAccessibilityIncrementPageSubrole
-  SwiftName: incrementPage
-- Name: NSAccessibilityDecrementPageSubrole
-  SwiftName: decrementPage
-- Name: NSAccessibilitySearchFieldSubrole
-  SwiftName: searchField
-- Name: NSAccessibilityTextAttachmentSubrole
-  SwiftName: textAttachment
-- Name: NSAccessibilityTextLinkSubrole
-  SwiftName: textLink
-- Name: NSAccessibilityTimelineSubrole
-  SwiftName: timeline
-- Name: NSAccessibilitySortButtonSubrole
-  SwiftName: sortButton
-- Name: NSAccessibilityRatingIndicatorSubrole
-  SwiftName: ratingIndicator
-- Name: NSAccessibilityContentListSubrole
-  SwiftName: contentList
-- Name: NSAccessibilityDefinitionListSubrole
-  SwiftName: definitionList
-- Name: NSAccessibilityFullScreenButtonSubrole
-  SwiftName: fullScreenButton
-- Name: NSAccessibilityToggleSubrole
-  SwiftName: toggle
-- Name: NSAccessibilitySwitchSubrole
-  SwiftName: switch
-- Name: NSAccessibilityDescriptionListSubrole
-  SwiftName: descriptionList
-- Name: NSDraggingImageComponentIconKey
-  SwiftName: icon
-- Name: NSDraggingImageComponentLabelKey
-  SwiftName: label
-- Name: NSGraphicsContextDestinationAttributeName
-  SwiftName: destination
-- Name: NSGraphicsContextRepresentationFormatAttributeName
-  SwiftName: representationFormat
-- Name: NSGraphicsContextPSFormat
-  SwiftName: postScript
-- Name: NSGraphicsContextPDFFormat
-  SwiftName: pdf
-- Name: NSCalibratedWhiteColorSpace
-  SwiftName: calibratedWhite
-- Name: NSCalibratedRGBColorSpace
-  SwiftName: calibratedRGB
-- Name: NSDeviceWhiteColorSpace
-  SwiftName: deviceWhite
-- Name: NSDeviceRGBColorSpace
-  SwiftName: deviceRGB
-- Name: NSDeviceCMYKColorSpace
-  SwiftName: deviceCMYK
-- Name: NSNamedColorSpace
-  SwiftName: named
-- Name: NSPatternColorSpace
-  SwiftName: pattern
-- Name: NSCustomColorSpace
-  SwiftName: custom
-- Name: NSCalibratedBlackColorSpace
-  SwiftName: calibratedBlack
-- Name: NSDeviceBlackColorSpace
-  SwiftName: deviceBlack
-- Name: NSAccessibilityMainWindowChangedNotification
-  SwiftName: mainWindowChanged
-- Name: NSAccessibilityFocusedWindowChangedNotification
-  SwiftName: focusedWindowChanged
-- Name: NSAccessibilityFocusedUIElementChangedNotification
-  SwiftName: focusedUIElementChanged
-- Name: NSAccessibilityApplicationActivatedNotification
-  SwiftName: applicationActivated
-- Name: NSAccessibilityApplicationDeactivatedNotification
-  SwiftName: applicationDeactivated
-- Name: NSAccessibilityApplicationHiddenNotification
-  SwiftName: applicationHidden
-- Name: NSAccessibilityApplicationShownNotification
-  SwiftName: applicationShown
-- Name: NSAccessibilityWindowCreatedNotification
-  SwiftName: windowCreated
-- Name: NSAccessibilityWindowMovedNotification
-  SwiftName: windowMoved
-- Name: NSAccessibilityWindowResizedNotification
-  SwiftName: windowResized
-- Name: NSAccessibilityWindowMiniaturizedNotification
-  SwiftName: windowMiniaturized
-- Name: NSAccessibilityWindowDeminiaturizedNotification
-  SwiftName: windowDeminiaturized
-- Name: NSAccessibilityDrawerCreatedNotification
-  SwiftName: drawerCreated
-- Name: NSAccessibilitySheetCreatedNotification
-  SwiftName: sheetCreated
-- Name: NSAccessibilityUIElementDestroyedNotification
-  SwiftName: uiElementDestroyed
-- Name: NSAccessibilityValueChangedNotification
-  SwiftName: valueChanged
-- Name: NSAccessibilityTitleChangedNotification
-  SwiftName: titleChanged
-- Name: NSAccessibilityResizedNotification
-  SwiftName: resized
-- Name: NSAccessibilityMovedNotification
-  SwiftName: moved
-- Name: NSAccessibilityCreatedNotification
-  SwiftName: created
-- Name: NSAccessibilityLayoutChangedNotification
-  SwiftName: layoutChanged
-- Name: NSAccessibilityHelpTagCreatedNotification
-  SwiftName: helpTagCreated
-- Name: NSAccessibilitySelectedTextChangedNotification
-  SwiftName: selectedTextChanged
-- Name: NSAccessibilityRowCountChangedNotification
-  SwiftName: rowCountChanged
-- Name: NSAccessibilitySelectedChildrenChangedNotification
-  SwiftName: selectedChildrenChanged
-- Name: NSAccessibilitySelectedRowsChangedNotification
-  SwiftName: selectedRowsChanged
-- Name: NSAccessibilitySelectedColumnsChangedNotification
-  SwiftName: selectedColumnsChanged
-- Name: NSAccessibilityRowExpandedNotification
-  SwiftName: rowExpanded
-- Name: NSAccessibilityRowCollapsedNotification
-  SwiftName: rowCollapsed
-- Name: NSAccessibilitySelectedCellsChangedNotification
-  SwiftName: selectedCellsChanged
-- Name: NSAccessibilityUnitsChangedNotification
-  SwiftName: unitsChanged
-- Name: NSAccessibilitySelectedChildrenMovedNotification
-  SwiftName: selectedChildrenMoved
-- Name: NSAccessibilityAnnouncementRequestedNotification
-  SwiftName: announcementRequested
-- Name: NSTextCheckingOrthographyKey
-  SwiftName: orthography
-- Name: NSTextCheckingQuotesKey
-  SwiftName: quotes
-- Name: NSTextCheckingReplacementsKey
-  SwiftName: replacements
-- Name: NSTextCheckingReferenceDateKey
-  SwiftName: referenceDate
-- Name: NSTextCheckingReferenceTimeZoneKey
-  SwiftName: referenceTimeZone
-- Name: NSTextCheckingDocumentURLKey
-  SwiftName: documentURL
-- Name: NSTextCheckingDocumentTitleKey
-  SwiftName: documentTitle
-- Name: NSTextCheckingDocumentAuthorKey
-  SwiftName: documentAuthor
-- Name: NSTextCheckingRegularExpressionsKey
-  SwiftName: regularExpressions
-- Name: NSTextCheckingSelectedRangeKey
-  SwiftName: selectedRange
-- Name: NSPasteboardURLReadingFileURLsOnlyKey
-  SwiftName: urlReadingFileURLsOnly
-- Name: NSPasteboardURLReadingContentsConformToTypesKey
-  SwiftName: urlReadingContentsConformToTypes
-- Name: NSPrintSpoolJob
-  SwiftName: spool
-- Name: NSPrintPreviewJob
-  SwiftName: preview
-- Name: NSPrintSaveJob
-  SwiftName: save
-- Name: NSPrintCancelJob
-  SwiftName: cancel
-- Name: NSDefinitionPresentationTypeKey
-  SwiftName: presentationType
-- Name: NSTableViewRowViewKey
-  SwiftName: NSTableView.rowViewIdentifier
-- Name: NSOutlineViewDisclosureButtonKey
-  SwiftName: NSOutlineView.disclosureButtonIdentifier
-- Name: NSOutlineViewShowHideButtonKey
-  SwiftName: NSOutlineView.showHideButtonIdentifier
-- Name: NSAccessibilityPressAction
-  SwiftName: press
-- Name: NSAccessibilityIncrementAction
-  SwiftName: increment
-- Name: NSAccessibilityDecrementAction
-  SwiftName: decrement
-- Name: NSAccessibilityConfirmAction
-  SwiftName: confirm
-- Name: NSAccessibilityPickAction
-  SwiftName: pick
-- Name: NSAccessibilityCancelAction
-  SwiftName: cancel
-- Name: NSAccessibilityRaiseAction
-  SwiftName: raise
-- Name: NSAccessibilityShowMenuAction
-  SwiftName: showMenu
-- Name: NSAccessibilityDeleteAction
-  SwiftName: delete
-- Name: NSAccessibilityShowAlternateUIAction
-  SwiftName: showAlternateUI
-- Name: NSAccessibilityShowDefaultUIAction
-  SwiftName: showDefaultUI
-- Name: NSImageCompressionMethod
-  SwiftName: compressionMethod
-- Name: NSImageCompressionFactor
-  SwiftName: compressionFactor
-- Name: NSImageDitherTransparency
-  SwiftName: ditherTransparency
-- Name: NSImageRGBColorTable
-  SwiftName: rgbColorTable
-- Name: NSImageInterlaced
-  SwiftName: interlaced
-- Name: NSImageColorSyncProfileData
-  SwiftName: colorSyncProfileData
-- Name: NSImageFrameCount
-  SwiftName: frameCount
-- Name: NSImageCurrentFrame
-  SwiftName: currentFrame
-- Name: NSImageCurrentFrameDuration
-  SwiftName: currentFrameDuration
-- Name: NSImageLoopCount
-  SwiftName: loopCount
-- Name: NSImageGamma
-  SwiftName: gamma
-- Name: NSImageProgressive
-  SwiftName: progressive
-- Name: NSImageEXIFData
-  SwiftName: exifData
-- Name: NSImageFallbackBackgroundColor
-  SwiftName: fallbackBackgroundColor
-- Name: NSObservedObjectKey
-  SwiftName: observedObject
-- Name: NSObservedKeyPathKey
-  SwiftName: observedKeyPath
-- Name: NSOptionsKey
-  SwiftName: options
-- Name: NSAlignmentBinding
-  SwiftName: alignment
-- Name: NSAlternateImageBinding
-  SwiftName: alternateImage
-- Name: NSAlternateTitleBinding
-  SwiftName: alternateTitle
-- Name: NSAnimateBinding
-  SwiftName: animate
-- Name: NSAnimationDelayBinding
-  SwiftName: animationDelay
-- Name: NSArgumentBinding
-  SwiftName: argument
-- Name: NSAttributedStringBinding
-  SwiftName: attributedString
-- Name: NSContentArrayBinding
-  SwiftName: contentArray
-- Name: NSContentArrayForMultipleSelectionBinding
-  SwiftName: contentArrayForMultipleSelection
-- Name: NSContentBinding
-  SwiftName: content
-- Name: NSContentDictionaryBinding
-  SwiftName: contentDictionary
-- Name: NSContentHeightBinding
-  SwiftName: contentHeight
-- Name: NSContentObjectBinding
-  SwiftName: contentObject
-- Name: NSContentObjectsBinding
-  SwiftName: contentObjects
-- Name: NSContentSetBinding
-  SwiftName: contentSet
-- Name: NSContentValuesBinding
-  SwiftName: contentValues
-- Name: NSContentWidthBinding
-  SwiftName: contentWidth
-- Name: NSCriticalValueBinding
-  SwiftName: criticalValue
-- Name: NSDataBinding
-  SwiftName: data
-- Name: NSDisplayPatternTitleBinding
-  SwiftName: displayPatternTitle
-- Name: NSDisplayPatternValueBinding
-  SwiftName: displayPatternValue
-- Name: NSDocumentEditedBinding
-  SwiftName: documentEdited
-- Name: NSDoubleClickArgumentBinding
-  SwiftName: doubleClickArgument
-- Name: NSDoubleClickTargetBinding
-  SwiftName: doubleClickTarget
-- Name: NSEditableBinding
-  SwiftName: editable
-- Name: NSEnabledBinding
-  SwiftName: enabled
-- Name: NSExcludedKeysBinding
-  SwiftName: excludedKeys
-- Name: NSFilterPredicateBinding
-  SwiftName: filterPredicate
-- Name: NSFontBinding
-  SwiftName: font
-- Name: NSFontBoldBinding
-  SwiftName: fontBold
-- Name: NSFontFamilyNameBinding
-  SwiftName: fontFamilyName
-- Name: NSFontItalicBinding
-  SwiftName: fontItalic
-- Name: NSFontNameBinding
-  SwiftName: fontName
-- Name: NSFontSizeBinding
-  SwiftName: fontSize
-- Name: NSHeaderTitleBinding
-  SwiftName: headerTitle
-- Name: NSHiddenBinding
-  SwiftName: hidden
-- Name: NSImageBinding
-  SwiftName: image
-- Name: NSIncludedKeysBinding
-  SwiftName: includedKeys
-- Name: NSInitialKeyBinding
-  SwiftName: initialKey
-- Name: NSInitialValueBinding
-  SwiftName: initialValue
-- Name: NSIsIndeterminateBinding
-  SwiftName: isIndeterminate
-- Name: NSLabelBinding
-  SwiftName: label
-- Name: NSLocalizedKeyDictionaryBinding
-  SwiftName: localizedKeyDictionary
-- Name: NSManagedObjectContextBinding
-  SwiftName: managedObjectContext
-- Name: NSMaximumRecentsBinding
-  SwiftName: maximumRecents
-- Name: NSMaxValueBinding
-  SwiftName: maxValue
-- Name: NSMaxWidthBinding
-  SwiftName: maxWidth
-- Name: NSMinValueBinding
-  SwiftName: minValue
-- Name: NSMinWidthBinding
-  SwiftName: minWidth
-- Name: NSMixedStateImageBinding
-  SwiftName: mixedStateImage
-- Name: NSOffStateImageBinding
-  SwiftName: offStateImage
-- Name: NSOnStateImageBinding
-  SwiftName: onStateImage
-- Name: NSPositioningRectBinding
-  SwiftName: positioningRect
-- Name: NSPredicateBinding
-  SwiftName: predicate
-- Name: NSRecentSearchesBinding
-  SwiftName: recentSearches
-- Name: NSRepresentedFilenameBinding
-  SwiftName: representedFilename
-- Name: NSRowHeightBinding
-  SwiftName: rowHeight
-- Name: NSSelectedIdentifierBinding
-  SwiftName: selectedIdentifier
-- Name: NSSelectedIndexBinding
-  SwiftName: selectedIndex
-- Name: NSSelectedLabelBinding
-  SwiftName: selectedLabel
-- Name: NSSelectedObjectBinding
-  SwiftName: selectedObject
-- Name: NSSelectedObjectsBinding
-  SwiftName: selectedObjects
-- Name: NSSelectedTagBinding
-  SwiftName: selectedTag
-- Name: NSSelectedValueBinding
-  SwiftName: selectedValue
-- Name: NSSelectedValuesBinding
-  SwiftName: selectedValues
-- Name: NSSelectionIndexesBinding
-  SwiftName: selectionIndexes
-- Name: NSSelectionIndexPathsBinding
-  SwiftName: selectionIndexPaths
-- Name: NSSortDescriptorsBinding
-  SwiftName: sortDescriptors
-- Name: NSTargetBinding
-  SwiftName: target
-- Name: NSTextColorBinding
-  SwiftName: textColor
-- Name: NSTitleBinding
-  SwiftName: title
-- Name: NSToolTipBinding
-  SwiftName: toolTip
-- Name: NSTransparentBinding
-  SwiftName: transparent
-- Name: NSValueBinding
-  SwiftName: value
-- Name: NSValuePathBinding
-  SwiftName: valuePath
-- Name: NSValueURLBinding
-  SwiftName: valueURL
-- Name: NSVisibleBinding
-  SwiftName: visible
-- Name: NSWarningValueBinding
-  SwiftName: warningValue
-- Name: NSWidthBinding
+  - Name: NSAccessibilityUnknownRole
+    SwiftName: NSAccessibilityUnknownRole
+  - Name: NSAccessibilityButtonRole
+    SwiftName: NSAccessibilityButtonRole
+  - Name: NSAccessibilityRadioButtonRole
+    SwiftName: NSAccessibilityRadioButtonRole
+  - Name: NSAccessibilityCheckBoxRole
+    SwiftName: NSAccessibilityCheckBoxRole
+  - Name: NSAccessibilitySliderRole
+    SwiftName: NSAccessibilitySliderRole
+  - Name: NSAccessibilityTabGroupRole
+    SwiftName: NSAccessibilityTabGroupRole
+  - Name: NSAccessibilityTextFieldRole
+    SwiftName: NSAccessibilityTextFieldRole
+  - Name: NSAccessibilityStaticTextRole
+    SwiftName: NSAccessibilityStaticTextRole
+  - Name: NSAccessibilityTextAreaRole
+    SwiftName: NSAccessibilityTextAreaRole
+  - Name: NSAccessibilityScrollAreaRole
+    SwiftName: NSAccessibilityScrollAreaRole
+  - Name: NSAccessibilityPopUpButtonRole
+    SwiftName: NSAccessibilityPopUpButtonRole
+  - Name: NSAccessibilityMenuButtonRole
+    SwiftName: NSAccessibilityMenuButtonRole
+  - Name: NSAccessibilityTableRole
+    SwiftName: NSAccessibilityTableRole
+  - Name: NSAccessibilityApplicationRole
+    SwiftName: NSAccessibilityApplicationRole
+  - Name: NSAccessibilityGroupRole
+    SwiftName: NSAccessibilityGroupRole
+  - Name: NSAccessibilityRadioGroupRole
+    SwiftName: NSAccessibilityRadioGroupRole
+  - Name: NSAccessibilityListRole
+    SwiftName: NSAccessibilityListRole
+  - Name: NSAccessibilityScrollBarRole
+    SwiftName: NSAccessibilityScrollBarRole
+  - Name: NSAccessibilityValueIndicatorRole
+    SwiftName: NSAccessibilityValueIndicatorRole
+  - Name: NSAccessibilityImageRole
+    SwiftName: NSAccessibilityImageRole
+  - Name: NSAccessibilityMenuBarRole
+    SwiftName: NSAccessibilityMenuBarRole
+  - Name: NSAccessibilityMenuBarItemRole
+    SwiftName: NSAccessibilityMenuBarItemRole
+  - Name: NSAccessibilityMenuRole
+    SwiftName: NSAccessibilityMenuRole
+  - Name: NSAccessibilityMenuItemRole
+    SwiftName: NSAccessibilityMenuItemRole
+  - Name: NSAccessibilityColumnRole
+    SwiftName: NSAccessibilityColumnRole
+  - Name: NSAccessibilityRowRole
+    SwiftName: NSAccessibilityRowRole
+  - Name: NSAccessibilityToolbarRole
+    SwiftName: NSAccessibilityToolbarRole
+  - Name: NSAccessibilityBusyIndicatorRole
+    SwiftName: NSAccessibilityBusyIndicatorRole
+  - Name: NSAccessibilityProgressIndicatorRole
+    SwiftName: NSAccessibilityProgressIndicatorRole
+  - Name: NSAccessibilityWindowRole
+    SwiftName: NSAccessibilityWindowRole
+  - Name: NSAccessibilityDrawerRole
+    SwiftName: NSAccessibilityDrawerRole
+  - Name: NSAccessibilitySystemWideRole
+    SwiftName: NSAccessibilitySystemWideRole
+  - Name: NSAccessibilityOutlineRole
+    SwiftName: NSAccessibilityOutlineRole
+  - Name: NSAccessibilityIncrementorRole
+    SwiftName: NSAccessibilityIncrementorRole
+  - Name: NSAccessibilityBrowserRole
+    SwiftName: NSAccessibilityBrowserRole
+  - Name: NSAccessibilityComboBoxRole
+    SwiftName: NSAccessibilityComboBoxRole
+  - Name: NSAccessibilitySplitGroupRole
+    SwiftName: NSAccessibilitySplitGroupRole
+  - Name: NSAccessibilitySplitterRole
+    SwiftName: NSAccessibilitySplitterRole
+  - Name: NSAccessibilityColorWellRole
+    SwiftName: NSAccessibilityColorWellRole
+  - Name: NSAccessibilityGrowAreaRole
+    SwiftName: NSAccessibilityGrowAreaRole
+  - Name: NSAccessibilitySheetRole
+    SwiftName: NSAccessibilitySheetRole
+  - Name: NSAccessibilityHelpTagRole
+    SwiftName: NSAccessibilityHelpTagRole
+  - Name: NSAccessibilityMatteRole
+    SwiftName: NSAccessibilityMatteRole
+  - Name: NSAccessibilityRulerRole
+    SwiftName: NSAccessibilityRulerRole
+  - Name: NSAccessibilityRulerMarkerRole
+    SwiftName: NSAccessibilityRulerMarkerRole
+  - Name: NSAccessibilityLinkRole
+    SwiftName: NSAccessibilityLinkRole
+  - Name: NSAccessibilityDisclosureTriangleRole
+    SwiftName: NSAccessibilityDisclosureTriangleRole
+  - Name: NSAccessibilityGridRole
+    SwiftName: NSAccessibilityGridRole
+  - Name: NSAccessibilityRelevanceIndicatorRole
+    SwiftName: NSAccessibilityRelevanceIndicatorRole
+  - Name: NSAccessibilityLevelIndicatorRole
+    SwiftName: NSAccessibilityLevelIndicatorRole
+  - Name: NSAccessibilityCellRole
+    SwiftName: NSAccessibilityCellRole
+  - Name: NSAccessibilityPopoverRole
+    SwiftName: NSAccessibilityPopoverRole
+  - Name: NSAccessibilityLayoutAreaRole
+    SwiftName: NSAccessibilityLayoutAreaRole
+  - Name: NSAccessibilityLayoutItemRole
+    SwiftName: NSAccessibilityLayoutItemRole
+  - Name: NSAccessibilityHandleRole
+    SwiftName: NSAccessibilityHandleRole
+  - Name: NSAccessibilityUnknownSubrole
+    SwiftName: NSAccessibilityUnknownSubrole
+  - Name: NSAccessibilityCloseButtonSubrole
+    SwiftName: NSAccessibilityCloseButtonSubrole
+  - Name: NSAccessibilityZoomButtonSubrole
+    SwiftName: NSAccessibilityZoomButtonSubrole
+  - Name: NSAccessibilityMinimizeButtonSubrole
+    SwiftName: NSAccessibilityMinimizeButtonSubrole
+  - Name: NSAccessibilityToolbarButtonSubrole
+    SwiftName: NSAccessibilityToolbarButtonSubrole
+  - Name: NSAccessibilityTableRowSubrole
+    SwiftName: NSAccessibilityTableRowSubrole
+  - Name: NSAccessibilityOutlineRowSubrole
+    SwiftName: NSAccessibilityOutlineRowSubrole
+  - Name: NSAccessibilitySecureTextFieldSubrole
+    SwiftName: NSAccessibilitySecureTextFieldSubrole
+  - Name: NSAccessibilityStandardWindowSubrole
+    SwiftName: NSAccessibilityStandardWindowSubrole
+  - Name: NSAccessibilityDialogSubrole
+    SwiftName: NSAccessibilityDialogSubrole
+  - Name: NSAccessibilitySystemDialogSubrole
+    SwiftName: NSAccessibilitySystemDialogSubrole
+  - Name: NSAccessibilityFloatingWindowSubrole
+    SwiftName: NSAccessibilityFloatingWindowSubrole
+  - Name: NSAccessibilitySystemFloatingWindowSubrole
+    SwiftName: NSAccessibilitySystemFloatingWindowSubrole
+  - Name: NSAccessibilityIncrementArrowSubrole
+    SwiftName: NSAccessibilityIncrementArrowSubrole
+  - Name: NSAccessibilityDecrementArrowSubrole
+    SwiftName: NSAccessibilityDecrementArrowSubrole
+  - Name: NSAccessibilityIncrementPageSubrole
+    SwiftName: NSAccessibilityIncrementPageSubrole
+  - Name: NSAccessibilityDecrementPageSubrole
+    SwiftName: NSAccessibilityDecrementPageSubrole
+  - Name: NSAccessibilitySearchFieldSubrole
+    SwiftName: NSAccessibilitySearchFieldSubrole
+  - Name: NSAccessibilityTextAttachmentSubrole
+    SwiftName: NSAccessibilityTextAttachmentSubrole
+  - Name: NSAccessibilityTextLinkSubrole
+    SwiftName: NSAccessibilityTextLinkSubrole
+  - Name: NSAccessibilityTimelineSubrole
+    SwiftName: NSAccessibilityTimelineSubrole
+  - Name: NSAccessibilitySortButtonSubrole
+    SwiftName: NSAccessibilitySortButtonSubrole
+  - Name: NSAccessibilityRatingIndicatorSubrole
+    SwiftName: NSAccessibilityRatingIndicatorSubrole
+  - Name: NSAccessibilityContentListSubrole
+    SwiftName: NSAccessibilityContentListSubrole
+  - Name: NSAccessibilityDefinitionListSubrole
+    SwiftName: NSAccessibilityDefinitionListSubrole
+  - Name: NSAccessibilityFullScreenButtonSubrole
+    SwiftName: NSAccessibilityFullScreenButtonSubrole
+  - Name: NSAccessibilityToggleSubrole
+    SwiftName: NSAccessibilityToggleSubrole
+  - Name: NSAccessibilitySwitchSubrole
+    SwiftName: NSAccessibilitySwitchSubrole
+  - Name: NSAccessibilityDescriptionListSubrole
+    SwiftName: NSAccessibilityDescriptionListSubrole
+  - Name: NSObservedObjectKey
+    SwiftName: NSObservedObjectKey
+  - Name: NSObservedKeyPathKey
+    SwiftName: NSObservedKeyPathKey
+  - Name: NSOptionsKey
+    SwiftName: NSOptionsKey
+  - Name: NSAlignmentBinding
+    SwiftName: NSAlignmentBinding
+  - Name: NSAlternateImageBinding
+    SwiftName: NSAlternateImageBinding
+  - Name: NSAlternateTitleBinding
+    SwiftName: NSAlternateTitleBinding
+  - Name: NSAnimateBinding
+    SwiftName: NSAnimateBinding
+  - Name: NSAnimationDelayBinding
+    SwiftName: NSAnimationDelayBinding
+  - Name: NSArgumentBinding
+    SwiftName: NSArgumentBinding
+  - Name: NSAttributedStringBinding
+    SwiftName: NSAttributedStringBinding
+  - Name: NSContentArrayBinding
+    SwiftName: NSContentArrayBinding
+  - Name: NSContentArrayForMultipleSelectionBinding
+    SwiftName: NSContentArrayForMultipleSelectionBinding
+  - Name: NSContentBinding
+    SwiftName: NSContentBinding
+  - Name: NSContentDictionaryBinding
+    SwiftName: NSContentDictionaryBinding
+  - Name: NSContentHeightBinding
+    SwiftName: NSContentHeightBinding
+  - Name: NSContentObjectBinding
+    SwiftName: NSContentObjectBinding
+  - Name: NSContentObjectsBinding
+    SwiftName: NSContentObjectsBinding
+  - Name: NSContentSetBinding
+    SwiftName: NSContentSetBinding
+  - Name: NSContentValuesBinding
+    SwiftName: NSContentValuesBinding
+  - Name: NSContentWidthBinding
+    SwiftName: NSContentWidthBinding
+  - Name: NSCriticalValueBinding
+    SwiftName: NSCriticalValueBinding
+  - Name: NSDataBinding
+    SwiftName: NSDataBinding
+  - Name: NSDisplayPatternTitleBinding
+    SwiftName: NSDisplayPatternTitleBinding
+  - Name: NSDisplayPatternValueBinding
+    SwiftName: NSDisplayPatternValueBinding
+  - Name: NSDocumentEditedBinding
+    SwiftName: NSDocumentEditedBinding
+  - Name: NSDoubleClickArgumentBinding
+    SwiftName: NSDoubleClickArgumentBinding
+  - Name: NSDoubleClickTargetBinding
+    SwiftName: NSDoubleClickTargetBinding
+  - Name: NSEditableBinding
+    SwiftName: NSEditableBinding
+  - Name: NSEnabledBinding
+    SwiftName: NSEnabledBinding
+  - Name: NSExcludedKeysBinding
+    SwiftName: NSExcludedKeysBinding
+  - Name: NSFilterPredicateBinding
+    SwiftName: NSFilterPredicateBinding
+  - Name: NSFontBinding
+    SwiftName: NSFontBinding
+  - Name: NSFontBoldBinding
+    SwiftName: NSFontBoldBinding
+  - Name: NSFontFamilyNameBinding
+    SwiftName: NSFontFamilyNameBinding
+  - Name: NSFontItalicBinding
+    SwiftName: NSFontItalicBinding
+  - Name: NSFontNameBinding
+    SwiftName: NSFontNameBinding
+  - Name: NSFontSizeBinding
+    SwiftName: NSFontSizeBinding
+  - Name: NSHeaderTitleBinding
+    SwiftName: NSHeaderTitleBinding
+  - Name: NSHiddenBinding
+    SwiftName: NSHiddenBinding
+  - Name: NSImageBinding
+    SwiftName: NSImageBinding
+  - Name: NSIncludedKeysBinding
+    SwiftName: NSIncludedKeysBinding
+  - Name: NSInitialKeyBinding
+    SwiftName: NSInitialKeyBinding
+  - Name: NSInitialValueBinding
+    SwiftName: NSInitialValueBinding
+  - Name: NSIsIndeterminateBinding
+    SwiftName: NSIsIndeterminateBinding
+  - Name: NSLabelBinding
+    SwiftName: NSLabelBinding
+  - Name: NSLocalizedKeyDictionaryBinding
+    SwiftName: NSLocalizedKeyDictionaryBinding
+  - Name: NSManagedObjectContextBinding
+    SwiftName: NSManagedObjectContextBinding
+  - Name: NSMaximumRecentsBinding
+    SwiftName: NSMaximumRecentsBinding
+  - Name: NSMaxValueBinding
+    SwiftName: NSMaxValueBinding
+  - Name: NSMaxWidthBinding
+    SwiftName: NSMaxWidthBinding
+  - Name: NSMinValueBinding
+    SwiftName: NSMinValueBinding
+  - Name: NSMinWidthBinding
+    SwiftName: NSMinWidthBinding
+  - Name: NSMixedStateImageBinding
+    SwiftName: NSMixedStateImageBinding
+  - Name: NSOffStateImageBinding
+    SwiftName: NSOffStateImageBinding
+  - Name: NSOnStateImageBinding
+    SwiftName: NSOnStateImageBinding
+  - Name: NSPositioningRectBinding
+    SwiftName: NSPositioningRectBinding
+  - Name: NSPredicateBinding
+    SwiftName: NSPredicateBinding
+  - Name: NSRecentSearchesBinding
+    SwiftName: NSRecentSearchesBinding
+  - Name: NSRepresentedFilenameBinding
+    SwiftName: NSRepresentedFilenameBinding
+  - Name: NSRowHeightBinding
+    SwiftName: NSRowHeightBinding
+  - Name: NSSelectedIdentifierBinding
+    SwiftName: NSSelectedIdentifierBinding
+  - Name: NSSelectedIndexBinding
+    SwiftName: NSSelectedIndexBinding
+  - Name: NSSelectedLabelBinding
+    SwiftName: NSSelectedLabelBinding
+  - Name: NSSelectedObjectBinding
+    SwiftName: NSSelectedObjectBinding
+  - Name: NSSelectedObjectsBinding
+    SwiftName: NSSelectedObjectsBinding
+  - Name: NSSelectedTagBinding
+    SwiftName: NSSelectedTagBinding
+  - Name: NSSelectedValueBinding
+    SwiftName: NSSelectedValueBinding
+  - Name: NSSelectedValuesBinding
+    SwiftName: NSSelectedValuesBinding
+  - Name: NSSelectionIndexesBinding
+    SwiftName: NSSelectionIndexesBinding
+  - Name: NSSelectionIndexPathsBinding
+    SwiftName: NSSelectionIndexPathsBinding
+  - Name: NSSortDescriptorsBinding
+    SwiftName: NSSortDescriptorsBinding
+  - Name: NSTargetBinding
+    SwiftName: NSTargetBinding
+  - Name: NSTextColorBinding
+    SwiftName: NSTextColorBinding
+  - Name: NSTitleBinding
+    SwiftName: NSTitleBinding
+  - Name: NSToolTipBinding
+    SwiftName: NSToolTipBinding
+  - Name: NSTransparentBinding
+    SwiftName: NSTransparentBinding
+  - Name: NSValueBinding
+    SwiftName: NSValueBinding
+  - Name: NSValuePathBinding
+    SwiftName: NSValuePathBinding
+  - Name: NSValueURLBinding
+    SwiftName: NSValueURLBinding
+  - Name: NSVisibleBinding
+    SwiftName: NSVisibleBinding
+  - Name: NSWarningValueBinding
+    SwiftName: NSWarningValueBinding
+  - Name: NSWidthBinding
+    SwiftName: NSWidthBinding
+  - Name: NSAllowsEditingMultipleValuesSelectionBindingOption
+    SwiftName: NSAllowsEditingMultipleValuesSelectionBindingOption
+  - Name: NSAllowsNullArgumentBindingOption
+    SwiftName: NSAllowsNullArgumentBindingOption
+  - Name: NSAlwaysPresentsApplicationModalAlertsBindingOption
+    SwiftName: NSAlwaysPresentsApplicationModalAlertsBindingOption
+  - Name: NSConditionallySetsEditableBindingOption
+    SwiftName: NSConditionallySetsEditableBindingOption
+  - Name: NSConditionallySetsEnabledBindingOption
+    SwiftName: NSConditionallySetsEnabledBindingOption
+  - Name: NSConditionallySetsHiddenBindingOption
+    SwiftName: NSConditionallySetsHiddenBindingOption
+  - Name: NSContinuouslyUpdatesValueBindingOption
+    SwiftName: NSContinuouslyUpdatesValueBindingOption
+  - Name: NSCreatesSortDescriptorBindingOption
+    SwiftName: NSCreatesSortDescriptorBindingOption
+  - Name: NSDeletesObjectsOnRemoveBindingsOption
+    SwiftName: NSDeletesObjectsOnRemoveBindingsOption
+  - Name: NSDisplayNameBindingOption
+    SwiftName: NSDisplayNameBindingOption
+  - Name: NSDisplayPatternBindingOption
+    SwiftName: NSDisplayPatternBindingOption
+  - Name: NSContentPlacementTagBindingOption
+    SwiftName: NSContentPlacementTagBindingOption
+  - Name: NSHandlesContentAsCompoundValueBindingOption
+    SwiftName: NSHandlesContentAsCompoundValueBindingOption
+  - Name: NSInsertsNullPlaceholderBindingOption
+    SwiftName: NSInsertsNullPlaceholderBindingOption
+  - Name: NSInvokesSeparatelyWithArrayObjectsBindingOption
+    SwiftName: NSInvokesSeparatelyWithArrayObjectsBindingOption
+  - Name: NSMultipleValuesPlaceholderBindingOption
+    SwiftName: NSMultipleValuesPlaceholderBindingOption
+  - Name: NSNoSelectionPlaceholderBindingOption
+    SwiftName: NSNoSelectionPlaceholderBindingOption
+  - Name: NSNotApplicablePlaceholderBindingOption
+    SwiftName: NSNotApplicablePlaceholderBindingOption
+  - Name: NSNullPlaceholderBindingOption
+    SwiftName: NSNullPlaceholderBindingOption
+  - Name: NSRaisesForNotApplicableKeysBindingOption
+    SwiftName: NSRaisesForNotApplicableKeysBindingOption
+  - Name: NSPredicateFormatBindingOption
+    SwiftName: NSPredicateFormatBindingOption
+  - Name: NSSelectorNameBindingOption
+    SwiftName: NSSelectorNameBindingOption
+  - Name: NSSelectsAllWhenSettingContentBindingOption
+    SwiftName: NSSelectsAllWhenSettingContentBindingOption
+  - Name: NSValidatesImmediatelyBindingOption
+    SwiftName: NSValidatesImmediatelyBindingOption
+  - Name: NSValueTransformerNameBindingOption
+    SwiftName: NSValueTransformerNameBindingOption
+  - Name: NSValueTransformerBindingOption
+    SwiftName: NSValueTransformerBindingOption
+  - Name: NSImageCompressionMethod
+    SwiftName: NSImageCompressionMethod
+  - Name: NSImageCompressionFactor
+    SwiftName: NSImageCompressionFactor
+  - Name: NSImageDitherTransparency
+    SwiftName: NSImageDitherTransparency
+  - Name: NSImageRGBColorTable
+    SwiftName: NSImageRGBColorTable
+  - Name: NSImageInterlaced
+    SwiftName: NSImageInterlaced
+  - Name: NSImageColorSyncProfileData
+    SwiftName: NSImageColorSyncProfileData
+  - Name: NSImageFrameCount
+    SwiftName: NSImageFrameCount
+  - Name: NSImageCurrentFrame
+    SwiftName: NSImageCurrentFrame
+  - Name: NSImageCurrentFrameDuration
+    SwiftName: NSImageCurrentFrameDuration
+  - Name: NSImageLoopCount
+    SwiftName: NSImageLoopCount
+  - Name: NSImageGamma
+    SwiftName: NSImageGamma
+  - Name: NSImageProgressive
+    SwiftName: NSImageProgressive
+  - Name: NSImageEXIFData
+    SwiftName: NSImageEXIFData
+  - Name: NSImageFallbackBackgroundColor
+    SwiftName: NSImageFallbackBackgroundColor
+  - Name: NSCollectionElementKindSectionHeader
+    SwiftName: NSCollectionElementKindSectionHeader
+  - Name: NSCollectionElementKindSectionFooter
+    SwiftName: NSCollectionElementKindSectionFooter
+  - Name: NSCollectionElementKindInterItemGapIndicator
+    SwiftName: NSCollectionElementKindInterItemGapIndicator
+  - Name: NSCalibratedWhiteColorSpace
+    SwiftName: NSCalibratedWhiteColorSpace
+  - Name: NSCalibratedRGBColorSpace
+    SwiftName: NSCalibratedRGBColorSpace
+  - Name: NSDeviceWhiteColorSpace
+    SwiftName: NSDeviceWhiteColorSpace
+  - Name: NSDeviceRGBColorSpace
+    SwiftName: NSDeviceRGBColorSpace
+  - Name: NSDeviceCMYKColorSpace
+    SwiftName: NSDeviceCMYKColorSpace
+  - Name: NSNamedColorSpace
+    SwiftName: NSNamedColorSpace
+  - Name: NSPatternColorSpace
+    SwiftName: NSPatternColorSpace
+  - Name: NSCustomColorSpace
+    SwiftName: NSCustomColorSpace
+  - Name: NSCalibratedBlackColorSpace
+    SwiftName: NSCalibratedBlackColorSpace
+  - Name: NSDeviceBlackColorSpace
+    SwiftName: NSDeviceBlackColorSpace
+  - Name: NSDraggingImageComponentIconKey
+    SwiftName: NSDraggingImageComponentIconKey
+  - Name: NSDraggingImageComponentLabelKey
+    SwiftName: NSDraggingImageComponentLabelKey
+  - Name: NSGraphicsContextDestinationAttributeName
+    SwiftName: NSGraphicsContextDestinationAttributeName
+  - Name: NSGraphicsContextRepresentationFormatAttributeName
+    SwiftName: NSGraphicsContextRepresentationFormatAttributeName
+  - Name: NSGraphicsContextPSFormat
+    SwiftName: NSGraphicsContextPSFormat
+  - Name: NSGraphicsContextPDFFormat
+    SwiftName: NSGraphicsContextPDFFormat
+  - Name: NSPasteboardURLReadingFileURLsOnlyKey
+    SwiftName: NSPasteboardURLReadingFileURLsOnlyKey
+  - Name: NSPasteboardURLReadingContentsConformToTypesKey
+    SwiftName: NSPasteboardURLReadingContentsConformToTypesKey
+  - Name: NSPrintSpoolJob
+    SwiftName: NSPrintSpoolJob
+  - Name: NSPrintPreviewJob
+    SwiftName: NSPrintPreviewJob
+  - Name: NSPrintSaveJob
+    SwiftName: NSPrintSaveJob
+  - Name: NSPrintCancelJob
+    SwiftName: NSPrintCancelJob
+  - Name: NSPrintPanelAccessorySummaryItemNameKey
+    SwiftName: NSPrintPanelAccessorySummaryItemNameKey
+  - Name: NSPrintPanelAccessorySummaryItemDescriptionKey
+    SwiftName: NSPrintPanelAccessorySummaryItemDescriptionKey
+  - Name: NSPrintPhotoJobStyleHint
+    SwiftName: NSPrintPhotoJobStyleHint
+  - Name: NSPrintAllPresetsJobStyleHint
+    SwiftName: NSPrintAllPresetsJobStyleHint
+  - Name: NSPrintNoPresetsJobStyleHint
+    SwiftName: NSPrintNoPresetsJobStyleHint
+  - Name: NSSpeechStatusProperty
+    SwiftName: NSSpeechStatusProperty
+  - Name: NSSpeechErrorsProperty
+    SwiftName: NSSpeechErrorsProperty
+  - Name: NSSpeechInputModeProperty
+    SwiftName: NSSpeechInputModeProperty
+  - Name: NSSpeechCharacterModeProperty
+    SwiftName: NSSpeechCharacterModeProperty
+  - Name: NSSpeechNumberModeProperty
+    SwiftName: NSSpeechNumberModeProperty
+  - Name: NSSpeechRateProperty
+    SwiftName: NSSpeechRateProperty
+  - Name: NSSpeechPitchBaseProperty
+    SwiftName: NSSpeechPitchBaseProperty
+  - Name: NSSpeechPitchModProperty
+    SwiftName: NSSpeechPitchModProperty
+  - Name: NSSpeechVolumeProperty
+    SwiftName: NSSpeechVolumeProperty
+  - Name: NSSpeechSynthesizerInfoProperty
+    SwiftName: NSSpeechSynthesizerInfoProperty
+  - Name: NSSpeechRecentSyncProperty
+    SwiftName: NSSpeechRecentSyncProperty
+  - Name: NSSpeechPhonemeSymbolsProperty
+    SwiftName: NSSpeechPhonemeSymbolsProperty
+  - Name: NSSpeechCurrentVoiceProperty
+    SwiftName: NSSpeechCurrentVoiceProperty
+  - Name: NSSpeechCommandDelimiterProperty
+    SwiftName: NSSpeechCommandDelimiterProperty
+  - Name: NSSpeechResetProperty
+    SwiftName: NSSpeechResetProperty
+  - Name: NSSpeechOutputToFileURLProperty
+    SwiftName: NSSpeechOutputToFileURLProperty
+  - Name: NSTextCheckingOrthographyKey
+    SwiftName: NSTextCheckingOrthographyKey
+  - Name: NSTextCheckingQuotesKey
+    SwiftName: NSTextCheckingQuotesKey
+  - Name: NSTextCheckingReplacementsKey
+    SwiftName: NSTextCheckingReplacementsKey
+  - Name: NSTextCheckingReferenceDateKey
+    SwiftName: NSTextCheckingReferenceDateKey
+  - Name: NSTextCheckingReferenceTimeZoneKey
+    SwiftName: NSTextCheckingReferenceTimeZoneKey
+  - Name: NSTextCheckingDocumentURLKey
+    SwiftName: NSTextCheckingDocumentURLKey
+  - Name: NSTextCheckingDocumentTitleKey
+    SwiftName: NSTextCheckingDocumentTitleKey
+  - Name: NSTextCheckingDocumentAuthorKey
+    SwiftName: NSTextCheckingDocumentAuthorKey
+  - Name: NSTextCheckingRegularExpressionsKey
+    SwiftName: NSTextCheckingRegularExpressionsKey
+  - Name: NSTextCheckingSelectedRangeKey
+    SwiftName: NSTextCheckingSelectedRangeKey
+  - Name: NSToolbarSeparatorItemIdentifier
+    SwiftName: NSToolbarSeparatorItemIdentifier
+  - Name: NSToolbarSpaceItemIdentifier
+    SwiftName: NSToolbarSpaceItemIdentifier
+  - Name: NSToolbarFlexibleSpaceItemIdentifier
+    SwiftName: NSToolbarFlexibleSpaceItemIdentifier
+  - Name: NSToolbarShowColorsItemIdentifier
+    SwiftName: NSToolbarShowColorsItemIdentifier
+  - Name: NSToolbarShowFontsItemIdentifier
+    SwiftName: NSToolbarShowFontsItemIdentifier
+  - Name: NSToolbarCustomizeToolbarItemIdentifier
+    SwiftName: NSToolbarCustomizeToolbarItemIdentifier
+  - Name: NSToolbarPrintItemIdentifier
+    SwiftName: NSToolbarPrintItemIdentifier
+  - Name: NSToolbarToggleSidebarItemIdentifier
+    SwiftName: NSToolbarToggleSidebarItemIdentifier
+  - Name: NSToolbarCloudSharingItemIdentifier
+    SwiftName: NSToolbarCloudSharingItemIdentifier
+  - Name: NSTableViewRowViewKey
+    SwiftName: NSTableViewRowViewKey
+  - Name: NSOutlineViewDisclosureButtonKey
+    SwiftName: NSOutlineViewDisclosureButtonKey
+  - Name: NSOutlineViewShowHideButtonKey
+    SwiftName: NSOutlineViewShowHideButtonKey
+  - Name: NSViewAnimationTargetKey
+    SwiftName: NSViewAnimationTargetKey
+  - Name: NSViewAnimationStartFrameKey
+    SwiftName: NSViewAnimationStartFrameKey
+  - Name: NSViewAnimationEndFrameKey
+    SwiftName: NSViewAnimationEndFrameKey
+  - Name: NSViewAnimationEffectKey
+    SwiftName: NSViewAnimationEffectKey
+  - Name: NSViewAnimationFadeInEffect
+    SwiftName: NSViewAnimationFadeInEffect
+  - Name: NSViewAnimationFadeOutEffect
+    SwiftName: NSViewAnimationFadeOutEffect
+  - Name: NSDefinitionPresentationTypeKey
+    SwiftName: NSDefinitionPresentationTypeKey
+  - Name: NSWorkspaceDesktopImageScalingKey
+    SwiftName: NSWorkspaceDesktopImageScalingKey
+  - Name: NSWorkspaceDesktopImageAllowClippingKey
+    SwiftName: NSWorkspaceDesktopImageAllowClippingKey
+  - Name: NSWorkspaceDesktopImageFillColorKey
+    SwiftName: NSWorkspaceDesktopImageFillColorKey
+  - Name: NSFontAttributeName
+    SwiftName: NSFontAttributeName
+  - Name: NSParagraphStyleAttributeName
+    SwiftName: NSParagraphStyleAttributeName
+  - Name: NSForegroundColorAttributeName
+    SwiftName: NSForegroundColorAttributeName
+  - Name: NSBackgroundColorAttributeName
+    SwiftName: NSBackgroundColorAttributeName
+  - Name: NSLigatureAttributeName
+    SwiftName: NSLigatureAttributeName
+  - Name: NSKernAttributeName
+    SwiftName: NSKernAttributeName
+  - Name: NSStrikethroughStyleAttributeName
+    SwiftName: NSStrikethroughStyleAttributeName
+  - Name: NSUnderlineStyleAttributeName
+    SwiftName: NSUnderlineStyleAttributeName
+  - Name: NSStrokeColorAttributeName
+    SwiftName: NSStrokeColorAttributeName
+  - Name: NSStrokeWidthAttributeName
+    SwiftName: NSStrokeWidthAttributeName
+  - Name: NSShadowAttributeName
+    SwiftName: NSShadowAttributeName
+  - Name: NSTextEffectAttributeName
+    SwiftName: NSTextEffectAttributeName
+  - Name: NSAttachmentAttributeName
+    SwiftName: NSAttachmentAttributeName
+  - Name: NSLinkAttributeName
+    SwiftName: NSLinkAttributeName
+  - Name: NSBaselineOffsetAttributeName
+    SwiftName: NSBaselineOffsetAttributeName
+  - Name: NSUnderlineColorAttributeName
+    SwiftName: NSUnderlineColorAttributeName
+  - Name: NSStrikethroughColorAttributeName
+    SwiftName: NSStrikethroughColorAttributeName
+  - Name: NSObliquenessAttributeName
+    SwiftName: NSObliquenessAttributeName
+  - Name: NSExpansionAttributeName
+    SwiftName: NSExpansionAttributeName
+  - Name: NSWritingDirectionAttributeName
+    SwiftName: NSWritingDirectionAttributeName
+  - Name: NSVerticalGlyphFormAttributeName
+    SwiftName: NSVerticalGlyphFormAttributeName
+  - Name: NSPlainTextDocumentType
+    SwiftName: NSPlainTextDocumentType
+  - Name: NSRTFTextDocumentType
+    SwiftName: NSRTFTextDocumentType
+  - Name: NSRTFDTextDocumentType
+    SwiftName: NSRTFDTextDocumentType
+  - Name: NSHTMLTextDocumentType
+    SwiftName: NSHTMLTextDocumentType
+  - Name: NSDocumentTypeDocumentAttribute
+    SwiftName: NSDocumentTypeDocumentAttribute
+  - Name: NSCharacterEncodingDocumentAttribute
+    SwiftName: NSCharacterEncodingDocumentAttribute
+  - Name: NSDefaultAttributesDocumentAttribute
+    SwiftName: NSDefaultAttributesDocumentAttribute
+  - Name: NSPaperSizeDocumentAttribute
+    SwiftName: NSPaperSizeDocumentAttribute
+  - Name: NSViewSizeDocumentAttribute
+    SwiftName: NSViewSizeDocumentAttribute
+  - Name: NSViewZoomDocumentAttribute
+    SwiftName: NSViewZoomDocumentAttribute
+  - Name: NSViewModeDocumentAttribute
+    SwiftName: NSViewModeDocumentAttribute
+  - Name: NSReadOnlyDocumentAttribute
+    SwiftName: NSReadOnlyDocumentAttribute
+  - Name: NSBackgroundColorDocumentAttribute
+    SwiftName: NSBackgroundColorDocumentAttribute
+  - Name: NSHyphenationFactorDocumentAttribute
+    SwiftName: NSHyphenationFactorDocumentAttribute
+  - Name: NSDefaultTabIntervalDocumentAttribute
+    SwiftName: NSDefaultTabIntervalDocumentAttribute
+  - Name: NSTextLayoutSectionsAttribute
+    SwiftName: NSTextLayoutSectionsAttribute
+  - Name: NSTabColumnTerminatorsAttributeName
+    SwiftName: NSTabColumnTerminatorsAttributeName
+  - Name: NSTextEffectLetterpressStyle
+    SwiftName: NSTextEffectLetterpressStyle
+  - Name: NSCursorAttributeName
+    SwiftName: NSCursorAttributeName
+  - Name: NSToolTipAttributeName
+    SwiftName: NSToolTipAttributeName
+  - Name: NSTextAlternativesAttributeName
+    SwiftName: NSTextAlternativesAttributeName
+  - Name: NSMarkedClauseSegmentAttributeName
+    SwiftName: NSMarkedClauseSegmentAttributeName
+  - Name: NSTextAlternativeAttributeName
+    SwiftName: NSTextAlternativeAttributeName
+  - Name: NSSpellingStateAttributeName
+    SwiftName: NSSpellingStateAttributeName
+  - Name: NSSuperscriptAttributeName
+    SwiftName: NSSuperscriptAttributeName
+  - Name: NSGlyphInfoAttributeName
+    SwiftName: NSGlyphInfoAttributeName
+  - Name: NSMacSimpleTextDocumentType
+    SwiftName: NSMacSimpleTextDocumentType
+  - Name: NSDocFormatTextDocumentType
+    SwiftName: NSDocFormatTextDocumentType
+  - Name: NSWordMLTextDocumentType
+    SwiftName: NSWordMLTextDocumentType
+  - Name: NSWebArchiveTextDocumentType
+    SwiftName: NSWebArchiveTextDocumentType
+  - Name: NSOfficeOpenXMLTextDocumentType
+    SwiftName: NSOfficeOpenXMLTextDocumentType
+  - Name: NSOpenDocumentTextDocumentType
+    SwiftName: NSOpenDocumentTextDocumentType
+  - Name: NSConvertedDocumentAttribute
+    SwiftName: NSConvertedDocumentAttribute
+  - Name: NSCocoaVersionDocumentAttribute
+    SwiftName: NSCocoaVersionDocumentAttribute
+  - Name: NSFileTypeDocumentAttribute
+    SwiftName: NSFileTypeDocumentAttribute
+  - Name: NSTitleDocumentAttribute
+    SwiftName: NSTitleDocumentAttribute
+  - Name: NSCompanyDocumentAttribute
+    SwiftName: NSCompanyDocumentAttribute
+  - Name: NSCopyrightDocumentAttribute
+    SwiftName: NSCopyrightDocumentAttribute
+  - Name: NSSubjectDocumentAttribute
+    SwiftName: NSSubjectDocumentAttribute
+  - Name: NSAuthorDocumentAttribute
+    SwiftName: NSAuthorDocumentAttribute
+  - Name: NSKeywordsDocumentAttribute
+    SwiftName: NSKeywordsDocumentAttribute
+  - Name: NSCommentDocumentAttribute
+    SwiftName: NSCommentDocumentAttribute
+  - Name: NSEditorDocumentAttribute
+    SwiftName: NSEditorDocumentAttribute
+  - Name: NSCreationTimeDocumentAttribute
+    SwiftName: NSCreationTimeDocumentAttribute
+  - Name: NSModificationTimeDocumentAttribute
+    SwiftName: NSModificationTimeDocumentAttribute
+  - Name: NSManagerDocumentAttribute
+    SwiftName: NSManagerDocumentAttribute
+  - Name: NSCategoryDocumentAttribute
+    SwiftName: NSCategoryDocumentAttribute
+  - Name: NSLeftMarginDocumentAttribute
+    SwiftName: NSLeftMarginDocumentAttribute
+  - Name: NSRightMarginDocumentAttribute
+    SwiftName: NSRightMarginDocumentAttribute
+  - Name: NSTopMarginDocumentAttribute
+    SwiftName: NSTopMarginDocumentAttribute
+  - Name: NSBottomMarginDocumentAttribute
+    SwiftName: NSBottomMarginDocumentAttribute
+  - Name: NSExcludedElementsDocumentAttribute
+    SwiftName: NSExcludedElementsDocumentAttribute
+  - Name: NSTextEncodingNameDocumentAttribute
+    SwiftName: NSTextEncodingNameDocumentAttribute
+  - Name: NSPrefixSpacesDocumentAttribute
+    SwiftName: NSPrefixSpacesDocumentAttribute
+  - Name: NSDocumentTypeDocumentOption
+    SwiftName: NSDocumentTypeDocumentOption
+  - Name: NSDefaultAttributesDocumentOption
+    SwiftName: NSDefaultAttributesDocumentOption
+  - Name: NSCharacterEncodingDocumentOption
+    SwiftName: NSCharacterEncodingDocumentOption
+  - Name: NSTextEncodingNameDocumentOption
+    SwiftName: NSTextEncodingNameDocumentOption
+  - Name: NSBaseURLDocumentOption
+    SwiftName: NSBaseURLDocumentOption
+  - Name: NSTimeoutDocumentOption
+    SwiftName: NSTimeoutDocumentOption
+  - Name: NSWebPreferencesDocumentOption
+    SwiftName: NSWebPreferencesDocumentOption
+  - Name: NSWebResourceLoadDelegateDocumentOption
+    SwiftName: NSWebResourceLoadDelegateDocumentOption
+  - Name: NSTextSizeMultiplierDocumentOption
+    SwiftName: NSTextSizeMultiplierDocumentOption
+  - Name: NSFileTypeDocumentOption
+    SwiftName: NSFileTypeDocumentOption
+  - Name: NSPasteboardTypePDF
+    SwiftName: NSPasteboardTypePDF
+  - Name: NSPasteboardTypeTIFF
+    SwiftName: NSPasteboardTypeTIFF
+  - Name: NSPasteboardTypePNG
+    SwiftName: NSPasteboardTypePNG
+  - Name: NSPasteboardTypeRTF
+    SwiftName: NSPasteboardTypeRTF
+  - Name: NSPasteboardTypeRTFD
+    SwiftName: NSPasteboardTypeRTFD
+  - Name: NSPasteboardTypeHTML
+    SwiftName: NSPasteboardTypeHTML
+  - Name: NSStringPboardType
+    Availability: available
+  - Name: NSFilenamesPboardType
+    Availability: available
+  - Name: NSTIFFPboardType
+    Availability: available
+  - Name: NSRTFPboardType
+    Availability: available
+  - Name: NSTabularTextPboardType
+    Availability: available
+  - Name: NSFontPboardType
+    Availability: available
+  - Name: NSRulerPboardType
+    Availability: available
+  - Name: NSColorPboardType
+    Availability: available
+  - Name: NSRTFDPboardType
+    Availability: available
+  - Name: NSHTMLPboardType
+    Availability: available
+  - Name: NSURLPboardType
+    Availability: available
+  - Name: NSPDFPboardType
+    Availability: available
+  - Name: NSMultipleTextSelectionPboardType
+    Availability: available
+  - Name: NSFileContentsPboardType
+    SwiftName: NSFileContentsPboardType
+  - Name: NSPostScriptPboardType
+    SwiftName: NSPostScriptPboardType
+  - Name: NSVCardPboardType
+    SwiftName: NSVCardPboardType
+  - Name: NSInkTextPboardType
+    SwiftName: NSInkTextPboardType
+  - Name: NSFilesPromisePboardType
+    SwiftName: NSFilesPromisePboardType
+  - Name: NSPasteboardTypeFindPanelSearchOptions
+    Availability: available
+  - Name: NSSoundPboardType
+    Availability: available
+  - Name: NSFindPanelSearchOptionsPboardType
+    SwiftName: NSFindPanelSearchOptionsPboardType
+  - Name: NSFontCollectionActionKey
+    SwiftName: NSFontCollectionActionKey
+  - Name: NSFontCollectionNameKey
+    SwiftName: NSFontCollectionNameKey
+  - Name: NSFontCollectionOldNameKey
+    SwiftName: NSFontCollectionOldNameKey
+  - Name: NSFontCollectionVisibilityKey
+    SwiftName: NSFontCollectionVisibilityKey
+  - Name: NSFontCollectionWasShown
+    SwiftName: NSFontCollectionWasShown
+  - Name: NSFontCollectionWasHidden
+    SwiftName: NSFontCollectionWasHidden
+  - Name: NSFontCollectionWasRenamed
+    SwiftName: NSFontCollectionWasRenamed
+  - Name: NSFontFamilyAttribute
+    SwiftName: NSFontFamilyAttribute
+  - Name: NSFontNameAttribute
+    SwiftName: NSFontNameAttribute
+  - Name: NSFontFaceAttribute
+    SwiftName: NSFontFaceAttribute
+  - Name: NSFontSizeAttribute
+    SwiftName: NSFontSizeAttribute
+  - Name: NSFontVisibleNameAttribute
+    SwiftName: NSFontVisibleNameAttribute
+  - Name: NSFontMatrixAttribute
+    SwiftName: NSFontMatrixAttribute
+  - Name: NSFontVariationAttribute
+    SwiftName: NSFontVariationAttribute
+  - Name: NSFontCharacterSetAttribute
+    SwiftName: NSFontCharacterSetAttribute
+  - Name: NSFontCascadeListAttribute
+    SwiftName: NSFontCascadeListAttribute
+  - Name: NSFontTraitsAttribute
+    SwiftName: NSFontTraitsAttribute
+  - Name: NSFontFixedAdvanceAttribute
+    SwiftName: NSFontFixedAdvanceAttribute
+  - Name: NSFontFeatureSettingsAttribute
+    SwiftName: NSFontFeatureSettingsAttribute
+  - Name: NSFontSymbolicTrait
+    SwiftName: NSFontSymbolicTrait
+  - Name: NSFontWeightTrait
+    SwiftName: NSFontWeightTrait
+  - Name: NSFontWidthTrait
+    SwiftName: NSFontWidthTrait
+  - Name: NSFontSlantTrait
+    SwiftName: NSFontSlantTrait
+  - Name: NSFontVariationAxisIdentifierKey
+    SwiftName: NSFontVariationAxisIdentifierKey
+  - Name: NSFontVariationAxisMinimumValueKey
+    SwiftName: NSFontVariationAxisMinimumValueKey
+  - Name: NSFontVariationAxisMaximumValueKey
+    SwiftName: NSFontVariationAxisMaximumValueKey
+  - Name: NSFontVariationAxisDefaultValueKey
+    SwiftName: NSFontVariationAxisDefaultValueKey
+  - Name: NSFontVariationAxisNameKey
+    SwiftName: NSFontVariationAxisNameKey
+  - Name: NSFontFeatureTypeIdentifierKey
+    SwiftName: NSFontFeatureTypeIdentifierKey
+  - Name: NSFontFeatureSelectorIdentifierKey
+    SwiftName: NSFontFeatureSelectorIdentifierKey
+  - Name: NSFontWeightUltraLight
+    SwiftName: NSFontWeightUltraLight
+  - Name: NSFontWeightThin
+    SwiftName: NSFontWeightThin
+  - Name: NSFontWeightLight
+    SwiftName: NSFontWeightLight
+  - Name: NSFontWeightRegular
+    SwiftName: NSFontWeightRegular
+  - Name: NSFontWeightMedium
+    SwiftName: NSFontWeightMedium
+  - Name: NSFontWeightSemibold
+    SwiftName: NSFontWeightSemibold
+  - Name: NSFontWeightBold
+    SwiftName: NSFontWeightBold
+  - Name: NSFontWeightHeavy
+    SwiftName: NSFontWeightHeavy
+  - Name: NSFontWeightBlack
+    SwiftName: NSFontWeightBlack
+  - Name: NSAnimationProgressMark
+    SwiftName: NSAnimationProgressMark
+  - Name: NSApplicationLaunchIsDefaultLaunchKey
+    SwiftName: NSApplicationLaunchIsDefaultLaunchKey
+  - Name: NSApplicationLaunchUserNotificationKey
+    SwiftName: NSApplicationLaunchUserNotificationKey
+  - Name: NSPopoverCloseReasonKey
+    SwiftName: NSPopoverCloseReasonKey
+  - Name: NSBackingPropertyOldScaleFactorKey
+    SwiftName: NSBackingPropertyOldScaleFactorKey
+  - Name: NSBackingPropertyOldColorSpaceKey
+    SwiftName: NSBackingPropertyOldColorSpaceKey
+  - Name: NSWorkspaceApplicationKey
+    SwiftName: NSWorkspaceApplicationKey
+  - Name: NSWorkspaceVolumeLocalizedNameKey
+    SwiftName: NSWorkspaceVolumeLocalizedNameKey
+  - Name: NSWorkspaceVolumeOldLocalizedNameKey
+    SwiftName: NSWorkspaceVolumeOldLocalizedNameKey
+  - Name: NSWorkspaceVolumeURLKey
+    SwiftName: NSWorkspaceVolumeURLKey
+  - Name: NSWorkspaceVolumeOldURLKey
+    SwiftName: NSWorkspaceVolumeOldURLKey
+  - Name: NSEventDurationForever
+    SwiftName: NSEventDurationForever
+  - Name: NSFontIdentityMatrix
+    SwiftName: NSFontIdentityMatrix
+  - Name: NSGridViewSizeForContent
+    SwiftName: NSGridViewSizeForContent
+  - Name: NSImageRepMatchesDevice
+    SwiftName: NSImageRepMatchesDevice
+  - Name: NSOutlineViewDropOnItemIndex
+    SwiftName: NSOutlineViewDropOnItemIndex
+  - Name: NSSplitViewControllerAutomaticDimension
+    SwiftName: NSSplitViewControllerAutomaticDimension
+  - Name: NSSplitViewItemUnspecifiedDimension
+    SwiftName: NSSplitViewItemUnspecifiedDimension
+  - Name: NSStackViewSpacingUseDefault
+    SwiftName: NSStackViewSpacingUseDefault
+  - Name: NSVariableStatusItemLength
+    SwiftName: NSVariableStatusItemLength
+  - Name: NSSquareStatusItemLength
+    SwiftName: NSSquareStatusItemLength
+  - Name: NSViewNoIntrinsicMetric
+    SwiftName: NSViewNoIntrinsicMetric
+  - Name: NSSearchFieldRecentsTitleMenuItemTag
+    SwiftName: NSSearchFieldRecentsTitleMenuItemTag
+  - Name: NSSearchFieldRecentsMenuItemTag
+    SwiftName: NSSearchFieldRecentsMenuItemTag
+  - Name: NSSearchFieldClearRecentsMenuItemTag
+    SwiftName: NSSearchFieldClearRecentsMenuItemTag
+  - Name: NSSearchFieldNoRecentsMenuItemTag
+    SwiftName: NSSearchFieldNoRecentsMenuItemTag
+  - Name: NSWhite
+    Availability: available
+  - Name: NSLightGray
+    Availability: available
+  - Name: NSDarkGray
+    Availability: available
+  - Name: NSBlack
+    Availability: available
+  - Name: NSWorkspaceAccessibilityDisplayOptionsDidChangeNotification
+    SwiftName: NSWorkspaceAccessibilityDisplayOptionsDidChange
+  - Name: NSAnimationProgressMarkNotification
+    SwiftName: NSAnimationProgressMark
+  - Name: NSApplicationDidBecomeActiveNotification
+    SwiftName: NSApplicationDidBecomeActive
+  - Name: NSApplicationDidHideNotification
+    SwiftName: NSApplicationDidHide
+  - Name: NSApplicationDidFinishLaunchingNotification
+    SwiftName: NSApplicationDidFinishLaunching
+  - Name: NSApplicationDidResignActiveNotification
+    SwiftName: NSApplicationDidResignActive
+  - Name: NSApplicationDidUnhideNotification
+    SwiftName: NSApplicationDidUnhide
+  - Name: NSApplicationDidUpdateNotification
+    SwiftName: NSApplicationDidUpdate
+  - Name: NSApplicationWillBecomeActiveNotification
+    SwiftName: NSApplicationWillBecomeActive
+  - Name: NSApplicationWillHideNotification
+    SwiftName: NSApplicationWillHide
+  - Name: NSApplicationWillFinishLaunchingNotification
+    SwiftName: NSApplicationWillFinishLaunching
+  - Name: NSApplicationWillResignActiveNotification
+    SwiftName: NSApplicationWillResignActive
+  - Name: NSApplicationWillUnhideNotification
+    SwiftName: NSApplicationWillUnhide
+  - Name: NSApplicationWillUpdateNotification
+    SwiftName: NSApplicationWillUpdate
+  - Name: NSApplicationWillTerminateNotification
+    SwiftName: NSApplicationWillTerminate
+  - Name: NSApplicationDidChangeOcclusionStateNotification
+    SwiftName: NSApplicationDidChangeOcclusionState
+  - Name: NSApplicationDidChangeScreenParametersNotification
+    SwiftName: NSApplicationDidChangeScreenParameters
+  - Name: NSBrowserColumnConfigurationDidChangeNotification
+    SwiftName: NSBrowserColumnConfigurationDidChange
+  - Name: NSControlTintDidChangeNotification
+    SwiftName: NSControlTintDidChange
+  - Name: NSSystemColorsDidChangeNotification
+    SwiftName: NSSystemColorsDidChange
+  - Name: NSColorListDidChangeNotification
+    SwiftName: NSColorListDidChange
+  - Name: NSColorPanelColorDidChangeNotification
+    SwiftName: NSColorPanelColorDidChange
+  - Name: NSComboBoxWillPopUpNotification
+    SwiftName: NSComboBoxWillPopUp
+  - Name: NSComboBoxWillDismissNotification
+    SwiftName: NSComboBoxWillDismiss
+  - Name: NSComboBoxSelectionDidChangeNotification
+    SwiftName: NSComboBoxSelectionDidChange
+  - Name: NSComboBoxSelectionIsChangingNotification
+    SwiftName: NSComboBoxSelectionIsChanging
+  - Name: NSControlTextDidBeginEditingNotification
+    SwiftName: NSControlTextDidBeginEditing
+  - Name: NSControlTextDidEndEditingNotification
+    SwiftName: NSControlTextDidEndEditing
+  - Name: NSControlTextDidChangeNotification
+    SwiftName: NSControlTextDidChange
+  - Name: NSDrawerWillOpenNotification
+    SwiftName: NSDrawerWillOpen
+  - Name: NSDrawerDidOpenNotification
+    SwiftName: NSDrawerDidOpen
+  - Name: NSDrawerWillCloseNotification
+    SwiftName: NSDrawerWillClose
+  - Name: NSDrawerDidCloseNotification
+    SwiftName: NSDrawerDidClose
+  - Name: NSAntialiasThresholdChangedNotification
+    SwiftName: NSAntialiasThresholdChanged
+  - Name: NSFontSetChangedNotification
+    SwiftName: NSFontSetChanged
+  - Name: NSFontCollectionDidChangeNotification
+    SwiftName: NSFontCollectionDidChange
+  - Name: NSContextHelpModeDidActivateNotification
+    SwiftName: NSContextHelpModeDidActivate
+  - Name: NSContextHelpModeDidDeactivateNotification
+    SwiftName: NSContextHelpModeDidDeactivate
+  - Name: NSImageRepRegistryDidChangeNotification
+    SwiftName: NSImageRepRegistryDidChange
+  - Name: NSMenuWillSendActionNotification
+    SwiftName: NSMenuWillSendAction
+  - Name: NSMenuDidSendActionNotification
+    SwiftName: NSMenuDidSendAction
+  - Name: NSMenuDidAddItemNotification
+    SwiftName: NSMenuDidAddItem
+  - Name: NSMenuDidRemoveItemNotification
+    SwiftName: NSMenuDidRemoveItem
+  - Name: NSMenuDidChangeItemNotification
+    SwiftName: NSMenuDidChangeItem
+  - Name: NSMenuDidBeginTrackingNotification
+    SwiftName: NSMenuDidBeginTracking
+  - Name: NSMenuDidEndTrackingNotification
+    SwiftName: NSMenuDidEndTracking
+  - Name: NSOutlineViewSelectionDidChangeNotification
+    SwiftName: NSOutlineViewSelectionDidChange
+  - Name: NSOutlineViewColumnDidMoveNotification
+    SwiftName: NSOutlineViewColumnDidMove
+  - Name: NSOutlineViewColumnDidResizeNotification
+    SwiftName: NSOutlineViewColumnDidResize
+  - Name: NSOutlineViewSelectionIsChangingNotification
+    SwiftName: NSOutlineViewSelectionIsChanging
+  - Name: NSOutlineViewItemWillExpandNotification
+    SwiftName: NSOutlineViewItemWillExpand
+  - Name: NSOutlineViewItemDidExpandNotification
+    SwiftName: NSOutlineViewItemDidExpand
+  - Name: NSOutlineViewItemWillCollapseNotification
+    SwiftName: NSOutlineViewItemWillCollapse
+  - Name: NSOutlineViewItemDidCollapseNotification
+    SwiftName: NSOutlineViewItemDidCollapse
+  - Name: NSPopoverWillShowNotification
+    SwiftName: NSPopoverWillShow
+  - Name: NSPopoverDidShowNotification
+    SwiftName: NSPopoverDidShow
+  - Name: NSPopoverWillCloseNotification
+    SwiftName: NSPopoverWillClose
+  - Name: NSPopoverDidCloseNotification
+    SwiftName: NSPopoverDidClose
+  - Name: NSPopUpButtonWillPopUpNotification
+    SwiftName: NSPopUpButtonWillPopUp
+  - Name: NSPopUpButtonCellWillPopUpNotification
+    SwiftName: NSPopUpButtonCellWillPopUp
+  - Name: NSRuleEditorRowsDidChangeNotification
+    SwiftName: NSRuleEditorRowsDidChange
+  - Name: NSScreenColorSpaceDidChangeNotification
+    SwiftName: NSScreenColorSpaceDidChange
+  - Name: NSPreferredScrollerStyleDidChangeNotification
+    SwiftName: NSPreferredScrollerStyleDidChange
+  - Name: NSScrollViewWillStartLiveMagnifyNotification
+    SwiftName: NSScrollViewWillStartLiveMagnify
+  - Name: NSScrollViewDidEndLiveMagnifyNotification
+    SwiftName: NSScrollViewDidEndLiveMagnify
+  - Name: NSScrollViewWillStartLiveScrollNotification
+    SwiftName: NSScrollViewWillStartLiveScroll
+  - Name: NSScrollViewDidLiveScrollNotification
+    SwiftName: NSScrollViewDidLiveScroll
+  - Name: NSScrollViewDidEndLiveScrollNotification
+    SwiftName: NSScrollViewDidEndLiveScroll
+  - Name: NSSpellCheckerDidChangeAutomaticSpellingCorrectionNotification
+    SwiftName: NSSpellCheckerDidChangeAutomaticSpellingCorrection
+  - Name: NSSpellCheckerDidChangeAutomaticTextReplacementNotification
+    SwiftName: NSSpellCheckerDidChangeAutomaticTextReplacement
+  - Name: NSSpellCheckerDidChangeAutomaticQuoteSubstitutionNotification
+    SwiftName: NSSpellCheckerDidChangeAutomaticQuoteSubstitution
+  - Name: NSSpellCheckerDidChangeAutomaticDashSubstitutionNotification
+    SwiftName: NSSpellCheckerDidChangeAutomaticDashSubstitution
+  - Name: NSSpellCheckerDidChangeAutomaticCapitalizationNotification
+    SwiftName: NSSpellCheckerDidChangeAutomaticCapitalization
+  - Name: NSSpellCheckerDidChangeAutomaticPeriodSubstitutionNotification
+    SwiftName: NSSpellCheckerDidChangeAutomaticPeriodSubstitution
+  - Name: NSSpellCheckerDidChangeAutomaticTextCompletionNotification
+    SwiftName: NSSpellCheckerDidChangeAutomaticTextCompletion
+  - Name: NSSplitViewWillResizeSubviewsNotification
+    SwiftName: NSSplitViewWillResizeSubviews
+  - Name: NSSplitViewDidResizeSubviewsNotification
+    SwiftName: NSSplitViewDidResizeSubviews
+  - Name: NSTableViewSelectionDidChangeNotification
+    SwiftName: NSTableViewSelectionDidChange
+  - Name: NSTableViewColumnDidMoveNotification
+    SwiftName: NSTableViewColumnDidMove
+  - Name: NSTableViewColumnDidResizeNotification
+    SwiftName: NSTableViewColumnDidResize
+  - Name: NSTableViewSelectionIsChangingNotification
+    SwiftName: NSTableViewSelectionIsChanging
+  - Name: NSTextDidBeginEditingNotification
+    SwiftName: NSTextDidBeginEditing
+  - Name: NSTextDidEndEditingNotification
+    SwiftName: NSTextDidEndEditing
+  - Name: NSTextDidChangeNotification
+    SwiftName: NSTextDidChange
+  - Name: NSTextAlternativesSelectedAlternativeStringNotification
+    SwiftName: NSTextAlternativesSelectedAlternativeString
+  - Name: NSTextInputContextKeyboardSelectionDidChangeNotification
+    SwiftName: NSTextInputContextKeyboardSelectionDidChange
+  - Name: NSTextStorageWillProcessEditingNotification
+    SwiftName: NSTextStorageWillProcessEditing
+  - Name: NSTextStorageDidProcessEditingNotification
+    SwiftName: NSTextStorageDidProcessEditing
+  - Name: NSTextViewWillChangeNotifyingTextViewNotification
+    SwiftName: NSTextViewWillChangeNotifyingTextView
+  - Name: NSTextViewDidChangeSelectionNotification
+    SwiftName: NSTextViewDidChangeSelection
+  - Name: NSTextViewDidChangeTypingAttributesNotification
+    SwiftName: NSTextViewDidChangeTypingAttributes
+  - Name: NSToolbarWillAddItemNotification
+    SwiftName: NSToolbarWillAddItem
+  - Name: NSToolbarDidRemoveItemNotification
+    SwiftName: NSToolbarDidRemoveItem
+  - Name: NSViewFrameDidChangeNotification
+    SwiftName: NSViewFrameDidChange
+  - Name: NSViewFocusDidChangeNotification
+    SwiftName: NSViewFocusDidChange
+  - Name: NSViewBoundsDidChangeNotification
+    SwiftName: NSViewBoundsDidChange
+  - Name: NSViewGlobalFrameDidChangeNotification
+    SwiftName: NSViewGlobalFrameDidChange
+  - Name: NSViewDidUpdateTrackingAreasNotification
+    SwiftName: NSViewDidUpdateTrackingAreas
+  - Name: NSWindowDidBecomeKeyNotification
+    SwiftName: NSWindowDidBecomeKey
+  - Name: NSWindowDidBecomeMainNotification
+    SwiftName: NSWindowDidBecomeMain
+  - Name: NSWindowDidChangeScreenNotification
+    SwiftName: NSWindowDidChangeScreen
+  - Name: NSWindowDidDeminiaturizeNotification
+    SwiftName: NSWindowDidDeminiaturize
+  - Name: NSWindowDidExposeNotification
+    SwiftName: NSWindowDidExpose
+  - Name: NSWindowDidMiniaturizeNotification
+    SwiftName: NSWindowDidMiniaturize
+  - Name: NSWindowDidMoveNotification
+    SwiftName: NSWindowDidMove
+  - Name: NSWindowDidResignKeyNotification
+    SwiftName: NSWindowDidResignKey
+  - Name: NSWindowDidResignMainNotification
+    SwiftName: NSWindowDidResignMain
+  - Name: NSWindowDidResizeNotification
+    SwiftName: NSWindowDidResize
+  - Name: NSWindowDidUpdateNotification
+    SwiftName: NSWindowDidUpdate
+  - Name: NSWindowWillCloseNotification
+    SwiftName: NSWindowWillClose
+  - Name: NSWindowWillMiniaturizeNotification
+    SwiftName: NSWindowWillMiniaturize
+  - Name: NSWindowWillMoveNotification
+    SwiftName: NSWindowWillMove
+  - Name: NSWindowWillBeginSheetNotification
+    SwiftName: NSWindowWillBeginSheet
+  - Name: NSWindowDidEndSheetNotification
+    SwiftName: NSWindowDidEndSheet
+  - Name: NSWindowDidChangeBackingPropertiesNotification
+    SwiftName: NSWindowDidChangeBackingProperties
+  - Name: NSWindowDidChangeScreenProfileNotification
+    SwiftName: NSWindowDidChangeScreenProfile
+  - Name: NSWindowWillStartLiveResizeNotification
+    SwiftName: NSWindowWillStartLiveResize
+  - Name: NSWindowDidEndLiveResizeNotification
+    SwiftName: NSWindowDidEndLiveResize
+  - Name: NSWindowWillEnterFullScreenNotification
+    SwiftName: NSWindowWillEnterFullScreen
+  - Name: NSWindowDidEnterFullScreenNotification
+    SwiftName: NSWindowDidEnterFullScreen
+  - Name: NSWindowWillExitFullScreenNotification
+    SwiftName: NSWindowWillExitFullScreen
+  - Name: NSWindowDidExitFullScreenNotification
+    SwiftName: NSWindowDidExitFullScreen
+  - Name: NSWindowWillEnterVersionBrowserNotification
+    SwiftName: NSWindowWillEnterVersionBrowser
+  - Name: NSWindowDidEnterVersionBrowserNotification
+    SwiftName: NSWindowDidEnterVersionBrowser
+  - Name: NSWindowWillExitVersionBrowserNotification
+    SwiftName: NSWindowWillExitVersionBrowser
+  - Name: NSWindowDidExitVersionBrowserNotification
+    SwiftName: NSWindowDidExitVersionBrowser
+  - Name: NSWindowDidChangeOcclusionStateNotification
+    SwiftName: NSWindowDidChangeOcclusionState
+  - Name: NSApplicationDidFinishRestoringWindowsNotification
+    SwiftName: NSApplicationDidFinishRestoringWindows
+  - Name: NSWorkspaceWillLaunchApplicationNotification
+    SwiftName: NSWorkspaceWillLaunchApplication
+  - Name: NSWorkspaceDidLaunchApplicationNotification
+    SwiftName: NSWorkspaceDidLaunchApplication
+  - Name: NSWorkspaceDidTerminateApplicationNotification
+    SwiftName: NSWorkspaceDidTerminateApplication
+  - Name: NSWorkspaceDidHideApplicationNotification
+    SwiftName: NSWorkspaceDidHideApplication
+  - Name: NSWorkspaceDidUnhideApplicationNotification
+    SwiftName: NSWorkspaceDidUnhideApplication
+  - Name: NSWorkspaceDidActivateApplicationNotification
+    SwiftName: NSWorkspaceDidActivateApplication
+  - Name: NSWorkspaceDidDeactivateApplicationNotification
+    SwiftName: NSWorkspaceDidDeactivateApplication
+  - Name: NSWorkspaceDidMountNotification
+    SwiftName: NSWorkspaceDidMount
+  - Name: NSWorkspaceDidUnmountNotification
+    SwiftName: NSWorkspaceDidUnmount
+  - Name: NSWorkspaceWillUnmountNotification
+    SwiftName: NSWorkspaceWillUnmount
+  - Name: NSWorkspaceDidRenameVolumeNotification
+    SwiftName: NSWorkspaceDidRenameVolume
+  - Name: NSWorkspaceWillPowerOffNotification
+    SwiftName: NSWorkspaceWillPowerOff
+  - Name: NSWorkspaceWillSleepNotification
+    SwiftName: NSWorkspaceWillSleep
+  - Name: NSWorkspaceDidWakeNotification
+    SwiftName: NSWorkspaceDidWake
+  - Name: NSWorkspaceScreensDidSleepNotification
+    SwiftName: NSWorkspaceScreensDidSleep
+  - Name: NSWorkspaceScreensDidWakeNotification
+    SwiftName: NSWorkspaceScreensDidWake
+  - Name: NSWorkspaceSessionDidBecomeActiveNotification
+    SwiftName: NSWorkspaceSessionDidBecomeActive
+  - Name: NSWorkspaceSessionDidResignActiveNotification
+    SwiftName: NSWorkspaceSessionDidResignActive
+  - Name: NSWorkspaceDidChangeFileLabelsNotification
+    SwiftName: NSWorkspaceDidChangeFileLabels
+  - Name: NSWorkspaceActiveSpaceDidChangeNotification
+    SwiftName: NSWorkspaceActiveSpaceDidChange
+  - Name: NSWorkspaceDidPerformFileOperationNotification
+    SwiftName: NSWorkspaceDidPerformFileOperation
+  - Name: NSNormalWindowLevel
+    SwiftName: NSNormalWindowLevel
+  - Name: NSFloatingWindowLevel
+    SwiftName: NSFloatingWindowLevel
+  - Name: NSSubmenuWindowLevel
+    SwiftName: NSSubmenuWindowLevel
+  - Name: NSTornOffMenuWindowLevel
+    SwiftName: NSTornOffMenuWindowLevel
+  - Name: NSMainMenuWindowLevel
+    SwiftName: NSMainMenuWindowLevel
+  - Name: NSStatusWindowLevel
+    SwiftName: NSStatusWindowLevel
+  - Name: NSDockWindowLevel
+    SwiftName: NSDockWindowLevel
+  - Name: NSModalPanelWindowLevel
+    SwiftName: NSModalPanelWindowLevel
+  - Name: NSPopUpMenuWindowLevel
+    SwiftName: NSPopUpMenuWindowLevel
+  - Name: NSScreenSaverWindowLevel
+    SwiftName: NSScreenSaverWindowLevel
+  Functions:
+  - Name: NSAccessibilityPostNotificationWithUserInfo
+    Parameters:
+    - Position: 2
+      Nullability: N
+      Type: "NSDictionary *"
+  - Name: NSCreateFilenamePboardType
+    SwiftName: NSCreateFilenamePboardType
+  - Name: NSCreateFileContentsPboardType
+    SwiftName: NSCreateFileContentsPboardType
+  - Name: NSGetFileType
+    SwiftName: NSGetFileType
+  - Name: NSGetFileTypes
+    SwiftName: NSGetFileTypes
+  - Name: NSDrawBitmap
+    Parameters:
+    - Position: 10
+      Nullability: U
+  - Name: NSApplicationLoad
+    SwiftPrivate: false
+  - Name: NSEventMaskFromType
+    SwiftName: NSEventMaskFromType
+  - Name: NSTouchTypeMaskFromType
+    SwiftName: NSTouchTypeMaskFromType
+  - Name: NSNumberOfColorComponents
+    SwiftName: NSNumberOfColorComponents
+  - Name: NSBeep
+    SwiftPrivate: false
+  - Name: NSSetFocusRingStyle
+    SwiftName: NSSetFocusRingStyle
+  - Name: NSShowAnimationEffect
+    SwiftPrivate: false
+  - Name: NSRectFill
+    SwiftPrivate: false
+  - Name: NSRectFillUsingOperation
+    SwiftPrivate: false
+  - Name: NSFrameRect
+    SwiftPrivate: false
+  - Name: NSFrameRectWithWidth
+    SwiftPrivate: false
+  - Name: NSFrameRectWithWidthUsingOperation
+    SwiftPrivate: false
+  - Name: NSRectClip
+    SwiftPrivate: false
+  - Name: NSRectFillList
+    SwiftPrivate: false
+  - Name: NSRectFillListUsingOperation
+    SwiftPrivate: false
+  - Name: NSRectClipList
+    SwiftPrivate: false
+  - Name: NSRectFillListWithColors
+    SwiftPrivate: false
+  - Name: NSRectFillListWithColorsUsingOperation
+    SwiftPrivate: false
+  - Name: NSRectFillListWithGrays
+    SwiftPrivate: false
+  - Name: NSOpenGLSetOption
+    SwiftPrivate: false
+  - Name: NSOpenGLGetOption
+    SwiftPrivate: false
+  - Name: NSOpenGLGetVersion
+    SwiftPrivate: false
+  - Name: NSBestDepth
+    SwiftPrivate: false
+  - Name: NSPlanarFromDepth
+    SwiftName: NSPlanarFromDepth
+  - Name: NSBitsPerSampleFromDepth
+    SwiftName: NSBitsPerSampleFromDepth
+  - Name: NSBitsPerPixelFromDepth
+    SwiftName: NSBitsPerPixelFromDepth
+  - Name: NSColorSpaceFromDepth
+    SwiftName: NSColorSpaceFromDepth
+  - Name: NSAvailableWindowDepths
+    SwiftPrivate: false
+  - Name: NSAccessibilityRoleDescription
+    SwiftName: NSAccessibilityRoleDescription
+  - Name: NSAccessibilityRoleDescriptionForUIElement
+    SwiftName: NSAccessibilityRoleDescriptionForUIElement
+  - Name: NSAccessibilityActionDescription
+    SwiftName: NSAccessibilityActionDescription
+Classes:
+- Name: NSImageRep
+  Methods:
+  - Selector: 'unregisterImageRepClass:'
+    MethodKind: Class
+    SwiftName: unregisterClass(_:)
+  - Selector: registeredImageRepClasses
+    MethodKind: Class
+    SwiftName: registeredClasses()
+  - Selector: 'imageRepClassForFileType:'
+    MethodKind: Class
+    SwiftName: class(forFileType:)
+  - Selector: 'imageRepClassForPasteboardType:'
+    MethodKind: Class
+    SwiftName: class(forPasteboardType:)
+  - Selector: 'imageRepClassForType:'
+    MethodKind: Class
+    SwiftName: class(forType:)
+  - Selector: 'imageRepClassForData:'
+    MethodKind: Class
+    SwiftName: class(for:)
+  Properties:
+  - Name: registeredImageRepClasses
+    PropertyKind: Class
+    SwiftName: registeredClasses
+- Name: NSView
+  Methods:
+  - Selector: "print:"
+    MethodKind: Instance
+    SwiftName: printView(_:)
+  - Selector: 'registerForDraggedTypes:'
+    MethodKind: Instance
+    SwiftName: registerForDraggedTypes(_:)
+  - Selector: 'needsToDrawRect:'
+    MethodKind: Instance
+    SwiftName: needsToDraw(_:)
+  - Selector: 'viewWillMoveToWindow:'
+    MethodKind: Instance
+    SwiftName: viewWillMove(toWindow:)
+  - Selector: 'rotateByAngle:'
+    MethodKind: Instance
+    SwiftName: rotate(byDegrees:)
+  - Selector: 'convertPointToBacking:'
+    MethodKind: Instance
+    SwiftName: convertToBacking(_:)
+  - Selector: 'convertPointFromBacking:'
+    MethodKind: Instance
+    SwiftName: convertFromBacking(_:)
+  - Selector: 'convertSizeToBacking:'
+    MethodKind: Instance
+    SwiftName: convertToBacking(_:)
+  - Selector: 'convertSizeFromBacking:'
+    MethodKind: Instance
+    SwiftName: convertFromBacking(_:)
+  - Selector: 'convertRectToBacking:'
+    MethodKind: Instance
+    SwiftName: convertToBacking(_:)
+  - Selector: 'convertRectFromBacking:'
+    MethodKind: Instance
+    SwiftName: convertFromBacking(_:)
+  - Selector: 'convertPointToLayer:'
+    MethodKind: Instance
+    SwiftName: convertToLayer(_:)
+  - Selector: 'convertPointFromLayer:'
+    MethodKind: Instance
+    SwiftName: convertFromLayer(_:)
+  - Selector: 'convertSizeToLayer:'
+    MethodKind: Instance
+    SwiftName: convertToLayer(_:)
+  - Selector: 'convertSizeFromLayer:'
+    MethodKind: Instance
+    SwiftName: convertFromLayer(_:)
+  - Selector: 'convertRectToLayer:'
+    MethodKind: Instance
+    SwiftName: convertToLayer(_:)
+  - Selector: 'convertRectFromLayer:'
+    MethodKind: Instance
+    SwiftName: convertFromLayer(_:)
+  - Selector: 'setNeedsDisplayInRect:'
+    MethodKind: Instance
+    SwiftName: setNeedsDisplay(_:)
+  - Selector: focusView
+    MethodKind: Class
+    SwiftName: focusView()
+  - Selector: 'displayIfNeededInRect:'
+    MethodKind: Instance
+    SwiftName: displayIfNeeded(_:)
+  - Selector: 'displayRectIgnoringOpacity:'
+    MethodKind: Instance
+    SwiftName: displayIgnoringOpacity(_:)
+  - Selector: 'displayIfNeededInRectIgnoringOpacity:'
+    MethodKind: Instance
+    SwiftName: displayIfNeededIgnoringOpacity(_:)
+  - Selector: 'displayRectIgnoringOpacity:inContext:'
+    MethodKind: Instance
+    SwiftName: displayIgnoringOpacity(_:in:)
+  - Selector: 'scrollRectToVisible:'
+    MethodKind: Instance
+    SwiftName: scrollToVisible(_:)
+  - Selector: 'viewWithTag:'
+    MethodKind: Instance
+    SwiftName: viewWithTag(_:)
+  - Selector: 'setKeyboardFocusRingNeedsDisplayInRect:'
+    MethodKind: Instance
+    SwiftName: setKeyboardFocusRingNeedsDisplay(_:)
+  - Selector: 'rectForPage:'
+    MethodKind: Instance
+    SwiftName: rectForPage(_:)
+  - Selector: 'locationOfPrintRect:'
+    MethodKind: Instance
+    SwiftName: locationOfPrintRect(_:)
+  - Selector: 'autoscroll:'
+    MethodKind: Instance
+    SwiftName: autoscroll(with:)
+  - Selector: 'performKeyEquivalent:'
+    MethodKind: Instance
+    SwiftName: performKeyEquivalent(with:)
+  - Selector: 'acceptsFirstMouse:'
+    MethodKind: Instance
+    SwiftName: acceptsFirstMouse(for:)
+  - Selector: 'rulerView:handleMouseDown:'
+    MethodKind: Instance
+    SwiftName: rulerView(_:handleMouseDownWith:)
+  Properties:
+  - Name: focusView
+    PropertyKind: Class
+    SwiftName: focusView
+  - Name: nextKeyView
+    PropertyKind: Instance
+    SwiftName: nextKeyView
+  - Name: previousKeyView
+    PropertyKind: Instance
+    SwiftName: previousKeyView
+  - Name: nextValidKeyView
+    PropertyKind: Instance
+    SwiftName: nextValidKeyView
+  - Name: previousValidKeyView
+    PropertyKind: Instance
+    SwiftName: previousValidKeyView
+- Name: NSTypesetter
+  Methods:
+  - Selector: 'beginLineWithGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: beginLine(withGlyphAt:)
+  - Selector: 'lineSpacingAfterGlyphAtIndex:withProposedLineFragmentRect:'
+    MethodKind: Instance
+    SwiftName: lineSpacing(afterGlyphAt:withProposedLineFragmentRect:)
+  - Selector: 'paragraphSpacingBeforeGlyphAtIndex:withProposedLineFragmentRect:'
+    MethodKind: Instance
+    SwiftName: paragraphSpacing(beforeGlyphAt:withProposedLineFragmentRect:)
+  - Selector: 'paragraphSpacingAfterGlyphAtIndex:withProposedLineFragmentRect:'
+    MethodKind: Instance
+    SwiftName: paragraphSpacing(afterGlyphAt:withProposedLineFragmentRect:)
+  - Selector: 'shouldBreakLineByWordBeforeCharacterAtIndex:'
+    MethodKind: Instance
+    SwiftName: shouldBreakLine(byWordBeforeCharacterAt:)
+  - Selector: 'shouldBreakLineByHyphenatingBeforeCharacterAtIndex:'
+    MethodKind: Instance
+    SwiftName: shouldBreakLine(byHyphenatingBeforeCharacterAt:)
+  - Selector: 'hyphenationFactorForGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: hyphenationFactor(forGlyphAt:)
+  - Selector: 'hyphenCharacterForGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: hyphenCharacter(forGlyphAt:)
+  - Selector: 'boundingBoxForControlGlyphAtIndex:forTextContainer:proposedLineFragment:glyphPosition:characterIndex:'
+    MethodKind: Instance
+    SwiftName: boundingBox(forControlGlyphAt:for:proposedLineFragment:glyphPosition:characterIndex:)
+  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:'
+    MethodKind: Instance
+    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:)
+  Properties:
+  - Name: sharedSystemTypesetter
+    PropertyKind: Class
+    SwiftName: sharedSystemTypesetter
+- Name: NSFont
+  Methods:
+  - Selector: 'labelFontOfSize:'
+    MethodKind: Class
+    SwiftName: labelFont(ofSize:)
+  - Selector: labelFontSize
+    MethodKind: Class
+    SwiftName: labelFontSize()
+  - Selector: 'setInContext:'
+    MethodKind: Instance
+    SwiftName: set(in:)
+  Properties:
+  - Name: labelFontSize
+    PropertyKind: Class
+    SwiftName: labelFontSize
+- Name: NSButton
+  Methods:
+  - Selector: 'checkboxWithTitle:target:action:'
+    MethodKind: Class
+    SwiftName: init(checkboxWithTitle:target:action:)
+  - Selector: 'radioButtonWithTitle:target:action:'
+    MethodKind: Class
+    SwiftName: init(radioButtonWithTitle:target:action:)
+  - Selector: 'mouseEntered:'
+    MethodKind: Instance
+    SwiftName: mouseEntered(with:)
+  - Selector: 'mouseExited:'
+    MethodKind: Instance
+    SwiftName: mouseExited(with:)
+- Name: NSTextField
+  Methods:
+  - Selector: 'labelWithString:'
+    MethodKind: Class
+    SwiftName: init(labelWithString:)
+  - Selector: 'wrappingLabelWithString:'
+    MethodKind: Class
+    SwiftName: init(wrappingLabelWithString:)
+  - Selector: 'labelWithAttributedString:'
+    MethodKind: Class
+    SwiftName: init(labelWithAttributedString:)
+- Name: NSPasteboard
+  Methods:
+  - Selector: 'prepareForNewContentsWithOptions:'
+    MethodKind: Instance
+    SwiftName: prepareForNewContents(with:)
+  - Selector: 'canReadItemWithDataConformingToTypes:'
+    MethodKind: Instance
+    SwiftName: canReadItem(withDataConformingToTypes:)
+  - Selector: 'typesFilterableTo:'
+    MethodKind: Class
+    SwiftName: types(filterableTo:)
+- Name: NSSliderAccessoryBehavior
+  Properties:
+  - Name: 'automaticBehavior'
+    PropertyKind: Class
+    SwiftName: automatic
+  - Name: 'valueStepBehavior'
+    PropertyKind: Class
+    SwiftName: valueStep
+  - Name: 'valueResetBehavior'
+    PropertyKind: Class
+    SwiftName: valueReset
+- Name: NSSplitViewItem
+  Methods:
+  - Selector: 'sidebarWithViewController:'
+    MethodKind: Class
+    SwiftName: init(sidebarWithViewController:)
+  - Selector: 'contentListWithViewController:'
+    MethodKind: Class
+    SwiftName: init(contentListWithViewController:)
+- Name: NSWindow
+  Methods:
+  - Selector: "print:"
+    MethodKind: Instance
+    SwiftName: printWindow(_:)
+  - Selector: 'initWithContentRect:styleMask:backing:defer:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: disableFlushWindow
+    MethodKind: Instance
+    SwiftName: disableFlushing()
+  - Selector: enableFlushWindow
+    MethodKind: Instance
+    SwiftName: enableFlushing()
+  - Selector: flushWindow
+    MethodKind: Instance
+    SwiftName: flush()
+  - Selector: flushWindowIfNeeded
+    MethodKind: Instance
+    SwiftName: flushIfNeeded()
+  - Selector: makeKeyWindow
+    MethodKind: Instance
+    SwiftName: makeKey()
+  - Selector: makeMainWindow
+    MethodKind: Instance
+    SwiftName: makeMain()
+  - Selector: becomeKeyWindow
+    MethodKind: Instance
+    SwiftName: becomeKey()
+  - Selector: resignKeyWindow
+    MethodKind: Instance
+    SwiftName: resignKey()
+  - Selector: becomeMainWindow
+    MethodKind: Instance
+    SwiftName: becomeMain()
+  - Selector: resignMainWindow
+    MethodKind: Instance
+    SwiftName: resignMain()
+  - Selector: 'convertRectToScreen:'
+    MethodKind: Instance
+    SwiftName: convertToScreen(_:)
+  - Selector: 'convertRectFromScreen:'
+    MethodKind: Instance
+    SwiftName: convertFromScreen(_:)
+  - Selector: 'convertRectToBacking:'
+    MethodKind: Instance
+    SwiftName: convertToBacking(_:)
+  - Selector: 'convertRectFromBacking:'
+    MethodKind: Instance
+    SwiftName: convertFromBacking(_:)
+  - Selector: 'postEvent:atStart:'
+    MethodKind: Instance
+    SwiftName: postEvent(_:atStart:)
+  - Selector: 'sendEvent:'
+    MethodKind: Instance
+    SwiftName: sendEvent(_:)
+  - Selector: 'selectKeyViewPrecedingView:'
+    MethodKind: Instance
+    SwiftName: selectKeyView(preceding:)
+  - Selector: 'registerForDraggedTypes:'
+    MethodKind: Instance
+    SwiftName: registerForDraggedTypes(_:)
+  - Selector: 'handleCloseScriptCommand:'
+    MethodKind: Instance
+    SwiftName: handleClose(_:)
+  - Selector: 'keyDown:'
+    MethodKind: Instance
+    SwiftName: keyDown(with:)
+  Properties:
+  - Name: isFlushWindowDisabled
+    PropertyKind: Instance
+    SwiftName: isFlushingDisabled
+  - Name: isAutodisplay
+    PropertyKind: Instance
+    SwiftName: isAutodisplaying
+  - Name: isKeyWindow
+    PropertyKind: Instance
+    SwiftName: isKey
+  - Name: isMainWindow
+    PropertyKind: Instance
+    SwiftName: isMain
+  - Name: canBecomeKeyWindow
+    PropertyKind: Instance
+    SwiftName: canBecomeKey
+  - Name: canBecomeMainWindow
+    PropertyKind: Instance
+    SwiftName: canBecomeMain
+- Name: NSDocument
+  Methods:
+  - Selector: "printDocument:"
+    MethodKind: Instance
+    SwiftName: printDocument(_:)
+  - Selector: init
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'revertDocumentToSaved:'
+    MethodKind: Instance
+    SwiftName: revertToSaved(_:)
+  - Selector: 'prepareSavePanel:'
+    MethodKind: Instance
+    SwiftName: prepareSavePanel(_:)
+  - Selector: 'browseDocumentVersions:'
+    MethodKind: Instance
+    SwiftName: browseVersions(_:)
+  - Selector: 'renameDocument:'
+    MethodKind: Instance
+    SwiftName: rename(_:)
+  - Selector: 'preparePageLayout:'
+    MethodKind: Instance
+    SwiftName: preparePageLayout(_:)
+  - Selector: 'handleCloseScriptCommand:'
+    MethodKind: Instance
+    SwiftName: handleClose(_:)
+- Name: NSTableView
+  Methods:
+  - Selector: 'makeViewWithIdentifier:owner:'
+    MethodKind: Instance
+    SwiftName: 'makeView(withIdentifier:owner:)'
+- Name: NSAccessibilityCustomRotorSearchParameters
+  SwiftName: NSAccessibilityCustomRotor.SearchParameters
+- Name: NSAccessibilityCustomRotorItemResult
+  SwiftName: NSAccessibilityCustomRotor.ItemResult
+- Name: NSFontAssetRequest
+  Methods:
+  - Selector: 'downloadFontAssetsWithCompletionHandler:'
+    MethodKind: Instance
+    SwiftName: download(withCompletionHandler:)
+- Name: NSCompressionGroupTouchBarItem
+  Methods:
+  - Selector: 'alertCompressionGroupItemWithIdentifier:'
+    MethodKind: Class
+    SwiftName: init(alertGroupWithIdentifier:)
+  - Selector: 'compressionGroupItemWithIdentifier:allowedOptions:'
+    MethodKind: Class
+    SwiftName: init(identifier:allowedOptions:)
+- Name: NSGroupTouchBarItem
+  Methods:
+  - Selector: 'groupItemWithIdentifier:items:'
+    MethodKind: Class
+    SwiftName: init(identifier:items:)
+  - Selector: 'groupItemWithIdentifier:items:allowedCompressionOptions:'
+    MethodKind: Class
+    SwiftName: init(identifier:items:allowedCompressionOptions:)
+  - Selector: 'alertStyleGroupItemWithIdentifier:'
+    MethodKind: Class
+    SwiftName: init(alertStyleWithIdentifier:)
+- Name: NSUserInterfaceCompressionOptions
+  Methods:
+  - Selector: 'initWithCompressionOptions:'
+    MethodKind: Instance
+    SwiftName: init(options:)
+  - Selector: 'optionsByAddingOptions:'
+    MethodKind: Instance
+    SwiftName: union(_:)
+  - Selector: 'optionsByRemovingOptions:'
+    MethodKind: Instance
+    SwiftName: subtracting(_:)
+  Properties:
+  - Name: hideImagesOption
+    PropertyKind: Class
+    SwiftName: hideImages
+  - Name: hideTextOption
+    PropertyKind: Class
+    SwiftName: hideText
+  - Name: reduceMetricsOption
+    PropertyKind: Class
+    SwiftName: reduceMetrics
+  - Name: breakEqualWidthsOption
+    PropertyKind: Class
+    SwiftName: breakEqualWidths
+  - Name: standardOptions
+    PropertyKind: Class
+    SwiftName: standardOptions
+- Name: NSButtonCell
+  Methods:
+  - Selector: 'mouseEntered:'
+    MethodKind: Instance
+    SwiftName: mouseEntered(with:)
+  - Selector: 'mouseExited:'
+    MethodKind: Instance
+    SwiftName: mouseExited(with:)
+- Name: NSCell
+  Methods:
+  - Selector: 'initImageCell:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'initTextCell:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'continueTracking:at:inView:'
+    MethodKind: Instance
+    SwiftName: continueTracking(last:current:in:)
+  - Selector: 'stopTracking:at:inView:mouseIsUp:'
+    MethodKind: Instance
+    SwiftName: stopTracking(last:current:in:mouseIsUp:)
+  - Selector: 'trackMouse:inRect:ofView:untilMouseUp:'
+    MethodKind: Instance
+    SwiftName: trackMouse(with:in:of:untilMouseUp:)
+- Name: NSClipView
+  Methods:
+  - Selector: 'autoscroll:'
+    MethodKind: Instance
+    SwiftName: autoscroll(with:)
+- Name: NSControl
+  Methods:
+  - Selector: 'initWithFrame:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'updateCellInside:'
+    MethodKind: Instance
+    SwiftName: updateCellInside(_:)
+  - Selector: 'drawCellInside:'
+    MethodKind: Instance
+    SwiftName: drawCellInside(_:)
+  - Selector: 'mouseDown:'
+    MethodKind: Instance
+    SwiftName: mouseDown(with:)
+- Name: NSCursor
+  Methods:
+  - Selector: 'initWithImage:hotSpot:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'mouseEntered:'
+    MethodKind: Instance
+    SwiftName: mouseEntered(with:)
+  - Selector: 'mouseExited:'
+    MethodKind: Instance
+    SwiftName: mouseExited(with:)
+- Name: NSDocumentController
+  Methods:
+  - Selector: init
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'beginOpenPanel:forTypes:completionHandler:'
+    MethodKind: Instance
+    SwiftName: beginOpenPanel(_:forTypes:completionHandler:)
+- Name: NSDraggingImageComponent
+  Methods:
+  - Selector: 'initWithKey:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSDraggingItem
+  Methods:
+  - Selector: 'initWithPasteboardWriter:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSFormCell
+  Methods:
+  - Selector: 'initTextCell:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSGestureRecognizer
+  Methods:
+  - Selector: 'mouseDown:'
+    MethodKind: Instance
+    SwiftName: mouseDown(with:)
+  - Selector: 'rightMouseDown:'
+    MethodKind: Instance
+    SwiftName: rightMouseDown(with:)
+  - Selector: 'otherMouseDown:'
+    MethodKind: Instance
+    SwiftName: otherMouseDown(with:)
+  - Selector: 'mouseUp:'
+    MethodKind: Instance
+    SwiftName: mouseUp(with:)
+  - Selector: 'rightMouseUp:'
+    MethodKind: Instance
+    SwiftName: rightMouseUp(with:)
+  - Selector: 'otherMouseUp:'
+    MethodKind: Instance
+    SwiftName: otherMouseUp(with:)
+  - Selector: 'mouseDragged:'
+    MethodKind: Instance
+    SwiftName: mouseDragged(with:)
+  - Selector: 'rightMouseDragged:'
+    MethodKind: Instance
+    SwiftName: rightMouseDragged(with:)
+  - Selector: 'otherMouseDragged:'
+    MethodKind: Instance
+    SwiftName: otherMouseDragged(with:)
+  - Selector: 'keyDown:'
+    MethodKind: Instance
+    SwiftName: keyDown(with:)
+  - Selector: 'keyUp:'
+    MethodKind: Instance
+    SwiftName: keyUp(with:)
+  - Selector: 'flagsChanged:'
+    MethodKind: Instance
+    SwiftName: flagsChanged(with:)
+  - Selector: 'tabletPoint:'
+    MethodKind: Instance
+    SwiftName: tabletPoint(with:)
+- Name: NSGradient
+  Methods:
+  - Selector: 'initWithColors:atLocations:colorSpace:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSLayoutManager
+  Methods:
+  - Selector: init
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'getGlyphsInRange:glyphs:properties:characterIndexes:bidiLevels:'
+    MethodKind: Instance
+    SwiftName: getGlyphs(in:glyphs:properties:characterIndexes:bidiLevels:)
+  - Selector: 'textContainerForGlyphAtIndex:effectiveRange:'
+    MethodKind: Instance
+    SwiftName: textContainer(forGlyphAt:effectiveRange:)
+  - Selector: 'textContainerForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
+    MethodKind: Instance
+    SwiftName: textContainer(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
+  - Selector: 'lineFragmentRectForGlyphAtIndex:effectiveRange:'
+    MethodKind: Instance
+    SwiftName: lineFragmentRect(forGlyphAt:effectiveRange:)
+  - Selector: 'lineFragmentRectForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
+    MethodKind: Instance
+    SwiftName: lineFragmentRect(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
+  - Selector: 'lineFragmentUsedRectForGlyphAtIndex:effectiveRange:'
+    MethodKind: Instance
+    SwiftName: lineFragmentUsedRect(forGlyphAt:effectiveRange:)
+  - Selector: 'lineFragmentUsedRectForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
+    MethodKind: Instance
+    SwiftName: lineFragmentUsedRect(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
+  - Selector: 'locationForGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: location(forGlyphAt:)
+  - Selector: 'notShownAttributeForGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: notShownAttribute(forGlyphAt:)
+  - Selector: 'drawsOutsideLineFragmentForGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: drawsOutsideLineFragment(forGlyphAt:)
+  - Selector: 'attachmentSizeForGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: attachmentSize(forGlyphAt:)
+  - Selector: 'truncatedGlyphRangeInLineFragmentForGlyphAtIndex:'
+    MethodKind: Instance
+    SwiftName: truncatedGlyphRange(inLineFragmentForGlyphAt:)
+  - Selector: 'getLineFragmentInsertionPointsForCharacterAtIndex:alternatePositions:inDisplayOrder:positions:characterIndexes:'
+    MethodKind: Instance
+    SwiftName: getLineFragmentInsertionPoints(forCharacterAt:alternatePositions:inDisplayOrder:positions:characterIndexes:)
+  - Selector: 'invalidateGlyphsOnLayoutInvalidationForGlyphRange:'
+    MethodKind: Instance
+    SwiftName: invalidateGlyphs(onLayoutInvalidationForGlyphRange:)
+  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:'
+    MethodKind: Instance
+    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:)
+  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:'
+    MethodKind: Instance
+    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:bidiLevels:)
+- Name: NSMatrix
+  Methods:
+  - Selector: 'initWithFrame:mode:cellClass:numberOfRows:numberOfColumns:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'initWithFrame:mode:prototype:numberOfRows:numberOfColumns:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'sortUsingFunction:context:'
+    MethodKind: Instance
+    SwiftName: sort(using:context:)
+  - Selector: 'mouseDown:'
+    MethodKind: Instance
+    SwiftName: mouseDown(with:)
+  - Selector: 'performKeyEquivalent:'
+    MethodKind: Instance
+    SwiftName: performKeyEquivalent(with:)
+  - Selector: 'acceptsFirstMouse:'
+    MethodKind: Instance
+    SwiftName: acceptsFirstMouse(for:)
+- Name: NSMenu
+  Methods:
+  - Selector: 'initWithTitle:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'popUpMenuPositioningItem:atLocation:inView:'
+    MethodKind: Instance
+    SwiftName: popUp(positioning:at:in:)
+  - Selector: 'insertItem:atIndex:'
+    MethodKind: Instance
+    SwiftName: insertItem(_:at:)
+  - Selector: 'addItem:'
+    MethodKind: Instance
+    SwiftName: addItem(_:)
+  - Selector: 'removeItem:'
+    MethodKind: Instance
+    SwiftName: removeItem(_:)
+  - Selector: 'performKeyEquivalent:'
+    MethodKind: Instance
+    SwiftName: performKeyEquivalent(with:)
+  - Selector: 'helpRequested:'
+    MethodKind: Instance
+    SwiftName: helpRequested(with:)
+  Properties:
+  - Name: itemArray
+    PropertyKind: Instance
+    SwiftName: items
+- Name: NSMenuView
+  Methods:
+  - Selector: 'initWithFrame:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSPathCell
+  Methods:
+  - Selector: 'mouseEntered:withFrame:inView:'
+    MethodKind: Instance
+    SwiftName: mouseEntered(with:frame:in:)
+  - Selector: 'mouseExited:withFrame:inView:'
+    MethodKind: Instance
+    SwiftName: mouseExited(with:frame:in:)
+- Name: NSPopUpButtonCell
+  Methods:
+  - Selector: 'initTextCell:pullsDown:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSPrintInfo
+  Methods:
+  - Selector: 'initWithDictionary:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'setSharedPrintInfo:'
+    MethodKind: Class
+    SwiftName: setShared(_:)
+- Name: NSRulerMarker
+  Methods:
+  - Selector: 'initWithRulerView:markerLocation:image:imageOrigin:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'trackMouse:adding:'
+    MethodKind: Instance
+    SwiftName: trackMouse(with:adding:)
+- Name: NSRulerView
+  Methods:
+  - Selector: 'initWithScrollView:orientation:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSTableColumn
+  Methods:
+  - Selector: 'initWithIdentifier:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSTextBlock
+  Methods:
+  - Selector: init
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSTextFinder
+  Methods:
+  - Selector: init
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'performAction:'
+    MethodKind: Instance
+    SwiftName: performAction(_:)
+  - Selector: 'validateAction:'
+    MethodKind: Instance
+    SwiftName: validateAction(_:)
+- Name: NSTextInputContext
+  Methods:
+  - Selector: 'initWithClient:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'handleEvent:'
+    MethodKind: Instance
+    SwiftName: handleEvent(_:)
+- Name: NSTextTableBlock
+  Methods:
+  - Selector: 'initWithTable:startingRow:rowSpan:startingColumn:columnSpan:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSTextView
+  Methods:
+  - Selector: 'initWithFrame:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'initWithFrame:textContainer:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'setNeedsDisplayInRect:avoidAdditionalLayout:'
+    MethodKind: Instance
+    SwiftName: setNeedsDisplay(_:avoidAdditionalLayout:)
+  - Selector: 'smartInsertBeforeStringForString:replacingRange:'
+    MethodKind: Instance
+    SwiftName: smartInsert(beforeStringFor:replacing:)
+  - Selector: 'smartInsertAfterStringForString:replacingRange:'
+    MethodKind: Instance
+    SwiftName: smartInsert(afterStringFor:replacing:)
+  - Selector: 'handleTextCheckingResults:forRange:types:options:orthography:wordCount:'
+    MethodKind: Instance
+    SwiftName: handleTextCheckingResults(_:forRange:types:options:orthography:wordCount:)
+  - Selector: 'rulerView:handleMouseDown:'
+    MethodKind: Instance
+    SwiftName: rulerView(_:handleMouseDownWith:)
+- Name: NSUserDefaultsController
+  Methods:
+  - Selector: 'initWithDefaults:initialValues:'
+    MethodKind: Instance
+    DesignatedInit: true
+- Name: NSWindowController
+  Methods:
+  - Selector: 'initWithWindow:'
+    MethodKind: Instance
+    DesignatedInit: true
+  - Selector: 'dismissController:'
+    MethodKind: Instance
+    SwiftName: 'dismissController(_:)'
+- Name: NSATSTypesetter
+  Methods:
+  - Selector: 'getGlyphsInRange:glyphs:characterIndexes:glyphInscriptions:elasticBits:'
+    MethodKind: Instance
+    SwiftName: getGlyphs(in:glyphs:characterIndexes:glyphInscriptions:elasticBits:)
+- Name: NSAccessibilityElement
+  Methods:
+  - Selector: 'accessibilityElementWithRole:frame:label:parent:'
+    MethodKind: Class
+    SwiftName: element(withRole:frame:label:parent:)
+- Name: NSAppearance
+  Methods:
+  - Selector: 'setCurrentAppearance:'
+    MethodKind: Class
+    SwiftName: setCurrent(_:)
+- Name: NSApplication
+  Methods:
+  - Selector: 'activateIgnoringOtherApps:'
+    MethodKind: Instance
+    SwiftName: activate(ignoringOtherApps:)
+  - Selector: 'runModalSession:'
+    MethodKind: Instance
+    SwiftName: runModalSession(_:)
+  - Selector: 'endModalSession:'
+    MethodKind: Instance
+    SwiftName: endModalSession(_:)
+  - Selector: 'reportException:'
+    MethodKind: Instance
+    SwiftName: reportException(_:)
+  - Selector: 'sendEvent:'
+    MethodKind: Instance
+    SwiftName: sendEvent(_:)
+  - Selector: 'postEvent:atStart:'
+    MethodKind: Instance
+    SwiftName: postEvent(_:atStart:)
+  - Selector: 'registerForRemoteNotificationTypes:'
+    MethodKind: Instance
+    SwiftName: registerForRemoteNotifications(matching:)
+  - Selector: 'searchString:inUserInterfaceItemString:searchRange:foundRange:'
+    MethodKind: Instance
+    SwiftName: searchString(_:inUserInterfaceItemString:range:found:)
+- Name: NSArrayController
+  Methods:
+  - Selector: 'addObjects:'
+    MethodKind: Instance
+    SwiftName: add(contentsOf:)
+  - Selector: 'insertObjects:atArrangedObjectIndexes:'
+    MethodKind: Instance
+    SwiftName: insert(contentsOf:atArrangedObjectIndexes:)
+  - Selector: 'removeObjectAtArrangedObjectIndex:'
+    MethodKind: Instance
+    SwiftName: remove(atArrangedObjectIndex:)
+  - Selector: 'removeObjectsAtArrangedObjectIndexes:'
+    MethodKind: Instance
+    SwiftName: remove(atArrangedObjectIndexes:)
+  - Selector: 'removeObjects:'
+    MethodKind: Instance
+    SwiftName: remove(contentsOf:)
+- Name: NSBezierPath
+  Methods:
+  - Selector: 'clipRect:'
+    MethodKind: Class
+    SwiftName: clip(_:)
+  - Selector: 'appendBezierPathWithRect:'
+    MethodKind: Instance
+    SwiftName: appendRect(_:)
+  - Selector: 'appendBezierPathWithPoints:count:'
+    MethodKind: Instance
+    SwiftName: appendPoints(_:count:)
+  - Selector: 'appendBezierPathWithOvalInRect:'
+    MethodKind: Instance
+    SwiftName: appendOval(in:)
+  - Selector: 'appendBezierPathWithArcWithCenter:radius:startAngle:endAngle:clockwise:'
+    MethodKind: Instance
+    SwiftName: appendArc(withCenter:radius:startAngle:endAngle:clockwise:)
+  - Selector: 'appendBezierPathWithArcWithCenter:radius:startAngle:endAngle:'
+    MethodKind: Instance
+    SwiftName: appendArc(withCenter:radius:startAngle:endAngle:)
+  - Selector: 'appendBezierPathWithArcFromPoint:toPoint:radius:'
+    MethodKind: Instance
+    SwiftName: appendArc(from:to:radius:)
+  - Selector: 'appendBezierPathWithGlyph:inFont:'
+    MethodKind: Instance
+    SwiftName: appendGlyph(_:in:)
+  - Selector: 'appendBezierPathWithGlyphs:count:inFont:'
+    MethodKind: Instance
+    SwiftName: appendGlyphs(_:count:in:)
+  - Selector: 'appendBezierPathWithPackedGlyphs:'
+    MethodKind: Instance
+    SwiftName: appendPackedGlyphs(_:)
+  - Selector: 'appendBezierPathWithRoundedRect:xRadius:yRadius:'
+    MethodKind: Instance
+    SwiftName: appendRoundedRect(_:xRadius:yRadius:)
+  Properties:
+  - Name: bezierPathByFlatteningPath
+    PropertyKind: Instance
+    SwiftName: flattened
+  - Name: bezierPathByReversingPath
+    PropertyKind: Instance
+    SwiftName: reversed
+- Name: NSBrowser
+  Methods:
+  - Selector: 'frameOfInsideOfColumn:'
+    MethodKind: Instance
+    SwiftName: frame(ofInsideOfColumn:)
+  - Selector: 'noteHeightOfRowsWithIndexesChanged:inColumn:'
+    MethodKind: Instance
+    SwiftName: noteHeightOfRowsWithIndexesChanged(_:inColumn:)
+- Name: NSColor
+  Methods:
+  - Selector: 'colorWithSRGBRed:green:blue:alpha:'
+    MethodKind: Instance
+    SwiftName: init(sRGBRed:green:blue:alpha:)
+  - Selector: 'blendedColorWithFraction:ofColor:'
+    MethodKind: Instance
+    SwiftName: blended(withFraction:of:)
+  Properties:
+  - Name: controlShadowColor
+    PropertyKind: Class
+    SwiftName: controlShadowColor
+  - Name: controlDarkShadowColor
+    PropertyKind: Class
+    SwiftName: controlDarkShadowColor
+  - Name: controlColor
+    PropertyKind: Class
+    SwiftName: controlColor
+  - Name: controlHighlightColor
+    PropertyKind: Class
+    SwiftName: controlHighlightColor
+  - Name: controlLightHighlightColor
+    PropertyKind: Class
+    SwiftName: controlLightHighlightColor
+  - Name: controlTextColor
+    PropertyKind: Class
+    SwiftName: controlTextColor
+  - Name: controlBackgroundColor
+    PropertyKind: Class
+    SwiftName: controlBackgroundColor
+  - Name: selectedControlColor
+    PropertyKind: Class
+    SwiftName: selectedControlColor
+  - Name: secondarySelectedControlColor
+    PropertyKind: Class
+    SwiftName: secondarySelectedControlColor
+  - Name: selectedControlTextColor
+    PropertyKind: Class
+    SwiftName: selectedControlTextColor
+  - Name: disabledControlTextColor
+    PropertyKind: Class
+    SwiftName: disabledControlTextColor
+  - Name: textColor
+    PropertyKind: Class
+    SwiftName: textColor
+  - Name: textBackgroundColor
+    PropertyKind: Class
+    SwiftName: textBackgroundColor
+  - Name: selectedTextColor
+    PropertyKind: Class
+    SwiftName: selectedTextColor
+  - Name: selectedTextBackgroundColor
+    PropertyKind: Class
+    SwiftName: selectedTextBackgroundColor
+  - Name: gridColor
+    PropertyKind: Class
+    SwiftName: gridColor
+  - Name: keyboardFocusIndicatorColor
+    PropertyKind: Class
+    SwiftName: keyboardFocusIndicatorColor
+  - Name: windowBackgroundColor
+    PropertyKind: Class
+    SwiftName: windowBackgroundColor
+  - Name: underPageBackgroundColor
+    PropertyKind: Class
+    SwiftName: underPageBackgroundColor
+  - Name: labelColor
+    PropertyKind: Class
+    SwiftName: labelColor
+  - Name: secondaryLabelColor
+    PropertyKind: Class
+    SwiftName: secondaryLabelColor
+  - Name: tertiaryLabelColor
+    PropertyKind: Class
+    SwiftName: tertiaryLabelColor
+  - Name: quaternaryLabelColor
+    PropertyKind: Class
+    SwiftName: quaternaryLabelColor
+  - Name: scrollBarColor
+    PropertyKind: Class
+    SwiftName: scrollBarColor
+  - Name: knobColor
+    PropertyKind: Class
+    SwiftName: knobColor
+  - Name: selectedKnobColor
+    PropertyKind: Class
+    SwiftName: selectedKnobColor
+  - Name: windowFrameColor
+    PropertyKind: Class
+    SwiftName: windowFrameColor
+  - Name: windowFrameTextColor
+    PropertyKind: Class
+    SwiftName: windowFrameTextColor
+  - Name: selectedMenuItemColor
+    PropertyKind: Class
+    SwiftName: selectedMenuItemColor
+  - Name: selectedMenuItemTextColor
+    PropertyKind: Class
+    SwiftName: selectedMenuItemTextColor
+  - Name: highlightColor
+    PropertyKind: Class
+    SwiftName: highlightColor
+  - Name: shadowColor
+    PropertyKind: Class
+    SwiftName: shadowColor
+  - Name: headerColor
+    PropertyKind: Class
+    SwiftName: headerColor
+  - Name: headerTextColor
+    PropertyKind: Class
+    SwiftName: headerTextColor
+  - Name: alternateSelectedControlColor
+    PropertyKind: Class
+    SwiftName: alternateSelectedControlColor
+  - Name: alternateSelectedControlTextColor
+    PropertyKind: Class
+    SwiftName: alternateSelectedControlTextColor
+- Name: NSColorList
+  Methods:
+  - Selector: 'insertColor:key:atIndex:'
+    MethodKind: Instance
+    SwiftName: insertColor(_:key:at:)
+- Name: NSColorPanel
+  Methods:
+  - Selector: 'dragColor:withEvent:fromView:'
+    MethodKind: Class
+    SwiftName: dragColor(_:with:from:)
+  - Selector: 'attachColorList:'
+    MethodKind: Instance
+    SwiftName: attachColorList(_:)
+  - Selector: 'detachColorList:'
+    MethodKind: Instance
+    SwiftName: detachColorList(_:)
+- Name: NSColorWell
+  Methods:
+  - Selector: 'drawWellInside:'
+    MethodKind: Instance
+    SwiftName: drawWell(inside:)
+- Name: NSComboBox
+  Methods:
+  - Selector: 'scrollItemAtIndexToTop:'
+    MethodKind: Instance
+    SwiftName: scrollItemAtIndexToTop(_:)
+  - Selector: 'addItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: addItem(withObjectValue:)
+  - Selector: 'addItemsWithObjectValues:'
+    MethodKind: Instance
+    SwiftName: addItems(withObjectValues:)
+  - Selector: 'insertItemWithObjectValue:atIndex:'
+    MethodKind: Instance
+    SwiftName: insertItem(withObjectValue:at:)
+  - Selector: 'removeItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: removeItem(withObjectValue:)
+  - Selector: 'selectItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: selectItem(withObjectValue:)
+  - Selector: 'indexOfItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: indexOfItem(withObjectValue:)
+- Name: NSComboBoxCell
+  Methods:
+  - Selector: 'scrollItemAtIndexToTop:'
+    MethodKind: Instance
+    SwiftName: scrollItemAtIndexToTop(_:)
+  - Selector: 'addItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: addItem(withObjectValue:)
+  - Selector: 'addItemsWithObjectValues:'
+    MethodKind: Instance
+    SwiftName: addItems(withObjectValues:)
+  - Selector: 'insertItemWithObjectValue:atIndex:'
+    MethodKind: Instance
+    SwiftName: insertItem(withObjectValue:at:)
+  - Selector: 'removeItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: removeItem(withObjectValue:)
+  - Selector: 'selectItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: selectItem(withObjectValue:)
+  - Selector: 'indexOfItemWithObjectValue:'
+    MethodKind: Instance
+    SwiftName: indexOfItem(withObjectValue:)
+- Name: NSFontCollection
+  Methods:
+  - Selector: 'renameFontCollectionWithName:visibility:toName:error:'
+    MethodKind: Class
+    SwiftName: rename(fromName:visibility:toName:)
+- Name: NSFontManager
+  Methods:
+  - Selector: 'removeFontDescriptor:fromCollection:'
+    MethodKind: Instance
+    SwiftName: removeFontDescriptor(_:fromCollection:)
+  - Selector: 'availableFontNamesWithTraits:'
+    MethodKind: Instance
+    SwiftName: availableFontNames(with:)
+- Name: NSObject
+  Methods:
+  - Selector: 'validModesForFontPanel:'
+    MethodKind: Class
+    SwiftName: validModesForFontPanel(_:)
+  - Selector: 'validModesForFontPanel:'
+    MethodKind: Instance
+    SwiftName: validModesForFontPanel(_:)
+  - Selector: 'valueClassForBinding:'
+    MethodKind: Class
+    SwiftName: valueClassForBinding(_:)
+  - Selector: 'valueClassForBinding:'
+    MethodKind: Instance
+    SwiftName: valueClassForBinding(_:)
+  - Selector: 'infoForBinding:'
+    MethodKind: Class
+    SwiftName: infoForBinding(_:)
+  - Selector: 'infoForBinding:'
+    MethodKind: Instance
+    SwiftName: infoForBinding(_:)
+  - Selector: 'optionDescriptionsForBinding:'
+    MethodKind: Class
+    SwiftName: optionDescriptionsForBinding(_:)
+  - Selector: 'optionDescriptionsForBinding:'
+    MethodKind: Instance
+    SwiftName: optionDescriptionsForBinding(_:)
+  - Selector: 'validateMenuItem:'
+    MethodKind: Class
+    SwiftName: validateMenuItem(_:)
+  - Selector: 'validateMenuItem:'
+    MethodKind: Instance
+    SwiftName: validateMenuItem(_:)
+  - Selector: 'validateToolbarItem:'
+    MethodKind: Class
+    SwiftName: validateToolbarItem(_:)
+  - Selector: 'validateToolbarItem:'
+    MethodKind: Instance
+    SwiftName: validateToolbarItem(_:)
+- Name: NSFontPanel
+  Methods:
+  - Selector: 'panelConvertFont:'
+    MethodKind: Instance
+    SwiftName: convert(_:)
+- Name: NSGraphicsContext
+  Methods:
+  - Selector: 'setCurrentContext:'
+    MethodKind: Class
+    SwiftName: setCurrent(_:)
+- Name: NSImage
+  Methods:
+  - Selector: 'initByReferencingURL:'
+    MethodKind: Instance
+    SwiftName: init(byReferencing:)
+  - Selector: 'hitTestRect:withImageDestinationRect:context:hints:flipped:'
+    MethodKind: Instance
+    SwiftName: hitTest(_:withDestinationRect:context:hints:flipped:)
+- Name: NSBundle
+  Methods:
+  - Selector: 'pathForImageResource:'
+    MethodKind: Instance
+    SwiftName: pathForImageResource(_:)
+  - Selector: 'URLForImageResource:'
+    MethodKind: Instance
+    SwiftName: urlForImageResource(_:)
+  - Selector: 'loadNibNamed:owner:topLevelObjects:'
+    MethodKind: Instance
+    SwiftName: loadNibNamed(_:owner:topLevelObjects:)
+- Name: NSLayoutAnchor
+  Methods:
+  - Selector: 'constraintEqualToAnchor:'
+    MethodKind: Instance
+    SwiftName: constraint(equalTo:)
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:'
+    MethodKind: Instance
+    SwiftName: constraint(greaterThanOrEqualTo:)
+  - Selector: 'constraintLessThanOrEqualToAnchor:'
+    MethodKind: Instance
+    SwiftName: constraint(lessThanOrEqualTo:)
+  - Selector: 'constraintEqualToAnchor:constant:'
+    MethodKind: Instance
+    SwiftName: constraint(equalTo:constant:)
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:constant:'
+    MethodKind: Instance
+    SwiftName: constraint(greaterThanOrEqualTo:constant:)
+  - Selector: 'constraintLessThanOrEqualToAnchor:constant:'
+    MethodKind: Instance
+    SwiftName: constraint(lessThanOrEqualTo:constant:)
+- Name: NSLayoutDimension
+  Methods:
+  - Selector: 'constraintEqualToConstant:'
+    MethodKind: Instance
+    SwiftName: constraint(equalToConstant:)
+  - Selector: 'constraintGreaterThanOrEqualToConstant:'
+    MethodKind: Instance
+    SwiftName: constraint(greaterThanOrEqualToConstant:)
+  - Selector: 'constraintLessThanOrEqualToConstant:'
+    MethodKind: Instance
+    SwiftName: constraint(lessThanOrEqualToConstant:)
+  - Selector: 'constraintEqualToAnchor:multiplier:'
+    MethodKind: Instance
+    SwiftName: constraint(equalTo:multiplier:)
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:multiplier:'
+    MethodKind: Instance
+    SwiftName: constraint(greaterThanOrEqualTo:multiplier:)
+  - Selector: 'constraintLessThanOrEqualToAnchor:multiplier:'
+    MethodKind: Instance
+    SwiftName: constraint(lessThanOrEqualTo:multiplier:)
+  - Selector: 'constraintEqualToAnchor:multiplier:constant:'
+    MethodKind: Instance
+    SwiftName: constraint(equalTo:multiplier:constant:)
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:multiplier:constant:'
+    MethodKind: Instance
+    SwiftName: constraint(greaterThanOrEqualTo:multiplier:constant:)
+  - Selector: 'constraintLessThanOrEqualToAnchor:multiplier:constant:'
+    MethodKind: Instance
+    SwiftName: constraint(lessThanOrEqualTo:multiplier:constant:)
+- Name: NSMenuItem
+  Properties:
+  - Name: isSeparatorItem
+    PropertyKind: Instance
+    SwiftName: isSeparator
+- Name: NSNib
+  Methods:
+  - Selector: 'instantiateWithOwner:topLevelObjects:'
+    MethodKind: Instance
+    SwiftName: instantiate(withOwner:topLevelObjects:)
+- Name: NSObjectController
+  Methods:
+  - Selector: 'validateUserInterfaceItem:'
+    MethodKind: Instance
+    SwiftName: validateUserInterfaceItem(_:)
+  - Selector: 'addObject:'
+    MethodKind: Instance
+    SwiftName: 'addObject(_:)'
+  - Selector: 'removeObject:'
+    MethodKind: Instance
+    SwiftName: 'removeObject(_:)'
+- Name: NSOpenGLContext
+  Methods:
+  - Selector: 'initWithFormat:shareContext:'
+    MethodKind: Instance
+    SwiftName: init?(format:shareWith:)
+- Name: NSPopover
+  Methods:
+  - Selector: 'showRelativeToRect:ofView:preferredEdge:'
+    MethodKind: Instance
+    SwiftName: show(relativeTo:of:preferredEdge:)
+- Name: NSPrintOperation
+  Methods:
+  - Selector: 'setCurrentOperation:'
+    MethodKind: Class
+    SwiftName: setCurrent(_:)
+- Name: NSResponder
+  Methods:
+  - Selector: 'shouldBeTreatedAsInkEvent:'
+    MethodKind: Instance
+    SwiftName: shouldBeTreatedAsInkEvent(_:)
+  - Selector: 'performKeyEquivalent:'
+    MethodKind: Instance
+    SwiftName: performKeyEquivalent(with:)
+  - Selector: 'mouseDown:'
+    MethodKind: Instance
+    SwiftName: mouseDown(with:)
+  - Selector: 'rightMouseDown:'
+    MethodKind: Instance
+    SwiftName: rightMouseDown(with:)
+  - Selector: 'otherMouseDown:'
+    MethodKind: Instance
+    SwiftName: otherMouseDown(with:)
+  - Selector: 'mouseUp:'
+    MethodKind: Instance
+    SwiftName: mouseUp(with:)
+  - Selector: 'rightMouseUp:'
+    MethodKind: Instance
+    SwiftName: rightMouseUp(with:)
+  - Selector: 'otherMouseUp:'
+    MethodKind: Instance
+    SwiftName: otherMouseUp(with:)
+  - Selector: 'mouseMoved:'
+    MethodKind: Instance
+    SwiftName: mouseMoved(with:)
+  - Selector: 'mouseDragged:'
+    MethodKind: Instance
+    SwiftName: mouseDragged(with:)
+  - Selector: 'scrollWheel:'
+    MethodKind: Instance
+    SwiftName: scrollWheel(with:)
+  - Selector: 'rightMouseDragged:'
+    MethodKind: Instance
+    SwiftName: rightMouseDragged(with:)
+  - Selector: 'otherMouseDragged:'
+    MethodKind: Instance
+    SwiftName: otherMouseDragged(with:)
+  - Selector: 'mouseEntered:'
+    MethodKind: Instance
+    SwiftName: mouseEntered(with:)
+  - Selector: 'mouseExited:'
+    MethodKind: Instance
+    SwiftName: mouseExited(with:)
+  - Selector: 'keyDown:'
+    MethodKind: Instance
+    SwiftName: keyDown(with:)
+  - Selector: 'keyUp:'
+    MethodKind: Instance
+    SwiftName: keyUp(with:)
+  - Selector: 'flagsChanged:'
+    MethodKind: Instance
+    SwiftName: flagsChanged(with:)
+  - Selector: 'tabletPoint:'
+    MethodKind: Instance
+    SwiftName: tabletPoint(with:)
+  - Selector: 'tabletProximity:'
+    MethodKind: Instance
+    SwiftName: tabletProximity(with:)
+  - Selector: 'cursorUpdate:'
+    MethodKind: Instance
+    SwiftName: cursorUpdate(with:)
+  Properties:
+  - Name: nextResponder
+    PropertyKind: Instance
+    SwiftName: nextResponder
+- Name: NSScroller
+  Methods:
+  - Selector: 'drawArrow:highlight:'
+    MethodKind: Instance
+    SwiftName: drawArrow(_:highlight:)
+  - Selector: 'trackKnob:'
+    MethodKind: Instance
+    SwiftName: trackKnob(with:)
+  - Selector: 'trackScrollButtons:'
+    MethodKind: Instance
+    SwiftName: trackScrollButtons(with:)
+  - Selector: 'scrollWheel:'
+    MethodKind: Instance
+    SwiftName: scrollWheel(with:)
+- Name: NSSharingServicePicker
+  Methods:
+  - Selector: 'showRelativeToRect:ofView:preferredEdge:'
+    MethodKind: Instance
+    SwiftName: show(relativeTo:of:preferredEdge:)
+- Name: NSSlider
+  Methods:
+  - Selector: 'acceptsFirstMouse:'
+    MethodKind: Instance
+    SwiftName: acceptsFirstMouse(for:)
+- Name: NSSliderCell
+  Methods:
+  - Selector: 'knobRectFlipped:'
+    MethodKind: Instance
+    SwiftName: knobRect(flipped:)
+  - Selector: 'barRectFlipped:'
+    MethodKind: Instance
+    SwiftName: barRect(flipped:)
+- Name: NSSpeechSynthesizer
+  Methods:
+  - Selector: 'phonemesFromText:'
+    MethodKind: Instance
+    SwiftName: phonemes(from:)
+- Name: NSSpellChecker
+  Methods:
+  - Selector: 'ignoredWordsInSpellDocumentWithTag:'
+    MethodKind: Instance
+    SwiftName: ignoredWords(inSpellDocumentWithTag:)
+- Name: NSStatusBar
+  Methods:
+  - Selector: 'removeStatusItem:'
+    MethodKind: Instance
+    SwiftName: removeStatusItem(_:)
+- Name: NSString
+  Methods:
+  - Selector: 'sizeWithAttributes:'
+    MethodKind: Instance
+    SwiftName: size(withAttributes:)
+- Name: NSTabView
+  Methods:
+  - Selector: 'selectTabViewItemAtIndex:'
+    MethodKind: Instance
+    SwiftName: selectTabViewItem(at:)
+  - Selector: 'selectTabViewItemWithIdentifier:'
+    MethodKind: Instance
+    SwiftName: selectTabViewItem(withIdentifier:)
+  - Selector: 'addTabViewItem:'
+    MethodKind: Instance
+    SwiftName: addTabViewItem(_:)
+  - Selector: 'indexOfTabViewItem:'
+    MethodKind: Instance
+    SwiftName: indexOfTabViewItem(_:)
+- Name: NSTabViewItem
+  Methods:
+  - Selector: 'sizeOfLabel:'
+    MethodKind: Instance
+    SwiftName: sizeOfLabel(_:)
+- Name: NSToolbar
+  Methods:
+  - Selector: 'setConfigurationFromDictionary:'
+    MethodKind: Instance
+    SwiftName: setConfiguration(_:)
+  Properties:
+  - Name: configurationDictionary
+    PropertyKind: Instance
+    SwiftName: configuration
+- Name: NSTreeNode
+  Methods:
+  - Selector: 'descendantNodeAtIndexPath:'
+    MethodKind: Instance
+    SwiftName: descendant(at:)
+  Properties:
+  - Name: childNodes
+    PropertyKind: Instance
+    SwiftName: children
+  - Name: mutableChildNodes
+    PropertyKind: Instance
+    SwiftName: mutableChildren
+- Name: NSViewController
+  Methods:
+  - Selector: 'dismissViewController:'
+    MethodKind: Instance
+    SwiftName: 'dismissViewController(_:)'
+  - Selector: 'dismissController:'
+    MethodKind: Instance
+    SwiftName: 'dismissController:(_:)'
+  - Selector: 'presentViewController:animator:'
+    MethodKind: Instance
+    SwiftName: 'presentViewController(_:animator:)'
+  - Selector: 'presentViewControllerAsSheet:'
+    MethodKind: Instance
+    SwiftName: 'presentViewControllerAsSheet(_:)'
+  - Selector: 'presentViewControllerAsModalWindow:'
+    MethodKind: Instance
+    SwiftName: 'presentViewControllerAsModalWindow(_:)'
+  - Selector: 'presentViewController:asPopoverRelativeToRect:ofView:preferredEdge:behavior:'
+    MethodKind: Instance
+    SwiftName: 'presentViewController(_:asPopoverRelativeTo:of:preferredEdge:behavior:)'
+- Name: NSWorkspace
+  Methods:
+  - Selector: 'absolutePathForAppBundleWithIdentifier:'
+    MethodKind: Instance
+    SwiftName: absolutePathForApplication(withBundleIdentifier:)
+  - Selector: 'launchAppWithBundleIdentifier:options:additionalEventParamDescriptor:launchIdentifier:'
+    MethodKind: Instance
+    SwiftName: launchApplication(withBundleIdentifier:options:additionalEventParamDescriptor:launchIdentifier:)
+Protocols:
+- Name: NSUserInterfaceCompression
+  Methods:
+  - Selector: 'compressWithPrioritizedCompressionOptions:'
+    MethodKind: Instance
+    SwiftName: compress(withPrioritizedCompressionOptions:)
+  - Selector: 'minimumSizeWithPrioritizedCompressionOptions:'
+    MethodKind: Instance
+    SwiftName: minimumSize(withPrioritizedCompressionOptions:)
+- Name: NSAccessibility
+  Methods:
+  - Selector: 'accessibilityRangeForPosition:'
+    MethodKind: Instance
+    SwiftName: accessibilityRange(for:)
+- Name: NSApplicationDelegate
+  Methods:
+  - Selector: 'applicationShouldTerminateAfterLastWindowClosed:'
+    MethodKind: Instance
+    SwiftName: applicationShouldTerminateAfterLastWindowClosed(_:)
+- Name: NSColorPickingDefault
+  Methods:
+  - Selector: 'attachColorList:'
+    MethodKind: Instance
+    SwiftName: attachColorList(_:)
+  - Selector: 'detachColorList:'
+    MethodKind: Instance
+    SwiftName: detachColorList(_:)
+- Name: NSDraggingDestination
+  Methods:
+  - Selector: 'prepareForDragOperation:'
+    MethodKind: Instance
+    SwiftName: prepareForDragOperation(_:)
+  - Selector: 'updateDraggingItemsForDrag:'
+    MethodKind: Instance
+    SwiftName: updateDraggingItemsForDrag(_:)
+- Name: NSPasteboardItemDataProvider
+  Methods:
+  - Selector: 'pasteboardFinishedWithDataProvider:'
+    MethodKind: Instance
+    SwiftName: pasteboardFinishedWithDataProvider(_:)
+- Name: NSTabViewDelegate
+  Methods:
+  - Selector: 'tabViewDidChangeNumberOfTabViewItems:'
+    MethodKind: Instance
+    SwiftName: tabViewDidChangeNumberOfTabViewItems(_:)
+- Name: NSTextAttachmentCell
+  Methods:
+  - Selector: 'trackMouse:inRect:ofView:untilMouseUp:'
+    MethodKind: Instance
+    SwiftName: trackMouse(with:in:of:untilMouseUp:)
+  - Selector: 'trackMouse:inRect:ofView:atCharacterIndex:untilMouseUp:'
+    MethodKind: Instance
+    SwiftName: trackMouse(with:in:of:atCharacterIndex:untilMouseUp:)
+- Name: NSUserInterfaceValidations
+  Methods:
+  - Selector: 'validateUserInterfaceItem:'
+    MethodKind: Instance
+    SwiftName: validateUserInterfaceItem(_:)
+- Name: NSWindowDelegate
+  Methods:
+  - Selector: 'windowDidFailToEnterFullScreen:'
+    MethodKind: Instance
+    SwiftName: windowDidFailToEnterFullScreen(_:)
+  - Selector: 'windowDidFailToExitFullScreen:'
+    MethodKind: Instance
+    SwiftName: windowDidFailToExitFullScreen(_:)
+Tags:
+- Name: NSProgressIndicatorThickness
+  SwiftName: NSProgressIndicator.Thickness
+  Availability: nonswift
+  AvailabilityMsg: "Use 'NSProgressIndicator.sizeToFit()' instead"
+- Name: NSSpellingState
+  SwiftName: NSAttributedString.SpellingState
+- Name: NSFontDescriptorSymbolicTraits
+  SwiftName: NSFontDescriptor.SymbolicTraits
+- Name: NSFontPanelModeMask
+  SwiftName: NSFontPanel.ModeMask
+- Name: NSAlertStyle
+  SwiftName: NSAlert.Style
+- Name: NSAnimationBlockingMode
+  SwiftName: NSAnimation.BlockingMode
+- Name: NSAnimationCurve
+  SwiftName: NSAnimation.Curve
+- Name: NSApplicationActivationPolicy
+  SwiftName: NSApplication.ActivationPolicy
+- Name: NSApplicationActivationOptions
+  SwiftName: NSApplication.ActivationOptions
+- Name: NSApplicationDelegateReply
+  SwiftName: NSApplication.DelegateReply
+- Name: NSApplicationOcclusionState
+  SwiftName: NSApplication.OcclusionState
+- Name: NSApplicationPrintReply
+  SwiftName: NSApplication.PrintReply
+- Name: NSApplicationPresentationOptions
+  SwiftName: NSApplication.PresentationOptions
+- Name: NSRemoteNotificationType
+  SwiftName: NSApplication.RemoteNotificationType
+- Name: NSRequestUserAttentionType
+  SwiftName: NSApplication.RequestUserAttentionType
+- Name: NSApplicationTerminateReply
+  SwiftName: NSApplication.TerminateReply
+- Name: NSWindowListOptions
+  SwiftName: NSApplication.WindowListOptions
+- Name: NSBezierPathElement
+  SwiftName: NSBezierPath.ElementType
+- Name: NSLineCapStyle
+  SwiftName: NSBezierPath.LineCapStyle
+- Name: NSLineJoinStyle
+  SwiftName: NSBezierPath.LineJoinStyle
+- Name: NSWindingRule
+  SwiftName: NSBezierPath.WindingRule
+- Name: NSBitmapImageFileType
+  SwiftName: NSBitmapImageRep.FileType
+- Name: NSBitmapFormat
+  SwiftName: NSBitmapImageRep.Format
+- Name: NSImageRepLoadStatus
+  SwiftName: NSBitmapImageRep.LoadStatus
+- Name: NSTIFFCompression
+  SwiftName: NSBitmapImageRep.TIFFCompression
+- Name: NSTitlePosition
+  SwiftName: NSBox.TitlePosition
+- Name: NSBoxType
+  SwiftName: NSBox.BoxType
+- Name: NSBrowserColumnResizingType
+  SwiftName: NSBrowser.ColumnResizingType
+- Name: NSBrowserDropOperation
+  SwiftName: NSBrowser.DropOperation
+- Name: NSButtonType
+  SwiftName: NSButton.ButtonType
+- Name: NSBezelStyle
+  SwiftName: NSButton.BezelStyle
+- Name: NSGradientType
+  SwiftName: NSButton.GradientType
+- Name: NSCellAttribute
+  SwiftName: NSCell.Attribute
+- Name: NSCellHitResult
+  SwiftName: NSCell.HitResult
+- Name: NSCellStyleMask
+  SwiftName: NSCell.StyleMask
+- Name: NSCellType
+  SwiftName: NSCell.CellType
+- Name: NSCellImagePosition
+  SwiftName: NSControl.ImagePosition
+- Name: NSControlSize
+  SwiftName: NSControl.ControlSize
+- Name: NSCollectionViewDropOperation
+  SwiftName: NSCollectionView.DropOperation
+- Name: NSCollectionViewScrollDirection
+  SwiftName: NSCollectionView.ScrollDirection
+- Name: NSCollectionViewScrollPosition
+  SwiftName: NSCollectionView.ScrollPosition
+- Name: NSCollectionUpdateAction
+  SwiftName: NSCollectionView.UpdateAction
+- Name: NSCollectionViewItemHighlightState
+  SwiftName: NSCollectionViewItem.HighlightState
+- Name: NSColorPanelMode
+  SwiftName: NSColorPanel.Mode
+- Name: NSColorPanelOptions
+  SwiftName: NSColorPanel.Options
+- Name: NSColorSpaceModel
+  SwiftName: NSColorSpace.Model
+- Name: NSDatePickerElementFlags
+  SwiftName: NSDatePicker.ElementFlags
+- Name: NSDatePickerMode
+  SwiftName: NSDatePicker.Mode
+- Name: NSDatePickerStyle
+  SwiftName: NSDatePicker.Style
+- Name: NSDocumentChangeType
+  SwiftName: NSDocument.ChangeType
+- Name: NSSaveOperationType
+  SwiftName: NSDocument.SaveOperationType
+- Name: NSDrawerState
+  SwiftName: NSDrawer.State
+- Name: NSEventButtonMask
+  SwiftName: NSEvent.ButtonMask
+- Name: NSEventType
+  SwiftName: NSEvent.EventType
+- Name: NSEventMask
+  SwiftName: NSEvent.EventTypeMask
+- Name: NSEventGestureAxis
+  SwiftName: NSEvent.GestureAxis
+- Name: NSEventModifierFlags
+  SwiftName: NSEvent.ModifierFlags
+- Name: NSEventPhase
+  SwiftName: NSEvent.Phase
+- Name: NSPointingDeviceType
+  SwiftName: NSEvent.PointingDeviceType
+- Name: NSPressureBehavior
+  SwiftName: NSEvent.PressureBehavior
+- Name: NSEventSubtype
+  SwiftName: NSEvent.EventSubtype
+- Name: NSEventSwipeTrackingOptions
+  SwiftName: NSEvent.SwipeTrackingOptions
+- Name: NSFontCollectionMatchingOptionKey
+  SwiftName: NSFontCollection.MatchingOptionKey
+- Name: NSFontCollectionVisibility
+  SwiftName: NSFontCollection.Visibility
+- Name: NSFontManagerCollectionOptions
+  SwiftName: NSFontManager.CollectionOptions
+- Name: NSFontManagerFontAction
+  SwiftName: NSFontManager.FontAction
+- Name: NSFontManagerTraitMask
+  SwiftName: NSFontManager.TraitMask
+- Name: NSGestureRecognizerState
+  SwiftName: NSGestureRecognizer.State
+- Name: NSGradientDrawingOptions
+  SwiftName: NSGradient.DrawingOptions
+- Name: NSGridCellPlacement
+  SwiftName: NSGridCell.Placement
+- Name: NSGridRowAlignment
+  SwiftName: NSGridRow.Alignment
+- Name: NSHapticFeedbackPattern
+  SwiftName: NSHapticFeedbackManager.FeedbackPattern
+- Name: NSHapticFeedbackPerformanceTime
+  SwiftName: NSHapticFeedbackManager.PerformanceTime
+- Name: NSImageCacheMode
+  SwiftName: NSImage.CacheMode
+- Name: NSImageInteroplation
+  SwiftName: NSImage.Interpolation
+- Name: NSImageLayoutDirection
+  SwiftName: NSImage.LayoutDirection
+- Name: NSImageLoadStatus
+  SwiftName: NSImage.LoadStatus
+- Name: NSImageResizingMode
+  SwiftName: NSImage.ResizingMode
+- Name: NSImageFrameStyle
+  SwiftName: NSImageView.FrameStyle
+- Name: NSLayoutAttribute
+  SwiftName: NSLayoutConstraint.Attribute
+- Name: NSLayoutFormatOptions
+  SwiftName: NSLayoutConstraint.FormatOptions
+- Name: NSLayoutConstraintOrientation
+  SwiftName: NSLayoutConstraint.Orientation
+- Name: NSLayoutRelation
+  SwiftName: NSLayoutConstraint.Relation
+- Name: NSLevelIndicatorStyle
+  SwiftName: NSLevelIndicator.Style
+- Name: NSMatrixMode
+  SwiftName: NSMatrix.Mode
+- Name: NSMediaLibrary
+  SwiftName: NSMediaLibraryBrowserController.Library
+- Name: NSMenuProperties
+  SwiftName: NSMenu.Properties
+- Name: NSOpenGLContextParameter
+  SwiftName: NSOpenGLContext.Parameter
+- Name: NSPageControllerTransitionStyle
+  SwiftName: NSPageController.TransitionStyle
+- Name: NSPasteboardContentsOptions
+  SwiftName: NSPasteboard.ContentsOptions
+- Name: NSPasteboardReadingOptions
+  SwiftName: NSPasteboard.ReadingOptions
+- Name: NSPasteboardWritingOptions
+  SwiftName: NSPasteboard.WritingOptions
+- Name: NSLineBreakMode
+  SwiftName: NSParagraphStyle.LineBreakMode
+- Name: NSTextTabType
+  SwiftName: NSParagraphStyle.TextTabType
+- Name: NSPathStyle
+  SwiftName: NSPathControl.Style
+- Name: NSPDFPanelOptions
+  SwiftName: NSPDFPanel.Options
+- Name: NSPopoverAppearance
+  SwiftName: NSPopover.Appearance
+- Name: NSPopoverBehavior
+  SwiftName: NSPopover.Behavior
+- Name: NSPopUpArrowPosition
+  SwiftName: NSPopUpButton.ArrowPosition
+- Name: NSPrinterTableStatus
+  SwiftName: NSPrinter.TableStatus
+- Name: NSPaperOrientation
+  SwiftName: NSPrintInfo.PaperOrientation
+- Name: NSPrintingPaginationMode
+  SwiftName: NSPrintInfo.PaginationMode
+- Name: NSPrintingOrientation
+  SwiftName: NSPrintInfo.Orientation
+- Name: NSPrintingPageOrder
+  SwiftName: NSPrintOperation.PageOrder
+- Name: NSPrintRenderingQuality
+  SwiftName: NSPrintOperation.RenderingQuality
+- Name: NSPrintPanelOptions
+  SwiftName: NSPrintPanel.Options
+- Name: NSProgressIndicatorStyle
+  SwiftName: NSProgressIndicator.Style
+- Name: NSRuleEditorNestingMode
+  SwiftName: NSRuleEditor.NestingMode
+- Name: NSRuleEditorRowType
+  SwiftName: NSRuleEditor.RowType
+- Name: NSRulerOrientation
+  SwiftName: NSRulerView.Orientation
+- Name: NSScrollerArrow
+  SwiftName: NSScroller.Arrow
+- Name: NSScrollArrowPosition
+  SwiftName: NSScroller.ArrowPosition
+- Name: NSScrollerKnobStyle
+  SwiftName: NSScroller.KnobStyle
+- Name: NSScrollerPart
+  SwiftName: NSScroller.Part
+- Name: NSScrollerStyle
+  SwiftName: NSScroller.Style
+- Name: NSUsableScrollerParts
+  SwiftName: NSScroller.UsableParts
+- Name: NSScrollElasticity
+  SwiftName: NSScrollView.Elasticity
+- Name: NSScrollViewFindBarPosition
+  SwiftName: NSScrollView.FindBarPosition
+- Name: NSScrubberAlignment
+  SwiftName: NSScrubber.Alignment
+- Name: NSScrubberMode
+  SwiftName: NSScrubber.Mode
+- Name: NSSegmentStyle
+  SwiftName: NSSegmentedControl.Style
+- Name: NSSegmentSwitchTracking
+  SwiftName: NSSegmentedControl.SwitchTracking
+- Name: NSCloudKitSharingServiceOptions
+  SwiftName: NSSharingService.CloudKitOptions
+- Name: NSSharingContentScope
+  SwiftName: NSSharingService.SharingContentScope
+- Name: NSTickMarkPosition
+  SwiftName: NSSlider.TickMarkPosition
+- Name: NSSliderType
+  SwiftName: NSSlider.SliderType
+- Name: NSSpeechBoundary
+  SwiftName: NSSpeechSynthesizer.Boundary
+- Name: NSCorrectionResponse
+  SwiftName: NSSpellChecker.CorrectionResponse
+- Name: NSCorrectionIndicatorType
+  SwiftName: NSSpellChecker.CorrectionIndicatorType
+- Name: NSSplitViewDividerStyle
+  SwiftName: NSSplitView.DividerStyle
+- Name: NSSplitViewItemBehavior
+  SwiftName: NSSplitViewItem.Behavior
+- Name: NSSplitViewItemCollapseBehavior
+  SwiftName: NSSplitViewItem.CollapseBehavior
+- Name: NSStackViewGravity
+  SwiftName: NSStackView.Gravity
+- Name: NSStackViewDistribution
+  SwiftName: NSStackView.Distribution
+- Name: NSSegmentDistribution
+  SwiftName: NSSegmentedControl.Distribution
+- Name: NSStatusItemBehavior
+  SwiftName: NSStatusItem.Behavior
+- Name: NSStringDrawingOptions
+  SwiftName: NSString.DrawingOptions
+- Name: NSTableColumnResizingOptions
+  SwiftName: NSTableColumn.ResizingOptions
+- Name: NSTableViewAnimationOptions
+  SwiftName: NSTableView.AnimationOptions
+- Name: NSTableViewColumnAutoresizingStyle
+  SwiftName: NSTableView.ColumnAutoresizingStyle
+- Name: NSTableViewDraggingDestinationFeedbackStyle
+  SwiftName: NSTableView.DraggingDestinationFeedbackStyle
+- Name: NSTableViewDropOperation
+  SwiftName: NSTableView.DropOperation
+- Name: NSTableViewGridLineStyle
+  SwiftName: NSTableView.GridLineStyle
+- Name: NSTableRowActionEdge
+  SwiftName: NSTableView.RowActionEdge
+- Name: NSTableViewRowSizeStyle
+  SwiftName: NSTableView.RowSizeStyle
+- Name: NSTableViewSelectionHighlightStyle
+  SwiftName: NSTableView.SelectionHighlightStyle
+- Name: NSTableViewRowActionStyle
+  SwiftName: NSTableViewRowAction.Style
+- Name: NSTabPosition
+  SwiftName: NSTabView.TabPosition
+- Name: NSTabViewBorderType
+  SwiftName: NSTabView.TabViewBorderType
+- Name: NSTabViewType
+  SwiftName: NSTabView.TabType
+- Name: NSTabViewControllerTabStyle
+  SwiftName: NSTabViewController.TabStyle
+- Name: NSTabState
+  SwiftName: NSTabViewItem.State
+- Name: NSTextFieldBezelStyle
+  SwiftName: NSTextField.BezelStyle
+- Name: NSTextFinderAction
+  SwiftName: NSTextFinder.Action
+- Name: NSTextFinderMatchingType
+  SwiftName: NSTextFinder.MatchingType
+- Name: NSTextListOptions
+  SwiftName: NSTextList.Options
+- Name: NSTextViewFindPanelAction
+  SwiftName: NSTextView.FindPanelAction
+- Name: NSTextViewFindPanelSubstringMatchType
+  SwiftName: NSTextView.FindPanelSubstringMatchType
+- Name: NSTextViewSelectionAffinity
+  SwiftName: NSTextView.SelectionAffinity
+- Name: NSTextViewSelectionGranularity
+  SwiftName: NSTextView.SelectionGranularity
+- Name: NSTokenStyle
+  SwiftName: NSTokenField.TokenStyle
+- Name: NSToolbarDisplayMode
+  SwiftName: NSToolbar.DisplayMode
+- Name: NSToolbarSizeMode
+  SwiftName: NSToolbar.SizeMode
+- Name: NSTouchPhase
+  SwiftName: NSTouch.Phase
+- Name: NSTouchType
+  SwiftName: NSTouch.TouchType
+- Name: NSTouchTypeMask
+  SwiftName: NSTouch.TouchTypeMask
+- Name: NSTrackingAreaOptions
+  SwiftName: NSTrackingArea.Options
+- Name: NSAutoresizingMaskOptions
+  SwiftName: NSView.AutoresizingMask
+- Name: NSBackgroundStyle
+  SwiftName: NSView.BackgroundStyle
+- Name: NSViewLayerContentsRedrawPolicy
+  SwiftName: NSView.LayerContentsRedrawPolicy
+- Name: NSViewLayerContentsPlacement
+  SwiftName: NSView.LayerContentsPlacement
+- Name: NSViewControllerTransitionOptions
+  SwiftName: NSViewController.TransitionOptions
+- Name: NSVisualEffectBlendingMode
+  SwiftName: NSVisualEffectView.BlendingMode
+- Name: NSVisualEffectMaterial
+  SwiftName: NSVisualEffectView.Material
+- Name: NSVisualEffectState
+  SwiftName: NSVisualEffectView.State
+- Name: NSWindowAnimationBehavior
+  SwiftName: NSWindow.AnimationBehavior
+- Name: NSWindowBackingLocation
+  SwiftName: NSWindow.BackingLocation
+- Name: NSBackingStoreType
+  SwiftName: NSWindow.BackingStoreType
+- Name: NSWindowButton
+  SwiftName: NSWindow.ButtonType
+- Name: NSWindowDepth
+  SwiftName: NSWindow.Depth
+- Name: NSWindowCollectionBehavior
+  SwiftName: NSWindow.CollectionBehavior
+- Name: NSWindowOcclusionState
+  SwiftName: NSWindow.OcclusionState
+- Name: NSWindowOrderingMode
+  SwiftName: NSWindow.OrderingMode
+- Name: NSSelectionDirection
+  SwiftName: NSWindow.SelectionDirection
+- Name: NSWindowNumberListOptions
+  SwiftName: NSWindow.NumberListOptions
+- Name: NSWindowSharingType
+  SwiftName: NSWindow.SharingType
+- Name: NSWindowStyleMask
+  SwiftName: NSWindow.StyleMask
+- Name: NSWindowTabbingMode
+  SwiftName: NSWindow.TabbingMode
+- Name: NSWindowTitleVisibility
+  SwiftName: NSWindow.TitleVisibility
+- Name: NSWindowUserTabbingPreference
+  SwiftName: NSWindow.UserTabbingPreference
+- Name: NSWorkspaceLaunchOptions
+  SwiftName: NSWorkspace.LaunchOptions
+- Name: NSWorkspaceIconCreationOptions
+  SwiftName: NSWorkspace.IconCreationOptions
+- Name: __aFlags
+  Availability: nonswift
+- Name: __aSettings
+  Availability: nonswift
+- Name: __appFlags
+  Availability: nonswift
+- Name: __arrayControllerFlags
+  Availability: nonswift
+- Name: __bitmapRepFlags
+  Availability: nonswift
+- Name: __bFlags
+  Availability: nonswift
+- Name: __Brflags
+  Availability: nonswift
+- Name: __BCFlags
+  Availability: nonswift
+- Name: __BCFlags2
+  Availability: nonswift
+- Name: __CFlags
+  Availability: nonswift
+- Name: __cvFlags
+  Availability: nonswift
+- Name: __cwFlags
+  Availability: nonswift
+- Name: __cbcFlags
+  Availability: nonswift
+- Name: __conFlags
+  Availability: nonswift
+- Name: __bindingsControllerFlags
+  Availability: nonswift
+- Name: __dateCellFlags
+  Availability: nonswift
+- Name: __dictionaryControllerFlags
+  Availability: nonswift
+- Name: __docFlags
+  Availability: nonswift
+- Name: __fFlags
+  Availability: nonswift
+- Name: __fpFlags
+  Availability: nonswift
+- Name: __imageFlags
+  Availability: nonswift
+- Name: __ICFlags
+  Availability: nonswift
+- Name: __repFlags
+  Availability: nonswift
+- Name: __IVFlags
+  Availability: nonswift
+- Name: __lmFlags
+  Availability: nonswift
+- Name: __MFlags
+  Availability: nonswift
+- Name: __mFlags
+  Availability: nonswift
+- Name: __miFlags
+  Availability: nonswift
+- Name: __micFlags
+  Availability: nonswift
+- Name: __objectControllerFlags
+  Availability: nonswift
+- Name: __OvFlags
+  Availability: nonswift
+- Name: __pcDelegateFlags
+  Availability: nonswift
+- Name: __pcFlags
+  Availability: nonswift
+- Name: __pgrFlags
+  Availability: nonswift
+- Name: __pbFlags
+  Availability: nonswift
+- Name: __pbcFlags
+  Availability: nonswift
+- Name: __progressIndicatorFlags
+  Availability: nonswift
+- Name: __rFlags
+  Availability: nonswift
+- Name: __SPFlags
+  Availability: nonswift
+- Name: __sFlags2
+  Availability: nonswift
+- Name: __SFlags
+  Availability: nonswift
+- Name: __sfFlags
+  Availability: nonswift
+- Name: __sliderCellFlags
+  Availability: nonswift
+- Name: __scFlags
+  Availability: nonswift
+- Name: __colFlags
+  Availability: nonswift
+- Name: __TvFlags
+  Availability: nonswift
+- Name: __NSTabViewTypeFlags
+  Availability: nonswift
+- Name: __NSTabViewDelegateRespondTo
+  Availability: nonswift
+- Name: __NSTabViewFlags
+  Availability: nonswift
+- Name: __tviFlags
+  Availability: nonswift
+- Name: __tcFlags
+  Availability: nonswift
+- Name: __tfFlags
+  Availability: nonswift
+- Name: __tbFlags
+  Availability: nonswift
+- Name: __tbiFlags
+  Availability: nonswift
+- Name: __treeControllerFlags
+  Availability: nonswift
+- Name: __NSTreeNodeFlags
+  Availability: nonswift
+- Name: __userDefaultsControllerFlags
+  Availability: nonswift
+- Name: __VFlags
+  Availability: nonswift
+- Name: __VFlags2
+  Availability: nonswift
+- Name: __wFlags
+  Availability: nonswift
+- Name: __wcFlags
+  Availability: nonswift
+- Name: _colorListFlags
+  Availability: nonswift
+- Name: _cursorFlags
+  Availability: nonswift
+- Name: _fmFlags
+  Availability: nonswift
+- Name: _NSNibFlags
+  Availability: nonswift
+- Name: _sFlags
+  Availability: nonswift
+- Name: _storyboardFlags
+  Availability: nonswift
+- Name: __gtbiFlags
+  Availability: nonswift
+- Name: NSTextLayoutOrientation
+  SwiftName: NSLayoutManager.TextLayoutOrientation
+- Name: NSGlyphProperty
+  SwiftName: NSLayoutManager.GlyphProperty
+- Name: NSControlCharacterAction
+  SwiftName: NSLayoutManager.ControlCharacterAction
+- Name: NSTypesetterBehavior
+  SwiftName: NSLayoutManager.TypesetterBehavior
+- Name: NSTextTableLayoutAlgorithm
+  SwiftName: NSTextTable.LayoutAlgorithm
+- Name: NSTextBlockValueType
+  SwiftName: NSTextBlock.ValueType
+- Name: NSTextBlockDimension
+  SwiftName: NSTextBlock.Dimension
+- Name: NSTextBlockLayer
+  SwiftName: NSTextBlock.Layer
+- Name: NSTextBlockVerticalAlignment
+  SwiftName: NSTextBlock.VerticalAlignment
+- Name: NSGlyphInscription
+  Availability: nonswift
+- Name: NSLineSweepDirection
+  Availability: nonswift
+- Name: NSLineMovementDirection
+  Availability: nonswift
+- Name: NSAccessibilityCustomRotorSearchDirection
+  SwiftName: NSAccessibilityCustomRotor.SearchDirection
+- Name: NSAccessibilityCustomRotorType
+  SwiftName: NSAccessibilityCustomRotor.RotorType
+- Name: NSColorType
+  SwiftName: NSColor.ColorType
+- Name: NSFontAssetRequestOptions
+  SwiftName: NSFontAssetRequest.Options
+- Name: NSLevelIndicatorPlaceholderVisibility
+  SwiftName: NSLevelIndicator.PlaceholderVisibility
+Typedefs:
+- Name: NSPasteboardType
+  SwiftName: NSPasteboard.PasteboardType
+- Name: NSPasteboardTypeFindPanelSearchOptionKey
+  SwiftName: NSPasteboardType.FindPanelSearchOptionKey
+- Name: NSPasteboardTypeTextFinderOptionKey
+  SwiftName: NSPasteboardType.TextFinderOptionKey
+- Name: NSFontCollectionUserInfoKey
+  SwiftName: NSFontCollection.UserInfoKey
+- Name: NSFontCollectionActionTypeKey
+  SwiftName: NSFontCollection.ActionTypeKey
+- Name: NSFontDescriptorAttributeName
+  SwiftName: NSFontDescriptor.AttributeName
+- Name: NSFontDescriptorTraitKey
+  SwiftName: NSFontDescriptor.TraitKey
+- Name: NSFontDescriptorVariationKey
+  SwiftName: NSFontDescriptor.VariationKey
+- Name: NSFontDescriptorFeatureKey
+  SwiftName: NSFontDescriptor.FeatureKey
+- Name: NSFontWeight
+  SwiftName: NSFont.Weight
+- Name: NSAppearanceName
+  SwiftName: NSAppearance.Name
+- Name: NSAnimationProgress
+  SwiftName: NSAnimation.Progress
+- Name: NSModalSession
+  SwiftName: NSApplication.ModalSession
+- Name: NSOpenGLContextAuxiliary
+  SwiftName: NSOpenGLContext.Auxiliary
+- Name: NSToolTipTag
+  SwiftName: NSView.ToolTipTag
+- Name: NSTrackingRectTag
+  SwiftName: NSView.TrackingRectTag
+- Name: NSModalResponse
+  SwiftName: NSApplication.ModalResponse
+- Name: NSAboutPanelOptionKey
+  SwiftName: NSApplication.AboutPanelOptionKey
+- Name: NSBitmapImageRepPropertyKey
+  SwiftName: NSBitmapImageRep.PropertyKey
+- Name: NSBrowserColumnsAutosaveName
+  SwiftName: NSBrowser.ColumnsAutosaveName
+- Name: NSControlStateValue
+  SwiftName: NSControl.StateValue
+- Name: NSCollectionViewSupplementaryElementKind
+  SwiftName: NSCollectionView.SupplementaryElementKind
+- Name: NSCollectionViewDecorationElementKind
+  SwiftName: NSCollectionView.DecorationElementKind
+- Name: NSCollectionViewReusableItemIdentifier
+  SwiftName: NSCollectionView.ReusableItemIdentifier
+- Name: NSCollectionViewReusableSupplementaryViewIdentifier
+  SwiftName: NSCollectionView.ReusableSupplementaryViewIdentifier
+- Name: NSCollectionViewTransitionLayoutAnimatedKey
+  SwiftName: NSCollectionViewTransitionLayout.AnimatedKey
+- Name: NSColorName
+  SwiftName: NSColor.Name
+- Name: NSColorListName
+  SwiftName: NSColorList.Name
+- Name: NSDataAssetName
+  SwiftName: NSDataAsset.Name
+- Name: NSDraggingImageComponentKey
+  SwiftName: NSDraggingItem.ImageComponentKey
+- Name: NSFontCollectionName
+  SwiftName: NSFontCollection.Name
+- Name: NSGraphicsContextAttributeKey
+  SwiftName: NSGraphicsContext.AttributeKey
+- Name: NSGraphicsContextRepresentationFormatName
+  SwiftName: NSGraphicsContext.RepresentationFormatName
+- Name: NSHelpAnchorName
+  SwiftName: NSHelpManager.AnchorName
+- Name: NSHelpBookName
+  SwiftName: NSHelpManager.BookName
+- Name: NSHelpManagerContextHelpKey
+  SwiftName: NSHelpManager.ContextHelpKey
+- Name: NSImageName
+  SwiftName: NSImage.Name
+- Name: NSImageHintKey
+  SwiftName: NSImageRep.HintKey
+- Name: NSLayoutConstraintIdentifier
+  SwiftName: NSLayoutConstraint.Identifier
+- Name: NSNibName
+  SwiftName: NSNib.Name
+- Name: NSPageControllerObjectIdentifier
+  SwiftName: NSPageController.ObjectIdentifier
+- Name: NSPasteboardName
+  SwiftName: NSPasteboard.Name
+- Name: NSPasteboardReadingOptionKey
+  SwiftName: NSPasteboard.ReadingOptionKey
+- Name: NSPopoverCloseReasonValue
+  SwiftName: NSPopover.CloseReason
+- Name: NSPrinterPaperName
+  SwiftName: NSPrinter.PaperName
+- Name: NSPrinterTypeName
+  SwiftName: NSPrinter.TypeName
+- Name: NSPrintInfoAttributeKey
+  SwiftName: NSPrintInfo.AttributeKey
+- Name: NSPrintJobDispositionValue
+  SwiftName: NSPrintInfo.JobDisposition
+- Name: NSPrintInfoSettingKey
+  SwiftName: NSPrintInfo.SettingKey
+- Name: NSPrintPanelJobStyleHint
+  SwiftName: NSPrintPanel.JobStyleHint
+- Name: NSPrintPanelAccessorySummaryKey
+  SwiftName: NSPrintPanel.AccessorySummaryKey
+- Name: NSRuleEditorPredicatePartKey
+  SwiftName: NSRuleEditor.PredicatePartKey
+- Name: NSRulerViewUnitName
+  SwiftName: NSRulerView.UnitName
+- Name: NSScrubberReusableViewIdentifier
+  SwiftName: NSScrubber.ReusableViewIdentifier
+- Name: NSSearchFieldRecentsAutosaveName
+  SwiftName: NSSearchField.RecentsAutosaveName
+- Name: NSSharingServiceName
+  SwiftName: NSSharingService.Name
+- Name: NSSliderAccessoryWidth
+  SwiftName: NSSliderAccessory.Width
+- Name: NSSoundName
+  SwiftName: NSSound.Name
+- Name: NSSoundPlaybackDeviceIdentifier
+  SwiftName: NSSound.PlaybackDeviceIdentifier
+- Name: NSSpeechDictionaryKey
+  SwiftName: NSSpeechSynthesizer.DictionaryKey
+- Name: NSSpeechSynthesizerVoiceName
+  SwiftName: NSSpeechSynthesizer.VoiceName
+- Name: NSVoiceGenderName
+  SwiftName: NSSpeechSynthesizer.VoiceGender
+- Name: NSVoiceAttributeKey
+  SwiftName: NSSpeechSynthesizer.VoiceAttributeKey
+- Name: NSSpeechPropertyKey
+  SwiftName: NSSpeechSynthesizer.SpeechPropertyKey
+- Name: NSSpeechCommandDelimiterKey
+  SwiftName: NSSpeechPropertyKey.CommandDelimiterKey
+- Name: NSSpeechErrorKey
+  SwiftName: NSSpeechPropertyKey.ErrorKey
+- Name: NSSpeechMode
+  SwiftName: NSSpeechPropertyKey.Mode
+- Name: NSSpeechPhonemeInfoKey
+  SwiftName: NSSpeechPropertyKey.PhonemeInfoKey
+- Name: NSSpeechStatusKey
+  SwiftName: NSSpeechPropertyKey.StatusKey
+- Name: NSSpeechSynthesizerInfoKey
+  SwiftName: NSSpeechPropertyKey.SynthesizerInfoKey
+- Name: NSTextCheckingOptionKey
+  SwiftName: NSSpellChecker.OptionKey
+- Name: NSSplitViewAutosaveName
+  SwiftName: NSSplitView.AutosaveName
+- Name: NSStatusItemAutosaveName
+  SwiftName: NSStatusItem.AutosaveName
+- Name: NSStoryboardName
+  SwiftName: NSStoryboard.Name
+- Name: NSStoryboardSceneIdentifier
+  SwiftName: NSStoryboard.SceneIdentifier
+- Name: NSStoryboardSegueIdentifier
+  SwiftName: NSStoryboardSegue.Identifier
+- Name: NSTableViewAutosaveName
+  SwiftName: NSTableView.AutosaveName
+- Name: NSTableViewReusableViewIdentifier
+  SwiftName: NSTableView.ReusableViewIdentifier
+- Name: NSTextListMarkerFormat
+  SwiftName: NSTextList.MarkerFormat
+- Name: NSToolbarIdentifier
+  SwiftName: NSToolbar.Identifier
+- Name: NSToolbarItemIdentifier
+  SwiftName: NSToolbarItem.Identifier
+- Name: NSToolbarItemVisibilityPriority
+  SwiftName: NSToolbarItem.VisibilityPriority
+- Name: NSTouchBarCustomizationIdentifier
+  SwiftName: NSTouchBar.CustomizationIdentifier
+- Name: NSTouchBarItemIdentifier
+  SwiftName: NSTouchBarItem.Identifier
+- Name: NSViewFullScreenModeOptionKey
+  SwiftName: NSView.FullScreenModeOptionKey
+- Name: NSDefinitionOptionKey
+  SwiftName: NSView.DefinitionOptionKey
+- Name: NSDefinitionPresentationType
+  SwiftName: NSView.DefinitionPresentationType
+- Name: NSWindowFrameAutosaveName
+  SwiftName: NSWindow.FrameAutosaveName
+- Name: NSWindowTabbingIdentifier
+  SwiftName: NSWindow.TabbingIdentifier
+- Name: NSWindowLevel
+  SwiftName: NSWindow.Level
+- Name: NSWorkspaceLaunchConfigurationKey
+  SwiftName: NSWorkspace.LaunchConfigurationKey
+- Name: NSWorkspaceDesktopImageOptionKey
+  SwiftName: NSWorkspace.DesktopImageOptionKey
+- Name: NSWorkspaceFileOperationName
+  SwiftName: NSWorkspace.FileOperationName
+- Name: NSTouchBarItemPriority
+  SwiftName: NSTouchBarItem.Priority
+- Name: NSViewAnimationKey
+  SwiftName: NSViewAnimation.Key
+- Name: NSViewAnimationEffectName
+  SwiftName: NSViewAnimation.EffectName
+- Name: NSStackViewVisibilityPriority
+  SwiftName: NSStackView.VisibilityPriority
+- Name: NSLayoutPriority
+  SwiftName: NSLayoutConstraint.Priority
+- Name: NSCellStateValue
+  SwiftName: NSCell.StateValue
+- Name: _Brflags
+  Availability: nonswift
+- Name: _BCFlags
+  Availability: nonswift
+- Name: _BCFlags2
+  Availability: nonswift
+- Name: _CFlags
+  Availability: nonswift
+- Name: _MFlags
+  Availability: nonswift
+- Name: _OVFlags
+  Availability: nonswift
+- Name: _SPFlags
+  Availability: nonswift
+- Name: _SFlags
+  Availability: nonswift
+- Name: _TvFlags
+  Availability: nonswift
+- Name: _VFlags
+  Availability: nonswift
+- Name: NSAttributedStringDocumentAttributeKey
+  SwiftName: NSAttributedString.DocumentAttributeKey
+- Name: NSAttributedStringDocumentReadingOptionKey
+  SwiftName: NSAttributedString.DocumentReadingOptionKey
+- Name: NSAttributedStringDocumentType
+  SwiftName: NSAttributedString.DocumentType
+- Name: NSTextEffectStyle
+  SwiftName: NSAttributedString.TextEffectStyle
+- Name: NSTextLayoutSectionKey
+  SwiftName: NSAttributedString.TextLayoutSectionKey
+- Name: NSTextTabOptionKey
+  SwiftName: NSTextTab.OptionKey
+- Name: NSTextStorageEditedOptions
+  Availability: nonswift
+Enumerators:
+- Name: NSDisplayGamutSRGB
+  SwiftName: sRGB
+- Name: NSDisplayGamutP3
+  SwiftName: p3
+- Name: NSLayoutAttributeBaseline
+  Availability: nonswift
+  AvailabilityMsg: "Use '.lastBaseline' instead"
+- Name: NSLayoutFormatAlignAllBaseline
+  Availability: nonswift
+  AvailabilityMsg: "Use '.alignAllLastBaseline' instead"
+- Name: NSTIFFCompressionCCITTFAX3
+  SwiftName: ccittfax3
+- Name: NSTIFFCompressionCCITTFAX4
+  SwiftName: ccittfax4
+- Name: NSTIFFCompressionLZW
+  SwiftName: lzw
+- Name: NSTIFFCompressionJPEG
+  SwiftName: jpeg
+- Name: NSTIFFCompressionNEXT
+  SwiftName: next
+- Name: NSBitmapImageFileTypeTIFF
+  SwiftName: tiff
+- Name: NSBitmapImageFileTypeBMP
+  SwiftName: bmp
+- Name: NSBitmapImageFileTypeGIF
+  SwiftName: gif
+- Name: NSBitmapImageFileTypeJPEG
+  SwiftName: jpeg
+- Name: NSBitmapImageFileTypePNG
+  SwiftName: png
+- Name: NSBitmapImageFileTypeJPEG2000
+  SwiftName: jpeg2000
+- Name: NSSpellingStateSpellingFlag
+  SwiftName: spelling
+- Name: NSSpellingStateGrammarFlag
+  SwiftName: grammar
+- Name: NSFontDescriptorTraitItalic
+  SwiftName: italic
+- Name: NSFontDescriptorTraitBold
+  SwiftName: bold
+- Name: NSFontDescriptorTraitExpanded
+  SwiftName: expanded
+- Name: NSFontDescriptorTraitCondensed
+  SwiftName: condensed
+- Name: NSFontDescriptorTraitMonoSpace
+  SwiftName: monoSpace
+- Name: NSFontDescriptorTraitVertical
+  SwiftName: vertical
+- Name: NSFontDescriptorTraitUIOptimized
+  SwiftName: UIOptimized
+- Name: NSFontDescriptorTraitTightLeading
+  SwiftName: tightLeading
+- Name: NSFontDescriptorTraitLooseLeading
+  SwiftName: looseLeading
+- Name: NSTextMovementReturn
+  SwiftName: return
+- Name: NSTextMovementTab
+  SwiftName: tab
+- Name: NSTextMovementBacktab
+  SwiftName: backtab
+- Name: NSTextMovementLeft
+  SwiftName: left
+- Name: NSTextMovementRight
+  SwiftName: right
+- Name: NSTextMovementUp
+  SwiftName: up
+- Name: NSTextMovementDown
+  SwiftName: down
+- Name: NSTextMovementCancel
+  SwiftName: cancel
+- Name: NSTextMovementOther
+  SwiftName: other
+- Name: NSFontPanelModeMaskFace
+  SwiftName: face
+- Name: NSFontPanelModeMaskSize
+  SwiftName: size
+- Name: NSFontPanelModeMaskCollection
+  SwiftName: collection
+- Name: NSFontPanelModeMaskUnderlineEffect
+  SwiftName: underlineEffect
+- Name: NSFontPanelModeMaskStrikethroughEffect
+  SwiftName: strikethroughEffect
+- Name: NSFontPanelModeMaskTextColorEffect
+  SwiftName: textColorEffect
+- Name: NSFontPanelModeMaskDocumentColorEffect
+  SwiftName: documentColorEffect
+- Name: NSFontPanelModeMaskShadowEffect
+  SwiftName: shadowEffect
+- Name: NSFontPanelModeMaskAllEffects
+  SwiftName: allEffects
+- Name: NSFontPanelModesMaskStandardModes
+  SwiftName: standardModes
+- Name: NSFontPanelModesMaskAllModes
+  SwiftName: allModes
+- Name: NSTextReadInapplicableDocumentTypeError
+  SwiftPrivate: true
+- Name: NSTextWriteInapplicableDocumentTypeError
+  SwiftPrivate: true
+- Name: NSTextReadWriteErrorMinimum
+  SwiftPrivate: true
+- Name: NSTextReadWriteErrorMaximum
+  SwiftPrivate: true
+- Name: NSServiceApplicationNotFoundError
+  SwiftPrivate: true
+- Name: NSServiceApplicationLaunchFailedError
+  SwiftPrivate: true
+- Name: NSServiceRequestTimedOutError
+  SwiftPrivate: true
+- Name: NSServiceInvalidPasteboardDataError
+  SwiftPrivate: true
+- Name: NSServiceMalformedServiceDictionaryError
+  SwiftPrivate: true
+- Name: NSServiceMiscellaneousError
+  SwiftPrivate: true
+- Name: NSServiceErrorMinimum
+  SwiftPrivate: true
+- Name: NSServiceErrorMaximum
+  SwiftPrivate: true
+- Name: NSSharingServiceNotConfiguredError
+  SwiftPrivate: true
+- Name: NSSharingServiceErrorMinimum
+  SwiftPrivate: true
+- Name: NSSharingServiceErrorMaximum
+  SwiftPrivate: true
+- Name: NSViewNotSizable
+  SwiftName: none
+- Name: NSViewMinXMargin
+  SwiftName: minXMargin
+- Name: NSViewWidthSizable
   SwiftName: width
-- Name: NSAllowsEditingMultipleValuesSelectionBindingOption
-  SwiftName: allowsEditingMultipleValuesSelection
-- Name: NSAllowsNullArgumentBindingOption
-  SwiftName: allowsNullArgument
-- Name: NSAlwaysPresentsApplicationModalAlertsBindingOption
-  SwiftName: alwaysPresentsApplicationModalAlerts
-- Name: NSConditionallySetsEditableBindingOption
-  SwiftName: conditionallySetsEditable
-- Name: NSConditionallySetsEnabledBindingOption
-  SwiftName: conditionallySetsEnabled
-- Name: NSConditionallySetsHiddenBindingOption
-  SwiftName: conditionallySetsHidden
-- Name: NSContinuouslyUpdatesValueBindingOption
-  SwiftName: continuouslyUpdatesValue
-- Name: NSCreatesSortDescriptorBindingOption
-  SwiftName: createsSortDescriptor
-- Name: NSDeletesObjectsOnRemoveBindingsOption
-  SwiftName: deletesObjectsOnRemove
-- Name: NSDisplayNameBindingOption
-  SwiftName: displayName
-- Name: NSDisplayPatternBindingOption
-  SwiftName: displayPattern
-- Name: NSContentPlacementTagBindingOption
-  SwiftName: contentPlacementTag
-- Name: NSHandlesContentAsCompoundValueBindingOption
-  SwiftName: handlesContentAsCompoundValue
-- Name: NSInsertsNullPlaceholderBindingOption
-  SwiftName: insertsNullPlaceholder
-- Name: NSInvokesSeparatelyWithArrayObjectsBindingOption
-  SwiftName: invokesSeparatelyWithArrayObjects
-- Name: NSMultipleValuesPlaceholderBindingOption
-  SwiftName: multipleValuesPlaceholder
-- Name: NSNoSelectionPlaceholderBindingOption
-  SwiftName: noSelectionPlaceholder
-- Name: NSNotApplicablePlaceholderBindingOption
-  SwiftName: notApplicablePlaceholder
-- Name: NSNullPlaceholderBindingOption
-  SwiftName: nullPlaceholder
-- Name: NSRaisesForNotApplicableKeysBindingOption
-  SwiftName: raisesForNotApplicableKeys
-- Name: NSPredicateFormatBindingOption
-  SwiftName: predicateFormat
-- Name: NSSelectorNameBindingOption
-  SwiftName: selectorName
-- Name: NSSelectsAllWhenSettingContentBindingOption
-  SwiftName: selectsAllWhenSettingContent
-- Name: NSValidatesImmediatelyBindingOption
-  SwiftName: validatesImmediately
-- Name: NSValueTransformerNameBindingOption
-  SwiftName: valueTransformerName
-- Name: NSValueTransformerBindingOption
-  SwiftName: valueTransformer
+- Name: NSViewMaxXMargin
+  SwiftName: maxXMargin
+- Name: NSViewMinYMargin
+  SwiftName: minYMargin
+- Name: NSViewHeightSizable
+  SwiftName: height
+- Name: NSViewMaxYMargin
+  SwiftName: maxYMargin
+- Name: NSUpdateWindowsRunLoopOrdering
+  SwiftName: NSApplication.updateWindowsRunLoopOrdering
+- Name: NSDisplayWindowRunLoopOrdering
+  SwiftName: NSApplication.displayWindowRunLoopOrdering
+- Name: NSResetCursorRectsRunLoopOrdering
+  SwiftName: NSApplication.resetCursorRectsRunLoopOrdering
+- Name: NSFontAssetDownloadError
+  SwiftPrivate: true
+- Name: NSFontErrorMinimum
+  SwiftPrivate: true
+- Name: NSFontErrorMaximum
+  SwiftPrivate: true
+- Name: NSFPPreviewButton
+  Availability: nonswift
+- Name: NSFPRevertButton
+  Availability: nonswift
+- Name: NSFPSetButton
+  Availability: nonswift
+- Name: NSFPPreviewField
+  Availability: nonswift
+- Name: NSFPSizeField
+  Availability: nonswift
+- Name: NSFPSizeTitle
+  Availability: nonswift
+- Name: NSFPCurrentField
+  Availability: nonswift
+- Name: NSLayoutFormatDirectionLeadingToTrailing
+  SwiftName: directionLeadingToTrailing
+- Name: NSPasteboardReadingAsData
+  SwiftName: asData
+- Name: NSSpringLoadingDisabled
+  SwiftName: disabled
+- Name: NSCloudKitSharingServiceStandard
+  SwiftName: standard
+- Name: NSWindowStyleMaskBorderless
+  SwiftName: borderless
+Globals:
+- Name: NSAccessibilityPressAction
+  SwiftName: press
+- Name: NSAccessibilityIncrementAction
+  SwiftName: increment
+- Name: NSAccessibilityDecrementAction
+  SwiftName: decrement
+- Name: NSAccessibilityConfirmAction
+  SwiftName: confirm
+- Name: NSAccessibilityPickAction
+  SwiftName: pick
+- Name: NSAccessibilityCancelAction
+  SwiftName: cancel
+- Name: NSAccessibilityRaiseAction
+  SwiftName: raise
+- Name: NSAccessibilityShowMenuAction
+  SwiftName: showMenu
+- Name: NSAccessibilityDeleteAction
+  SwiftName: delete
+- Name: NSAccessibilityShowAlternateUIAction
+  SwiftName: showAlternateUI
+- Name: NSAccessibilityShowDefaultUIAction
+  SwiftName: showDefaultUI
 - Name: NSAccessibilityRoleAttribute
   SwiftName: role
 - Name: NSAccessibilityRoleDescriptionAttribute
@@ -7366,84 +6179,594 @@
   SwiftName: screenSizeForLayoutSize
 - Name: NSAccessibilityFontNameKey
   SwiftName: fontName
-- Name: NSAccessibilityFontFamilyKey
-  SwiftName: fontFamily
-- Name: NSAccessibilityVisibleNameKey
-  SwiftName: visibleName
-- Name: NSAccessibilityFontSizeKey
+- Name: NSAccessibilityFontFamilyKey
+  SwiftName: fontFamily
+- Name: NSAccessibilityVisibleNameKey
+  SwiftName: visibleName
+- Name: NSAccessibilityFontSizeKey
+  SwiftName: fontSize
+- Name: NSAccessibilityVerticalOrientationValue
+  SwiftName: vertical
+- Name: NSAccessibilityHorizontalOrientationValue
+  SwiftName: horizontal
+- Name: NSAccessibilityUnknownOrientationValue
+  SwiftName: unknown
+- Name: NSAccessibilityAscendingSortDirectionValue
+  SwiftName: ascending
+- Name: NSAccessibilityDescendingSortDirectionValue
+  SwiftName: descending
+- Name: NSAccessibilityUnknownSortDirectionValue
+  SwiftName: unknown
+- Name: NSAccessibilityLeftTabStopMarkerTypeValue
+  SwiftName: leftTabStop
+- Name: NSAccessibilityRightTabStopMarkerTypeValue
+  SwiftName: rightTabStop
+- Name: NSAccessibilityCenterTabStopMarkerTypeValue
+  SwiftName: centerTabStop
+- Name: NSAccessibilityDecimalTabStopMarkerTypeValue
+  SwiftName: decimalTabStop
+- Name: NSAccessibilityHeadIndentMarkerTypeValue
+  SwiftName: headIndent
+- Name: NSAccessibilityTailIndentMarkerTypeValue
+  SwiftName: tailIndent
+- Name: NSAccessibilityFirstLineIndentMarkerTypeValue
+  SwiftName: firstLineIndent
+- Name: NSAccessibilityUnknownMarkerTypeValue
+  SwiftName: unknown
+- Name: NSAccessibilityInchesUnitValue
+  SwiftName: inches
+- Name: NSAccessibilityCentimetersUnitValue
+  SwiftName: centimeters
+- Name: NSAccessibilityPointsUnitValue
+  SwiftName: points
+- Name: NSAccessibilityPicasUnitValue
+  SwiftName: picas
+- Name: NSAccessibilityUnknownUnitValue
+  SwiftName: unknown
+- Name: NSAccessibilityMainWindowChangedNotification
+  SwiftName: mainWindowChanged
+- Name: NSAccessibilityFocusedWindowChangedNotification
+  SwiftName: focusedWindowChanged
+- Name: NSAccessibilityFocusedUIElementChangedNotification
+  SwiftName: focusedUIElementChanged
+- Name: NSAccessibilityApplicationActivatedNotification
+  SwiftName: applicationActivated
+- Name: NSAccessibilityApplicationDeactivatedNotification
+  SwiftName: applicationDeactivated
+- Name: NSAccessibilityApplicationHiddenNotification
+  SwiftName: applicationHidden
+- Name: NSAccessibilityApplicationShownNotification
+  SwiftName: applicationShown
+- Name: NSAccessibilityWindowCreatedNotification
+  SwiftName: windowCreated
+- Name: NSAccessibilityWindowMovedNotification
+  SwiftName: windowMoved
+- Name: NSAccessibilityWindowResizedNotification
+  SwiftName: windowResized
+- Name: NSAccessibilityWindowMiniaturizedNotification
+  SwiftName: windowMiniaturized
+- Name: NSAccessibilityWindowDeminiaturizedNotification
+  SwiftName: windowDeminiaturized
+- Name: NSAccessibilityDrawerCreatedNotification
+  SwiftName: drawerCreated
+- Name: NSAccessibilitySheetCreatedNotification
+  SwiftName: sheetCreated
+- Name: NSAccessibilityUIElementDestroyedNotification
+  SwiftName: uiElementDestroyed
+- Name: NSAccessibilityValueChangedNotification
+  SwiftName: valueChanged
+- Name: NSAccessibilityTitleChangedNotification
+  SwiftName: titleChanged
+- Name: NSAccessibilityResizedNotification
+  SwiftName: resized
+- Name: NSAccessibilityMovedNotification
+  SwiftName: moved
+- Name: NSAccessibilityCreatedNotification
+  SwiftName: created
+- Name: NSAccessibilityLayoutChangedNotification
+  SwiftName: layoutChanged
+- Name: NSAccessibilityHelpTagCreatedNotification
+  SwiftName: helpTagCreated
+- Name: NSAccessibilitySelectedTextChangedNotification
+  SwiftName: selectedTextChanged
+- Name: NSAccessibilityRowCountChangedNotification
+  SwiftName: rowCountChanged
+- Name: NSAccessibilitySelectedChildrenChangedNotification
+  SwiftName: selectedChildrenChanged
+- Name: NSAccessibilitySelectedRowsChangedNotification
+  SwiftName: selectedRowsChanged
+- Name: NSAccessibilitySelectedColumnsChangedNotification
+  SwiftName: selectedColumnsChanged
+- Name: NSAccessibilityRowExpandedNotification
+  SwiftName: rowExpanded
+- Name: NSAccessibilityRowCollapsedNotification
+  SwiftName: rowCollapsed
+- Name: NSAccessibilitySelectedCellsChangedNotification
+  SwiftName: selectedCellsChanged
+- Name: NSAccessibilityUnitsChangedNotification
+  SwiftName: unitsChanged
+- Name: NSAccessibilitySelectedChildrenMovedNotification
+  SwiftName: selectedChildrenMoved
+- Name: NSAccessibilityAnnouncementRequestedNotification
+  SwiftName: announcementRequested
+- Name: NSAccessibilityUIElementsKey
+  SwiftName: uiElements
+- Name: NSAccessibilityPriorityKey
+  SwiftName: priority
+- Name: NSAccessibilityAnnouncementKey
+  SwiftName: announcement
+- Name: NSAccessibilityUnknownRole
+  SwiftName: unknown
+- Name: NSAccessibilityButtonRole
+  SwiftName: button
+- Name: NSAccessibilityRadioButtonRole
+  SwiftName: radioButton
+- Name: NSAccessibilityCheckBoxRole
+  SwiftName: checkBox
+- Name: NSAccessibilitySliderRole
+  SwiftName: slider
+- Name: NSAccessibilityTabGroupRole
+  SwiftName: tabGroup
+- Name: NSAccessibilityTextFieldRole
+  SwiftName: textField
+- Name: NSAccessibilityStaticTextRole
+  SwiftName: staticText
+- Name: NSAccessibilityTextAreaRole
+  SwiftName: textArea
+- Name: NSAccessibilityScrollAreaRole
+  SwiftName: scrollArea
+- Name: NSAccessibilityPopUpButtonRole
+  SwiftName: popUpButton
+- Name: NSAccessibilityMenuButtonRole
+  SwiftName: menuButton
+- Name: NSAccessibilityTableRole
+  SwiftName: table
+- Name: NSAccessibilityApplicationRole
+  SwiftName: application
+- Name: NSAccessibilityGroupRole
+  SwiftName: group
+- Name: NSAccessibilityRadioGroupRole
+  SwiftName: radioGroup
+- Name: NSAccessibilityListRole
+  SwiftName: list
+- Name: NSAccessibilityScrollBarRole
+  SwiftName: scrollBar
+- Name: NSAccessibilityValueIndicatorRole
+  SwiftName: valueIndicator
+- Name: NSAccessibilityImageRole
+  SwiftName: image
+- Name: NSAccessibilityMenuBarRole
+  SwiftName: menuBar
+- Name: NSAccessibilityMenuBarItemRole
+  SwiftName: menuBarItem
+- Name: NSAccessibilityMenuRole
+  SwiftName: menu
+- Name: NSAccessibilityMenuItemRole
+  SwiftName: menuItem
+- Name: NSAccessibilityColumnRole
+  SwiftName: column
+- Name: NSAccessibilityRowRole
+  SwiftName: row
+- Name: NSAccessibilityToolbarRole
+  SwiftName: toolbar
+- Name: NSAccessibilityBusyIndicatorRole
+  SwiftName: busyIndicator
+- Name: NSAccessibilityProgressIndicatorRole
+  SwiftName: progressIndicator
+- Name: NSAccessibilityWindowRole
+  SwiftName: window
+- Name: NSAccessibilityDrawerRole
+  SwiftName: drawer
+- Name: NSAccessibilitySystemWideRole
+  SwiftName: systemWide
+- Name: NSAccessibilityOutlineRole
+  SwiftName: outline
+- Name: NSAccessibilityIncrementorRole
+  SwiftName: incrementor
+- Name: NSAccessibilityBrowserRole
+  SwiftName: browser
+- Name: NSAccessibilityComboBoxRole
+  SwiftName: comboBox
+- Name: NSAccessibilitySplitGroupRole
+  SwiftName: splitGroup
+- Name: NSAccessibilitySplitterRole
+  SwiftName: splitter
+- Name: NSAccessibilityColorWellRole
+  SwiftName: colorWell
+- Name: NSAccessibilityGrowAreaRole
+  SwiftName: growArea
+- Name: NSAccessibilitySheetRole
+  SwiftName: sheet
+- Name: NSAccessibilityHelpTagRole
+  SwiftName: helpTag
+- Name: NSAccessibilityMatteRole
+  SwiftName: matte
+- Name: NSAccessibilityRulerRole
+  SwiftName: ruler
+- Name: NSAccessibilityRulerMarkerRole
+  SwiftName: rulerMarker
+- Name: NSAccessibilityLinkRole
+  SwiftName: link
+- Name: NSAccessibilityDisclosureTriangleRole
+  SwiftName: disclosureTriangle
+- Name: NSAccessibilityGridRole
+  SwiftName: grid
+- Name: NSAccessibilityRelevanceIndicatorRole
+  SwiftName: relevanceIndicator
+- Name: NSAccessibilityLevelIndicatorRole
+  SwiftName: levelIndicator
+- Name: NSAccessibilityCellRole
+  SwiftName: cell
+- Name: NSAccessibilityPopoverRole
+  SwiftName: popover
+- Name: NSAccessibilityLayoutAreaRole
+  SwiftName: layoutArea
+- Name: NSAccessibilityLayoutItemRole
+  SwiftName: layoutItem
+- Name: NSAccessibilityHandleRole
+  SwiftName: handle
+- Name: NSAccessibilityUnknownSubrole
+  SwiftName: unknown
+- Name: NSAccessibilityCloseButtonSubrole
+  SwiftName: closeButton
+- Name: NSAccessibilityZoomButtonSubrole
+  SwiftName: zoomButton
+- Name: NSAccessibilityMinimizeButtonSubrole
+  SwiftName: minimizeButton
+- Name: NSAccessibilityToolbarButtonSubrole
+  SwiftName: toolbarButton
+- Name: NSAccessibilityTableRowSubrole
+  SwiftName: tableRow
+- Name: NSAccessibilityOutlineRowSubrole
+  SwiftName: outlineRow
+- Name: NSAccessibilitySecureTextFieldSubrole
+  SwiftName: secureTextField
+- Name: NSAccessibilityStandardWindowSubrole
+  SwiftName: standardWindow
+- Name: NSAccessibilityDialogSubrole
+  SwiftName: dialog
+- Name: NSAccessibilitySystemDialogSubrole
+  SwiftName: systemDialog
+- Name: NSAccessibilityFloatingWindowSubrole
+  SwiftName: floatingWindow
+- Name: NSAccessibilitySystemFloatingWindowSubrole
+  SwiftName: systemFloatingWindow
+- Name: NSAccessibilityIncrementArrowSubrole
+  SwiftName: incrementArrow
+- Name: NSAccessibilityDecrementArrowSubrole
+  SwiftName: decrementArrow
+- Name: NSAccessibilityIncrementPageSubrole
+  SwiftName: incrementPage
+- Name: NSAccessibilityDecrementPageSubrole
+  SwiftName: decrementPage
+- Name: NSAccessibilitySearchFieldSubrole
+  SwiftName: searchField
+- Name: NSAccessibilityTextAttachmentSubrole
+  SwiftName: textAttachment
+- Name: NSAccessibilityTextLinkSubrole
+  SwiftName: textLink
+- Name: NSAccessibilityTimelineSubrole
+  SwiftName: timeline
+- Name: NSAccessibilitySortButtonSubrole
+  SwiftName: sortButton
+- Name: NSAccessibilityRatingIndicatorSubrole
+  SwiftName: ratingIndicator
+- Name: NSAccessibilityContentListSubrole
+  SwiftName: contentList
+- Name: NSAccessibilityDefinitionListSubrole
+  SwiftName: definitionList
+- Name: NSAccessibilityFullScreenButtonSubrole
+  SwiftName: fullScreenButton
+- Name: NSAccessibilityToggleSubrole
+  SwiftName: toggle
+- Name: NSAccessibilitySwitchSubrole
+  SwiftName: switch
+- Name: NSAccessibilityDescriptionListSubrole
+  SwiftName: descriptionList
+- Name: NSObservedObjectKey
+  SwiftName: observedObject
+- Name: NSObservedKeyPathKey
+  SwiftName: observedKeyPath
+- Name: NSOptionsKey
+  SwiftName: options
+- Name: NSAlignmentBinding
+  SwiftName: alignment
+- Name: NSAlternateImageBinding
+  SwiftName: alternateImage
+- Name: NSAlternateTitleBinding
+  SwiftName: alternateTitle
+- Name: NSAnimateBinding
+  SwiftName: animate
+- Name: NSAnimationDelayBinding
+  SwiftName: animationDelay
+- Name: NSArgumentBinding
+  SwiftName: argument
+- Name: NSAttributedStringBinding
+  SwiftName: attributedString
+- Name: NSContentArrayBinding
+  SwiftName: contentArray
+- Name: NSContentArrayForMultipleSelectionBinding
+  SwiftName: contentArrayForMultipleSelection
+- Name: NSContentBinding
+  SwiftName: content
+- Name: NSContentDictionaryBinding
+  SwiftName: contentDictionary
+- Name: NSContentHeightBinding
+  SwiftName: contentHeight
+- Name: NSContentObjectBinding
+  SwiftName: contentObject
+- Name: NSContentObjectsBinding
+  SwiftName: contentObjects
+- Name: NSContentSetBinding
+  SwiftName: contentSet
+- Name: NSContentValuesBinding
+  SwiftName: contentValues
+- Name: NSContentWidthBinding
+  SwiftName: contentWidth
+- Name: NSCriticalValueBinding
+  SwiftName: criticalValue
+- Name: NSDataBinding
+  SwiftName: data
+- Name: NSDisplayPatternTitleBinding
+  SwiftName: displayPatternTitle
+- Name: NSDisplayPatternValueBinding
+  SwiftName: displayPatternValue
+- Name: NSDocumentEditedBinding
+  SwiftName: documentEdited
+- Name: NSDoubleClickArgumentBinding
+  SwiftName: doubleClickArgument
+- Name: NSDoubleClickTargetBinding
+  SwiftName: doubleClickTarget
+- Name: NSEditableBinding
+  SwiftName: editable
+- Name: NSEnabledBinding
+  SwiftName: enabled
+- Name: NSExcludedKeysBinding
+  SwiftName: excludedKeys
+- Name: NSFilterPredicateBinding
+  SwiftName: filterPredicate
+- Name: NSFontBinding
+  SwiftName: font
+- Name: NSFontBoldBinding
+  SwiftName: fontBold
+- Name: NSFontFamilyNameBinding
+  SwiftName: fontFamilyName
+- Name: NSFontItalicBinding
+  SwiftName: fontItalic
+- Name: NSFontNameBinding
+  SwiftName: fontName
+- Name: NSFontSizeBinding
   SwiftName: fontSize
-- Name: NSAccessibilityVerticalOrientationValue
-  SwiftName: vertical
-- Name: NSAccessibilityHorizontalOrientationValue
-  SwiftName: horizontal
-- Name: NSAccessibilityUnknownOrientationValue
-  SwiftName: unknown
-- Name: NSAccessibilityAscendingSortDirectionValue
-  SwiftName: ascending
-- Name: NSAccessibilityDescendingSortDirectionValue
-  SwiftName: descending
-- Name: NSAccessibilityUnknownSortDirectionValue
-  SwiftName: unknown
-- Name: NSAccessibilityLeftTabStopMarkerTypeValue
-  SwiftName: leftTabStop
-- Name: NSAccessibilityRightTabStopMarkerTypeValue
-  SwiftName: rightTabStop
-- Name: NSAccessibilityCenterTabStopMarkerTypeValue
-  SwiftName: centerTabStop
-- Name: NSAccessibilityDecimalTabStopMarkerTypeValue
-  SwiftName: decimalTabStop
-- Name: NSAccessibilityHeadIndentMarkerTypeValue
-  SwiftName: headIndent
-- Name: NSAccessibilityTailIndentMarkerTypeValue
-  SwiftName: tailIndent
-- Name: NSAccessibilityFirstLineIndentMarkerTypeValue
-  SwiftName: firstLineIndent
-- Name: NSAccessibilityUnknownMarkerTypeValue
-  SwiftName: unknown
-- Name: NSAccessibilityInchesUnitValue
-  SwiftName: inches
-- Name: NSAccessibilityCentimetersUnitValue
-  SwiftName: centimeters
-- Name: NSAccessibilityPointsUnitValue
-  SwiftName: points
-- Name: NSAccessibilityPicasUnitValue
-  SwiftName: picas
-- Name: NSAccessibilityUnknownUnitValue
-  SwiftName: unknown
-- Name: NSPrintPhotoJobStyleHint
-  SwiftName: photo
-- Name: NSPrintAllPresetsJobStyleHint
-  SwiftName: allPresets
-- Name: NSPrintNoPresetsJobStyleHint
-  SwiftName: noPresets
-- Name: NSPrintPanelAccessorySummaryItemNameKey
-  SwiftName: itemName
-- Name: NSPrintPanelAccessorySummaryItemDescriptionKey
-  SwiftName: itemDescription
+- Name: NSHeaderTitleBinding
+  SwiftName: headerTitle
+- Name: NSHiddenBinding
+  SwiftName: hidden
+- Name: NSImageBinding
+  SwiftName: image
+- Name: NSIncludedKeysBinding
+  SwiftName: includedKeys
+- Name: NSInitialKeyBinding
+  SwiftName: initialKey
+- Name: NSInitialValueBinding
+  SwiftName: initialValue
+- Name: NSIsIndeterminateBinding
+  SwiftName: isIndeterminate
+- Name: NSLabelBinding
+  SwiftName: label
+- Name: NSLocalizedKeyDictionaryBinding
+  SwiftName: localizedKeyDictionary
+- Name: NSManagedObjectContextBinding
+  SwiftName: managedObjectContext
+- Name: NSMaximumRecentsBinding
+  SwiftName: maximumRecents
+- Name: NSMaxValueBinding
+  SwiftName: maxValue
+- Name: NSMaxWidthBinding
+  SwiftName: maxWidth
+- Name: NSMinValueBinding
+  SwiftName: minValue
+- Name: NSMinWidthBinding
+  SwiftName: minWidth
+- Name: NSMixedStateImageBinding
+  SwiftName: mixedStateImage
+- Name: NSOffStateImageBinding
+  SwiftName: offStateImage
+- Name: NSOnStateImageBinding
+  SwiftName: onStateImage
+- Name: NSPositioningRectBinding
+  SwiftName: positioningRect
+- Name: NSPredicateBinding
+  SwiftName: predicate
+- Name: NSRecentSearchesBinding
+  SwiftName: recentSearches
+- Name: NSRepresentedFilenameBinding
+  SwiftName: representedFilename
+- Name: NSRowHeightBinding
+  SwiftName: rowHeight
+- Name: NSSelectedIdentifierBinding
+  SwiftName: selectedIdentifier
+- Name: NSSelectedIndexBinding
+  SwiftName: selectedIndex
+- Name: NSSelectedLabelBinding
+  SwiftName: selectedLabel
+- Name: NSSelectedObjectBinding
+  SwiftName: selectedObject
+- Name: NSSelectedObjectsBinding
+  SwiftName: selectedObjects
+- Name: NSSelectedTagBinding
+  SwiftName: selectedTag
+- Name: NSSelectedValueBinding
+  SwiftName: selectedValue
+- Name: NSSelectedValuesBinding
+  SwiftName: selectedValues
+- Name: NSSelectionIndexesBinding
+  SwiftName: selectionIndexes
+- Name: NSSelectionIndexPathsBinding
+  SwiftName: selectionIndexPaths
+- Name: NSSortDescriptorsBinding
+  SwiftName: sortDescriptors
+- Name: NSTargetBinding
+  SwiftName: target
+- Name: NSTextColorBinding
+  SwiftName: textColor
+- Name: NSTitleBinding
+  SwiftName: title
+- Name: NSToolTipBinding
+  SwiftName: toolTip
+- Name: NSTransparentBinding
+  SwiftName: transparent
+- Name: NSValueBinding
+  SwiftName: value
+- Name: NSValuePathBinding
+  SwiftName: valuePath
+- Name: NSValueURLBinding
+  SwiftName: valueURL
+- Name: NSVisibleBinding
+  SwiftName: visible
+- Name: NSWarningValueBinding
+  SwiftName: warningValue
+- Name: NSWidthBinding
+  SwiftName: width
+- Name: NSAllowsEditingMultipleValuesSelectionBindingOption
+  SwiftName: allowsEditingMultipleValuesSelection
+- Name: NSAllowsNullArgumentBindingOption
+  SwiftName: allowsNullArgument
+- Name: NSAlwaysPresentsApplicationModalAlertsBindingOption
+  SwiftName: alwaysPresentsApplicationModalAlerts
+- Name: NSConditionallySetsEditableBindingOption
+  SwiftName: conditionallySetsEditable
+- Name: NSConditionallySetsEnabledBindingOption
+  SwiftName: conditionallySetsEnabled
+- Name: NSConditionallySetsHiddenBindingOption
+  SwiftName: conditionallySetsHidden
+- Name: NSContinuouslyUpdatesValueBindingOption
+  SwiftName: continuouslyUpdatesValue
+- Name: NSCreatesSortDescriptorBindingOption
+  SwiftName: createsSortDescriptor
+- Name: NSDeletesObjectsOnRemoveBindingsOption
+  SwiftName: deletesObjectsOnRemove
+- Name: NSDisplayNameBindingOption
+  SwiftName: displayName
+- Name: NSDisplayPatternBindingOption
+  SwiftName: displayPattern
+- Name: NSContentPlacementTagBindingOption
+  SwiftName: contentPlacementTag
+- Name: NSHandlesContentAsCompoundValueBindingOption
+  SwiftName: handlesContentAsCompoundValue
+- Name: NSInsertsNullPlaceholderBindingOption
+  SwiftName: insertsNullPlaceholder
+- Name: NSInvokesSeparatelyWithArrayObjectsBindingOption
+  SwiftName: invokesSeparatelyWithArrayObjects
+- Name: NSMultipleValuesPlaceholderBindingOption
+  SwiftName: multipleValuesPlaceholder
+- Name: NSNoSelectionPlaceholderBindingOption
+  SwiftName: noSelectionPlaceholder
+- Name: NSNotApplicablePlaceholderBindingOption
+  SwiftName: notApplicablePlaceholder
+- Name: NSNullPlaceholderBindingOption
+  SwiftName: nullPlaceholder
+- Name: NSRaisesForNotApplicableKeysBindingOption
+  SwiftName: raisesForNotApplicableKeys
+- Name: NSPredicateFormatBindingOption
+  SwiftName: predicateFormat
+- Name: NSSelectorNameBindingOption
+  SwiftName: selectorName
+- Name: NSSelectsAllWhenSettingContentBindingOption
+  SwiftName: selectsAllWhenSettingContent
+- Name: NSValidatesImmediatelyBindingOption
+  SwiftName: validatesImmediately
+- Name: NSValueTransformerNameBindingOption
+  SwiftName: valueTransformerName
+- Name: NSValueTransformerBindingOption
+  SwiftName: valueTransformer
+- Name: NSImageCompressionMethod
+  SwiftName: compressionMethod
+- Name: NSImageCompressionFactor
+  SwiftName: compressionFactor
+- Name: NSImageDitherTransparency
+  SwiftName: ditherTransparency
+- Name: NSImageRGBColorTable
+  SwiftName: rgbColorTable
+- Name: NSImageInterlaced
+  SwiftName: interlaced
+- Name: NSImageColorSyncProfileData
+  SwiftName: colorSyncProfileData
+- Name: NSImageFrameCount
+  SwiftName: frameCount
+- Name: NSImageCurrentFrame
+  SwiftName: currentFrame
+- Name: NSImageCurrentFrameDuration
+  SwiftName: currentFrameDuration
+- Name: NSImageLoopCount
+  SwiftName: loopCount
+- Name: NSImageGamma
+  SwiftName: gamma
+- Name: NSImageProgressive
+  SwiftName: progressive
+- Name: NSImageEXIFData
+  SwiftName: exifData
+- Name: NSImageFallbackBackgroundColor
+  SwiftName: fallbackBackgroundColor
 - Name: NSCollectionElementKindSectionHeader
   SwiftName: sectionHeader
 - Name: NSCollectionElementKindSectionFooter
   SwiftName: sectionFooter
 - Name: NSCollectionElementKindInterItemGapIndicator
   SwiftName: interItemGapIndicator
-- Name: NSToolbarSeparatorItemIdentifier
-  SwiftName: separator
-- Name: NSToolbarSpaceItemIdentifier
-  SwiftName: space
-- Name: NSToolbarFlexibleSpaceItemIdentifier
-  SwiftName: flexibleSpace
-- Name: NSToolbarShowColorsItemIdentifier
-  SwiftName: showColors
-- Name: NSToolbarShowFontsItemIdentifier
-  SwiftName: showFonts
-- Name: NSToolbarCustomizeToolbarItemIdentifier
-  SwiftName: customizeToolbar
-- Name: NSToolbarPrintItemIdentifier
-  SwiftName: print
-- Name: NSToolbarToggleSidebarItemIdentifier
-  SwiftName: toggleSidebar
-- Name: NSToolbarCloudSharingItemIdentifier
-  SwiftName: cloudSharing
+- Name: NSCalibratedWhiteColorSpace
+  SwiftName: calibratedWhite
+- Name: NSCalibratedRGBColorSpace
+  SwiftName: calibratedRGB
+- Name: NSDeviceWhiteColorSpace
+  SwiftName: deviceWhite
+- Name: NSDeviceRGBColorSpace
+  SwiftName: deviceRGB
+- Name: NSDeviceCMYKColorSpace
+  SwiftName: deviceCMYK
+- Name: NSNamedColorSpace
+  SwiftName: named
+- Name: NSPatternColorSpace
+  SwiftName: pattern
+- Name: NSCustomColorSpace
+  SwiftName: custom
+- Name: NSCalibratedBlackColorSpace
+  SwiftName: calibratedBlack
+- Name: NSDeviceBlackColorSpace
+  SwiftName: deviceBlack
+- Name: NSDraggingImageComponentIconKey
+  SwiftName: icon
+- Name: NSDraggingImageComponentLabelKey
+  SwiftName: label
+- Name: NSGraphicsContextDestinationAttributeName
+  SwiftName: destination
+- Name: NSGraphicsContextRepresentationFormatAttributeName
+  SwiftName: representationFormat
+- Name: NSGraphicsContextPSFormat
+  SwiftName: postScript
+- Name: NSGraphicsContextPDFFormat
+  SwiftName: pdf
+- Name: NSPasteboardURLReadingFileURLsOnlyKey
+  SwiftName: urlReadingFileURLsOnly
+- Name: NSPasteboardURLReadingContentsConformToTypesKey
+  SwiftName: urlReadingContentsConformToTypes
+- Name: NSPrintSpoolJob
+  SwiftName: spool
+- Name: NSPrintPreviewJob
+  SwiftName: preview
+- Name: NSPrintSaveJob
+  SwiftName: save
+- Name: NSPrintCancelJob
+  SwiftName: cancel
+- Name: NSPrintPanelAccessorySummaryItemNameKey
+  SwiftName: itemName
+- Name: NSPrintPanelAccessorySummaryItemDescriptionKey
+  SwiftName: itemDescription
+- Name: NSPrintPhotoJobStyleHint
+  SwiftName: photo
+- Name: NSPrintAllPresetsJobStyleHint
+  SwiftName: allPresets
+- Name: NSPrintNoPresetsJobStyleHint
+  SwiftName: noPresets
 - Name: NSSpeechStatusProperty
   SwiftName: status
 - Name: NSSpeechErrorsProperty
@@ -7476,18 +6799,316 @@
   SwiftName: reset
 - Name: NSSpeechOutputToFileURLProperty
   SwiftName: outputToFileURL
-- Name: NSAccessibilityUIElementsKey
-  SwiftName: uiElements
-- Name: NSAccessibilityPriorityKey
-  SwiftName: priority
-- Name: NSAccessibilityAnnouncementKey
-  SwiftName: announcement
+- Name: NSTextCheckingOrthographyKey
+  SwiftName: orthography
+- Name: NSTextCheckingQuotesKey
+  SwiftName: quotes
+- Name: NSTextCheckingReplacementsKey
+  SwiftName: replacements
+- Name: NSTextCheckingReferenceDateKey
+  SwiftName: referenceDate
+- Name: NSTextCheckingReferenceTimeZoneKey
+  SwiftName: referenceTimeZone
+- Name: NSTextCheckingDocumentURLKey
+  SwiftName: documentURL
+- Name: NSTextCheckingDocumentTitleKey
+  SwiftName: documentTitle
+- Name: NSTextCheckingDocumentAuthorKey
+  SwiftName: documentAuthor
+- Name: NSTextCheckingRegularExpressionsKey
+  SwiftName: regularExpressions
+- Name: NSTextCheckingSelectedRangeKey
+  SwiftName: selectedRange
+- Name: NSToolbarSeparatorItemIdentifier
+  SwiftName: separator
+- Name: NSToolbarSpaceItemIdentifier
+  SwiftName: space
+- Name: NSToolbarFlexibleSpaceItemIdentifier
+  SwiftName: flexibleSpace
+- Name: NSToolbarShowColorsItemIdentifier
+  SwiftName: showColors
+- Name: NSToolbarShowFontsItemIdentifier
+  SwiftName: showFonts
+- Name: NSToolbarCustomizeToolbarItemIdentifier
+  SwiftName: customizeToolbar
+- Name: NSToolbarPrintItemIdentifier
+  SwiftName: print
+- Name: NSToolbarToggleSidebarItemIdentifier
+  SwiftName: toggleSidebar
+- Name: NSToolbarCloudSharingItemIdentifier
+  SwiftName: cloudSharing
+- Name: NSTableViewRowViewKey
+  SwiftName: NSTableView.rowViewIdentifier
+- Name: NSOutlineViewDisclosureButtonKey
+  SwiftName: NSOutlineView.disclosureButtonIdentifier
+- Name: NSOutlineViewShowHideButtonKey
+  SwiftName: NSOutlineView.showHideButtonIdentifier
+- Name: NSViewAnimationTargetKey
+  SwiftName: target
+- Name: NSViewAnimationStartFrameKey
+  SwiftName: startFrame
+- Name: NSViewAnimationEndFrameKey
+  SwiftName: endFrame
+- Name: NSViewAnimationEffectKey
+  SwiftName: effect
+- Name: NSViewAnimationFadeInEffect
+  SwiftName: fadeIn
+- Name: NSViewAnimationFadeOutEffect
+  SwiftName: fadeOut
+- Name: NSDefinitionPresentationTypeKey
+  SwiftName: presentationType
 - Name: NSWorkspaceDesktopImageScalingKey
   SwiftName: imageScaling
 - Name: NSWorkspaceDesktopImageAllowClippingKey
   SwiftName: allowClipping
 - Name: NSWorkspaceDesktopImageFillColorKey
   SwiftName: fillColor
+- Name: NSProgressIndicatorBarStyle
+  Availability: nonswift
+  AvailabilityMsg: "Use '.bar' instead"
+- Name: NSProgressIndicatorSpinningStyle
+  Availability: nonswift
+  AvailabilityMsg: "Use '.spinning' instead"
+- Name: NSFontAttributeName
+  SwiftName: font
+- Name: NSParagraphStyleAttributeName
+  SwiftName: paragraphStyle
+- Name: NSForegroundColorAttributeName
+  SwiftName: foregroundColor
+- Name: NSBackgroundColorAttributeName
+  SwiftName: backgroundColor
+- Name: NSLigatureAttributeName
+  SwiftName: ligature
+- Name: NSKernAttributeName
+  SwiftName: kern
+- Name: NSStrikethroughStyleAttributeName
+  SwiftName: strikethroughStyle
+- Name: NSUnderlineStyleAttributeName
+  SwiftName: underlineStyle
+- Name: NSStrokeColorAttributeName
+  SwiftName: strokeColor
+- Name: NSStrokeWidthAttributeName
+  SwiftName: strokeWidth
+- Name: NSShadowAttributeName
+  SwiftName: shadow
+- Name: NSTextEffectAttributeName
+  SwiftName: textEffect
+- Name: NSAttachmentAttributeName
+  SwiftName: attachment
+- Name: NSLinkAttributeName
+  SwiftName: link
+- Name: NSBaselineOffsetAttributeName
+  SwiftName: baselineOffset
+- Name: NSUnderlineColorAttributeName
+  SwiftName: underlineColor
+- Name: NSStrikethroughColorAttributeName
+  SwiftName: strikethroughColor
+- Name: NSObliquenessAttributeName
+  SwiftName: obliqueness
+- Name: NSExpansionAttributeName
+  SwiftName: expansion
+- Name: NSWritingDirectionAttributeName
+  SwiftName: writingDirection
+- Name: NSVerticalGlyphFormAttributeName
+  SwiftName: verticalGlyphForm
+- Name: NSPlainTextDocumentType
+  SwiftName: plain
+- Name: NSRTFTextDocumentType
+  SwiftName: rtf
+- Name: NSRTFDTextDocumentType
+  SwiftName: rtfd
+- Name: NSHTMLTextDocumentType
+  SwiftName: html
+- Name: NSDocumentTypeDocumentAttribute
+  SwiftName: documentType
+- Name: NSCharacterEncodingDocumentAttribute
+  SwiftName: characterEncoding
+- Name: NSDefaultAttributesDocumentAttribute
+  SwiftName: defaultAttributes
+- Name: NSPaperSizeDocumentAttribute
+  SwiftName: paperSize
+- Name: NSViewSizeDocumentAttribute
+  SwiftName: viewSize
+- Name: NSViewZoomDocumentAttribute
+  SwiftName: viewZoom
+- Name: NSViewModeDocumentAttribute
+  SwiftName: viewMode
+- Name: NSReadOnlyDocumentAttribute
+  SwiftName: readOnly
+- Name: NSBackgroundColorDocumentAttribute
+  SwiftName: backgroundColor
+- Name: NSHyphenationFactorDocumentAttribute
+  SwiftName: hyphenationFactor
+- Name: NSDefaultTabIntervalDocumentAttribute
+  SwiftName: defaultTabInterval
+- Name: NSTextLayoutSectionsAttribute
+  SwiftName: textLayoutSections
+- Name: NSTabColumnTerminatorsAttributeName
+  SwiftName: columnTerminators
+- Name: NSTextEffectLetterpressStyle
+  SwiftName: letterpressStyle
+- Name: NSCursorAttributeName
+  SwiftName: cursor
+- Name: NSToolTipAttributeName
+  SwiftName: toolTip
+- Name: NSMarkedClauseSegmentAttributeName
+  SwiftName: markedClauseSegment
+- Name: NSTextAlternativesAttributeName
+  SwiftName: textAlternatives
+- Name: NSSpellingStateAttributeName
+  SwiftName: spellingState
+- Name: NSSuperscriptAttributeName
+  SwiftName: superscript
+- Name: NSGlyphInfoAttributeName
+  SwiftName: glyphInfo
+- Name: NSMacSimpleTextDocumentType
+  SwiftName: macSimpleText
+- Name: NSDocFormatTextDocumentType
+  SwiftName: docFormat
+- Name: NSWordMLTextDocumentType
+  SwiftName: wordML
+- Name: NSWebArchiveTextDocumentType
+  SwiftName: webArchive
+- Name: NSOfficeOpenXMLTextDocumentType
+  SwiftName: officeOpenXML
+- Name: NSOpenDocumentTextDocumentType
+  SwiftName: openDocument
+- Name: NSConvertedDocumentAttribute
+  SwiftName: converted
+- Name: NSCocoaVersionDocumentAttribute
+  SwiftName: cocoaVersion
+- Name: NSFileTypeDocumentAttribute
+  SwiftName: fileType
+- Name: NSTitleDocumentAttribute
+  SwiftName: title
+- Name: NSCompanyDocumentAttribute
+  SwiftName: company
+- Name: NSCopyrightDocumentAttribute
+  SwiftName: copyright
+- Name: NSSubjectDocumentAttribute
+  SwiftName: subject
+- Name: NSAuthorDocumentAttribute
+  SwiftName: author
+- Name: NSKeywordsDocumentAttribute
+  SwiftName: keywords
+- Name: NSCommentDocumentAttribute
+  SwiftName: comment
+- Name: NSEditorDocumentAttribute
+  SwiftName: editor
+- Name: NSCreationTimeDocumentAttribute
+  SwiftName: creationTime
+- Name: NSModificationTimeDocumentAttribute
+  SwiftName: modificationTime
+- Name: NSManagerDocumentAttribute
+  SwiftName: manager
+- Name: NSCategoryDocumentAttribute
+  SwiftName: category
+- Name: NSLeftMarginDocumentAttribute
+  SwiftName: leftMargin
+- Name: NSRightMarginDocumentAttribute
+  SwiftName: rightMargin
+- Name: NSTopMarginDocumentAttribute
+  SwiftName: topMargin
+- Name: NSBottomMarginDocumentAttribute
+  SwiftName: bottomMargin
+- Name: NSExcludedElementsDocumentAttribute
+  SwiftName: excludedElements
+- Name: NSTextEncodingNameDocumentAttribute
+  SwiftName: textEncodingName
+- Name: NSPrefixSpacesDocumentAttribute
+  SwiftName: prefixSpaces
+- Name: NSDocumentTypeDocumentOption
+  SwiftName: documentType
+- Name: NSDefaultAttributesDocumentOption
+  SwiftName: defaultAttributes
+- Name: NSCharacterEncodingDocumentOption
+  SwiftName: characterEncoding
+- Name: NSTextEncodingNameDocumentOption
+  SwiftName: textEncodingName
+- Name: NSBaseURLDocumentOption
+  SwiftName: baseURL
+- Name: NSTimeoutDocumentOption
+  SwiftName: timeout
+- Name: NSWebPreferencesDocumentOption
+  SwiftName: webPreferences
+- Name: NSWebResourceLoadDelegateDocumentOption
+  SwiftName: webResourceLoadDelegate
+- Name: NSTextSizeMultiplierDocumentOption
+  SwiftName: textSizeMultiplier
+- Name: NSFileTypeDocumentOption
+  SwiftName: fileType
+- Name: NSViewNoInstrinsicMetric
+  Availability: nonswift
+  AvailabilityMsg: "Use 'NSViewNoIntrinsicMetric' instead"
+- Name: NSPasteboardTypePDF
+  SwiftName: pdf
+- Name: NSPasteboardTypeTIFF
+  SwiftName: tiff
+- Name: NSPasteboardTypePNG
+  SwiftName: png
+- Name: NSPasteboardTypeRTF
+  SwiftName: rtf
+- Name: NSPasteboardTypeRTFD
+  SwiftName: rtfd
+- Name: NSPasteboardTypeHTML
+  SwiftName: html
+- Name: NSStringPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.string'"
+- Name: NSFilenamesPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'NSPasteboard.writeObjects(_:)' with file URLs"
+- Name: NSTIFFPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.tiff'"
+- Name: NSRTFPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.rtf'"
+- Name: NSTabularTextPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.tabularText'"
+- Name: NSFontPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.font'"
+- Name: NSRulerPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.ruler'"
+- Name: NSColorPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.color'"
+- Name: NSRTFDPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.rtfd'"
+- Name: NSHTMLPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.html'"
+- Name: NSURLPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'NSPasteboard.writeObjects(_:)' with the URL"
+- Name: NSPDFPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.pdf'"
+- Name: NSMultipleTextSelectionPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.multipleTextSelection'"
+- Name: NSFileContentsPboardType
+  SwiftName: fileContents
+- Name: NSPostScriptPboardType
+  SwiftName: postScript
+- Name: NSVCardPboardType
+  SwiftName: vCard
+- Name: NSInkTextPboardType
+  SwiftName: inkText
+- Name: NSFilesPromisePboardType
+  SwiftName: filePromise
+- Name: NSPasteboardTypeFindPanelSearchOptions
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.textFinderOptions'"
+- Name: NSSoundPboardType
+  Availability: nonswift
+  AvailabilityMsg: "use 'PasteboardType.sound'"
+- Name: NSFindPanelSearchOptionsPboardType
+  SwiftName: findPanelSearchOptions
 - Name: NSFontCollectionActionKey
   SwiftName: action
 - Name: NSFontCollectionNameKey
@@ -7566,6 +7187,538 @@
   SwiftName: heavy
 - Name: NSFontWeightBlack
   SwiftName: black
+- Name: NSAppKitVersionNumber
+  SwiftName: current
+- Name: NSAppKitVersionNumber10_0
+  SwiftName: macOS10_0
+- Name: NSAppKitVersionNumber10_1
+  SwiftName: macOS10_1
+- Name: NSAppKitVersionNumber10_2
+  SwiftName: macOS10_2
+- Name: NSAppKitVersionNumber10_2_3
+  SwiftName: macOS10_2_3
+- Name: NSAppKitVersionNumber10_3
+  SwiftName: macOS10_3
+- Name: NSAppKitVersionNumber10_3_2
+  SwiftName: macOS10_3_2
+- Name: NSAppKitVersionNumber10_3_3
+  SwiftName: macOS10_3_3
+- Name: NSAppKitVersionNumber10_3_5
+  SwiftName: macOS10_3_5
+- Name: NSAppKitVersionNumber10_3_7
+  SwiftName: macOS10_3_7
+- Name: NSAppKitVersionNumber10_3_9
+  SwiftName: macOS10_3_9
+- Name: NSAppKitVersionNumber10_4
+  SwiftName: macOS10_4
+- Name: NSAppKitVersionNumber10_4_1
+  SwiftName: macOS10_4_1
+- Name: NSAppKitVersionNumber10_4_3
+  SwiftName: macOS10_4_3
+- Name: NSAppKitVersionNumber10_4_4
+  SwiftName: macOS10_4_4
+- Name: NSAppKitVersionNumber10_4_7
+  SwiftName: macOS10_4_7
+- Name: NSAppKitVersionNumber10_5
+  SwiftName: macOS10_5
+- Name: NSAppKitVersionNumber10_5_2
+  SwiftName: macOS10_5_2
+- Name: NSAppKitVersionNumber10_5_3
+  SwiftName: macOS10_5_3
+- Name: NSAppKitVersionNumber10_6
+  SwiftName: macOS10_6
+- Name: NSAppKitVersionNumber10_7
+  SwiftName: macOS10_7
+- Name: NSAppKitVersionNumber10_7_2
+  SwiftName: macOS10_7_2
+- Name: NSAppKitVersionNumber10_7_3
+  SwiftName: macOS10_7_3
+- Name: NSAppKitVersionNumber10_7_4
+  SwiftName: macOS10_7_4
+- Name: NSAppKitVersionNumber10_8
+  SwiftName: macOS10_8
+- Name: NSAppKitVersionNumber10_9
+  SwiftName: macOS10_9
+- Name: NSAppKitVersionNumber10_10
+  SwiftName: macOS10_10
+- Name: NSAppKitVersionNumber10_10_2
+  SwiftName: macOS10_10_2
+- Name: NSAppKitVersionNumber10_10_3
+  SwiftName: macOS10_10_3
+- Name: NSAppKitVersionNumber10_10_4
+  SwiftName: macOS10_10_4
+- Name: NSAppKitVersionNumber10_10_5
+  SwiftName: macOS10_10_5
+- Name: NSAppKitVersionNumber10_10_Max
+  SwiftName: macOS10_10_Max
+- Name: NSAppKitVersionNumber10_11
+  SwiftName: macOS10_11
+- Name: NSAppKitVersionNumber10_11_1
+  SwiftName: macOS10_11_1
+- Name: NSAppKitVersionNumber10_11_2
+  SwiftName: macOS10_11_2
+- Name: NSAppKitVersionNumber10_11_3
+  SwiftName: macOS10_11_3
+- Name: NSAppKitVersionNumber10_12
+  SwiftName: macOS10_12
+- Name: NSAppKitVersionNumber10_12_1
+  SwiftName: macOS10_12_1
+- Name: NSAppKitVersionNumber10_12_2
+  SwiftName: macOS10_12_2
+- Name: NSAppKitVersionNumberWithContinuousScrollingBrowser
+  Availability: nonswift
+- Name: NSAppKitVersionNumberWithColumnResizingBrowser
+  Availability: nonswift
+- Name: NSAppKitVersionNumberWithPatternColorLeakFix
+  Availability: nonswift
+- Name: NSAppKitVersionNumberWithCursorSizeSupport
+  Availability: nonswift
+- Name: NSAppKitVersionNumberWithDockTilePlugInSupport
+  Availability: nonswift
+- Name: NSAppKitVersionNumberWithDirectionalTabs
+  Availability: nonswift
+- Name: NSAppKitVersionNumberWithCustomSheetPosition
+  Availability: nonswift
+- Name: NSAppKitVersionNumberWithDeferredWindowDisplaySupport
+  Availability: nonswift
+- Name: NSAnimationProgressMark
+  SwiftName: NSAnimation.progressMarkUserInfoKey
+- Name: NSApplicationLaunchIsDefaultLaunchKey
+  SwiftName: NSApplication.launchIsDefaultUserInfoKey
+- Name: NSApplicationLaunchUserNotificationKey
+  SwiftName: NSApplication.launchUserNotificationUserInfoKey
+- Name: NSPopoverCloseReasonKey
+  SwiftName: NSPopover.closeReasonUserInfoKey
+- Name: NSBackingPropertyOldScaleFactorKey
+  SwiftName: NSWindow.oldScaleFactorUserInfoKey
+- Name: NSBackingPropertyOldColorSpaceKey
+  SwiftName: NSWindow.oldColorSpaceUserInfoKey
+- Name: NSWorkspaceApplicationKey
+  SwiftName: NSWorkspace.applicationUserInfoKey
+- Name: NSWorkspaceVolumeLocalizedNameKey
+  SwiftName: NSWorkspace.localizedVolumeNameUserInfoKey
+- Name: NSWorkspaceVolumeOldLocalizedNameKey
+  SwiftName: NSWorkspace.oldLocalizedVolumeNameUserInfoKey
+- Name: NSWorkspaceVolumeURLKey
+  SwiftName: NSWorkspace.volumeURLUserInfoKey
+- Name: NSWorkspaceVolumeOldURLKey
+  SwiftName: NSWorkspace.oldVolumeURLUserInfoKey
+- Name: NSWarningAlertStyle
+  Availability: nonswift
+- Name: NSInformationalAlertStyle
+  Availability: nonswift
+- Name: NSCriticalAlertStyle
+  Availability: nonswift
+- Name: NSTIFFFileType
+  Availability: nonswift
+- Name: NSBMPFileType
+  Availability: nonswift
+- Name: NSGIFFileType
+  Availability: nonswift
+- Name: NSJPEGFileType
+  Availability: nonswift
+- Name: NSPNGFileType
+  Availability: nonswift
+- Name: NSJPEG2000FileType
+  Availability: nonswift
+- Name: NSAlphaFirstBitmapFormat
+  Availability: nonswift
+- Name: NSAlphaNonpremultipliedBitmapFormat
+  Availability: nonswift
+- Name: NSFloatingPointSamplesBitmapFormat
+  Availability: nonswift
+- Name: NS16BitLittleEndianBitmapFormat
+  Availability: nonswift
+- Name: NS32BitLittleEndianBitmapFormat
+  Availability: nonswift
+- Name: NS16BitBigEndianBitmapFormat
+  Availability: nonswift
+- Name: NS32BitBigEndianBitmapFormat
+  Availability: nonswift
+- Name: NSMomentaryLightButton
+  Availability: nonswift
+- Name: NSPushOnPushOffButton
+  Availability: nonswift
+- Name: NSToggleButton
+  Availability: nonswift
+- Name: NSSwitchButton
+  Availability: nonswift
+- Name: NSRadioButton
+  Availability: nonswift
+- Name: NSMomentaryChangeButton
+  Availability: nonswift
+- Name: NSOnOffButton
+  Availability: nonswift
+- Name: NSMomentaryPushInButton
+  Availability: nonswift
+- Name: NSAcceleratorButton
+  Availability: nonswift
+- Name: NSMultiLevelAcceleratorButton
+  Availability: nonswift
+- Name: NSRoundedBezelStyle
+  Availability: nonswift
+- Name: NSRegularSquareBezelStyle
+  Availability: nonswift
+- Name: NSDisclosureBezelStyle
+  Availability: nonswift
+- Name: NSShadowlessSquareBezelStyle
+  Availability: nonswift
+- Name: NSCircularBezelStyle
+  Availability: nonswift
+- Name: NSTexturedSquareBezelStyle
+  Availability: nonswift
+- Name: NSHelpButtonBezelStyle
+  Availability: nonswift
+- Name: NSSmallSquareBezelStyle
+  Availability: nonswift
+- Name: NSTexturedRoundedBezelStyle
+  Availability: nonswift
+- Name: NSRoundRectBezelStyle
+  Availability: nonswift
+- Name: NSRecessedBezelStyle
+  Availability: nonswift
+- Name: NSRoundedDisclosureBezelStyle
+  Availability: nonswift
+- Name: NSInlineBezelStyle
+  Availability: nonswift
+- Name: NSThickSquareBezelStyle
+  Availability: nonswift
+- Name: NSThickerSquareBezelStyle
+  Availability: nonswift
+- Name: NSRegularControlSize
+  Availability: nonswift
+- Name: NSSmallControlSize
+  Availability: nonswift
+- Name: NSMiniControlSize
+  Availability: nonswift
+- Name: NSNoModeColorPanel
+  Availability: nonswift
+- Name: NSGrayModeColorPanel
+  Availability: nonswift
+- Name: NSRGBModeColorPanel
+  Availability: nonswift
+- Name: NSCMYKModeColorPanel
+  Availability: nonswift
+- Name: NSHSBModeColorPanel
+  Availability: nonswift
+- Name: NSCustomPaletteModeColorPanel
+  Availability: nonswift
+- Name: NSColorListModeColorPanel
+  Availability: nonswift
+- Name: NSWheelModeColorPanel
+  Availability: nonswift
+- Name: NSCrayonModeColorPanel
+  Availability: nonswift
+- Name: NSUnknownColorSpaceModel
+  Availability: nonswift
+- Name: NSGrayColorSpaceModel
+  Availability: nonswift
+- Name: NSRGBColorSpaceModel
+  Availability: nonswift
+- Name: NSCMYKColorSpaceModel
+  Availability: nonswift
+- Name: NSLABColorSpaceModel
+  Availability: nonswift
+- Name: NSDeviceNColorSpaceModel
+  Availability: nonswift
+- Name: NSIndexedColorSpaceModel
+  Availability: nonswift
+- Name: NSPatternColorSpaceModel
+  Availability: nonswift
+- Name: NSLeftMouseDown
+  Availability: nonswift
+- Name: NSLeftMouseUp
+  Availability: nonswift
+- Name: NSRightMouseDown
+  Availability: nonswift
+- Name: NSRightMouseUp
+  Availability: nonswift
+- Name: NSMouseMoved
+  Availability: nonswift
+- Name: NSLeftMouseDragged
+  Availability: nonswift
+- Name: NSRightMouseDragged
+  Availability: nonswift
+- Name: NSMouseEntered
+  Availability: nonswift
+- Name: NSMouseExited
+  Availability: nonswift
+- Name: NSKeyDown
+  Availability: nonswift
+- Name: NSKeyUp
+  Availability: nonswift
+- Name: NSFlagsChanged
+  Availability: nonswift
+- Name: NSAppKitDefined
+  Availability: nonswift
+- Name: NSSystemDefined
+  Availability: nonswift
+- Name: NSApplicationDefined
+  Availability: nonswift
+- Name: NSPeriodic
+  Availability: nonswift
+- Name: NSCursorUpdate
+  Availability: nonswift
+- Name: NSScrollWheel
+  Availability: nonswift
+- Name: NSTabletPoint
+  Availability: nonswift
+- Name: NSTabletProximity
+  Availability: nonswift
+- Name: NSOtherMouseDown
+  Availability: nonswift
+- Name: NSOtherMouseUp
+  Availability: nonswift
+- Name: NSOtherMouseDragged
+  Availability: nonswift
+- Name: NSLeftMouseDownMask
+  Availability: nonswift
+- Name: NSLeftMouseUpMask
+  Availability: nonswift
+- Name: NSRightMouseDownMask
+  Availability: nonswift
+- Name: NSRightMouseUpMask
+  Availability: nonswift
+- Name: NSMouseMovedMask
+  Availability: nonswift
+- Name: NSLeftMouseDraggedMask
+  Availability: nonswift
+- Name: NSRightMouseDraggedMask
+  Availability: nonswift
+- Name: NSMouseEnteredMask
+  Availability: nonswift
+- Name: NSMouseExitedMask
+  Availability: nonswift
+- Name: NSKeyDownMask
+  Availability: nonswift
+- Name: NSKeyUpMask
+  Availability: nonswift
+- Name: NSFlagsChangedMask
+  Availability: nonswift
+- Name: NSAppKitDefinedMask
+  Availability: nonswift
+- Name: NSSystemDefinedMask
+  Availability: nonswift
+- Name: NSApplicationDefinedMask
+  Availability: nonswift
+- Name: NSPeriodicMask
+  Availability: nonswift
+- Name: NSCursorUpdateMask
+  Availability: nonswift
+- Name: NSScrollWheelMask
+  Availability: nonswift
+- Name: NSTabletPointMask
+  Availability: nonswift
+- Name: NSTabletProximityMask
+  Availability: nonswift
+- Name: NSOtherMouseDownMask
+  Availability: nonswift
+- Name: NSOtherMouseUpMask
+  Availability: nonswift
+- Name: NSOtherMouseDraggedMask
+  Availability: nonswift
+- Name: NSAnyEventMask
+  Availability: nonswift
+- Name: NSAlphaShiftKeyMask
+  Availability: nonswift
+- Name: NSShiftKeyMask
+  Availability: nonswift
+- Name: NSControlKeyMask
+  Availability: nonswift
+- Name: NSAlternateKeyMask
+  Availability: nonswift
+- Name: NSCommandKeyMask
+  Availability: nonswift
+- Name: NSNumericPadKeyMask
+  Availability: nonswift
+- Name: NSHelpKeyMask
+  Availability: nonswift
+- Name: NSFunctionKeyMask
+  Availability: nonswift
+- Name: NSDeviceIndependentModifierFlagsMask
+  Availability: nonswift
+- Name: NSUnknownPointingDevice
+  Availability: nonswift
+- Name: NSPenPointingDevice
+  Availability: nonswift
+- Name: NSCursorPointingDevice
+  Availability: nonswift
+- Name: NSEraserPointingDevice
+  Availability: nonswift
+- Name: NSPenTipMask
+  Availability: nonswift
+- Name: NSPenLowerSideMask
+  Availability: nonswift
+- Name: NSPenUpperSideMask
+  Availability: nonswift
+- Name: NSWindowExposedEventType
+  Availability: nonswift
+- Name: NSApplicationActivatedEventType
+  Availability: nonswift
+- Name: NSApplicationDeactivatedEventType
+  Availability: nonswift
+- Name: NSWindowMovedEventType
+  Availability: nonswift
+- Name: NSScreenChangedEventType
+  Availability: nonswift
+- Name: NSAWTEventType
+  Availability: nonswift
+- Name: NSPowerOffEventType
+  Availability: nonswift
+- Name: NSMouseEventSubtype
+  Availability: nonswift
+- Name: NSTabletPointEventSubtype
+  Availability: nonswift
+- Name: NSTabletProximityEventSubtype
+  Availability: nonswift
+- Name: NSTouchEventSubtype
+  Availability: nonswift
+- Name: NSCompositeClear
+  Availability: nonswift
+- Name: NSCompositeCopy
+  Availability: nonswift
+- Name: NSCompositeSourceOver
+  Availability: nonswift
+- Name: NSCompositeSourceIn
+  Availability: nonswift
+- Name: NSCompositeSourceOut
+  Availability: nonswift
+- Name: NSCompositeSourceAtop
+  Availability: nonswift
+- Name: NSCompositeDestinationOver
+  Availability: nonswift
+- Name: NSCompositeDestinationIn
+  Availability: nonswift
+- Name: NSCompositeDestinationOut
+  Availability: nonswift
+- Name: NSCompositeDestinationAtop
+  Availability: nonswift
+- Name: NSCompositeXOR
+  Availability: nonswift
+- Name: NSCompositePlusDarker
+  Availability: nonswift
+- Name: NSCompositePlusLighter
+  Availability: nonswift
+- Name: NSCompositeMultiply
+  Availability: nonswift
+- Name: NSCompositeScreen
+  Availability: nonswift
+- Name: NSCompositeOverlay
+  Availability: nonswift
+- Name: NSCompositeDarken
+  Availability: nonswift
+- Name: NSCompositeLighten
+  Availability: nonswift
+- Name: NSCompositeColorDodge
+  Availability: nonswift
+- Name: NSCompositeColorBurn
+  Availability: nonswift
+- Name: NSCompositeSoftLight
+  Availability: nonswift
+- Name: NSCompositeHardLight
+  Availability: nonswift
+- Name: NSCompositeDifference
+  Availability: nonswift
+- Name: NSCompositeExclusion
+  Availability: nonswift
+- Name: NSCompositeHue
+  Availability: nonswift
+- Name: NSCompositeSaturation
+  Availability: nonswift
+- Name: NSCompositeColor
+  Availability: nonswift
+- Name: NSCompositeLuminosity
+  Availability: nonswift
+- Name: NSOpenGLCPSwapInterval
+  Availability: nonswift
+- Name: NSOpenGLCPSurfaceOrder
+  Availability: nonswift
+- Name: NSOpenGLCPSurfaceOpacity
+  Availability: nonswift
+- Name: NSOpenGLCPSurfaceBackingSize
+  Availability: nonswift
+- Name: NSOpenGLCPReclaimResources
+  Availability: nonswift
+- Name: NSOpenGLCPCurrentRendererID
+  Availability: nonswift
+- Name: NSOpenGLCPGPUVertexProcessing
+  Availability: nonswift
+- Name: NSOpenGLCPGPUFragmentProcessing
+  Availability: nonswift
+- Name: NSOpenGLCPHasDrawable
+  Availability: nonswift
+- Name: NSOpenGLCPMPSwapsInFlight
+  Availability: nonswift
+- Name: NSOpenGLCPSwapRectangle
+  Availability: nonswift
+- Name: NSOpenGLCPSwapRectangleEnable
+  Availability: nonswift
+- Name: NSOpenGLCPRasterizationEnable
+  Availability: nonswift
+- Name: NSOpenGLCPStateValidation
+  Availability: nonswift
+- Name: NSOpenGLCPSurfaceSurfaceVolatile
+  Availability: nonswift
+- Name: NSTickMarkBelow
+  Availability: nonswift
+- Name: NSTickMarkAbove
+  Availability: nonswift
+- Name: NSTickMarkLeft
+  Availability: nonswift
+- Name: NSTickMarkRight
+  Availability: nonswift
+- Name: NSLinearSlider
+  Availability: nonswift
+- Name: NSCircularSlider
+  Availability: nonswift
+- Name: NSLeftTextAlignment
+  Availability: nonswift
+- Name: NSRightTextAlignment
+  Availability: nonswift
+- Name: NSCenterTextAlignment
+  Availability: nonswift
+- Name: NSJustifiedTextAlignment
+  Availability: nonswift
+- Name: NSNaturalTextAlignment
+  Availability: nonswift
+- Name: NSDefaultTokenStyle
+  Availability: nonswift
+- Name: NSPlainTextTokenStyle
+  Availability: nonswift
+- Name: NSRoundedTokenStyle
+  Availability: nonswift
+- Name: NSBorderlessWindowMask
+  Availability: nonswift
+- Name: NSTitledWindowMask
+  Availability: nonswift
+- Name: NSClosableWindowMask
+  Availability: nonswift
+- Name: NSMiniaturizableWindowMask
+  Availability: nonswift
+- Name: NSResizableWindowMask
+  Availability: nonswift
+- Name: NSTexturedBackgroundWindowMask
+  Availability: nonswift
+- Name: NSUnifiedTitleAndToolbarWindowMask
+  Availability: nonswift
+- Name: NSFullScreenWindowMask
+  Availability: nonswift
+- Name: NSFullSizeContentViewWindowMask
+  Availability: nonswift
+- Name: NSUtilityWindowMask
+  Availability: nonswift
+- Name: NSDocModalWindowMask
+  Availability: nonswift
+- Name: NSNonactivatingPanelMask
+  Availability: nonswift
+- Name: NSHUDWindowMask
+  Availability: nonswift
+- Name: NSUnderlineByWordMask
+  Availability: nonswift
+- Name: NSTextWritingDirectionEmbedding
+  Availability: nonswift
+- Name: NSTextWritingDirectionOverride
+  Availability: nonswift
 - Name: NSRelevancyLevelIndicatorStyle
   Availability: nonswift
   AvailabilityMsg: "Use '.relevancy' instead"
@@ -7578,174 +7731,44 @@
 - Name: NSRatingLevelIndicatorStyle
   Availability: nonswift
   AvailabilityMsg: "Use '.rating' instead"
-- Name: NSFontAttributeName
-  SwiftName: font
-- Name: NSParagraphStyleAttributeName
-  SwiftName: paragraphStyle
-- Name: NSForegroundColorAttributeName
-  SwiftName: foregroundColor
-- Name: NSBackgroundColorAttributeName
-  SwiftName: backgroundColor
-- Name: NSLigatureAttributeName
-  SwiftName: ligature
-- Name: NSKernAttributeName
-  SwiftName: kern
-- Name: NSStrikethroughStyleAttributeName
-  SwiftName: strikethroughStyle
-- Name: NSUnderlineStyleAttributeName
-  SwiftName: underlineStyle
-- Name: NSStrokeColorAttributeName
-  SwiftName: strokeColor
-- Name: NSStrokeWidthAttributeName
-  SwiftName: strokeWidth
-- Name: NSShadowAttributeName
-  SwiftName: shadow
-- Name: NSTextEffectAttributeName
-  SwiftName: textEffect
-- Name: NSAttachmentAttributeName
-  SwiftName: attachment
-- Name: NSLinkAttributeName
-  SwiftName: link
-- Name: NSBaselineOffsetAttributeName
-  SwiftName: baselineOffset
-- Name: NSUnderlineColorAttributeName
-  SwiftName: underlineColor
-- Name: NSStrikethroughColorAttributeName
-  SwiftName: strikethroughColor
-- Name: NSObliquenessAttributeName
-  SwiftName: obliqueness
-- Name: NSExpansionAttributeName
-  SwiftName: expansion
-- Name: NSWritingDirectionAttributeName
-  SwiftName: writingDirection
-- Name: NSVerticalGlyphFormAttributeName
-  SwiftName: verticalGlyphForm
-- Name: NSPlainTextDocumentType
-  SwiftName: plain
-- Name: NSRTFTextDocumentType
-  SwiftName: rtf
-- Name: NSRTFDTextDocumentType
-  SwiftName: rtfd
-- Name: NSHTMLTextDocumentType
-  SwiftName: html
-- Name: NSDocumentTypeDocumentAttribute
-  SwiftName: documentType
-- Name: NSCharacterEncodingDocumentAttribute
-  SwiftName: characterEncoding
-- Name: NSDefaultAttributesDocumentAttribute
-  SwiftName: defaultAttributes
-- Name: NSPaperSizeDocumentAttribute
-  SwiftName: paperSize
-- Name: NSViewSizeDocumentAttribute
-  SwiftName: viewSize
-- Name: NSViewZoomDocumentAttribute
-  SwiftName: viewZoom
-- Name: NSViewModeDocumentAttribute
-  SwiftName: viewMode
-- Name: NSReadOnlyDocumentAttribute
-  SwiftName: readOnly
-- Name: NSBackgroundColorDocumentAttribute
-  SwiftName: backgroundColor
-- Name: NSHyphenationFactorDocumentAttribute
-  SwiftName: hyphenationFactor
-- Name: NSDefaultTabIntervalDocumentAttribute
-  SwiftName: defaultTabInterval
-- Name: NSTextLayoutSectionsAttribute
-  SwiftName: textLayoutSections
-- Name: NSTabColumnTerminatorsAttributeName
-  SwiftName: columnTerminators
-- Name: NSTextEffectLetterpressStyle
-  SwiftName: letterpressStyle
-- Name: NSCursorAttributeName
-  SwiftName: cursor
-- Name: NSToolTipAttributeName
-  SwiftName: toolTip
-- Name: NSMarkedClauseSegmentAttributeName
-  SwiftName: markedClauseSegment
-- Name: NSTextAlternativesAttributeName
-  SwiftName: textAlternatives
-- Name: NSSpellingStateAttributeName
-  SwiftName: spellingState
-- Name: NSSuperscriptAttributeName
-  SwiftName: superscript
-- Name: NSGlyphInfoAttributeName
-  SwiftName: glyphInfo
-- Name: NSMacSimpleTextDocumentType
-  SwiftName: macSimpleText
-- Name: NSDocFormatTextDocumentType
-  SwiftName: docFormat
-- Name: NSWordMLTextDocumentType
-  SwiftName: wordML
-- Name: NSWebArchiveTextDocumentType
-  SwiftName: webArchive
-- Name: NSOfficeOpenXMLTextDocumentType
-  SwiftName: officeOpenXML
-- Name: NSOpenDocumentTextDocumentType
-  SwiftName: openDocument
-- Name: NSConvertedDocumentAttribute
-  SwiftName: converted
-- Name: NSCocoaVersionDocumentAttribute
-  SwiftName: cocoaVersion
-- Name: NSFileTypeDocumentAttribute
-  SwiftName: fileType
-- Name: NSTitleDocumentAttribute
-  SwiftName: title
-- Name: NSCompanyDocumentAttribute
-  SwiftName: company
-- Name: NSCopyrightDocumentAttribute
-  SwiftName: copyright
-- Name: NSSubjectDocumentAttribute
-  SwiftName: subject
-- Name: NSAuthorDocumentAttribute
-  SwiftName: author
-- Name: NSKeywordsDocumentAttribute
-  SwiftName: keywords
-- Name: NSCommentDocumentAttribute
-  SwiftName: comment
-- Name: NSEditorDocumentAttribute
-  SwiftName: editor
-- Name: NSCreationTimeDocumentAttribute
-  SwiftName: creationTime
-- Name: NSModificationTimeDocumentAttribute
-  SwiftName: modificationTime
-- Name: NSManagerDocumentAttribute
-  SwiftName: manager
-- Name: NSCategoryDocumentAttribute
-  SwiftName: category
-- Name: NSLeftMarginDocumentAttribute
-  SwiftName: leftMargin
-- Name: NSRightMarginDocumentAttribute
-  SwiftName: rightMargin
-- Name: NSTopMarginDocumentAttribute
-  SwiftName: topMargin
-- Name: NSBottomMarginDocumentAttribute
-  SwiftName: bottomMargin
-- Name: NSExcludedElementsDocumentAttribute
-  SwiftName: excludedElements
-- Name: NSTextEncodingNameDocumentAttribute
-  SwiftName: textEncodingName
-- Name: NSPrefixSpacesDocumentAttribute
-  SwiftName: prefixSpaces
-- Name: NSDocumentTypeDocumentOption
-  SwiftName: documentType
-- Name: NSDefaultAttributesDocumentOption
-  SwiftName: defaultAttributes
-- Name: NSCharacterEncodingDocumentOption
-  SwiftName: characterEncoding
-- Name: NSTextEncodingNameDocumentOption
-  SwiftName: textEncodingName
-- Name: NSBaseURLDocumentOption
-  SwiftName: baseURL
-- Name: NSTimeoutDocumentOption
-  SwiftName: timeout
-- Name: NSWebPreferencesDocumentOption
-  SwiftName: webPreferences
-- Name: NSWebResourceLoadDelegateDocumentOption
-  SwiftName: webResourceLoadDelegate
-- Name: NSTextSizeMultiplierDocumentOption
-  SwiftName: textSizeMultiplier
-- Name: NSFileTypeDocumentOption
-  SwiftName: fileType
+- Name: NSEventDurationForever
+  SwiftName: NSEvent.foreverDuration
+- Name: NSFontIdentityMatrix
+  SwiftName: NSFont.identityMatrix
+- Name: NSGridViewSizeForContent
+  SwiftName: NSGridView.sizedForContent
+- Name: NSImageRepMatchesDevice
+  SwiftName: NSImageRep.matchesDevice
+- Name: NSOutlineViewDropOnItemIndex
+  SwiftName: NSOutlineView.dropOnItemIndex
+- Name: NSSplitViewControllerAutomaticDimension
+  SwiftName: NSSplitViewController.automaticDimension
+- Name: NSSplitViewItemUnspecifiedDimension
+  SwiftName: NSSplitViewItem.unspecifiedDimension
+- Name: NSStackViewSpacingUseDefault
+  SwiftName: NSStackView.useDefaultSpacing
+- Name: NSVariableStatusItemLength
+  SwiftName: NSStatusItem.variableLength
+- Name: NSSquareStatusItemLength
+  SwiftName: NSStatusItem.squareLength
+- Name: NSViewNoIntrinsicMetric
+  SwiftName: NSView.noIntrinsicMetric
+- Name: NSSearchFieldRecentsTitleMenuItemTag
+  SwiftName: NSSearchField.recentsTitleMenuItemTag
+- Name: NSSearchFieldRecentsMenuItemTag
+  SwiftName: NSSearchField.recentsMenuItemTag
+- Name: NSSearchFieldClearRecentsMenuItemTag
+  SwiftName: NSSearchField.clearRecentsMenuItemTag
+- Name: NSSearchFieldNoRecentsMenuItemTag
+  SwiftName: NSSearchField.noRecentsMenuItemTag
+- Name: NSWhite
+  Availability: nonswift
+- Name: NSLightGray
+  Availability: nonswift
+- Name: NSDarkGray
+  Availability: nonswift
+- Name: NSBlack
+  Availability: nonswift
 - Name: NSWorkspaceAccessibilityDisplayOptionsDidChangeNotification
   SwiftName: NSWorkspace.accessibilityDisplayOptionsDidChangeNotification
 - Name: NSAnimationProgressMarkNotification
@@ -8044,12 +8067,47 @@
   SwiftName: NSWorkspace.activeSpaceDidChangeNotification
 - Name: NSWorkspaceDidPerformFileOperationNotification
   SwiftName: NSWorkspace.didPerformFileOperationNotification
-- Name: NSViewNoInstrinsicMetric
-  Availability: nonswift
-  AvailabilityMsg: "Use 'NSViewNoIntrinsicMetric' instead"
+- Name: NSNormalWindowLevel
+  SwiftName: normal
+- Name: NSFloatingWindowLevel
+  SwiftName: floating
+- Name: NSSubmenuWindowLevel
+  SwiftName: submenu
+- Name: NSTornOffMenuWindowLevel
+  SwiftName: tornOffMenu
+- Name: NSMainMenuWindowLevel
+  SwiftName: mainMenu
+- Name: NSStatusWindowLevel
+  SwiftName: statusBar
+- Name: NSDockWindowLevel
+  SwiftName: dock
+- Name: NSModalPanelWindowLevel
+  SwiftName: modalPanel
+- Name: NSPopUpMenuWindowLevel
+  SwiftName: popUpMenu
+- Name: NSScreenSaverWindowLevel
+  SwiftName: screenSaver
 Functions:
-- Name: NSApplicationMain
-  SwiftPrivate: true
+- Name: NSCreateFilenamePboardType
+  SwiftName: NSPasteboardType.fileNameType(forPathExtension:)
+  NullabilityOfRet: O
+  ResultType: "NSPasteboardType"
+- Name: NSCreateFileContentsPboardType
+  SwiftName: NSPasteboardType.fileContentsType(forPathExtension:)
+  NullabilityOfRet: O
+  ResultType: "NSPasteboardType"
+- Name: NSGetFileType
+  SwiftName: "getter:NSPasteboardType.representedPathExtension(self:)"
+  Parameters:
+  - Position: 1
+    Nullability: N
+    Type: "NSPasteboardType"
+- Name: NSGetFileTypes
+  SwiftName: NSPasteboardType.representedPathExtensions(from:)
+  Parameters:
+  - Position: 1
+    Nullability: N
+    Type: "NSArray<NSPasteboardType> *"
 - Name: NSApplicationLoad
   SwiftPrivate: true
 - Name: NSEventMaskFromType
@@ -8112,23 +8170,5 @@
   SwiftName: NSAccessibilityRole.description(for:)
 - Name: NSAccessibilityActionDescription
   SwiftName: "getter:NSAccessibilityActionName.description(self:)"
-- Name: NSCreateFilenamePboardType
-  SwiftName: NSPasteboardType.fileNameType(forPathExtension:)
-  NullabilityOfRet: O
-  ResultType: "NSPasteboardType"
-- Name: NSCreateFileContentsPboardType
-  SwiftName: NSPasteboardType.fileContentsType(forPathExtension:)
-  NullabilityOfRet: O
-  ResultType: "NSPasteboardType"
-- Name: NSGetFileType
-  SwiftName: "getter:NSPasteboardType.representedPathExtension(self:)"
-  Parameters:
-  - Position: 1
-    Nullability: N
-    Type: "NSPasteboardType"
-- Name: NSGetFileTypes
-  SwiftName: NSPasteboardType.representedPathExtensions(from:)
-  Parameters:
-  - Position: 1
-    Nullability: N
-    Type: "NSArray<NSPasteboardType> *"
+- Name: NSApplicationMain
+  SwiftPrivate: true
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2017-06-15 22:25:10.000000000 -0400
@@ -72,7 +72,7 @@
 
 
 /* Pre-defined return values for -runModalFor: and -runModalSession:. The system also reserves all values below these. Other values can be used. */
-typedef NSInteger NSModalResponse _NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSInteger NSModalResponse NS_TYPED_EXTENSIBLE_ENUM;
 /// Also used as the default response for sheets
 static const NSModalResponse NSModalResponseStop NS_AVAILABLE_MAC(10_9) = (-1000);
 static const NSModalResponse NSModalResponseAbort NS_AVAILABLE_MAC(10_9) = (-1001);
@@ -168,7 +168,8 @@
         unsigned int        _mightBeSwitching:1;
     }                   _appFlags;
     id                  _mainMenu;
-    id                  _unused[2];
+    id                  _openWindows;
+    id                  _unused[1];
     id                  _eventDelegate;
     _NSThreadPrivate     *_threadingSupport;
 }
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2017-06-15 22:25:10.000000000 -0400
@@ -70,7 +70,7 @@
     NSScaleNone NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSImageScaleNone instead")
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
-typedef NSInteger NSControlStateValue _NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSInteger NSControlStateValue NS_TYPED_EXTENSIBLE_ENUM;
 static const NSControlStateValue NSControlStateValueMixed = -1;
 static const NSControlStateValue NSControlStateValueOff = 0;
 static const NSControlStateValue NSControlStateValueOn = 1;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h	2017-06-15 22:25:10.000000000 -0400
@@ -21,7 +21,7 @@
 
 - (instancetype)initWithDrawSelector:(SEL)selector delegate:(id)delegate;
 @property (nullable, readonly) SEL drawSelector;
-@property (nullable, readonly, assign) id delegate;
+@property (nullable, readonly, weak) id delegate;
 
 @end
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2017-06-15 22:25:10.000000000 -0400
@@ -53,7 +53,7 @@
 typedef NSString * NSFontDescriptorTraitKey NS_STRING_ENUM;
 typedef NSString * NSFontDescriptorVariationKey NS_STRING_ENUM;
 typedef NSString * NSFontDescriptorFeatureKey NS_EXTENSIBLE_STRING_ENUM;
-typedef CGFloat NSFontWeight _NS_TYPED_EXTENSIBLE_ENUM;
+typedef CGFloat NSFontWeight NS_TYPED_EXTENSIBLE_ENUM;
 
 @interface NSFontDescriptor: NSObject <NSCopying, NSSecureCoding> {
 /* All instance variables are private */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2017-06-15 22:25:10.000000000 -0400
@@ -137,7 +137,7 @@
 // use -[NSImage bestRepresentationForRect:context:hints:] instead.  Any deviceDescription dictionary is also a valid hints dictionary.
 - (null_unspecified NSImageRep *)bestRepresentationForDevice:(null_unspecified NSDictionary *)deviceDescription NS_DEPRECATED_MAC(10_0, 10_6);
 
-@property (nullable, assign) id<NSImageDelegate> delegate;
+@property (nullable, weak) id<NSImageDelegate> delegate;
 
 /* These return union of all the types registered with NSImageRep.
 */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2017-05-25 22:46:19.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2017-06-15 22:25:10.000000000 -0400
@@ -94,7 +94,7 @@
 
 /* Where AppKit's use of priority levels interacts with the user's use, we must define the priority levels involved.  Note that most of the time there is no interaction.  The use of priority levels is likely to be local to one sub-area of the window that is under the control of one author.  
  */
-typedef float NSLayoutPriority _NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_7);
+typedef float NSLayoutPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_7);
 
 static const NSLayoutPriority NSLayoutPriorityRequired NS_AVAILABLE_MAC(10_7) = 1000; // a required constraint.  Do not exceed this.
 static const NSLayoutPriority NSLayoutPriorityDefaultHigh NS_AVAILABLE_MAC(10_7) = 750; // this is the priority level with which a button resists compressing its content.  Note that it is higher than NSLayoutPriorityWindowSizeStayPut.  Thus dragging to resize a window will not make buttons clip.  Rather the window frame is constrained.
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h	2017-06-15 22:25:10.000000000 -0400
@@ -14,7 +14,7 @@
 
 @interface NSRulerMarker : NSObject <NSCopying, NSCoding> {
     /*All instance variables are private*/
-    NSRulerView *_ruler;
+    __weak NSRulerView *_ruler;
     CGFloat _location;
     NSImage *_image;
     NSPoint _imageOrigin;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h	2017-06-15 22:25:10.000000000 -0400
@@ -18,7 +18,7 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberArrangedView : NSView {
 @private
-    id _cache;
+    id _cache __unused;
     os_unfair_lock _flagLock;
     unsigned int _selected:1;
     unsigned int _highlighted:1;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h	2017-05-25 22:46:19.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h	2017-06-15 22:25:10.000000000 -0400
@@ -26,7 +26,7 @@
     NSRect _frame;
     CGFloat _alpha;
     unsigned int _escapes:1;
-    unsigned int _reservedLayoutAttributeFlags:31;
+    unsigned int _reservedLayoutAttributeFlags:31 __unused;
 #ifndef __OBJC2__
     id _reserved[2] __unused;
 #endif
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2017-06-15 22:25:10.000000000 -0400
@@ -34,16 +34,16 @@
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
 typedef NS_ENUM(NSInteger, NSSegmentDistribution) {
-    /// Dynamically sized segments will be sized to fit their contents, any remaining space will be left blank. Default value.
+    /// Dynamically sized segments will be sized to fit their contents, any remaining space will be left blank. This style is equivalent to the way segments were distributed on older systems.
     NSSegmentDistributionFit = 0,
     
-    /// Dynamically sized segments will be sized to fill the available space, with extra space being distributed equally among them
+    /// Dynamically sized segments will be sized to fill the available space, with extra space being distributed equally among them. Default value.
     NSSegmentDistributionFill,
     
-    /// Dynamically sized segments will be sized to fill the available space, and kept the same size as each other
+    /// Dynamically sized segments will be sized to fill the available space, and kept the same size as each other.
     NSSegmentDistributionFillEqually,
     
-    /// Dynamically sized segments will be sized to fill the available space, and kept proportional to their fitting size
+    /// Dynamically sized segments will be sized to fill the available space, and kept proportional to their fitting size.
     NSSegmentDistributionFillProportionally,
     
 } NS_ENUM_AVAILABLE_MAC(10_13);
@@ -106,10 +106,10 @@
 
 @property (readonly) NSInteger indexOfSelectedItem NS_AVAILABLE_MAC(10_4); // same as selectedSegment, but useful for connecting a segmented control to -[NSTabView takeSelectedTabViewItemFromSender:]
 
-- (void)setAlignment:(NSTextAlignment)alignment forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13); // Controls the content alignment of the specified segment. Defaults to NSTextAlignmentNatural and results in the standard centered cluster of content
+- (void)setAlignment:(NSTextAlignment)alignment forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13); // Controls the content alignment of the specified segment. Defaults to NSTextAlignmentCenter and results in the standard centered cluster of content
 - (NSTextAlignment)alignmentForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
 
-@property NSSegmentDistribution segmentDistribution NS_AVAILABLE_MAC(10_13); // Defaults to NSSegmentDistributionFill
+@property NSSegmentDistribution segmentDistribution NS_AVAILABLE_MAC(10_13); // Defaults to NSSegmentDistributionFill on 10.13, older systems will continue to behave similarly to NSSegmentDistributionFit
 
 @end
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2017-05-25 22:46:19.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2017-06-15 22:25:10.000000000 -0400
@@ -11,7 +11,7 @@
 
 @class NSSliderAccessory, NSSlider;
 
-typedef CGFloat NSSliderAccessoryWidth _NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_12_2);
+typedef CGFloat NSSliderAccessoryWidth NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_12_2);
 /// The default width for slider accessories.
 APPKIT_EXTERN const NSSliderAccessoryWidth NSSliderAccessoryWidthDefault NS_AVAILABLE_MAC(10_12_2);
 /// The standard "wide" width for slider accessories.
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h	2017-06-15 22:25:10.000000000 -0400
@@ -81,7 +81,7 @@
  - clippingResistancePriority
  - detachedViews
  */
-typedef float NSStackViewVisibilityPriority _NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_9);
+typedef float NSStackViewVisibilityPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_9);
 
 static const NSStackViewVisibilityPriority NSStackViewVisibilityPriorityMustHold NS_AVAILABLE_MAC(10_9) = 1000; //Maximum, default - the view will never be detached
 static const NSStackViewVisibilityPriority NSStackViewVisibilityPriorityDetachOnlyIfNecessary NS_AVAILABLE_MAC(10_9) = 900;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2017-05-25 22:46:19.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2017-06-15 22:25:10.000000000 -0400
@@ -14,7 +14,7 @@
 
 @class NSToolbarItemViewer, NSMenuItem, NSView, NSImage, CKShare;
 
-typedef NSInteger NSToolbarItemVisibilityPriority _NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSInteger NSToolbarItemVisibilityPriority NS_TYPED_EXTENSIBLE_ENUM;
 static const NSToolbarItemVisibilityPriority NSToolbarItemVisibilityPriorityStandard = 0;
 static const NSToolbarItemVisibilityPriority NSToolbarItemVisibilityPriorityLow  = -1000;
 static const NSToolbarItemVisibilityPriority NSToolbarItemVisibilityPriorityHigh  = 1000;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2017-06-15 22:25:10.000000000 -0400
@@ -16,7 +16,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef float NSTouchBarItemPriority _NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_12_2);
+typedef float NSTouchBarItemPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_12_2);
 
 static const NSTouchBarItemPriority NSTouchBarItemPriorityHigh NS_AVAILABLE_MAC(10_12_2) = 1000;
 static const NSTouchBarItemPriority NSTouchBarItemPriorityNormal NS_AVAILABLE_MAC(10_12_2) = 0;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2017-05-25 22:46:19.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2017-06-15 22:25:10.000000000 -0400
@@ -134,7 +134,7 @@
     NSWindowOcclusionStateVisible = 1UL << 1,
 } NS_ENUM_AVAILABLE_MAC(10_9);
 
-typedef NSInteger NSWindowLevel _NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSInteger NSWindowLevel NS_TYPED_EXTENSIBLE_ENUM;
 static const NSWindowLevel NSNormalWindowLevel = kCGNormalWindowLevel;
 static const NSWindowLevel NSFloatingWindowLevel = kCGFloatingWindowLevel;
 static const NSWindowLevel NSSubmenuWindowLevel = kCGTornOffMenuWindowLevel;
@@ -242,7 +242,8 @@
         unsigned int  tempHidden:1;
         unsigned int  floatingPanel:1;
         unsigned int  wantsToBeOnMainScreen:1;
-        unsigned int  unused1:2;
+        unsigned int  needsBuildLayerTree:1;
+        unsigned int  unused1:1;
         unsigned int  titleIsRepresentedFilename:1;
         unsigned int  excludedFromWindowsMenu:1;
         unsigned int  depthLimit:4;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2017-06-15 22:25:10.000000000 -0400
@@ -15,7 +15,7 @@
 
 @class NSArray, NSDocument, NSStoryboard, NSViewController, NSWindow;
 
-@interface NSWindowController : NSResponder <NSCoding, NSSeguePerforming> {
+@interface NSWindowController : NSResponder <NSSeguePerforming> {
 @private
     NSWindow *_window;
     NSNibName _windowNibName;

```