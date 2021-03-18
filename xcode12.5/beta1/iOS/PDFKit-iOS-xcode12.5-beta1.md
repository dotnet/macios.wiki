#PDFKit.framework
## Alex
``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h	2021-01-08 12:25:48.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h	2021-01-29 12:53:58.000000000 -0500
@@ -161,7 +161,11 @@
 
 // Optional (-[popup] may return nil). Not used with links or widgets, a popup annotation associated with this
 // annotation. The bounds and open state of the popup indicate the placement and open state of the popup window.
+#if defined( PDFKIT_PLATFORM_OSX )
+@property (nonatomic, strong, nullable) PDFAnnotationPopup *popup PDFKIT_AVAILABLE(10_5, 11_0);
+#else
 @property (nonatomic, strong, nullable) PDFAnnotation *popup PDFKIT_AVAILABLE(10_5, 11_0);
+#endif
 
 // Optional border or border style that describes how to draw the annotation border (if any). For the "geometry"
 // annotations (Circle, Ink, Line, Square), the border indicates the line width and whether to draw with a dash pattern
@@ -223,6 +227,87 @@
 
 @end
 
+#if defined( PDFKIT_PLATFORM_OSX )
+
+@interface PDFAnnotation (PDFAnnotationDeprecated)
+
+// -------- initializer
+
+// Create a custom annotation using a given annotation dictionary, self-assigning it to the (optional) page.
+// Use -[initWithBounds:type:properties] instead.
+- (instancetype)initWithDictionary:(NSDictionary *)dictionary forPage:(nullable PDFPage *)page PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);
+
+// You should only call this method for the subclasses, otherwise you will get a type of nil � which is not a legal annotation.
+// Use -[initWithBounds:type:properties] instead.
+- (instancetype)initWithBounds:(PDFRect)bounds PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+// -------- accessors
+
+// String used for tooltips. The base class returns [self contents], sub-classes may override as appropriate.
+@property (nonatomic, readonly, nullable) NSString *toolTip PDFKIT_DEPRECATED(10_5, 10_12, NA, NA);
+
+// Optional action performed when a user releases the mouse within an annotation. PDF readers ignore actions except
+// for those associated with Link or button Widget annotations. This has been replaced by -[PDFAnnotation action] and
+// -[PDFAnnotation setAction:] methods, which do the same behavior for both mouse-up driven actions and tap-gestures.
+@property (nonatomic, strong, nullable) PDFAction *mouseUpAction PDFKIT_DEPRECATED(10_5, 10_13, NA, NA);
+
+// All appearance streams for the target annotation are removed. Without an appearance stream, annotations are drawn
+// strictly according to their parameters (color, border, font, etc.). When a PDF is saved, PDFKit will always
+// write out an appearance stream(s) for each annotation. If the PDF is reloaded, you will need to remove the
+// appearance streams in order to continue to edit the annotations parameters.
+- (void)removeAllAppearanceStreams PDFKIT_DEPRECATED(10_5, 10_12, NA, NA);
+
+// -------- drawing
+
+// This method is deprecated in favor of the of the context aware -[PDFAnnotation drawWithBox:inContext:]. If you subclass
+// PDFAnnotation, rendering code will first call -[PDFAnnotation drawWithBox:inContext:]. If your subclass does not override
+// the context-aware function, this original -[PDFAnnotation drawWithBox:] method will be called.
+// Draw method. Draws in page-space relative to origin of "box" passed in.
+- (void)drawWithBox:(PDFDisplayBox)box PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+@end
+
+// These keys are deprecated in favor of the annotation keys as defined by type PDFAnnotationKey at the top of this header file.
+// Common keys used for all annotations.
+
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_AppearanceDictionary PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);              // "/AP": Dictionary
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_AppearanceState PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                   // "/AS": Name
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Border PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                            // "/Border": Array of Integers; or a PDFBorder object
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Color PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                             // "/C": Array of Floats; or a PDFKitPlatformColor object
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Contents PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                          // "/Contents": String
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Flags PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                             // "/F": Integer
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Date PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                              // "/M": Date or String
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Name PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                              // "/NM": String
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Page PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                              // "/P": Dictionary; or a PDFPage object.
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Rect PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                              // "/Rect": CGRect
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Subtype PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                           // "/Subtype": Name (See Table 8.20: Annotation types)
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Action PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                            // "/A": Dictionary; or a PDFAction object
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_AdditionalActions PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                 // "/AA": Dictionary; or a PDFAction object
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_BorderStyle PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                       // "/BS": Dictionary
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_DefaultAppearance PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                 // "/DA": String
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Destination PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                       // "/Dest": Array, Name, or String
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_HighlightingMode PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                  // "/H": Name
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Inklist PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                           // "/Inklist": Array of Arrays (each array representing a stroked path)
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_InteriorColor PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                     // "/IC": Array of Floats; or a PDFKitPlatformColor object
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_LinePoints PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                        // "/L": Array of Floats
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_LineEndingStyles PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                  // "/LE": Array of Strings
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_IconName PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                          // "/Name": Name
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Open PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                              // "/Open": Boolean
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Parent PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                            // "/Parent": Dictionary; or a PDFAnnotation object
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Popup PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                             // "/Popup": Dictionary; or a PDFAnnotation object of type "Popup"
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_Quadding PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                          // "/Q": Integer
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_QuadPoints PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                        // "/QuadPoints": Array of Floats
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_TextLabel PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                         // "/T": String
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetDefaultValue PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                // "/DV": (various)
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetFieldFlags PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                  // "/Ff": Integer
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetFieldType PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                   // "/FT": Name
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetAppearanceDictionary PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);        // "/MK": Dictionary; or PDFAppearanceCharacteristics object
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetMaxLen PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                      // "/MaxLen": Integer
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetOptions PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                     // "/Opt": Array (each element is either a string, or an array of two strings)
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetTextLabelUI PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                 // "/TU": String
+PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetValue PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                       // "/V": (various)
+
+#endif
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h	2020-11-30 07:33:30.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h	2021-01-29 12:54:46.000000000 -0500
@@ -24,6 +24,18 @@
 @class PDFDestination, PDFOutline, PDFPage, PDFSelection, PDFDocumentPrivate;
 @protocol PDFDocumentDelegate;
 
