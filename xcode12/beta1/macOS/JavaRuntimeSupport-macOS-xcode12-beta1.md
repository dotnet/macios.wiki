#JavaRuntimeSupport.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAccessibility.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAccessibility.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAccessibility.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAccessibility.h	2020-06-09 04:20:54.000000000 -0400
@@ -3,4 +3,11 @@
 //  Copyright 2011 Apple Inc. All rights reserved.
 //
 
-void JRSAccessibilityUnregisterUniqueIdForUIElement(id element);
+#import <JavaRuntimeSupport/JRSDefines.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
+
+JRS_BEGIN_DECLS
+
+JRS_EXPORT void JRSAccessibilityUnregisterUniqueIdForUIElement(id element);
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAppKitAWT.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAppKitAWT.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAppKitAWT.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSAppKitAWT.h	2020-06-09 04:20:54.000000000 -0400
@@ -6,13 +6,18 @@
 #import <Cocoa/Cocoa.h>
 #import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
+
 #define JRSAppNameKey @"JRSAppNameKey"
 #define JRSAppIsCommandLineKey @"JRSAppIsCommandLineKey"
 #define JRSAppIsUIElementKey @"JRSAppIsUIElementKey"
 #define JRSAppIsBackgroundOnlyKey @"JRSAppIsBackgroundOnlyKey"
 
+JRS_EXPORT
 @interface JRSAppKitAWT : NSObject { }
 + (id <NSApplicationDelegate>)awtAppDelegate;
 + (void) registerAWTAppWithOptions:(NSDictionary *)options;
 + (BOOL) markAppIsDaemon;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSCursor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSCursor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSCursor.h	2020-02-29 04:16:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSCursor.h	2020-06-09 04:20:53.000000000 -0400
@@ -4,6 +4,9 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
+
+JRS_BEGIN_DECLS
 
 @interface NSCursor (JavaRuntimeSupport)
 + (NSCursor *) javaBusyButClickableCursor;
@@ -14,3 +17,5 @@
 + (NSCursor *) javaMoveCursor;
 + (void) javaSetAllowsCursorSetInBackground:(BOOL)allows;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDefines.h	2020-06-09 04:20:54.000000000 -0400
@@ -4,8 +4,25 @@
  *
  */
 
-#ifdef __cplusplus
-#define JRS_EXTERN  extern "C"
-#else
-#define JRS_EXTERN  extern
-#endif
+#include <os/availability.h>
+#include <sys/cdefs.h>
+
+#define JRS_BEGIN_DECLS \
+    __BEGIN_DECLS \
+    API_UNAVAILABLE_BEGIN(ios)
+
+#define JRS_END_DECLS \
+    API_UNAVAILABLE_END \
+    __END_DECLS
+
+#define JRS_EXPORT __attribute__((visibility("default")))
+
+/* 2020 API audit of jdk7u, jdk8u, jdk9, jdk10, jdk11, and jdk(master)
+ * API not used in any of those are getting marked as JRS_DEPRECATED_2020
+ * API last used in Java 7 is getting marked as JRS_DEPRECATED_2020_7
+ * API last used in Java 11 is getting marked as JRS_DEPRECATED_2020_11
+ */
+
+#define JRS_DEPRECATED_2020 API_DEPRECATED("This functionality is longer supported as it does not seem to be used in Java 7+. It may be removed in a future version of macOS.", macos(10.10, 10.16))
+#define JRS_DEPRECATED_2020_7 API_DEPRECATED("This functionality is no longer supported as it does not seem to be used in Java 8+. It may be removed in a future version of macOS.", macos(10.10, 10.16))
+#define JRS_DEPRECATED_2020_11 API_DEPRECATED("This functionality is no longer supported as it does not seem to be used in modern versions of Java. It may be removed in a future version of macOS.", macos(10.10, 10.16))
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDrag.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDrag.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDrag.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSDrag.h	2020-06-09 04:20:54.000000000 -0400
@@ -4,8 +4,14 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
+
+JRS_EXPORT
 @interface JRSDrag : NSObject
 + (NSDragOperation) currentAllowableActions;
 + (NSUInteger) currentModifiers;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSEvent.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSEvent.h	2020-06-09 04:20:54.000000000 -0400
@@ -4,8 +4,13 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
+
+JRS_BEGIN_DECLS
 
 @interface NSEvent (JavaRuntimeSupport)
 - (unichar) deadKeyCharacter;
 - (BOOL) willBeHandledByComplexInputMethod;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSFont.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSFont.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSFont.h	2020-02-29 04:16:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSFont.h	2020-06-09 04:20:53.000000000 -0400
@@ -6,44 +6,47 @@
 //
 
 #import <ApplicationServices/ApplicationServices.h>
-#import <JavaVM/jni.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
 
 typedef uint32_t JRSFontRenderingStyle;
 
 
 // returns the desired text rendering style for sun.awt.SunHints
 // FRACTIONALMETRICS and TEXT_ANTIALIASING
-JRSFontRenderingStyle JRSFontGetRenderingStyleForHints(const jint fmHint, const jint aaHint);
+JRS_EXPORT JRSFontRenderingStyle JRSFontGetRenderingStyleForHints(const int fmHint, const int aaHint);
 
 // returns an altered style which is more appropriate for measuring, but not striking glyphs
 //JRSFontRenderingStyle JRSFontAlignStyleForMeasurement(const JRSFontRenderingStyle style);
 
-JRSFontRenderingStyle JRSFontAlignStyleForFractionalMeasurement(const JRSFontRenderingStyle style);
+JRS_EXPORT JRSFontRenderingStyle JRSFontAlignStyleForFractionalMeasurement(const JRSFontRenderingStyle style);
 
-JRSFontRenderingStyle JRSFontAlignStyleForIntegerMeasurement(JRSFontRenderingStyle style);
+JRS_EXPORT JRSFontRenderingStyle JRSFontAlignStyleForIntegerMeasurement(JRSFontRenderingStyle style) JRS_DEPRECATED_2020;
 
 // checks if this style represents a character strike that would returns a fractional sizes
