#AppKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-06-14 00:30:42.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-06-28 00:31:46.000000000 -0400
@@ -4119,6 +4119,12 @@
   - Name: NSAutoPagination
     Availability: nonswift
     AvailabilityMsg: "prefer 'autoPagination'"
+  - Name: NSBackTabCharacter
+    SwiftName: NSBackTabCharacter
+  - Name: NSBackspaceCharacter
+    SwiftName: NSBackspaceCharacter
+  - Name: NSBeginFunctionKey
+    SwiftName: NSBeginFunctionKey
   - Name: NSBevelLineJoinStyle
     Availability: nonswift
     AvailabilityMsg: "prefer 'bevelLineJoinStyle'"
@@ -4130,9 +4136,17 @@
     SwiftName: lineToBezierPathElement
   - Name: NSBezierPathElementMoveTo
     SwiftName: moveToBezierPathElement
+  - Name: NSBreakFunctionKey
+    SwiftName: NSBreakFunctionKey
   - Name: NSButtLineCapStyle
     Availability: nonswift
     AvailabilityMsg: "prefer 'buttLineCapStyle'"
+  - Name: NSCarriageReturnCharacter
+    SwiftName: NSCarriageReturnCharacter
+  - Name: NSClearDisplayFunctionKey
+    SwiftName: NSClearDisplayFunctionKey
+  - Name: NSClearLineFunctionKey
+    SwiftName: NSClearLineFunctionKey
   - Name: NSClipPagination
     Availability: nonswift
     AvailabilityMsg: "prefer 'clipPagination'"
@@ -4167,21 +4181,123 @@
     SwiftName: textFieldDatePickerStyle
   - Name: NSDatePickerStyleTextFieldAndStepper
     SwiftName: textFieldAndStepperDatePickerStyle
+  - Name: NSDeleteCharFunctionKey
+    SwiftName: NSDeleteCharFunctionKey
+  - Name: NSDeleteCharacter
+    SwiftName: NSDeleteCharacter
+  - Name: NSDeleteFunctionKey
+    SwiftName: NSDeleteFunctionKey
+  - Name: NSDeleteLineFunctionKey
+    SwiftName: NSDeleteLineFunctionKey
+  - Name: NSDownArrowFunctionKey
+    SwiftName: NSDownArrowFunctionKey
+  - Name: NSEndFunctionKey
+    SwiftName: NSEndFunctionKey
+  - Name: NSEnterCharacter
+    SwiftName: NSEnterCharacter
   - Name: NSEraDatePickerElementFlag
     Availability: nonswift
     AvailabilityMsg: "prefer 'eraDatePickerElementFlag'"
   - Name: NSEvenOddWindingRule
     Availability: nonswift
     AvailabilityMsg: "prefer 'evenOddWindingRule'"
