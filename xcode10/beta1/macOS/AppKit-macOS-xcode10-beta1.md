#AppKit.framework
## Chris

``` diff
/Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h

---
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-03-14 21:27:50.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-05-28 18:39:31.000000000 -0700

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