-bool JRSFontStyleUsesFractionalMetrics(const JRSFontRenderingStyle style);
+JRS_EXPORT bool JRSFontStyleUsesFractionalMetrics(const JRSFontRenderingStyle style);
 
 // checks if this the style supports antialiasing
-bool JRSFontStyleIsAntialiased(const JRSFontRenderingStyle style);
+JRS_EXPORT bool JRSFontStyleIsAntialiased(const JRSFontRenderingStyle style) JRS_DEPRECATED_2020;
 
 
 // returns the text rendering style on a context
-JRSFontRenderingStyle JRSFontGetRenderingStyleForContext(const CGContextRef context);
+JRS_EXPORT JRSFontRenderingStyle JRSFontGetRenderingStyleForContext(const CGContextRef context);
 
 // applies a text rendering style onto a context
-void JRSFontSetRenderingStyleOnContext(const CGContextRef context, const JRSFontRenderingStyle style);
+JRS_EXPORT void JRSFontSetRenderingStyleOnContext(const CGContextRef context, const JRSFontRenderingStyle style);
 
 
 // creates or retains the provided font that can best cover the provided characters
-CTFontRef JRSFontCreateFallbackFontForCharacters(const CTFontRef font, const UTF16Char *unichars, const CFIndex length);
+JRS_EXPORT CTFontRef JRSFontCreateFallbackFontForCharacters(const CTFontRef font, const UTF16Char *unichars, const CFIndex length);
 
 // fills an array of advances for glyphs of a particular font, transform, and style
 //	returns the total distance of the glyph run
-CGFloat JRSFontGetAdvancesForGlyphsAndStyle(const CTFontRef font, const CGAffineTransform *tx, const JRSFontRenderingStyle style, const CGGlyph glyphs[], size_t count, CGSize advances[]);
+JRS_EXPORT CGFloat JRSFontGetAdvancesForGlyphsAndStyle(const CTFontRef font, const CGAffineTransform *tx, const JRSFontRenderingStyle style, const CGGlyph glyphs[], size_t count, CGSize advances[]) JRS_DEPRECATED_2020;
 
 // fills an array of bounding boxes for glyphs of a particular font, transform, and style
 //	returns the bounding box of the overall bounding rect of the glyph run
-CGRect JRSFontGetBoundingBoxesForGlyphsAndStyle(const CTFontRef font, const CGAffineTransform *tx, const JRSFontRenderingStyle style, const CGGlyph glyphs[], size_t count, CGRect bboxes[]);
+JRS_EXPORT CGRect JRSFontGetBoundingBoxesForGlyphsAndStyle(const CTFontRef font, const CGAffineTransform *tx, const JRSFontRenderingStyle style, const CGGlyph glyphs[], size_t count, CGRect bboxes[]);
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSInputMethodController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSInputMethodController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSInputMethodController.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSInputMethodController.h	2020-06-09 04:20:54.000000000 -0400
@@ -4,7 +4,11 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
+
+JRS_EXPORT
 @interface JRSInputMethodController : NSObject
 + (JRSInputMethodController *) controller;
 - (NSArray *) availableInputMethodLocales;
@@ -12,3 +16,5 @@
 - (NSString *) currentInputMethodLocale;
 - (void) setCurrentInputMethodForLocale:(NSString *)theLocale;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h	2020-02-29 04:16:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSLocalization.h	2020-06-09 04:20:53.000000000 -0400
@@ -3,6 +3,12 @@
 //  Copyright 2008-2011 Apple Inc. All rights reserved.
 //
 
-char *JRSCopyPrimaryLanguage(void);
-char *JRSCopyCanonicalLanguageForPrimaryLanguage(const char *primaryLanguage);
-void JRSSetDefaultLocalization(const char *primaryLanguage);
+#import <JavaRuntimeSupport/JRSDefines.h>
+
+JRS_BEGIN_DECLS
+
+JRS_EXPORT char *JRSCopyPrimaryLanguage(void) JRS_DEPRECATED_2020_7;
+JRS_EXPORT char *JRSCopyCanonicalLanguageForPrimaryLanguage(const char *primaryLanguage) JRS_DEPRECATED_2020_7;
+JRS_EXPORT void JRSSetDefaultLocalization(const char *primaryLanguage) JRS_DEPRECATED_2020_7;
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSMenu.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSMenu.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSMenu.h	2020-02-29 04:16:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSMenu.h	2020-06-09 04:20:54.000000000 -0400
@@ -6,9 +6,11 @@
 #import <Cocoa/Cocoa.h>
 #import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
 
-JRS_EXTERN NSString *JRSMenuDidReuseItemNotification;
+JRS_EXPORT extern NSString * const JRSMenuDidReuseItemNotification JRS_DEPRECATED_2020;
 
+JRS_EXPORT
 @protocol JRSMenuDelegate <NSObject>
 @optional
 - (void) handleJavaMouseEvent:(NSEvent *)event;
@@ -20,3 +22,5 @@
 - (void) setJavaMenuDelegate:(id <JRSMenuDelegate>)delegate;
 - (BOOL) isJavaMenu;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSProperties.h	2020-06-09 04:20:54.000000000 -0400
@@ -3,6 +3,12 @@
 //  Copyright 2008-2011 Apple Inc. All rights reserved.
 //
 
-char *JRSCopyOSName(void);
-char *JRSCopyOSVersion(void);
-char *JRSCopyOSJavaSupportVersion(void);
+#import <JavaRuntimeSupport/JRSDefines.h>
+
+JRS_BEGIN_DECLS
+
+JRS_EXPORT char *JRSCopyOSName(void) JRS_DEPRECATED_2020_7;
+JRS_EXPORT char *JRSCopyOSVersion(void) API_DEPRECATED_WITH_REPLACEMENT("[[NSProcessInfo processInfo] operatingSystemVersion]", macos(10.10, 10.16));
+JRS_EXPORT char *JRSCopyOSJavaSupportVersion(void) JRS_DEPRECATED_2020;
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSRemoteLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSRemoteLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSRemoteLayer.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSRemoteLayer.h	2020-06-09 04:20:54.000000000 -0400
@@ -5,19 +5,28 @@
 
 #import <Cocoa/Cocoa.h>
 #import <QuartzCore/QuartzCore.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
 
