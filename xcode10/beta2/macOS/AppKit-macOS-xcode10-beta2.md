#AppKit.framework
##Chris 
``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-05-28 21:35:27.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-06-14 00:30:42.000000000 -0400
@@ -3906,6 +3906,18 @@
       Parameters:
       - Position: 0
         Type: "id _Nonnull"
+  - Name: NSObject
+    Methods:
+    - Selector: "objectDidBeginEditing:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "id _Nonnull"
+    - Selector: "objectDidEndEditing:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "id _Nonnull"
   - Name: NSResponder
     Methods:
     - Selector: "tryToPerform:with:"
@@ -4007,6 +4019,8 @@
     EnumKind: NSEnum
   - Name: NSLineBreakMode
     SwiftName: NSParagraphStyle.LineBreakMode
+  - Name: NSOpenGLGlobalOption
+    EnumKind: none
   - Name: NSUnderlineStyle
     EnumKind: NSEnum
   Typedefs:
@@ -4100,6 +4114,8 @@
     SwiftName: NSWindow.TabbingIdentifier
     SwiftWrapper: struct
   Enumerators:
+  - Name: NSAttachmentCharacter
+    SwiftName: NSAttachmentCharacter
   - Name: NSAutoPagination
     Availability: nonswift
     AvailabilityMsg: "prefer 'autoPagination'"
@@ -4190,6 +4206,14 @@
   - Name: NSNonZeroWindingRule
     Availability: nonswift
     AvailabilityMsg: "prefer 'nonZeroWindingRule'"
+  - Name: NSOpenGLGOClearFormatCache
+    SwiftName: NSOpenGLGOClearFormatCache
+  - Name: NSOpenGLGOFormatCacheSize
+    SwiftName: NSOpenGLGOFormatCacheSize
+  - Name: NSOpenGLGORetainRenderers
+    SwiftName: NSOpenGLGORetainRenderers
+  - Name: NSOpenGLGOUseBuildCache
+    SwiftName: NSOpenGLGOUseBuildCache
   - Name: NSPrintingPaginationModeAutomatic
     SwiftName: autoPagination
   - Name: NSPrintingPaginationModeClip
@@ -4245,6 +4269,8 @@
     SwiftName: "sectionFooter"
   - Name: NSCollectionElementKindSectionHeader
     SwiftName: "sectionHeader"
+  - Name: NSEventTrackingRunLoopMode
+    SwiftName: eventTrackingRunLoopMode
   - Name: NSImageNameActionTemplate
     SwiftName: "NSImage.Name.actionTemplate"
   - Name: NSImageNameAddTemplate
@@ -4523,6 +4549,8 @@
     SwiftName: "NSImage.Name.userGroup"
   - Name: NSImageNameUserGuest
     SwiftName: "NSImage.Name.userGuest"
+  - Name: NSModalPanelRunLoopMode
+    SwiftName: modalPanelRunLoopMode
 Classes:
 - Name: NSATSTypesetter
   Methods:
@@ -5306,12 +5334,6 @@
   - Selector: "validateMenuItem:"
     MethodKind: Instance
     SwiftName: validateMenuItem(_:)
-  - Selector: "validateToolbarItem:"
-    MethodKind: Class
-    SwiftName: validateToolbarItem(_:)
-  - Selector: "validateToolbarItem:"
-    MethodKind: Instance
-    SwiftName: validateToolbarItem(_:)
   - Selector: "valueClassForBinding:"
     MethodKind: Class
     SwiftName: valueClassForBinding(_:)
@@ -6250,6 +6272,8 @@
   SwiftName: NSMenu.Properties
 - Name: NSOpenGLContextParameter
   SwiftName: NSOpenGLContext.Parameter
+- Name: NSOpenGLGlobalOption
+  EnumKind: NSEnum
 - Name: NSPDFPanelOptions
   SwiftName: NSPDFPanel.Options
 - Name: NSPageControllerTransitionStyle
@@ -6854,6 +6878,8 @@
 - Name: _VFlags
   Availability: nonswift
 Enumerators:
+- Name: NSAttachmentCharacter
+  SwiftName: NSTextAttachment.character
 - Name: NSBitmapImageFileTypeBMP
   SwiftName: bmp
 - Name: NSBitmapImageFileTypeGIF
@@ -6942,6 +6968,14 @@
   AvailabilityMsg: "Use '.alignAllLastBaseline' instead"
 - Name: NSLayoutFormatDirectionLeadingToTrailing
   SwiftName: directionLeadingToTrailing