+#if defined(PDFKIT_PLATFORM_OSX)
+
+// Printing page-scaling modes (see PDFView).
+PDFKIT_ENUM_AVAILABLE(10_4, 11_0)
+typedef NS_ENUM(NSInteger, PDFPrintScalingMode)
+{
+    kPDFPrintPageScaleNone = 0, 
+    kPDFPrintPageScaleToFit = 1, 
+    kPDFPrintPageScaleDownToFit = 2
+};
+
+#endif
 
 // Document permissions status. For encrypted PDF's, supplying the owner password will enable owner permission status.
 PDFKIT_ENUM_AVAILABLE(10_4, 11_0)
@@ -230,6 +242,14 @@
 // Method to cancel a search.  Can be called from a user method being serviced by a find notification.
 - (void)cancelFindString;
 
+#if defined(PDFKIT_PLATFORM_OSX)
+
+// -------- printing
+
+// Returns a print operation suitable for printing the PDF document. Specify scaling mode and autorotate behaviors desired.
+- (nullable NSPrintOperation *)printOperationForPrintInfo:(nullable NSPrintInfo *)printInfo scalingMode:(PDFPrintScalingMode)scaleMode autoRotate:(BOOL)doRotate PDFKIT_AVAILABLE(10_7, NA);
+
+#endif
 
 // -------- selections
 
@@ -271,6 +291,15 @@
 // Return nil for annotation types you do not subclass.
 - (Class)classForAnnotationType:(NSString*)annotationType PDFKIT_AVAILABLE(10_13, 11_0);
 