+JRS_EXPORT
+JRS_DEPRECATED_2020_11
 @protocol JRSRemoteLayer
 @property(readonly) uint32_t layerID;
 @end
 
+JRS_DEPRECATED_2020_11
 @interface CALayer (JavaRuntimeSupport)
-- (NSObject<JRSRemoteLayer> *) createRemoteLayerBoundTo:(mach_port_t)serverPort;
+- (NSObject<JRSRemoteLayer> *) createRemoteLayerBoundTo:(mach_port_t)serverPort NS_RETURNS_RETAINED;
 - (void) hostRemoteLayer:(uint32_t)layerID;
 @end
 
+JRS_EXPORT
+JRS_DEPRECATED_2020_11
 @interface JRSRenderServer : NSObject { }
 + (mach_port_t) startRenderServer;
 + (NSString *) sendRenderServer:(mach_port_t)serverPort;
 + (mach_port_t) recieveRenderServer:(NSString *)serverName;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSecurity.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSecurity.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSecurity.h	2020-02-29 04:16:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSecurity.h	2020-06-09 04:20:54.000000000 -0400
@@ -6,6 +6,9 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
+
+JRS_BEGIN_DECLS
 
 enum {
     JRSSecurityExecutableCodeSignatureMissing                    = 0,   // Unsigned executable
@@ -26,11 +29,15 @@
     JRSSecurityExecutionPolicyWarnPrompt     = 2,   // Warn user of potential issue
     JRSSecurityExecutionPolicyBlockExecution = 3,   // Do not execute
 };
-  
+
 typedef uint32_t JRSSecurityExecutionPolicy;
 
+JRS_EXPORT
+JRS_DEPRECATED_2020
 @interface JRSSecurity : NSObject
 
 + (JRSSecurityExecutionPolicy)executionPolicyForExecutableCodeSignatureEvaluation:(JRSSecurityExecutableCodeSignatureEvaluation) evaluation;
 
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSymbolicator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSymbolicator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSymbolicator.h	2020-02-29 04:16:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSSymbolicator.h	2020-06-09 04:20:53.000000000 -0400
@@ -4,8 +4,14 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
+
+JRS_EXPORT
 @interface JRSSymbolicator : NSObject
 + (JRSSymbolicator *)symbolicatorForPid:(pid_t)pid;
 - (uint64_t)addressForSymbol:(NSString *)symbolName;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIControl.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIControl.h	2020-06-09 04:20:54.000000000 -0400
@@ -4,79 +4,83 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
+JRS_BEGIN_DECLS
 
 typedef CFTypeRef JRSUIRendererRef;
 
 /* -----------------------------------------------------------------------------
- 
+
  JRSUIRendererCreate
- 
+
  Summary:	Creates an instance of a UI renderer.
- 
+
  Returns:
  - a reference to a UI renderer which is used to render and measure controls. It is the responsibility of the caller to release the renderer when it is no longer needed. The renderer must be disposed with JRSUIRendererRelease(). The renderer is a CFType, so it may be put into collections, CFRetain()'d and CFRelease()'d.
- 
+
  ----------------------------------------------------------------------------- */
-JRSUIRendererRef JRSUIRendererCreate();
+JRS_EXPORT JRSUIRendererRef JRSUIRendererCreate(void) CF_RETURNS_RETAINED;
 
 /* -----------------------------------------------------------------------------
- 
+
  JRSUIRendererRelease
- 
+
  Summary:	Disposes of an instance of a UI renderer.
- 
+
  Parameters:
  - renderer: A renderer to dispose of.
- 
+
  ----------------------------------------------------------------------------- */
-void JRSUIRendererRelease(JRSUIRendererRef renderer);
+JRS_EXPORT void JRSUIRendererRelease(JRSUIRendererRef renderer);
 
 
 
 typedef CFTypeRef JRSUIControlRef;
 
 /* -----------------------------------------------------------------------------
- 
+
  JRSUIControlCreate
- 
+
  Summary:	Creates an instance of a UI control.
- 
+
  Parameters:
  - isFlipped: determines if the UI control should be rendered and measured using a flipped coordinate system.
- 
+
  Returns:
  - a reference to a UI control which contains all of the properties of a specific UI component. It is the responsibility of the caller to release the control when it is no longer needed. The control must be disposed with JRSUIControlRelease(). The control is a CFType, so it may be put into collections, CFRetain()'d and CFRelease()'d.
- 
+
  ----------------------------------------------------------------------------- */
-JRSUIControlRef JRSUIControlCreate(Boolean isFlipped);
+JRS_EXPORT JRSUIControlRef JRSUIControlCreate(Boolean isFlipped) CF_RETURNS_RETAINED;
 
 /* -----------------------------------------------------------------------------
- 
+
  JRSUIControlRelease
- 
+
  Summary:	Disposes of an instance of a UI control.
- 
+
  Parameters:
  - control: A control to dispose of.
- 
+
  ----------------------------------------------------------------------------- */
-void JRSUIControlRelease(JRSUIControlRef control);
+JRS_EXPORT void JRSUIControlRelease(JRSUIControlRef control);
 
 
 /* -----------------------------------------------------------------------------
- 
+
  JRSUIControlDraw
- 
+
  Summary:	Draws a UI element.
- 
+
  Discussion: Any caching of UI drawing should be disposed upon receiving a NSSystemColorsDidChangeNotification notification.
- 
+
  Parameters
  - renderer: The renderer that will do the drawing.
  - control: The control properties which represent the UI control to draw.
  - context: The CG context in which to draw.
  - bounds: The bounds in which to draw.
- 
+
  ----------------------------------------------------------------------------- */