+  - Name: NSExecuteFunctionKey
+    SwiftName: NSExecuteFunctionKey
+  - Name: NSF10FunctionKey
+    SwiftName: NSF10FunctionKey
+  - Name: NSF11FunctionKey
+    SwiftName: NSF11FunctionKey
+  - Name: NSF12FunctionKey
+    SwiftName: NSF12FunctionKey
+  - Name: NSF13FunctionKey
+    SwiftName: NSF13FunctionKey
+  - Name: NSF14FunctionKey
+    SwiftName: NSF14FunctionKey
+  - Name: NSF15FunctionKey
+    SwiftName: NSF15FunctionKey
+  - Name: NSF16FunctionKey
+    SwiftName: NSF16FunctionKey
+  - Name: NSF17FunctionKey
+    SwiftName: NSF17FunctionKey
+  - Name: NSF18FunctionKey
+    SwiftName: NSF18FunctionKey
+  - Name: NSF19FunctionKey
+    SwiftName: NSF19FunctionKey
+  - Name: NSF1FunctionKey
+    SwiftName: NSF1FunctionKey
+  - Name: NSF20FunctionKey
+    SwiftName: NSF20FunctionKey
+  - Name: NSF21FunctionKey
+    SwiftName: NSF21FunctionKey
+  - Name: NSF22FunctionKey
+    SwiftName: NSF22FunctionKey
+  - Name: NSF23FunctionKey
+    SwiftName: NSF23FunctionKey
+  - Name: NSF24FunctionKey
+    SwiftName: NSF24FunctionKey
+  - Name: NSF25FunctionKey
+    SwiftName: NSF25FunctionKey
+  - Name: NSF26FunctionKey
+    SwiftName: NSF26FunctionKey
+  - Name: NSF27FunctionKey
+    SwiftName: NSF27FunctionKey
+  - Name: NSF28FunctionKey
+    SwiftName: NSF28FunctionKey
+  - Name: NSF29FunctionKey
+    SwiftName: NSF29FunctionKey
+  - Name: NSF2FunctionKey
+    SwiftName: NSF2FunctionKey
+  - Name: NSF30FunctionKey
+    SwiftName: NSF30FunctionKey
+  - Name: NSF31FunctionKey
+    SwiftName: NSF31FunctionKey
+  - Name: NSF32FunctionKey
+    SwiftName: NSF32FunctionKey
+  - Name: NSF33FunctionKey
+    SwiftName: NSF33FunctionKey
+  - Name: NSF34FunctionKey
+    SwiftName: NSF34FunctionKey
+  - Name: NSF35FunctionKey
+    SwiftName: NSF35FunctionKey
+  - Name: NSF3FunctionKey
+    SwiftName: NSF3FunctionKey
+  - Name: NSF4FunctionKey
+    SwiftName: NSF4FunctionKey
+  - Name: NSF5FunctionKey
+    SwiftName: NSF5FunctionKey
+  - Name: NSF6FunctionKey
+    SwiftName: NSF6FunctionKey
+  - Name: NSF7FunctionKey
+    SwiftName: NSF7FunctionKey
+  - Name: NSF8FunctionKey
+    SwiftName: NSF8FunctionKey
+  - Name: NSF9FunctionKey
+    SwiftName: NSF9FunctionKey
+  - Name: NSFindFunctionKey
+    SwiftName: NSFindFunctionKey
   - Name: NSFitPagination
     Availability: nonswift
     AvailabilityMsg: "prefer 'fitPagination'"
+  - Name: NSFormFeedCharacter
+    SwiftName: NSFormFeedCharacter
+  - Name: NSHelpFunctionKey
+    SwiftName: NSHelpFunctionKey
+  - Name: NSHomeFunctionKey
+    SwiftName: NSHomeFunctionKey
   - Name: NSHourMinuteDatePickerElementFlag
     Availability: nonswift
     AvailabilityMsg: "prefer 'hourMinuteDatePickerElementFlag'"
   - Name: NSHourMinuteSecondDatePickerElementFlag
     Availability: nonswift
     AvailabilityMsg: "prefer 'hourMinuteSecondDatePickerElementFlag'"
+  - Name: NSInsertCharFunctionKey
+    SwiftName: NSInsertCharFunctionKey
+  - Name: NSInsertFunctionKey
+    SwiftName: NSInsertFunctionKey
+  - Name: NSInsertLineFunctionKey
+    SwiftName: NSInsertLineFunctionKey
+  - Name: NSLeftArrowFunctionKey
+    SwiftName: NSLeftArrowFunctionKey
   - Name: NSLineCapStyleButt
     SwiftName: buttLineCapStyle
   - Name: NSLineCapStyleRound
@@ -4194,15 +4310,25 @@
     SwiftName: miterLineJoinStyle
   - Name: NSLineJoinStyleRound
     SwiftName: roundLineJoinStyle
+  - Name: NSLineSeparatorCharacter
+    SwiftName: NSLineSeparatorCharacter
   - Name: NSLineToBezierPathElement
     Availability: nonswift
     AvailabilityMsg: "prefer 'lineToBezierPathElement'"
+  - Name: NSMenuFunctionKey
+    SwiftName: NSMenuFunctionKey
   - Name: NSMiterLineJoinStyle
     Availability: nonswift
     AvailabilityMsg: "prefer 'miterLineJoinStyle'"
+  - Name: NSModeSwitchFunctionKey
+    SwiftName: NSModeSwitchFunctionKey
   - Name: NSMoveToBezierPathElement
     Availability: nonswift
     AvailabilityMsg: "prefer 'moveToBezierPathElement'"