+- Name: NSOpenGLGOClearFormatCache
+  SwiftName: "NSOpenGLGlobalOption.clearFormatCache"
+- Name: NSOpenGLGOFormatCacheSize
+  SwiftName: "NSOpenGLGlobalOption.formatCacheSize"
+- Name: NSOpenGLGORetainRenderers
+  SwiftName: "NSOpenGLGlobalOption.retainRenderers"
+- Name: NSOpenGLGOUseBuildCache
+  SwiftName: "NSOpenGLGlobalOption.useBuildCache"
 - Name: NSPasteboardReadingAsData
   SwiftName: asData
 - Name: NSPrintingPaginationModeAutomatic
@@ -8181,6 +8215,8 @@
   AvailabilityMsg: "prefer 'evenOdd'"
 - Name: NSEventDurationForever
   SwiftName: NSEvent.foreverDuration
+- Name: NSEventTrackingRunLoopMode
+  SwiftName: eventTracking
 - Name: NSExcludedElementsDocumentAttribute
   SwiftName: excludedElements
 - Name: NSExcludedKeysBinding
@@ -8797,6 +8833,8 @@
   AvailabilityMsg: "Use NSControl.StateValue.mixed"
 - Name: NSMixedStateImageBinding
   SwiftName: mixedStateImage
+- Name: NSModalPanelRunLoopMode
+  SwiftName: modalPanel
 - Name: NSModalPanelWindowLevel
   SwiftName: modalPanel
 - Name: NSModificationTimeDocumentAttribute
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2018-05-28 21:39:29.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2018-06-14 00:37:57.000000000 -0400
@@ -37,7 +37,7 @@
     NSBezierPathElementClosePath
 };
 