-void JRSUIControlDraw(JRSUIRendererRef renderer, JRSUIControlRef control, CGContextRef context, CGRect bounds);
+JRS_EXPORT void JRSUIControlDraw(JRSUIRendererRef renderer, JRSUIControlRef control, CGContextRef context, CGRect bounds);
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIHitTesting.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIHitTesting.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIHitTesting.h	2020-02-29 04:16:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIHitTesting.h	2020-06-09 04:20:53.000000000 -0400
@@ -4,22 +4,26 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
-#import "JRSUIControl.h"
+#import <JavaRuntimeSupport/JRSUIControl.h>
 
+JRS_BEGIN_DECLS
 
 enum {
-	kJRSUI_PartHit_unknown = -1,
-	kJRSUI_PartHit_none = 0,
-	kJRSUI_PartHit_hit = 1,
-	kJRSUI_PartHit_thumb = 2,
-	kJRSUI_PartHit_trackMin = 3,
-	kJRSUI_PartHit_trackMax = 4,
-	kJRSUI_PartHit_arrowMin = 5,
-	kJRSUI_PartHit_arrowMax = 6,
-	kJRSUI_PartHit_arrowMaxInside = 7,
-	kJRSUI_PartHit_arrowMinInside = 8
+    kJRSUI_PartHit_unknown = -1,
+    kJRSUI_PartHit_none = 0,
+    kJRSUI_PartHit_hit = 1,
+    kJRSUI_PartHit_thumb = 2,
+    kJRSUI_PartHit_trackMin = 3,
+    kJRSUI_PartHit_trackMax = 4,
+    kJRSUI_PartHit_arrowMin = 5,
+    kJRSUI_PartHit_arrowMax = 6,
+    kJRSUI_PartHit_arrowMaxInside = 7,
+    kJRSUI_PartHit_arrowMinInside = 8
 };
 typedef CFIndex JRSUIPartHit;
 
-JRSUIPartHit JRSUIControlGetHitPart(JRSUIRendererRef renderer, JRSUIControlRef control, CGRect bounds, CGPoint point);
+JRS_EXPORT JRSUIPartHit JRSUIControlGetHitPart(JRSUIRendererRef renderer, JRSUIControlRef control, CGRect bounds, CGPoint point);
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIProperties.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIProperties.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIProperties.h	2020-02-29 04:16:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIProperties.h	2020-06-09 04:20:54.000000000 -0400
@@ -4,268 +4,272 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
-#import "JRSUIControl.h"
+#import <JavaRuntimeSupport/JRSUIControl.h>
 
+JRS_BEGIN_DECLS
 
 enum {
-	kJRSUI_Key_widget = 1,
-	kJRSUI_Key_state = 2,
-	kJRSUI_Key_size = 3,
-	kJRSUI_Key_direction = 4,
-	kJRSUI_Key_orientation = 5,
-	kJRSUI_Key_verticalAlignment = 6,
-	kJRSUI_Key_horizontalAlignment = 7,
-	kJRSUI_Key_position = 8,
-	kJRSUI_Key_pressedPart = 9,
-	kJRSUI_Key_variant = 10,
-	kJRSUI_Key_windowType = 11,
-	kJRSUI_Key_focused = 12,
-	kJRSUI_Key_indicatorOnly = 13,
-	kJRSUI_Key_noIndicator = 14,
-	kJRSUI_Key_nothingToScroll = 15,
-	kJRSUI_Key_arrowsOnly = 16,
-	kJRSUI_Key_frameOnly = 17,
-	kJRSUI_Key_segmentTrailingSeparator = 18,
-	kJRSUI_Key_segmentLeadingSeparator = 29,
-	kJRSUI_Key_maximumValue = 19,
-	kJRSUI_Key_value = 20,
-	kJRSUI_Key_animationStartTime = 21,
-	kJRSUI_Key_animationTime = 22,
-	kJRSUI_Key_animationFrame = 23,
-	kJRSUI_Key_thumbProportion = 24,
-	kJRSUI_Key_thumbStart = 25,
-	kJRSUI_Key_windowFrameDrawClipped = 26,
-	kJRSUI_Key_windowFrameDrawTitleSeparator = 27,
-	kJRSUI_Key_windowTitleBarHeight = 28,
-	kJRSUI_Key_presentationState = 30,
-	kJRSUI_Key_userInterfaceLayoutDirection = 31
+    kJRSUI_Key_widget = 1,
+    kJRSUI_Key_state = 2,
+    kJRSUI_Key_size = 3,
+    kJRSUI_Key_direction = 4,
+    kJRSUI_Key_orientation = 5,
+    kJRSUI_Key_verticalAlignment = 6,
+    kJRSUI_Key_horizontalAlignment = 7,
+    kJRSUI_Key_position = 8,
+    kJRSUI_Key_pressedPart = 9,
+    kJRSUI_Key_variant = 10,
+    kJRSUI_Key_windowType = 11,
+    kJRSUI_Key_focused = 12,
+    kJRSUI_Key_indicatorOnly = 13,
+    kJRSUI_Key_noIndicator = 14,
+    kJRSUI_Key_nothingToScroll = 15,
+    kJRSUI_Key_arrowsOnly = 16,
+    kJRSUI_Key_frameOnly = 17,
+    kJRSUI_Key_segmentTrailingSeparator = 18,
+    kJRSUI_Key_segmentLeadingSeparator = 29,
+    kJRSUI_Key_maximumValue = 19,
+    kJRSUI_Key_value = 20,
+    kJRSUI_Key_animationStartTime = 21,
+    kJRSUI_Key_animationTime = 22,
+    kJRSUI_Key_animationFrame = 23,
+    kJRSUI_Key_thumbProportion = 24,
+    kJRSUI_Key_thumbStart = 25,
+    kJRSUI_Key_windowFrameDrawClipped = 26,
+    kJRSUI_Key_windowFrameDrawTitleSeparator = 27,
+    kJRSUI_Key_windowTitleBarHeight = 28,
+    kJRSUI_Key_presentationState = 30,
+    kJRSUI_Key_userInterfaceLayoutDirection = 31
 };
 typedef CFIndex JRSUIKey;
 