+  - Name: NSNewlineCharacter
+    SwiftName: NSNewlineCharacter
+  - Name: NSNextFunctionKey
+    SwiftName: NSNextFunctionKey
   - Name: NSNonZeroWindingRule
     Availability: nonswift
     AvailabilityMsg: "prefer 'nonZeroWindingRule'"
@@ -4214,6 +4340,20 @@
     SwiftName: NSOpenGLGORetainRenderers
   - Name: NSOpenGLGOUseBuildCache
     SwiftName: NSOpenGLGOUseBuildCache
+  - Name: NSPageDownFunctionKey
+    SwiftName: NSPageDownFunctionKey
+  - Name: NSPageUpFunctionKey
+    SwiftName: NSPageUpFunctionKey
+  - Name: NSParagraphSeparatorCharacter
+    SwiftName: NSParagraphSeparatorCharacter
+  - Name: NSPauseFunctionKey
+    SwiftName: NSPauseFunctionKey
+  - Name: NSPrevFunctionKey
+    SwiftName: NSPrevFunctionKey
+  - Name: NSPrintFunctionKey
+    SwiftName: NSPrintFunctionKey
+  - Name: NSPrintScreenFunctionKey
+    SwiftName: NSPrintScreenFunctionKey
   - Name: NSPrintingPaginationModeAutomatic
     SwiftName: autoPagination
   - Name: NSPrintingPaginationModeClip
@@ -4223,18 +4363,36 @@
   - Name: NSRangeDateMode
     Availability: nonswift
     AvailabilityMsg: "prefer 'rangeDateMode'"
+  - Name: NSRedoFunctionKey
+    SwiftName: NSRedoFunctionKey
+  - Name: NSResetFunctionKey
+    SwiftName: NSResetFunctionKey
+  - Name: NSRightArrowFunctionKey
+    SwiftName: NSRightArrowFunctionKey
   - Name: NSRoundLineCapStyle
     Availability: nonswift
     AvailabilityMsg: "prefer 'roundLineCapStyle'"
   - Name: NSRoundLineJoinStyle
     Availability: nonswift
     AvailabilityMsg: "prefer 'roundLineJoinStyle'"
+  - Name: NSScrollLockFunctionKey
+    SwiftName: NSScrollLockFunctionKey
+  - Name: NSSelectFunctionKey
+    SwiftName: NSSelectFunctionKey
   - Name: NSSingleDateMode
     Availability: nonswift
     AvailabilityMsg: "prefer 'singleDateMode'"
   - Name: NSSquareLineCapStyle
     Availability: nonswift
     AvailabilityMsg: "prefer 'squareLineCapStyle'"
+  - Name: NSStopFunctionKey
+    SwiftName: NSStopFunctionKey
+  - Name: NSSysReqFunctionKey
+    SwiftName: NSSysReqFunctionKey
+  - Name: NSSystemFunctionKey
+    SwiftName: NSSystemFunctionKey
+  - Name: NSTabCharacter
+    SwiftName: NSTabCharacter
   - Name: NSTextFieldAndStepperDatePickerStyle
     Availability: nonswift
     AvailabilityMsg: "prefer 'textFieldAndStepperDatePickerStyle'"
@@ -4252,6 +4410,12 @@
     SwiftName: styleSingle
   - Name: NSUnderlineStyleThick
     SwiftName: styleThick
+  - Name: NSUndoFunctionKey
+    SwiftName: NSUndoFunctionKey
+  - Name: NSUpArrowFunctionKey
+    SwiftName: NSUpArrowFunctionKey
+  - Name: NSUserFunctionKey
+    SwiftName: NSUserFunctionKey
   - Name: NSWindingRuleEvenOdd
     SwiftName: evenOddWindingRule
   - Name: NSWindingRuleNonZero
@@ -6880,6 +7044,12 @@
 Enumerators:
 - Name: NSAttachmentCharacter
   SwiftName: NSTextAttachment.character
+- Name: NSBackTabCharacter
+  SwiftName: NSEvent.SpecialKey.backTab.rawValue
+- Name: NSBackspaceCharacter
+  SwiftName: NSEvent.SpecialKey.backspace.rawValue
+- Name: NSBeginFunctionKey
+  SwiftName: NSEvent.SpecialKey.begin.rawValue
 - Name: NSBitmapImageFileTypeBMP
   SwiftName: bmp
 - Name: NSBitmapImageFileTypeGIF
