#PDFKit.framework
## Alex
``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h	2020-11-30 07:32:43.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h	2021-01-29 12:53:58.000000000 -0500
@@ -161,7 +161,11 @@
 
 // Optional (-[popup] may return nil). Not used with links or widgets, a popup annotation associated with this
 // annotation. The bounds and open state of the popup indicate the placement and open state of the popup window.
+#if defined( PDFKIT_PLATFORM_OSX )
 @property (nonatomic, strong, nullable) PDFAnnotationPopup *popup PDFKIT_AVAILABLE(10_5, 11_0);
+#else
+@property (nonatomic, strong, nullable) PDFAnnotation *popup PDFKIT_AVAILABLE(10_5, 11_0);
+#endif
 
 // Optional border or border style that describes how to draw the annotation border (if any). For the "geometry"
 // annotations (Circle, Ink, Line, Square), the border indicates the line width and whether to draw with a dash pattern
@@ -223,6 +227,7 @@
 
 @end
 
+#if defined( PDFKIT_PLATFORM_OSX )
 
 @interface PDFAnnotation (PDFAnnotationDeprecated)
 
@@ -302,6 +307,7 @@
 PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetTextLabelUI PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                 // "/TU": String
 PDFKIT_EXTERN PDFAnnotationKey kPDFAnnotationKey_WidgetValue PDFKIT_DEPRECATED(10_12, 10_13, NA, NA);                       // "/V": (various)
 
+#endif
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h	2020-11-30 07:32:43.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h	2021-01-29 12:54:46.000000000 -0500
@@ -24,6 +24,7 @@
 @class PDFDestination, PDFOutline, PDFPage, PDFSelection, PDFDocumentPrivate;
 @protocol PDFDocumentDelegate;
 
+#if defined(PDFKIT_PLATFORM_OSX)
 
 // Printing page-scaling modes (see PDFView).
 PDFKIT_ENUM_AVAILABLE(10_4, 11_0)
@@ -34,6 +35,7 @@
     kPDFPrintPageScaleDownToFit = 2
 };
 
+#endif
 
 // Document permissions status. For encrypted PDF's, supplying the owner password will enable owner permission status.
 PDFKIT_ENUM_AVAILABLE(10_4, 11_0)
@@ -240,12 +242,14 @@
 // Method to cancel a search.  Can be called from a user method being serviced by a find notification.
 - (void)cancelFindString;
 
+#if defined(PDFKIT_PLATFORM_OSX)
 
 // -------- printing
 
 // Returns a print operation suitable for printing the PDF document. Specify scaling mode and autorotate behaviors desired.
 - (nullable NSPrintOperation *)printOperationForPrintInfo:(nullable NSPrintInfo *)printInfo scalingMode:(PDFPrintScalingMode)scaleMode autoRotate:(BOOL)doRotate PDFKIT_AVAILABLE(10_7, NA);
 
+#endif
 
 // -------- selections
 
@@ -287,6 +291,7 @@
 // Return nil for annotation types you do not subclass.
 - (Class)classForAnnotationType:(NSString*)annotationType PDFKIT_AVAILABLE(10_13, 11_0);
 
+#if defined(PDFKIT_PLATFORM_OSX)
 
 // If implemented by the delegate, will be called when a PDFAnnotation is instantiated by a page. PDFPage by default 
 // will instantiate object of class. This allows you to instead return your own PDFAnnotationXxxx subclass.
@@ -294,6 +299,7 @@
 // -[classForAnnotationType:] instead.
 - (Class)classForAnnotationClass:(Class)annotationClass PDFKIT_DEPRECATED(10_6, 10_12, NA, NA);
 
+#endif
 
 @end
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2020-11-30 07:32:42.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2021-01-29 12:53:57.000000000 -0500
@@ -5,8 +5,6 @@
 
 #import <TargetConditionals.h>
 
-    #define PDFKIT_PLATFORM_OSX
-
 #ifndef PDFKIT_EXTERN
     #ifdef __cplusplus
         #define PDFKIT_EXTERN extern "C" __attribute__((visibility ("default")))
@@ -36,11 +34,14 @@
     NS_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
 
 
+#if (TARGET_OS_MAC && !(TARGET_OS_SIMULATOR || TARGET_OS_IPHONE || TARGET_OS_MACCATALYST))
 
 // OSX Headers
 #import <Cocoa/Cocoa.h>
 #import <AppKit/NSAccessibilityProtocols.h>
 
+#define PDFKIT_PLATFORM_OSX
+
 // AppKit types
 #define PDFKitPlatformView                                      NSView
 #define PDFKitPlatformViewController                            NSViewController
@@ -76,4 +77,56 @@
 #define PDFRectZero                                             NSZeroRect
 #define PDFEdgeInsetsZero                                       NSEdgeInsetsZero
 