-CFTypeRef JRSUIGetKey(JRSUIKey value);
+JRS_EXPORT CFTypeRef JRSUIGetKey(JRSUIKey value) CF_RETURNS_NOT_RETAINED;
 
-void JRSUIControlSetValueByKey(JRSUIControlRef control, CFTypeRef key, CFTypeRef value);
+JRS_EXPORT void JRSUIControlSetValueByKey(JRSUIControlRef control, CFTypeRef key, CFTypeRef value);
 
 
 enum {
-	kJRSUI_Widget_background = 1,
-	kJRSUI_Widget_buttonBevel = 2,
-	kJRSUI_Widget_buttonBevelInset = 3,
-	kJRSUI_Widget_buttonBevelRound = 4,
-	kJRSUI_Widget_buttonCheckBox = 5,
-	kJRSUI_Widget_buttonComboBox = 6,
-	kJRSUI_Widget_buttonComboBoxInset = 7,
-	kJRSUI_Widget_buttonDisclosure = 8,
-	kJRSUI_Widget_buttonListHeader = 9,
-	kJRSUI_Widget_buttonLittleArrows = 10,
-	kJRSUI_Widget_buttonPopDown = 11,
-	kJRSUI_Widget_buttonPopDownInset = 12,
-	kJRSUI_Widget_buttonPopDownSquare = 13,
-	kJRSUI_Widget_buttonPopUp = 14,
-	kJRSUI_Widget_buttonPopUpInset = 15,
-	kJRSUI_Widget_buttonPopUpSquare = 16,
-	kJRSUI_Widget_buttonPush = 17,
-	kJRSUI_Widget_buttonPushScope = 18,
-	kJRSUI_Widget_buttonPushScope2 = 19,
-	kJRSUI_Widget_buttonPushTextured = 20,
-	kJRSUI_Widget_buttonPushInset = 21,
-	kJRSUI_Widget_buttonPushInset2 = 22,
-	kJRSUI_Widget_buttonRadio = 23,
-	kJRSUI_Widget_buttonRound = 24,
-	kJRSUI_Widget_buttonRoundHelp = 25,
-	kJRSUI_Widget_buttonRoundInset = 26,
-	kJRSUI_Widget_buttonRoundInset2 = 27,
-	kJRSUI_Widget_buttonSearchFieldCancel = 28,
-	kJRSUI_Widget_buttonSearchFieldFind = 29,
-	kJRSUI_Widget_buttonSegmented = 30,
-	kJRSUI_Widget_buttonSegmentedInset = 31,
-	kJRSUI_Widget_buttonSegmentedInset2 = 32,
-	kJRSUI_Widget_buttonSegmentedSCurve = 33,
-	kJRSUI_Widget_buttonSegmentedTextured = 34,
-	kJRSUI_Widget_buttonSegmentedToolbar = 35,
-	kJRSUI_Widget_dial = 36,
-	kJRSUI_Widget_disclosureTriangle = 37,
-	kJRSUI_Widget_dividerGrabber = 38,
-	kJRSUI_Widget_dividerSeparatorBar = 39,
-	kJRSUI_Widget_dividerSplitter = 40,
-	kJRSUI_Widget_focus = 41,
-	kJRSUI_Widget_frameGroupBox = 42,
-	kJRSUI_Widget_frameGroupBoxSecondary = 43,
-	kJRSUI_Widget_frameListBox = 44,
-	kJRSUI_Widget_framePlacard = 45,
-	kJRSUI_Widget_frameTextField = 46,
-	kJRSUI_Widget_frameTextFieldRound = 47,
-	kJRSUI_Widget_frameWell = 48,
-	kJRSUI_Widget_growBox = 49,
-	kJRSUI_Widget_growBoxTextured = 50,
-	kJRSUI_Widget_gradient = 51,
-	kJRSUI_Widget_menu = 52,
-	kJRSUI_Widget_menuItem = 53,
-	kJRSUI_Widget_menuBar = 54,
-	kJRSUI_Widget_menuTitle = 55,
-	kJRSUI_Widget_progressBar = 56,
-	kJRSUI_Widget_progressIndeterminateBar = 57,
-	kJRSUI_Widget_progressRelevance = 58,
-	kJRSUI_Widget_progressSpinner = 59,
-	kJRSUI_Widget_scrollBar = 60,
-	kJRSUI_Widget_scrollColumnSizer = 61,
-	kJRSUI_Widget_slider = 62,
-	kJRSUI_Widget_sliderThumb = 63,
-	kJRSUI_Widget_synchronization = 64,
-	kJRSUI_Widget_tab = 65,
-	kJRSUI_Widget_titleBarCloseBox = 66,
-	kJRSUI_Widget_titleBarCollapseBox = 67,
-	kJRSUI_Widget_titleBarZoomBox = 68,
-	kJRSUI_Widget_titleBarToolbarButton = 69,
-	kJRSUI_Widget_toolbarItemWell = 70,
-	kJRSUI_Widget_windowFrame = 71
+    kJRSUI_Widget_background = 1,
+    kJRSUI_Widget_buttonBevel = 2,
+    kJRSUI_Widget_buttonBevelInset = 3,
+    kJRSUI_Widget_buttonBevelRound = 4,
+    kJRSUI_Widget_buttonCheckBox = 5,
+    kJRSUI_Widget_buttonComboBox = 6,
+    kJRSUI_Widget_buttonComboBoxInset = 7,
+    kJRSUI_Widget_buttonDisclosure = 8,
+    kJRSUI_Widget_buttonListHeader = 9,
+    kJRSUI_Widget_buttonLittleArrows = 10,
+    kJRSUI_Widget_buttonPopDown = 11,
+    kJRSUI_Widget_buttonPopDownInset = 12,
+    kJRSUI_Widget_buttonPopDownSquare = 13,
+    kJRSUI_Widget_buttonPopUp = 14,
+    kJRSUI_Widget_buttonPopUpInset = 15,
+    kJRSUI_Widget_buttonPopUpSquare = 16,
+    kJRSUI_Widget_buttonPush = 17,
+    kJRSUI_Widget_buttonPushScope = 18,
+    kJRSUI_Widget_buttonPushScope2 = 19,
+    kJRSUI_Widget_buttonPushTextured = 20,
+    kJRSUI_Widget_buttonPushInset = 21,
+    kJRSUI_Widget_buttonPushInset2 = 22,
+    kJRSUI_Widget_buttonRadio = 23,
+    kJRSUI_Widget_buttonRound = 24,
+    kJRSUI_Widget_buttonRoundHelp = 25,
+    kJRSUI_Widget_buttonRoundInset = 26,
+    kJRSUI_Widget_buttonRoundInset2 = 27,
+    kJRSUI_Widget_buttonSearchFieldCancel = 28,
+    kJRSUI_Widget_buttonSearchFieldFind = 29,
+    kJRSUI_Widget_buttonSegmented = 30,
+    kJRSUI_Widget_buttonSegmentedInset = 31,
+    kJRSUI_Widget_buttonSegmentedInset2 = 32,
+    kJRSUI_Widget_buttonSegmentedSCurve = 33,
+    kJRSUI_Widget_buttonSegmentedTextured = 34,
+    kJRSUI_Widget_buttonSegmentedToolbar = 35,
+    kJRSUI_Widget_dial = 36,
+    kJRSUI_Widget_disclosureTriangle = 37,
+    kJRSUI_Widget_dividerGrabber = 38,
+    kJRSUI_Widget_dividerSeparatorBar = 39,
+    kJRSUI_Widget_dividerSplitter = 40,
+    kJRSUI_Widget_focus = 41,
+    kJRSUI_Widget_frameGroupBox = 42,
+    kJRSUI_Widget_frameGroupBoxSecondary = 43,
+    kJRSUI_Widget_frameListBox = 44,
+    kJRSUI_Widget_framePlacard = 45,
+    kJRSUI_Widget_frameTextField = 46,
+    kJRSUI_Widget_frameTextFieldRound = 47,
+    kJRSUI_Widget_frameWell = 48,
+    kJRSUI_Widget_growBox = 49,
+    kJRSUI_Widget_growBoxTextured = 50,
+    kJRSUI_Widget_gradient = 51,
+    kJRSUI_Widget_menu = 52,
+    kJRSUI_Widget_menuItem = 53,
+    kJRSUI_Widget_menuBar = 54,
+    kJRSUI_Widget_menuTitle = 55,
+    kJRSUI_Widget_progressBar = 56,
+    kJRSUI_Widget_progressIndeterminateBar = 57,
+    kJRSUI_Widget_progressRelevance = 58,
+    kJRSUI_Widget_progressSpinner = 59,
+    kJRSUI_Widget_scrollBar = 60,
+    kJRSUI_Widget_scrollColumnSizer = 61,
+    kJRSUI_Widget_slider = 62,
+    kJRSUI_Widget_sliderThumb = 63,
+    kJRSUI_Widget_synchronization = 64,
+    kJRSUI_Widget_tab = 65,
+    kJRSUI_Widget_titleBarCloseBox = 66,
+    kJRSUI_Widget_titleBarCollapseBox = 67,
+    kJRSUI_Widget_titleBarZoomBox = 68,
+    kJRSUI_Widget_titleBarToolbarButton = 69,
+    kJRSUI_Widget_toolbarItemWell = 70,
+    kJRSUI_Widget_windowFrame = 71
 };
 typedef CFIndex JRSUIWidget;
 