@@ -6892,14 +7062,108 @@
   SwiftName: png
 - Name: NSBitmapImageFileTypeTIFF
   SwiftName: tiff
+- Name: NSBreakFunctionKey
+  SwiftName: NSEvent.SpecialKey.`break`.rawValue
+- Name: NSCarriageReturnCharacter
+  SwiftName: NSEvent.SpecialKey.carriageReturn.rawValue
+- Name: NSClearDisplayFunctionKey
+  SwiftName: NSEvent.SpecialKey.clearDisplay.rawValue
+- Name: NSClearLineFunctionKey
+  SwiftName: NSEvent.SpecialKey.clearLine.rawValue
 - Name: NSCloudKitSharingServiceStandard
   SwiftName: standard
+- Name: NSDeleteCharFunctionKey
+  SwiftName: NSEvent.SpecialKey.deleteCharacter.rawValue
+- Name: NSDeleteCharacter
+  SwiftName: NSEvent.SpecialKey.delete.rawValue
+- Name: NSDeleteFunctionKey
+  SwiftName: NSEvent.SpecialKey.deleteForward.rawValue
+- Name: NSDeleteLineFunctionKey
+  SwiftName: NSEvent.SpecialKey.deleteLine.rawValue
 - Name: NSDisplayGamutP3
   SwiftName: p3
 - Name: NSDisplayGamutSRGB
   SwiftName: sRGB
 - Name: NSDisplayWindowRunLoopOrdering
   SwiftName: NSApplication.displayWindowRunLoopOrdering
+- Name: NSDownArrowFunctionKey
+  SwiftName: NSEvent.SpecialKey.downArrow.rawValue
+- Name: NSEndFunctionKey
+  SwiftName: NSEvent.SpecialKey.end.rawValue
+- Name: NSEnterCharacter
+  SwiftName: NSEvent.SpecialKey.enter.rawValue
+- Name: NSExecuteFunctionKey
+  SwiftName: NSEvent.SpecialKey.execute.rawValue
+- Name: NSF10FunctionKey
+  SwiftName: NSEvent.SpecialKey.f10.rawValue
+- Name: NSF11FunctionKey
+  SwiftName: NSEvent.SpecialKey.f11.rawValue
+- Name: NSF12FunctionKey
+  SwiftName: NSEvent.SpecialKey.f12.rawValue
+- Name: NSF13FunctionKey
+  SwiftName: NSEvent.SpecialKey.f13.rawValue
+- Name: NSF14FunctionKey
+  SwiftName: NSEvent.SpecialKey.f14.rawValue
+- Name: NSF15FunctionKey
+  SwiftName: NSEvent.SpecialKey.f15.rawValue
+- Name: NSF16FunctionKey
+  SwiftName: NSEvent.SpecialKey.f16.rawValue
+- Name: NSF17FunctionKey
+  SwiftName: NSEvent.SpecialKey.f17.rawValue
+- Name: NSF18FunctionKey
+  SwiftName: NSEvent.SpecialKey.f18.rawValue
+- Name: NSF19FunctionKey
+  SwiftName: NSEvent.SpecialKey.f19.rawValue
+- Name: NSF1FunctionKey
+  SwiftName: NSEvent.SpecialKey.f1.rawValue
+- Name: NSF20FunctionKey
+  SwiftName: NSEvent.SpecialKey.f20.rawValue
+- Name: NSF21FunctionKey
+  SwiftName: NSEvent.SpecialKey.f21.rawValue
+- Name: NSF22FunctionKey
+  SwiftName: NSEvent.SpecialKey.f22.rawValue
+- Name: NSF23FunctionKey
+  SwiftName: NSEvent.SpecialKey.f23.rawValue
+- Name: NSF24FunctionKey
+  SwiftName: NSEvent.SpecialKey.f24.rawValue
+- Name: NSF25FunctionKey
+  SwiftName: NSEvent.SpecialKey.f25.rawValue
+- Name: NSF26FunctionKey
+  SwiftName: NSEvent.SpecialKey.f26.rawValue
+- Name: NSF27FunctionKey
+  SwiftName: NSEvent.SpecialKey.f27.rawValue
+- Name: NSF28FunctionKey
+  SwiftName: NSEvent.SpecialKey.f28.rawValue
+- Name: NSF29FunctionKey
+  SwiftName: NSEvent.SpecialKey.f29.rawValue
+- Name: NSF2FunctionKey
+  SwiftName: NSEvent.SpecialKey.f2.rawValue
+- Name: NSF30FunctionKey
+  SwiftName: NSEvent.SpecialKey.f30.rawValue
+- Name: NSF31FunctionKey
+  SwiftName: NSEvent.SpecialKey.f31.rawValue
+- Name: NSF32FunctionKey
+  SwiftName: NSEvent.SpecialKey.f32.rawValue
+- Name: NSF33FunctionKey
+  SwiftName: NSEvent.SpecialKey.f33.rawValue
+- Name: NSF34FunctionKey
+  SwiftName: NSEvent.SpecialKey.f34.rawValue
+- Name: NSF35FunctionKey
+  SwiftName: NSEvent.SpecialKey.f35.rawValue
+- Name: NSF3FunctionKey
+  SwiftName: NSEvent.SpecialKey.f3.rawValue
+- Name: NSF4FunctionKey
+  SwiftName: NSEvent.SpecialKey.f4.rawValue
+- Name: NSF5FunctionKey
+  SwiftName: NSEvent.SpecialKey.f5.rawValue
+- Name: NSF6FunctionKey
+  SwiftName: NSEvent.SpecialKey.f6.rawValue
+- Name: NSF7FunctionKey
+  SwiftName: NSEvent.SpecialKey.f7.rawValue
+- Name: NSF8FunctionKey
+  SwiftName: NSEvent.SpecialKey.f8.rawValue
+- Name: NSF9FunctionKey
+  SwiftName: NSEvent.SpecialKey.f9.rawValue
 - Name: NSFPCurrentField
   Availability: nonswift
 - Name: NSFPPreviewButton