-@interface NSBezierPath : NSObject <NSCopying, NSCoding>
+@interface NSBezierPath : NSObject <NSCopying, NSSecureCoding>
 {
     @private
     NSInteger _elementCount APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2018-05-28 21:39:30.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2018-06-14 00:37:58.000000000 -0400
@@ -48,7 +48,7 @@
 */
 
 NS_CLASS_AVAILABLE(10_5, NA)
-@interface NSGradient : NSObject <NSCopying, NSCoding> {
+@interface NSGradient : NSObject <NSCopying, NSSecureCoding> {
 @private
     NSArray *_colorArray APPKIT_IVAR;
     NSColorSpace *_colorSpace APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-05-28 21:39:30.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-06-14 00:37:58.000000000 -0400
@@ -14,14 +14,14 @@
 @class NSData, NSView, NSScreen;
 
 /* Option names for NSOpenGLSetOption() and NSOpenGLGetOption() */
-typedef enum {
+typedef NS_ENUM(uint32_t, NSOpenGLGlobalOption) {
 	NSOpenGLGOFormatCacheSize  = 501,	/* Set the size of the pixel format cache        */
 	NSOpenGLGOClearFormatCache = 502,	/* Reset the pixel format cache if true          */
 	NSOpenGLGORetainRenderers  = 503,	/* Whether to retain loaded renderers in memory  */
 	NSOpenGLGOUseBuildCache    = 506,	/* Enable the function compilation block cache.  Off by default.  Must be enabled at startup. */
 
 	NSOpenGLGOResetLibrary NS_ENUM_DEPRECATED_MAC(10_0, 10_4) = 504
-} NSOpenGLGlobalOption;
+};
 
 
 /*
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2018-05-28 21:39:30.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2018-06-14 00:37:59.000000000 -0400
@@ -54,9 +54,10 @@
 @class NSSavePanelAuxiliary;
 
 @interface NSSavePanel : NSPanel {
-@protected
     // All instance variables should be considered private
+@private
     id       _reservedID2 APPKIT_IVAR;
+@protected
     NSView  *_accessoryView APPKIT_IVAR;
     NSArray *_allowedFileTypes APPKIT_IVAR;
     NSString *_validatedPosixName APPKIT_IVAR;
@@ -64,14 +65,18 @@
         
     IBOutlet NSTextField  *_messageTextField APPKIT_IVAR;
     IBOutlet NSView       *_savePane APPKIT_IVAR;
+@private
     id _reservedID6 APPKIT_IVAR;
+@protected
     IBOutlet NSView       *_savePaneTopPartsContainer APPKIT_IVAR;
     IBOutlet NSTextField  *_nameField APPKIT_IVAR;
     IBOutlet NSTextField  *_nameFieldLabel APPKIT_IVAR;
-    IBOutlet NSButton     *_expansionButton APPKIT_IVAR;
+@private
+    id _reservedID7 APPKIT_IVAR;
     id _reservedID3 APPKIT_IVAR;
     id _reservedID4 APPKIT_IVAR;
     id _reservedID5 APPKIT_IVAR;
+@protected
     IBOutlet NSView       *_navViewContainer APPKIT_IVAR;
     IBOutlet NSView       *_accessoryViewContainer APPKIT_IVAR;
     IBOutlet NSView       *_bottomControlsContainer APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2018-05-28 21:39:31.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2018-06-14 00:37:59.000000000 -0400
@@ -15,7 +15,7 @@
 
 @class NSColor;
 
-@interface NSShadow : NSObject <NSCopying, NSCoding> {
+@interface NSShadow : NSObject <NSCopying, NSSecureCoding> {
     /*All instance variables are private*/
     NSUInteger _shadowFlags APPKIT_IVAR;
     NSSize _shadowOffset APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2018-05-28 21:39:31.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2018-06-14 00:37:59.000000000 -0400
@@ -26,7 +26,7 @@
     
     __weak id <NSTouchBarDelegate> _delegate APPKIT_IVAR;
     
-    NSCache *_itemCache APPKIT_IVAR;
+    NSMutableDictionary *_itemCache APPKIT_IVAR;
     
     NSInteger _visibilityCount APPKIT_IVAR;
     
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h	2018-05-28 21:39:31.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h	2018-06-14 00:38:00.000000000 -0400
@@ -50,7 +50,7 @@
     NSBundle *_nibBundle APPKIT_IVAR;
     id _representedObject APPKIT_IVAR;
     NSString *_title APPKIT_IVAR;
-    IBOutlet NSView *view APPKIT_IVAR;
+    NSView *view APPKIT_IVAR;
     NSArray *_topLevelObjects APPKIT_IVAR;
     NSPointerArray *_editors APPKIT_IVAR;
     id _autounbinder APPKIT_IVAR;
@@ -89,7 +89,7 @@
 
 /* The default implementation of the getter first invokes [self loadView] if the view hasn't been set yet. After -loadView is called, -viewDidLoad will be called. The setter can be used to assign a view that's created in a different manner than what -view's default implementation would do.
 */
-@property (strong) NSView *view;
+@property (strong) IBOutlet NSView *view;
 
 /* The default implementation of this method invokes [self nibName] and [self nibBundle] and then uses the NSNib class to load the nib with this object as the file's owner. If the "view" outlet of the file's owner in the nib is properly connected, the regular nib loading machinery will send this object a -setView: message. You can override this method to customize how nib loading is done, including merely adding new behavior immediately before or immediately after nib loading done by the default implementation. One can also use viewDidLoad to modify things after the view has been loaded. You should not invoke this method from other objects unless you take care to avoid redundant invocations; NSViewController's default implement can handle them but overrides in subclasses might not. (Typically other objects should instead invoke -view and let the view controller do whatever it takes to fulfill the request.) In general, you should not call this method, and let NSViewController call it when needed. If you need it called, simply call [viewController view].
  
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-05-28 21:39:31.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-06-14 00:38:00.000000000 -0400
@@ -243,7 +243,7 @@
         unsigned int  delegateReturnsValidRequestor:1;
         unsigned int  lmouseupPending:1;
         unsigned int  rmouseupPending:1;
-        unsigned int  unused1:1;
+        unsigned int  hasColorSensitiveUI:1;
         unsigned int  wantsToRegDragTypes:1;
         unsigned int  sentInvalidateCursorRectsMsg:1;
         unsigned int  avoidsActivation:1;
@@ -608,7 +608,7 @@
 
 #pragma mark - NSViewController Support
 
-/* The main content view controller for the window. This provides the contentView of the window. Assigning this value will remove the existing contentView and will make the contentViewController.view the main contentView for the window. The default value is nil. The contentViewController only controls the contentView, and not the title of the window. The window title can easily be bound to the contentViewController with the following: [window bind:NSTitleBinding toObject:contentViewController withKeyPath:@"title" options:nil]. Setting the contentViewController will cause the window to resize based on the current size of the contentViewController. Autolayout should be used to restrict the size of the window. The value of the contentViewController is encoded in the NIB. Directly assigning a contentView will clear out the rootViewController.
+/* The main content view controller for the window. This provides the contentView of the window. Assigning this value will remove the existing contentView and will make the contentViewController.view the main contentView for the window. The default value is nil. The contentViewController only controls the contentView, and not the title of the window. The window title can easily be bound to the contentViewController with the following: [window bind:NSTitleBinding toObject:contentViewController withKeyPath:@"title" options:nil]. Setting the contentViewController will cause the window to resize based on the current size of the contentViewController. Autolayout should be used to restrict the size of the window. The value of the contentViewController is encoded in the NIB. Directly assigning a contentView will clear out the contentViewController.
  */
 @property (nullable, strong) NSViewController *contentViewController NS_AVAILABLE_MAC(10_10);
 

```