-void JRSUIControlSetWidget(JRSUIControlRef control, JRSUIWidget value);
+JRS_EXPORT void JRSUIControlSetWidget(JRSUIControlRef control, JRSUIWidget value);
 
 
 enum {
-	kJRSUI_State_active = 1,
-	kJRSUI_State_inactive = 2,
-	kJRSUI_State_disabled = 3,
-	kJRSUI_State_pressed = 4,
-	kJRSUI_State_pulsed = 5,
-	kJRSUI_State_rollover = 6,
-	kJRSUI_State_drag = 7
+    kJRSUI_State_active = 1,
+    kJRSUI_State_inactive = 2,
+    kJRSUI_State_disabled = 3,
+    kJRSUI_State_pressed = 4,
+    kJRSUI_State_pulsed = 5,
+    kJRSUI_State_rollover = 6,
+    kJRSUI_State_drag = 7
 };
 typedef CFIndex JRSUIState;
 
-void JRSUIControlSetState(JRSUIControlRef control, JRSUIState value);
+JRS_EXPORT void JRSUIControlSetState(JRSUIControlRef control, JRSUIState value);
 
 
 enum {
-	kJRSUI_Size_mini = 1,
-	kJRSUI_Size_small = 2,
-	kJRSUI_Size_regular = 3,
-	kJRSUI_Size_large = 4
+    kJRSUI_Size_mini = 1,
+    kJRSUI_Size_small = 2,
+    kJRSUI_Size_regular = 3,
+    kJRSUI_Size_large = 4
 };
 typedef CFIndex JRSUISize;
 