@@ -6914,6 +7178,8 @@
   Availability: nonswift
 - Name: NSFPSizeTitle
   Availability: nonswift
+- Name: NSFindFunctionKey
+  SwiftName: NSEvent.SpecialKey.find.rawValue
 - Name: NSFontAssetDownloadError
   SwiftPrivate: true
 - Name: NSFontDescriptorTraitBold
@@ -6960,6 +7226,18 @@
   SwiftName: allModes
 - Name: NSFontPanelModesMaskStandardModes
   SwiftName: standardModes
+- Name: NSFormFeedCharacter
+  SwiftName: NSEvent.SpecialKey.formFeed.rawValue
+- Name: NSHelpFunctionKey
+  SwiftName: NSEvent.SpecialKey.help.rawValue
+- Name: NSHomeFunctionKey
+  SwiftName: NSEvent.SpecialKey.home.rawValue
+- Name: NSInsertCharFunctionKey
+  SwiftName: NSEvent.SpecialKey.insertCharacter.rawValue
+- Name: NSInsertFunctionKey
+  SwiftName: NSEvent.SpecialKey.insert.rawValue
+- Name: NSInsertLineFunctionKey
+  SwiftName: NSEvent.SpecialKey.insertLine.rawValue
 - Name: NSLayoutAttributeBaseline
   Availability: nonswift
   AvailabilityMsg: "Use '.lastBaseline' instead"
@@ -6968,6 +7246,18 @@
   AvailabilityMsg: "Use '.alignAllLastBaseline' instead"
 - Name: NSLayoutFormatDirectionLeadingToTrailing
   SwiftName: directionLeadingToTrailing
+- Name: NSLeftArrowFunctionKey
+  SwiftName: NSEvent.SpecialKey.leftArrow.rawValue
+- Name: NSLineSeparatorCharacter
+  SwiftName: NSEvent.SpecialKey.lineSeparator.rawValue
+- Name: NSMenuFunctionKey
+  SwiftName: NSEvent.SpecialKey.menu.rawValue
+- Name: NSModeSwitchFunctionKey
+  SwiftName: NSEvent.SpecialKey.modeSwitch.rawValue
+- Name: NSNewlineCharacter
+  SwiftName: NSEvent.SpecialKey.newline.rawValue
+- Name: NSNextFunctionKey
+  SwiftName: NSEvent.SpecialKey.next.rawValue
 - Name: NSOpenGLGOClearFormatCache
   SwiftName: "NSOpenGLGlobalOption.clearFormatCache"
 - Name: NSOpenGLGOFormatCacheSize