+#elif (TARGET_OS_SIMULATOR || TARGET_OS_IPHONE || TARGET_OS_MACCATALYST)
+
+// iOS Headers
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
+
+#define PDFKIT_PLATFORM_IOS
+
+#if TARGET_OS_MACCATALYST
+    #define PDFKIT_PLATFORM_MACCATALYST
+#endif
+
+// UIKit types
+#define PDFKitPlatformView                                      UIView
+#define PDFKitPlatformViewController                            UIViewController
+#define PDFKitPlatformScrollView                                UIScrollView
+#define PDFKitPlatformColor                                     UIColor
+#define PDFKitPlatformBezierPath                                UIBezierPath
+#define PDFKitPlatformBezierPathElement                         UIBezierPathElement
+#define PDFKitPlatformImage                                     UIImage
+#define PDFKitPlatformImageView                                 UIImageView
+#define PDFKitPlatformEvent                                     UIEvent
+#define PDFKitPlatformFont                                      UIFont
+#define PDFKitPlatformColor                                     UIColor
+#define PDFKitPlatformControl                                   UIControl
+#define PDFKitPlatformTextField                                 UITextField
+#define PDFKitPlatformTextView                                  UITextView
+#define PDFKitPlatformTextViewDelegate                          UITextViewDelegate
+#define PDFKitPlatformChoiceWidgetComboBoxView                  UIPickerView
+#define PDFKitPlatformChoiceWidgetListView                      UITableView
+#define PDFKitPlatformButton                                    UIButton
+#define PDFKitPlatformButtonCell                                UICollectionViewCell
+#define PDFKitPlatformAccessibilityElement                      UIAccessibilityElement
+#define PDFKitResponder                                         UIResponder
+
+// Geometry types
+#define PDFPoint                                                CGPoint
+#define PDFRect                                                 CGRect
+#define PDFSize                                                 CGSize
+#define PDFEdgeInsets                                           UIEdgeInsets
+
+// Constants
+#define PDFPointZero                                            CGPointZero
+#define PDFSizeZero                                             CGSizeZero
+#define PDFRectZero                                             CGRectZero
+#define PDFEdgeInsetsZero                                       UIEdgeInsetsZero
+
+#else
+
+#error "Failure: PDFKit unsupported platform"
+
+#endif
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2020-11-30 07:32:43.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2021-01-29 12:53:58.000000000 -0500
@@ -153,6 +153,7 @@
 
 @end
 
+#if defined( PDFKIT_PLATFORM_OSX )
 
 @interface PDFPage (PDFPageDeprecated)
 
@@ -175,6 +176,7 @@
 
 @end
 
+#endif
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h	2020-11-30 07:32:43.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h	2021-01-29 12:53:58.000000000 -0500
@@ -11,6 +11,17 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+#if defined(PDFKIT_PLATFORM_IOS)
+
+// Layout mode for thumbnail view.
+PDFKIT_ENUM_AVAILABLE(NA, 11_0)
+typedef NS_ENUM(NSInteger, PDFThumbnailLayoutMode)
+{
+    PDFThumbnailLayoutModeVertical = 0,
+    PDFThumbnailLayoutModeHorizontal = 1
+};
+
+#endif
 
 @class PDFView, PDFPage, PDFThumbnailViewPrivate;
 
@@ -36,6 +47,7 @@
 // The maximum thumbnail size.
 @property (nonatomic) PDFSize thumbnailSize;
 
+#if defined(PDFKIT_PLATFORM_OSX)
 
 // Maximum number of columns (0 indicates no limit - as many columns as will fit).
 @property (nonatomic) NSUInteger maximumNumberOfColumns;
@@ -51,6 +63,16 @@
 // select more than one thumbnail.
 @property (nonatomic) BOOL allowsMultipleSelection;
 
+#elif defined(PDFKIT_PLATFORM_IOS)
+
+// Defines if the thumbnail view is to be displayed vertically or horizontally.
+// Default PDFThumbnailLayoutModeVertical.
+@property (nonatomic) PDFThumbnailLayoutMode layoutMode PDFKIT_AVAILABLE(NA, 11_0);
+
+// Inset for the placement of icons within the thumbnail view. Default UIEdgeInsetsZero.
+@property (nonatomic) UIEdgeInsets contentInset PDFKIT_AVAILABLE(NA, 11_0);
+
+#endif //PDFKIT_PLATFORM_IOS
 
 @end
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2020-11-30 07:32:43.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2021-01-28 15:10:42.000000000 -0500
@@ -79,7 +79,11 @@
 
 PDFKIT_CLASS_AVAILABLE(10_4, 11_0)
 @interface PDFView : PDFKitPlatformView
+#if defined(PDFKIT_PLATFORM_OSX)
     < NSAnimationDelegate, NSMenuDelegate >