-void JRSUIControlSetSize(JRSUIControlRef control, JRSUISize value);
+JRS_EXPORT void JRSUIControlSetSize(JRSUIControlRef control, JRSUISize value);
 
 
 enum {
-	kJRSUI_Direction_none = 1,
-	kJRSUI_Direction_up = 2,
-	kJRSUI_Direction_down = 3,
-	kJRSUI_Direction_left = 4,
-	kJRSUI_Direction_right = 5,
-	kJRSUI_Direction_north = 6,
-	kJRSUI_Direction_south = 7,
-	kJRSUI_Direction_east = 8,
-	kJRSUI_Direction_west = 9
+    kJRSUI_Direction_none = 1,
+    kJRSUI_Direction_up = 2,
+    kJRSUI_Direction_down = 3,
+    kJRSUI_Direction_left = 4,
+    kJRSUI_Direction_right = 5,
+    kJRSUI_Direction_north = 6,
+    kJRSUI_Direction_south = 7,
+    kJRSUI_Direction_east = 8,
+    kJRSUI_Direction_west = 9
 };
 typedef CFIndex JRSUIDirection;
 
-void JRSUIControlSetDirection(JRSUIControlRef control, JRSUIDirection value);
+JRS_EXPORT void JRSUIControlSetDirection(JRSUIControlRef control, JRSUIDirection value);
 
 
 enum {
-	kJRSUI_Orientation_horizontal = 1,
-	kJRSUI_Orientation_vertical = 2
+    kJRSUI_Orientation_horizontal = 1,
+    kJRSUI_Orientation_vertical = 2
 };
 typedef CFIndex JRSUIOrintation;
 
-void JRSUIControlSetOrientation(JRSUIControlRef control, JRSUIOrintation value);
+JRS_EXPORT void JRSUIControlSetOrientation(JRSUIControlRef control, JRSUIOrintation value);
 
 
 enum {
-	kJRSUI_AlignmentHorizontal_left = 1,
-	kJRSUI_AlignmentHorizontal_center = 2,
-	kJRSUI_AlignmentHorizontal_right = 3
+    kJRSUI_AlignmentHorizontal_left = 1,
+    kJRSUI_AlignmentHorizontal_center = 2,
+    kJRSUI_AlignmentHorizontal_right = 3
 };
 typedef CFIndex JRSUIAlignmentHorizontal;
 
-void JRSUIControlSetAlignmentVertical(JRSUIControlRef control, JRSUIAlignmentHorizontal value);
+JRS_EXPORT void JRSUIControlSetAlignmentVertical(JRSUIControlRef control, JRSUIAlignmentHorizontal value);
 
 
 enum {
-	kJRSUI_AlignmentVertical_top = 1,
-	kJRSUI_AlignmentVertical_center = 2,
-	kJRSUI_AlignmentVertical_bottom = 3
+    kJRSUI_AlignmentVertical_top = 1,
+    kJRSUI_AlignmentVertical_center = 2,
+    kJRSUI_AlignmentVertical_bottom = 3
 };
 typedef CFIndex JRSUIAlignmentVertical;
 
-void JRSUIControlSetAlignmentHorizontal(JRSUIControlRef control, JRSUIAlignmentVertical value);
+JRS_EXPORT void JRSUIControlSetAlignmentHorizontal(JRSUIControlRef control, JRSUIAlignmentVertical value);
 
 
 enum {
-	kJRSUI_SegmentPosition_first = 1,
-	kJRSUI_SegmentPosition_middle = 2,
-	kJRSUI_SegmentPosition_last = 3,
-	kJRSUI_SegmentPosition_only = 4
+    kJRSUI_SegmentPosition_first = 1,
+    kJRSUI_SegmentPosition_middle = 2,
+    kJRSUI_SegmentPosition_last = 3,
+    kJRSUI_SegmentPosition_only = 4
 };
 typedef CFIndex JRSUISegmentPosition;
 
-void JRSUIControlSetSegmentPosition(JRSUIControlRef control, JRSUISegmentPosition value);
+JRS_EXPORT void JRSUIControlSetSegmentPosition(JRSUIControlRef control, JRSUISegmentPosition value);
 
 
 enum {
-	kJRSUI_ScrollBarPart_none = 1,
-	kJRSUI_ScrollBarPart_thumb = 2,
-	kJRSUI_ScrollBarPart_arrowMin = 3,
-	kJRSUI_ScrollBarPart_arrowMax = 4,
-	kJRSUI_ScrollBarPart_arrowMaxInside = 5,
-	kJRSUI_ScrollBarPart_arrowMinInside = 6,
-	kJRSUI_ScrollBarPart_trackMin = 7,
-	kJRSUI_ScrollBarPart_trackMax = 8
+    kJRSUI_ScrollBarPart_none = 1,
+    kJRSUI_ScrollBarPart_thumb = 2,
+    kJRSUI_ScrollBarPart_arrowMin = 3,
+    kJRSUI_ScrollBarPart_arrowMax = 4,
+    kJRSUI_ScrollBarPart_arrowMaxInside = 5,
+    kJRSUI_ScrollBarPart_arrowMinInside = 6,
+    kJRSUI_ScrollBarPart_trackMin = 7,
+    kJRSUI_ScrollBarPart_trackMax = 8
 };
 typedef CFIndex JRSUIScrollBarPart;
 
-void JRSUIControlSetScrollBarPart(JRSUIControlRef control, JRSUIScrollBarPart value);
+JRS_EXPORT void JRSUIControlSetScrollBarPart(JRSUIControlRef control, JRSUIScrollBarPart value);
 
 
 enum {
-	kJRSUI_Variant_menuGlyph = 1,
-	kJRSUI_Variant_menuPopup = 2,
-	kJRSUI_Variant_menuPulldown = 3,
-	kJRSUI_Variant_menuHierarchical = 4,
-	kJRSUI_Variant_gradientListBackgroundEven = 5,
-	kJRSUI_Variant_gradientListBackgroundOdd = 6,
-	kJRSUI_Variant_gradientSideBar = 7,
-	kJRSUI_Variant_gradientSideBarSelection = 8,
-	kJRSUI_Variant_gradientSideBarFocusedSelection = 9
+    kJRSUI_Variant_menuGlyph = 1,
+    kJRSUI_Variant_menuPopup = 2,
+    kJRSUI_Variant_menuPulldown = 3,
+    kJRSUI_Variant_menuHierarchical = 4,
+    kJRSUI_Variant_gradientListBackgroundEven = 5,
+    kJRSUI_Variant_gradientListBackgroundOdd = 6,
+    kJRSUI_Variant_gradientSideBar = 7,
+    kJRSUI_Variant_gradientSideBarSelection = 8,
+    kJRSUI_Variant_gradientSideBarFocusedSelection = 9
 };
 typedef CFIndex JRSUIVariant;
 