@@ -6976,16 +7266,40 @@
   SwiftName: "NSOpenGLGlobalOption.retainRenderers"
 - Name: NSOpenGLGOUseBuildCache
   SwiftName: "NSOpenGLGlobalOption.useBuildCache"
+- Name: NSPageDownFunctionKey
+  SwiftName: NSEvent.SpecialKey.pageDown.rawValue
+- Name: NSPageUpFunctionKey
+  SwiftName: NSEvent.SpecialKey.pageUp.rawValue
+- Name: NSParagraphSeparatorCharacter
+  SwiftName: NSEvent.SpecialKey.paragraphSeparator.rawValue
 - Name: NSPasteboardReadingAsData
   SwiftName: asData
+- Name: NSPauseFunctionKey
+  SwiftName: NSEvent.SpecialKey.pause.rawValue
+- Name: NSPrevFunctionKey
+  SwiftName: NSEvent.SpecialKey.prev.rawValue
+- Name: NSPrintFunctionKey
+  SwiftName: NSEvent.SpecialKey.print.rawValue
+- Name: NSPrintScreenFunctionKey
+  SwiftName: NSEvent.SpecialKey.printScreen.rawValue
 - Name: NSPrintingPaginationModeAutomatic
   SwiftName: automatic
 - Name: NSPrintingPaginationModeClip
   SwiftName: clip
 - Name: NSPrintingPaginationModeFit
   SwiftName: fit
+- Name: NSRedoFunctionKey
+  SwiftName: NSEvent.SpecialKey.redo.rawValue
 - Name: NSResetCursorRectsRunLoopOrdering
   SwiftName: NSApplication.resetCursorRectsRunLoopOrdering
+- Name: NSResetFunctionKey
+  SwiftName: NSEvent.SpecialKey.reset.rawValue
+- Name: NSRightArrowFunctionKey
+  SwiftName: NSEvent.SpecialKey.rightArrow.rawValue
+- Name: NSScrollLockFunctionKey
+  SwiftName: NSEvent.SpecialKey.scrollLock.rawValue
+- Name: NSSelectFunctionKey
+  SwiftName: NSEvent.SpecialKey.select.rawValue
 - Name: NSServiceApplicationLaunchFailedError
   SwiftPrivate: true
 - Name: NSServiceApplicationNotFoundError
@@ -7014,6 +7328,12 @@
   SwiftName: spelling
 - Name: NSSpringLoadingDisabled
   SwiftName: disabled
+- Name: NSStopFunctionKey
+  SwiftName: NSEvent.SpecialKey.stop.rawValue
+- Name: NSSysReqFunctionKey
+  SwiftName: NSEvent.SpecialKey.sysReq.rawValue
+- Name: NSSystemFunctionKey
+  SwiftName: NSEvent.SpecialKey.system.rawValue
 - Name: NSTIFFCompressionCCITTFAX3
   SwiftName: ccittfax3
 - Name: NSTIFFCompressionCCITTFAX4
@@ -7024,6 +7344,8 @@
   SwiftName: lzw
 - Name: NSTIFFCompressionNEXT
   SwiftName: next
+- Name: NSTabCharacter
+  SwiftName: NSEvent.SpecialKey.tab.rawValue
 - Name: NSTextMovementBacktab
   SwiftName: backtab
 - Name: NSTextMovementCancel
@@ -7056,8 +7378,14 @@
   SwiftName: single
 - Name: NSUnderlineStyleThick
   SwiftName: thick
+- Name: NSUndoFunctionKey
+  SwiftName: NSEvent.SpecialKey.undo.rawValue
+- Name: NSUpArrowFunctionKey
+  SwiftName: NSEvent.SpecialKey.upArrow.rawValue
 - Name: NSUpdateWindowsRunLoopOrdering
   SwiftName: NSApplication.updateWindowsRunLoopOrdering