+#elif defined(PDFKIT_PLATFORM_IOS)
+    < UIGestureRecognizerDelegate >
+#endif
 {
 @private
     PDFViewPrivate *_private;
@@ -174,6 +178,16 @@
 // Specifies if shadows should be drawn around page borders in a PDFView. Defaults to YES.
 @property (nonatomic, setter=enablePageShadows:) BOOL pageShadowsEnabled PDFKIT_AVAILABLE(10_14, 12_0);
 
+#if defined(PDFKIT_PLATFORM_IOS)
+
+// Changes the underlying scroll view to use a UIPageViewController as a way to layout and navigate
+// pages. Note that you can change the orientation via -[PDFView setDisplayDirection:], and that
+// the property -[PDFView displayMode] is ignored: layout is always assumed single page continuous.
+// The viewOptions argument is given to the UIPageViewController initializer, as a way to pass in page spacing, etc.
+- (void)usePageViewController:(BOOL)enable withViewOptions:(nullable NSDictionary*)viewOptions PDFKIT_AVAILABLE(NA, 11_0);
+@property (nonatomic, readonly) BOOL isUsingPageViewController PDFKIT_AVAILABLE(NA, 11_0);
+
+#endif
 
 // -------- delegate
 
@@ -215,10 +229,12 @@
 - (PDFAreaOfInterest)areaOfInterestForMouse:(PDFKitPlatformEvent *)event;
 - (PDFAreaOfInterest)areaOfInterestForPoint:(PDFPoint)cursorLocation;
 
+#if defined(PDFKIT_PLATFORM_OSX)
 
 // Sets the appropriate cursor for a given area of interest. This method is useful for subclasses.
 - (void)setCursorForAreaOfInterest:(PDFAreaOfInterest)area;
 
+#endif
 
 // Performs the action specified by action.
 - (void)performAction:(PDFAction *)action PDFKIT_AVAILABLE(10_5, 11_0);
@@ -272,6 +288,7 @@
 // Copy the selection (if any) to the pasteboard.
 - (IBAction)copy:(nullable id)sender;
 
+#if defined(PDFKIT_PLATFORM_OSX)
 
 // -------- printing
 
@@ -286,6 +303,7 @@
 // calling -[printWithInfo: autoRotate] above.
 - (void)printWithInfo:(NSPrintInfo *)printInfo autoRotate:(BOOL)doRotate pageScaling:(PDFPrintScalingMode)scale PDFKIT_AVAILABLE(10_5, 11_0);
 
+#endif
 
 // -------- conversion
 
@@ -321,11 +339,13 @@
 // containing the specified page at the current scale factor and with the current display attributes.
 - (PDFSize)rowSizeForPage:(PDFPage *)page;
 
+#if defined(PDFKIT_PLATFORM_OSX)
 
 // Indicate whether dragging a file into PDFView is allowed. If NO (default), dragging events are not supported.
 // If YES, a user can drag and drop a PDF file into the view and have it loaded & set as the visible document (the old document is released).
 @property (nonatomic) BOOL acceptsDraggedFiles PDFKIT_AVAILABLE(10_13, NA);
 
+#endif
 
 // Returns an array of PDFPage objects representing the currently visible pages. May return empty array if no document is assigned.
 @property (nonatomic, readonly) NSArray<PDFPage *> *visiblePages PDFKIT_AVAILABLE(10_5, 11_0);
@@ -344,6 +364,7 @@
 // default implementation calls [[NSWorkspace sharedWorkspace] openURL: url].
 - (void)PDFViewWillClickOnLink:(PDFView *)sender withURL:(NSURL *)url PDFKIT_AVAILABLE(10_5, 11_0);
 
+#if defined( PDFKIT_PLATFORM_OSX )
 
 // Delegate method allowing a delegate to override changes to the scale factor. The default implementation pins scaling
 // between 0.1 and 10.0.
@@ -358,6 +379,13 @@
 // the below method will be called when the user clicks on an annotation with such an action.
 - (void)PDFViewPerformPrint:(PDFView *)sender PDFKIT_AVAILABLE(10_5, NA);
 
+#elif defined( PDFKIT_PLATFORM_IOS )
+
+// A delegate that should return the main view controller the PDFView resides in. This is to add additional
+// support to one's view such as 'Lookup' from the text selection menu, along with support of entering text for notes.
+- (PDFKitPlatformViewController*) PDFViewParentViewController PDFKIT_AVAILABLE(10_15, 13_0);
+
+#endif
 
 // Certain PDFAction's may request that the PDF viewer application perform a Find. Delegates responding to the below
 // method will be called when the user clicks on an annotation with such an action.
@@ -377,6 +405,7 @@
 
 @end
 
+#if defined( PDFKIT_PLATFORM_OSX )
 
 // Deprecated macOS PDFView methods
 @interface PDFView (PDFViewDeprecated)
@@ -423,5 +452,6 @@
 
 @end
 
+#endif
 
 NS_ASSUME_NONNULL_END

```