+#if defined(PDFKIT_PLATFORM_OSX)
+
+// If implemented by the delegate, will be called when a PDFAnnotation is instantiated by a page. PDFPage by default 
+// will instantiate object of class. This allows you to instead return your own PDFAnnotationXxxx subclass.
+// If you would like to return your own PDFAnnotation subclass, use PDFDocument's delegate method
+// -[classForAnnotationType:] instead.
+- (Class)classForAnnotationClass:(Class)annotationClass PDFKIT_DEPRECATED(10_6, 10_12, NA, NA);
+
+#endif
 
 @end
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2021-01-08 12:25:48.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2021-01-29 12:53:57.000000000 -0500
@@ -5,8 +5,6 @@
 
 #import <TargetConditionals.h>
 
-    #define PDFKIT_PLATFORM_IOS
-
 #ifndef PDFKIT_EXTERN
     #ifdef __cplusplus
         #define PDFKIT_EXTERN extern "C" __attribute__((visibility ("default")))
@@ -36,11 +34,61 @@
     NS_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
 
 
+#if (TARGET_OS_MAC && !(TARGET_OS_SIMULATOR || TARGET_OS_IPHONE || TARGET_OS_MACCATALYST))
+
+// OSX Headers
+#import <Cocoa/Cocoa.h>
+#import <AppKit/NSAccessibilityProtocols.h>
+
+#define PDFKIT_PLATFORM_OSX
+
+// AppKit types
+#define PDFKitPlatformView                                      NSView
+#define PDFKitPlatformViewController                            NSViewController
+#define PDFKitPlatformScrollView                                NSScrollView
+#define PDFKitPlatformColor                                     NSColor
+#define PDFKitPlatformBezierPath                                NSBezierPath
+#define PDFKitPlatformBezierPathElement                         NSBezierPathElement
+#define PDFKitPlatformImage                                     NSImage
+#define PDFKitPlatformImageView                                 NSImageView
+#define PDFKitPlatformEvent                                     NSEvent
+#define PDFKitPlatformFont                                      NSFont
+#define PDFKitPlatformColor                                     NSColor
+#define PDFKitPlatformControl                                   NSControl
+#define PDFKitPlatformTextField                                 NSTextField
+#define PDFKitPlatformTextView                                  NSTextView
+#define PDFKitPlatformTextViewDelegate                          NSTextViewDelegate
+#define PDFKitPlatformChoiceWidgetComboBoxView                  NSPopUpButton
+#define PDFKitPlatformChoiceWidgetListView                      NSTableView
+#define PDFKitPlatformButton                                    NSButton
+#define PDFKitPlatformButtonCell                                NSButtonCell
+#define PDFKitPlatformAccessibilityElement                      NSAccessibilityElement
+#define PDFKitResponder                                         NSResponder
+
+// Geometry types
+#define PDFPoint                                                NSPoint
+#define PDFRect                                                 NSRect
+#define PDFSize                                                 NSSize
+#define PDFEdgeInsets                                           NSEdgeInsets
+
+// Constants
+#define PDFPointZero                                            NSZeroPoint
+#define PDFSizeZero                                             NSZeroSize
+#define PDFRectZero                                             NSZeroRect
+#define PDFEdgeInsetsZero                                       NSEdgeInsetsZero
+
+#elif (TARGET_OS_SIMULATOR || TARGET_OS_IPHONE || TARGET_OS_MACCATALYST)
 
 // iOS Headers
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
 
+#define PDFKIT_PLATFORM_IOS
+
+#if TARGET_OS_MACCATALYST
+    #define PDFKIT_PLATFORM_MACCATALYST
+#endif
+
 // UIKit types
 #define PDFKitPlatformView                                      UIView
 #define PDFKitPlatformViewController                            UIViewController
@@ -76,4 +124,9 @@
 #define PDFRectZero                                             CGRectZero
 #define PDFEdgeInsetsZero                                       UIEdgeInsetsZero
 
+#else
+
+#error "Failure: PDFKit unsupported platform"
+
+#endif
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2021-01-08 12:23:45.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2021-01-29 12:53:58.000000000 -0500
@@ -153,6 +153,30 @@
 
 @end
 
