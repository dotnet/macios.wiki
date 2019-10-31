#AppKit.framework

``` diff
diff -ruN /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h
--- /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2019-10-07 20:41:00.000000000 -0400
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2019-10-17 01:10:17.000000000 -0400
@@ -10,12 +10,13 @@
 #import <AppKit/NSApplication.h>
 
 NS_ASSUME_NONNULL_BEGIN
-API_UNAVAILABLE_BEGIN(ios)
 
 @class NSColor, NSEvent, NSImage;
+#if TARGET_OS_IPHONE
+@class UIImage;
+#endif
 
-static const NSAppKitVersion NSAppKitVersionNumberWithCursorSizeSupport = 682.0;
-
+API_AVAILABLE(macos(10.0), ios(13.0))
 @interface NSCursor : NSObject <NSCoding>
 
 /* Returns the application's current cursor. This is not necessarily the cursor that is currently being displayed on the system. If you need the currently displayed cursor, use currentSystemCursor.
@@ -49,29 +50,42 @@
 @property (class, readonly, strong) NSCursor *contextualMenuCursor API_AVAILABLE(macos(10.6));
 @property (class, readonly, strong) NSCursor *IBeamCursorForVerticalLayout API_AVAILABLE(macos(10.7));
 
+#if !TARGET_OS_IPHONE
 - (instancetype)initWithImage:(NSImage *)newImage hotSpot:(NSPoint)point NS_DESIGNATED_INITIALIZER;
+#else
+- (instancetype)initWithImage:(UIImage *)newImage hotSpot:(NSPoint)point NS_DESIGNATED_INITIALIZER;
+#endif
 - (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-- (instancetype)initWithImage:(NSImage *)newImage foregroundColorHint:(nullable NSColor *)fg backgroundColorHint:(nullable NSColor *)bg hotSpot:(NSPoint)hotSpot API_DEPRECATED("Color hints are ignored. Use -initWithImage:hotSpot: instead", macos(10.0,10.12));
-
 + (void)hide;
 + (void)unhide;
 + (void)setHiddenUntilMouseMoves:(BOOL)flag;
 + (void)pop;
 
+#if !TARGET_OS_IPHONE
 @property (readonly, strong) NSImage *image;
+#else
+@property (readonly, strong) UIImage *image;
+#endif
 @property (readonly) NSPoint hotSpot;
+
 - (void)push;
 - (void)pop;
 - (void)set;
+
+@end
+
+API_UNAVAILABLE_BEGIN(ios)
+static const NSAppKitVersion NSAppKitVersionNumberWithCursorSizeSupport = 682.0;
+@interface NSCursor (NSDeprecated)
+- (instancetype)initWithImage:(NSImage *)newImage foregroundColorHint:(nullable NSColor *)fg backgroundColorHint:(nullable NSColor *)bg hotSpot:(NSPoint)hotSpot API_DEPRECATED("Color hints are ignored. Use -initWithImage:hotSpot: instead", macos(10.0,10.12));
 - (void)setOnMouseExited:(BOOL)flag API_DEPRECATED("setOnMouseExited is unused and should not be called", macos(10.0,10.13));
 - (void)setOnMouseEntered:(BOOL)flag API_DEPRECATED("setOnMouseEntered is unused and should not be called", macos(10.0,10.13));
 @property (getter=isSetOnMouseExited, readonly) BOOL setOnMouseExited API_DEPRECATED("isSetOnMouseExited is unused", macos(10.0,10.13));
 @property (getter=isSetOnMouseEntered, readonly) BOOL setOnMouseEntered API_DEPRECATED("isSetOnMouseEntered is unused", macos(10.0,10.13));
 - (void)mouseEntered:(NSEvent *)event API_DEPRECATED("mouseEntered: is unused and should not be called", macos(10.0,10.13));
 - (void)mouseExited:(NSEvent *)event API_DEPRECATED("mouseExited: is unused and should not be called", macos(10.0,10.13));
-
 @end
-
 API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END

```