+- Name: NSUserFunctionKey
+  SwiftName: NSEvent.SpecialKey.user.rawValue
 - Name: NSViewHeightSizable
   SwiftName: height
 - Name: NSViewMaxXMargin
@@ -8815,6 +9143,8 @@
   SwiftName: NSMenu.didRemoveItemNotification
 - Name: NSMenuDidSendActionNotification
   SwiftName: NSMenu.didSendActionNotification
+- Name: NSMenuItemImportFromDeviceIdentifier
+  SwiftName: NSMenuItem.importFromDeviceIdentifier
 - Name: NSMenuWillSendActionNotification
   SwiftName: NSMenu.willSendActionNotification
 - Name: NSMinValueBinding
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h	2018-06-14 00:37:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h	2018-06-28 00:40:12.000000000 -0400
@@ -36,10 +36,10 @@
     /*All instance variables are private*/
     id _controlView APPKIT_IVAR;
     struct __ICFlags {
-        unsigned int _unused:22;
+        unsigned int _unused:21;
         unsigned int _animates:1;
         unsigned int _align:4;
-        unsigned int _scale:2;
+        unsigned int _scale:3;
         unsigned int _style:3;
     } _icFlags APPKIT_IVAR;
     struct _NSImageCellAnimationState *_animationState APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2018-06-14 00:37:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2018-06-28 00:40:12.000000000 -0400
@@ -148,6 +148,8 @@
 @property (nullable, readonly, strong) NSMenuItem *enclosingMenuItem NS_AVAILABLE_MAC(10_5);
 @end
 
+APPKIT_EXTERN NSUserInterfaceItemIdentifier const NSMenuItemImportFromDeviceIdentifier NS_AVAILABLE_MAC(10_14); // Continuity Camera menu item.
+
 // The NSMenuItem protocol is deprecated.  Use the NSMenuItem class in your code.
 #if defined(__GNUC__) && (__GNUC__ >= 4) && (__GNUC_MINOR__ >= 2)
 NS_DEPRECATED_MAC(10_0, 10_6)
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2018-06-14 00:37:59.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2018-06-28 00:40:13.000000000 -0400
@@ -25,25 +25,28 @@
 
 /* built-in sharing services
  */
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnFacebook NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTwitter NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnSinaWeibo NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTencentWeibo NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnLinkedIn NS_AVAILABLE_MAC(10_9);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameComposeEmail NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameComposeMessage NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameSendViaAirDrop NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToSafariReadingList NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToIPhoto NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToAperture NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsTwitterProfileImage NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsFacebookProfileImage NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsLinkedInProfileImage NS_AVAILABLE_MAC(10_9);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsDesktopPicture NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostImageOnFlickr NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnVimeo NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnYouku NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnTudou NS_AVAILABLE_MAC(10_8);
+
+/* Formerly built-in sharing services. Deprecated as of 10.14
+ */
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnFacebook NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTwitter NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnSinaWeibo NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTencentWeibo NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnLinkedIn NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsTwitterProfileImage NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsFacebookProfileImage NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsLinkedInProfileImage NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostImageOnFlickr NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnVimeo NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnYouku NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnTudou NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
 
 /* This service differs from other NSSharingServices in that it allows the user to establishes a persistent sharing session for the specified items with potentially many participants, instead of sending a copy of the items. You can invoke this service with an NSItemProvider that has registered a CKShare & CKContainer via either -registerCloudKitShare:container: or -registerCloudKitShareWithPreparationHandler:. (Registering other types on the same provider to enable other sharing services is allowed.)
  
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2018-06-14 00:37:59.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2018-06-28 00:40:13.000000000 -0400
@@ -21,7 +21,7 @@
 typedef NSString * NSSoundName NS_SWIFT_BRIDGED_TYPEDEF;
 typedef NSString * NSSoundPlaybackDeviceIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
-@interface NSSound : NSObject <NSCopying, NSCoding, NSPasteboardReading, NSPasteboardWriting>
+@interface NSSound : NSObject <NSCopying, NSSecureCoding, NSPasteboardReading, NSPasteboardWriting>
 {
 @private
     __weak id<NSSoundDelegate> _delegate APPKIT_IVAR;

```