+#if defined( PDFKIT_PLATFORM_OSX )
+
+@interface PDFPage (PDFPageDeprecated)
+
+// -------- rendering
+
+// This method is deprecated in favor of the of the context aware -[PDFPage drawWithBox:toContext:]. If you subclass
+// PDFPage, rendering code will first call -[PDFPage drawWithBox:toContext:]. If your subclass does not override the
+// context-aware function, this original -[PDFPage drawWithBox:] method will be called.
+// Drawing method takes into account page rotation, draws in page space relative to and clipped to the box bounds. If
+// -[displaysAnnotations] is true, also draws any page annotations. Does not clear the background (page white).
+- (void)drawWithBox:(PDFDisplayBox)box PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+// This method is deprecated in favor of the of the context aware -[PDFPage transformContext:forBox:]. If you subclass
+// PDFPage, rendering code will first call -[PDFPage transformContext:forBox:]. If your subclass does not override the
+// context-aware function, this original -[PDFPage transformContextForBox:] method will be called.
+// Given a display box, will transform the current context to take into account the rotation of the page as well as
+// the origin of the box with respect to the page's base coordinates system.  This is a convenient method to call from
+// within -[PDFView drawPage] or from within the draw method a PDFAnnotation subclass.
+- (void)transformContextForBox:(PDFDisplayBox)box PDFKIT_DEPRECATED(10_5, 10_12, NA, NA);
+
+@end
+
+#endif
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h	2021-01-08 12:25:48.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h	2021-01-28 15:14:19.000000000 -0500
@@ -11,6 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+#if defined(PDFKIT_PLATFORM_IOS)
 
 // Layout mode for thumbnail view.
 PDFKIT_ENUM_AVAILABLE(NA, 11_0)
@@ -20,6 +21,7 @@
     PDFThumbnailLayoutModeHorizontal = 1
 };
 
+#endif
 
 @class PDFView, PDFPage, PDFThumbnailViewPrivate;
 
@@ -45,6 +47,23 @@
 // The maximum thumbnail size.
 @property (nonatomic) PDFSize thumbnailSize;
 
+#if defined(PDFKIT_PLATFORM_OSX)
+
+// Maximum number of columns (0 indicates no limit - as many columns as will fit).
+@property (nonatomic) NSUInteger maximumNumberOfColumns;
+
+// Font used for the page labels.
+@property (nonatomic, copy, nullable) PDFKitPlatformFont *labelFont;
+
+// Dragging. Allows a user to move icons within the PDFThumbnailView, changing page order. Default is false.
+@property (nonatomic) BOOL allowsDragging;
+
+// Multiple selections. By default, PDFThumbnailView allows only a single page to be selected at once - the selected 
+// thumbnail always corresponds to -[PDFView currentPage]. When you enable multiple selections, the user is allowed to 
+// select more than one thumbnail.
+@property (nonatomic) BOOL allowsMultipleSelection;
+
+#elif defined(PDFKIT_PLATFORM_IOS)
 
 // Defines if the thumbnail view is to be displayed vertically or horizontally.
 // Default PDFThumbnailLayoutModeVertical.
@@ -53,6 +72,7 @@
 // Inset for the placement of icons within the thumbnail view. Default UIEdgeInsetsZero.
 @property (nonatomic) UIEdgeInsets contentInset PDFKIT_AVAILABLE(NA, 11_0);
 
+#endif //PDFKIT_PLATFORM_IOS
 
 @end
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2021-01-08 12:25:48.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2021-01-28 15:10:42.000000000 -0500
@@ -79,7 +79,11 @@
 
 PDFKIT_CLASS_AVAILABLE(10_4, 11_0)
 @interface PDFView : PDFKitPlatformView
+#if defined(PDFKIT_PLATFORM_OSX)
+    < NSAnimationDelegate, NSMenuDelegate >
+#elif defined(PDFKIT_PLATFORM_IOS)
     < UIGestureRecognizerDelegate >