-void JRSUIControlSetVariant(JRSUIControlRef control, JRSUIVariant value);
+JRS_EXPORT void JRSUIControlSetVariant(JRSUIControlRef control, JRSUIVariant value);
 
 
 enum {
-	kJRSUI_WindowType_document = 1,
-	kJRSUI_WindowType_utility = 2,
-	kJRSUI_WindowType_titlelessUtility = 3
+    kJRSUI_WindowType_document = 1,
+    kJRSUI_WindowType_utility = 2,
+    kJRSUI_WindowType_titlelessUtility = 3
 };
 typedef CFIndex JRSUIWindowType;
 
-void JRSUIControlSetWindowType(JRSUIControlRef control, JRSUIWindowType value);
+JRS_EXPORT void JRSUIControlSetWindowType(JRSUIControlRef control, JRSUIWindowType value);
 
 enum {
-	kJRSUI_PresentationState_activeKey = 1,
-	kJRSUI_PresentationState_activeMain = 2,
-	kJRSUI_PresentationState_inactive = 3
+    kJRSUI_PresentationState_activeKey = 1,
+    kJRSUI_PresentationState_activeMain = 2,
+    kJRSUI_PresentationState_inactive = 3
 };
 typedef CFIndex JRSUIPresentationState;
 
-void JRSUIControlSetPresentationState(JRSUIControlRef control, JRSUIPresentationState value);
+JRS_EXPORT void JRSUIControlSetPresentationState(JRSUIControlRef control, JRSUIPresentationState value) JRS_DEPRECATED_2020;
 
 enum {
-	kJRSUI_UserInterfaceLayoutDirection_leftToRight = 1,
-	kJRSUI_UserInterfaceLayoutDirection_rightToLeft = 2
+    kJRSUI_UserInterfaceLayoutDirection_leftToRight = 1,
+    kJRSUI_UserInterfaceLayoutDirection_rightToLeft = 2
 };
 typedef CFIndex JRSUIUserInterfaceLayoutDirection;
 
-void JRSUIControlSetUserInterfaceLayoutDirection(JRSUIControlRef control, JRSUIUserInterfaceLayoutDirection value);
+JRS_EXPORT void JRSUIControlSetUserInterfaceLayoutDirection(JRSUIControlRef control, JRSUIUserInterfaceLayoutDirection value) JRS_DEPRECATED_2020;
 
 // special setters
 
-void JRSUIControlSetShowArrows(JRSUIControlRef control, Boolean value);
+JRS_EXPORT void JRSUIControlSetShowArrows(JRSUIControlRef control, Boolean value);
 
-void JRSUIControlSetAnimating(JRSUIControlRef control, Boolean value);
+JRS_EXPORT void JRSUIControlSetAnimating(JRSUIControlRef control, Boolean value);
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIScrollBars.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIScrollBars.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIScrollBars.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSUIScrollBars.h	2020-06-09 04:20:54.000000000 -0400
@@ -4,12 +4,17 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
 
-#import "JRSUIControl.h"
-#import "JRSUIProperties.h"
+#import <JavaRuntimeSupport/JRSUIControl.h>
+#import <JavaRuntimeSupport/JRSUIProperties.h>
 
-Boolean JRSUIControlShouldScrollToClick();
+JRS_BEGIN_DECLS
 
-CGRect JRSUIControlGetScrollBarPartBounds(JRSUIControlRef control, CGRect frame, JRSUIScrollBarPart part);
+JRS_EXPORT Boolean JRSUIControlShouldScrollToClick(void);
 
-CGFloat JRSUIControlGetScrollBarOffsetFor(JRSUIControlRef control, CGRect frame, CGFloat offset, CGFloat visibleAmount, CGFloat extent);
+JRS_EXPORT CGRect JRSUIControlGetScrollBarPartBounds(JRSUIControlRef control, CGRect frame, JRSUIScrollBarPart part);
+
+JRS_EXPORT CGFloat JRSUIControlGetScrollBarOffsetFor(JRSUIControlRef control, CGRect frame, CGFloat offset, CGFloat visibleAmount, CGFloat extent);
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSWindow.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSWindow.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JRSWindow.h	2020-02-29 04:16:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JRSWindow.h	2020-06-09 04:20:53.000000000 -0400
@@ -4,8 +4,13 @@
 //
 
 #import <Cocoa/Cocoa.h>
+#import <JavaRuntimeSupport/JRSDefines.h>
+
+JRS_BEGIN_DECLS
 
 @interface NSWindow (JavaRuntimeSupport)
 - (void)javaAddToOrderingGroup:(NSWindow *)ownedWindow;
 - (void)javaRemoveFromOrderingGroup:(NSWindow *)ownedWindow;
 @end
+
+JRS_END_DECLS
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JavaRuntimeSupport.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JavaRuntimeSupport.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaRuntimeSupport.framework/Headers/JavaRuntimeSupport.h	2020-02-29 04:16:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaRuntimeSupport.framework/Headers/JavaRuntimeSupport.h	2020-06-09 04:20:54.000000000 -0400
@@ -24,3 +24,5 @@
 #import <JavaRuntimeSupport/JRSUIHitTesting.h>
 #import <JavaRuntimeSupport/JRSUIScrollBars.h>
 #import <JavaRuntimeSupport/JRSSecurity.h>
+
+#import <JavaRuntimeSupport/JRSRemoteLayer.h>

```