+#endif
 {
 @private
     PDFViewPrivate *_private;
@@ -174,6 +178,7 @@
 // Specifies if shadows should be drawn around page borders in a PDFView. Defaults to YES.
 @property (nonatomic, setter=enablePageShadows:) BOOL pageShadowsEnabled PDFKIT_AVAILABLE(10_14, 12_0);
 
+#if defined(PDFKIT_PLATFORM_IOS)
 
 // Changes the underlying scroll view to use a UIPageViewController as a way to layout and navigate
 // pages. Note that you can change the orientation via -[PDFView setDisplayDirection:], and that
@@ -182,6 +187,7 @@
 - (void)usePageViewController:(BOOL)enable withViewOptions:(nullable NSDictionary*)viewOptions PDFKIT_AVAILABLE(NA, 11_0);
 @property (nonatomic, readonly) BOOL isUsingPageViewController PDFKIT_AVAILABLE(NA, 11_0);
 
+#endif
 
 // -------- delegate
 
@@ -223,6 +229,12 @@
 - (PDFAreaOfInterest)areaOfInterestForMouse:(PDFKitPlatformEvent *)event;
 - (PDFAreaOfInterest)areaOfInterestForPoint:(PDFPoint)cursorLocation;
 
+#if defined(PDFKIT_PLATFORM_OSX)
+
+// Sets the appropriate cursor for a given area of interest. This method is useful for subclasses.
+- (void)setCursorForAreaOfInterest:(PDFAreaOfInterest)area;
+
+#endif
 
 // Performs the action specified by action.
 - (void)performAction:(PDFAction *)action PDFKIT_AVAILABLE(10_5, 11_0);
@@ -276,6 +288,22 @@
 // Copy the selection (if any) to the pasteboard.
 - (IBAction)copy:(nullable id)sender;
 
+#if defined(PDFKIT_PLATFORM_OSX)
+
+// -------- printing
+
+// Print the PDF document. If autoRotate is YES, will ignore the orientation attribute in printInfo and rather choose 
+// the orientation on a page by page basis that best fits the page to the paper size.
+- (void)printWithInfo:(NSPrintInfo *)printInfo autoRotate:(BOOL)doRotate;
+
+// Like the above method but allows an additional parameter to describe page scaling (see PDFDocument.h for types).
+// If pageScaling is equal to kPDFPrintPageScaleToFit each page is scaled up or down in order to best fit the paper
+// size. Specifying kPDFPrintPageScaleDownToFit for pageScaling will only scale large pages down to fit the paper, 
+// smaller pages will not be scaled up. Passing pageScaling equal to kPDFPrintPageScaleNone is the equivalent of
+// calling -[printWithInfo: autoRotate] above.
+- (void)printWithInfo:(NSPrintInfo *)printInfo autoRotate:(BOOL)doRotate pageScaling:(PDFPrintScalingMode)scale PDFKIT_AVAILABLE(10_5, 11_0);
+
+#endif
 
 // -------- conversion
 
@@ -311,6 +339,13 @@
 // containing the specified page at the current scale factor and with the current display attributes.
 - (PDFSize)rowSizeForPage:(PDFPage *)page;
 
+#if defined(PDFKIT_PLATFORM_OSX)
+
+// Indicate whether dragging a file into PDFView is allowed. If NO (default), dragging events are not supported.
+// If YES, a user can drag and drop a PDF file into the view and have it loaded & set as the visible document (the old document is released).
+@property (nonatomic) BOOL acceptsDraggedFiles PDFKIT_AVAILABLE(10_13, NA);
+
+#endif
 
 // Returns an array of PDFPage objects representing the currently visible pages. May return empty array if no document is assigned.
 @property (nonatomic, readonly) NSArray<PDFPage *> *visiblePages PDFKIT_AVAILABLE(10_5, 11_0);
@@ -329,11 +364,28 @@
 // default implementation calls [[NSWorkspace sharedWorkspace] openURL: url].
 - (void)PDFViewWillClickOnLink:(PDFView *)sender withURL:(NSURL *)url PDFKIT_AVAILABLE(10_5, 11_0);
 
+#if defined( PDFKIT_PLATFORM_OSX )
+
+// Delegate method allowing a delegate to override changes to the scale factor. The default implementation pins scaling
+// between 0.1 and 10.0.
+- (CGFloat)PDFViewWillChangeScaleFactor:(PDFView *)sender toScale:(CGFloat)scaler PDFKIT_AVAILABLE(10_5, NA);
+
+// A delegate providing this method can override the job title when PDFView is printed. The default implementation 
+// uses the string, if any, associated with the "Title" key from the view's PDFDocument attribute dictionary. Failing 
+// that, it uses the last path component if the PDFDocument is URL-based.
+- (NSString *)PDFViewPrintJobTitle:(PDFView *)sender PDFKIT_AVAILABLE(10_5, NA);
+
+// Certain PDFAction's may request that the PDF viewer application Print the current document. Delegates responding to
+// the below method will be called when the user clicks on an annotation with such an action.
+- (void)PDFViewPerformPrint:(PDFView *)sender PDFKIT_AVAILABLE(10_5, NA);
+
+#elif defined( PDFKIT_PLATFORM_IOS )
 
 // A delegate that should return the main view controller the PDFView resides in. This is to add additional
 // support to one's view such as 'Lookup' from the text selection menu, along with support of entering text for notes.
 - (PDFKitPlatformViewController*) PDFViewParentViewController PDFKIT_AVAILABLE(10_15, 13_0);
 
+#endif
 
 // Certain PDFAction's may request that the PDF viewer application perform a Find. Delegates responding to the below
 // method will be called when the user clicks on an annotation with such an action.
@@ -353,5 +405,53 @@
 
 @end
 
+#if defined( PDFKIT_PLATFORM_OSX )
+
+// Deprecated macOS PDFView methods
+@interface PDFView (PDFViewDeprecated)
+
+// -------- password
+
+// Convenience method. Calls -[[self document] unlockWithPassword:] with the password from sender.
+- (IBAction)takePasswordFrom:(id)sender PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+// -------- rendering
+
+// This method is deprecated in favor of the of the context aware -[PDFView drawPage:toContext:]. If you subclass
+// PDFView, rendering code will first call -[PDFView drawPage:toContext:]. If your subclass does not override the
+// context-aware function, this original -[PDFView drawPage:] method will be called.
+// For subclasses. This method is called for each visible page requiring rendering.  By subclassing you can draw on top
+// of the PDF page or draw the page entirely yourself. Default implementation erases page to white and calls:
+// [page drawWithBox: [self displayBox]], then draws the selection if any.
+- (void)drawPage:(PDFPage *)page PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+// This method is deprecated in favor of the of the context aware -[PDFView drawPagePost:toContext:]. If you subclass
+// PDFView, rendering code will first call -[PDFView drawPagePost:toContext:]. If your subclass does not override the
+// context-aware function, this original -[PDFView drawPagePost:] method will be called.
+// Also a handy method for sub-classing.  Called for post-page rendering. In this method however no scaling/rotating is
+// applied to the current context to map to page-space.  The context is in "view-space" coordinates.  The default
+// implementation of this method draws the text highlighting (if any) for page.
+- (void)drawPagePost:(PDFPage *)page PDFKIT_DEPRECATED(10_5, 10_12, NA, NA);
+
+// State of anti-aliasing when drawing. Default is YES.
+@property (nonatomic) BOOL shouldAntiAlias PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+// Greeking threshold to apply to text displayed. Default is 0.0.
+@property (nonatomic) CGFloat greekingThreshold PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+// The background color is the color of the space behind the PDF pages (and between them if page breaks is enabled).
+// Default is a 50% gray.
+- (IBAction)takeBackgroundColorFrom:(id)sender PDFKIT_DEPRECATED(10_4, 10_12, NA, NA);
+
+// -------- misc
+
+// Indicate whether dragging is allowed. If NO (default), dragging events are not supported. If YES, a user can drag
+// a PDF file to the view and a new document is associated with the view (the old document is released).
+// Method renamed to "acceptsDraggedFiles", has same behavior.
+@property (nonatomic) BOOL allowsDragging PDFKIT_DEPRECATED(10_4, 10_13, NA, NA);
+
+@end
+
+#endif
 
 NS_ASSUME_NONNULL_END

```