#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h	2017-05-20 04:08:08.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotation.h	2017-06-12 01:18:23.000000000 -0400
@@ -46,6 +46,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+// All PDF annotation subtypes that PDFKit can render: based on Adobe PDF specification, Table 8.20: Annotation types.
+// Annotation subtypes not supported: Polygon, PolyLine, Squiggly, Caret, Caret, FileAttachment,
+// Sound, Movie, Screen, PrinterMark, TrapNet, Watermark, 3D, Rect.
+typedef NSString* const PDFAnnotationSubtype NS_STRING_ENUM;
+
 // Common keys used for all annotations
 // Adobe PDF Specification (1.7), Table 8.15: Entries common to all annotation dictionaries
 typedef NSString* const PDFAnnotationKey NS_STRING_ENUM;
@@ -127,8 +132,8 @@
 
 // -------- initializer
 
-// Create a custom annotation with bounds, a type (PDFAnnotationSubtype*), and an (optional) dictionary of annotation properties.
-- (instancetype)initWithBounds:(PDFRect)bounds forType:(NSString*)annotationType withProperties:(nullable NSDictionary*)properties PDFKIT_AVAILABLE(10_13, 11_0) NS_DESIGNATED_INITIALIZER;
+// Create a custom annotation with bounds, a type (PDFAnnotationSubtype), and an (optional) dictionary of annotation properties.
+- (instancetype)initWithBounds:(PDFRect)bounds forType:(PDFAnnotationSubtype)annotationType withProperties:(nullable NSDictionary*)properties PDFKIT_AVAILABLE(10_13, 11_0) NS_DESIGNATED_INITIALIZER;
 
 // -------- accessors
 
@@ -199,9 +204,9 @@
 // a convenience, these kind of keys will directly accept NSColor / UIColor values. Other convenience
 // functions provide similar support can be found in PDFAnnotationUtilities header file. Note that you
 // can set the environment variable "PDFKIT_LOG_ANNOTATIONS" to log any key-value assignment failures.
-- (BOOL)setValue:(id)value forAnnotationKey:(NSString*)key PDFKIT_AVAILABLE(10_12, 11_0);
-- (BOOL)setBoolean:(BOOL)value forAnnotationKey:(NSString*)key PDFKIT_AVAILABLE(10_12, 11_0);
-- (BOOL)setRect:(PDFRect)value forAnnotationKey:(NSString*)key PDFKIT_AVAILABLE(10_12, 11_0);
+- (BOOL)setValue:(id)value forAnnotationKey:(PDFAnnotationKey)key PDFKIT_AVAILABLE(10_12, 11_0);
+- (BOOL)setBoolean:(BOOL)value forAnnotationKey:(PDFAnnotationKey)key PDFKIT_AVAILABLE(10_12, 11_0);
+- (BOOL)setRect:(PDFRect)value forAnnotationKey:(PDFAnnotationKey)key PDFKIT_AVAILABLE(10_12, 11_0);
 
 // List all key-value pairs for this annotation; returns a deep copy of all pairs.
 // Note that this method will not include a copy of the value for /Parent. This is by design as to avoid
@@ -210,11 +215,11 @@
 @property (nonatomic, readonly, copy) NSDictionary *annotationKeyValues PDFKIT_AVAILABLE(10_13, 11_0);
 
 // Retrieves a deep copy of the key-value pair based on the given key; key can either be
-// from the keys PDFAnnotationKey*, or an appropriate string from the PDF specification.
-- (nullable id)valueForAnnotationKey:(NSString*)key PDFKIT_AVAILABLE(10_12, 11_0);
+// from the keys PDFAnnotationKey, or an appropriate string from the PDF specification.
+- (nullable id)valueForAnnotationKey:(PDFAnnotationKey)key PDFKIT_AVAILABLE(10_12, 11_0);
 
 // Remove the key-value pair from the annotation dictionary. Returns true on successful removal.
-- (void)removeValueForAnnotationKey:(NSString*)key PDFKIT_AVAILABLE(10_12, 11_0);
+- (void)removeValueForAnnotationKey:(PDFAnnotationKey)key PDFKIT_AVAILABLE(10_12, 11_0);
 
 @end
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2017-05-20 00:55:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2017-06-12 01:18:23.000000000 -0400
@@ -62,8 +62,6 @@
 // All PDF annotation subtypes that PDFKit can render: based on Adobe PDF specification, Table 8.20: Annotation types.
 // Annotation subtypes not supported: Polygon, PolyLine, Squiggly, Caret, Caret, FileAttachment,
 // Sound, Movie, Screen, PrinterMark, TrapNet, Watermark, 3D, Rect.
-typedef NSString* const PDFAnnotationSubtype NS_STRING_ENUM;
-
 PDFKIT_EXTERN PDFAnnotationSubtype PDFAnnotationSubtypeText PDFKIT_AVAILABLE(10_13, 11_0);
 PDFKIT_EXTERN PDFAnnotationSubtype PDFAnnotationSubtypeLink PDFKIT_AVAILABLE(10_13, 11_0);
 PDFKIT_EXTERN PDFAnnotationSubtype PDFAnnotationSubtypeFreeText PDFKIT_AVAILABLE(10_13, 11_0);
@@ -167,7 +165,7 @@
 
 // The specific field type of a widget annotation (button, choice, or text).
 // Used by annotations type(s): /Widget (field type(s): /Btn, /Ch, /Tx).
-@property (nonatomic, copy) NSString *widgetFieldType;
+@property (nonatomic, copy) PDFAnnotationWidgetSubtype widgetFieldType;
 
 // The type of button widget control type (radio button, push button, or checkbox).
 // Used by annotations type(s): /Widget (field type(s): /Btn).
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h	2017-05-20 02:55:16.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFDocument.h	2017-06-12 01:19:10.000000000 -0400
@@ -124,13 +124,13 @@
 // Even unlocked, encrypted PDF's may have certain restrictions regarding printing, copying, etc. placed upon them. These
 // indicate the current state.
 // Based on Adobe PDF Specification (1.7) Table 3.20: User access permissions
-@property (nonatomic, readonly) BOOL allowsPrinting;                            // Printing the document
-@property (nonatomic, readonly) BOOL allowsCopying;                             // Extract content (text, images, etc.)
-@property (nonatomic, readonly) BOOL allowsDocumentChanges;                     // Modify the document contents except for page management (document attrubutes)
-@property (nonatomic, readonly) BOOL allowsDocumentAssembly;                    // Page management: insert, delete, and rotate pages
-@property (nonatomic, readonly) BOOL allowsContentAccessibility;                // Extract content, but only for the purpose of accessibility
-@property (nonatomic, readonly) BOOL allowsCommenting;                          // Create or modify annotations, including form field entries
-@property (nonatomic, readonly) BOOL allowsFormFieldEntry;                      // Modify form field entries
+@property (nonatomic, readonly) BOOL allowsPrinting PDFKIT_AVAILABLE(10_4, 11_0);                 // Printing the document
+@property (nonatomic, readonly) BOOL allowsCopying PDFKIT_AVAILABLE(10_4, 11_0);                  // Extract content (text, images, etc.)
+@property (nonatomic, readonly) BOOL allowsDocumentChanges PDFKIT_AVAILABLE(10_13, 11_0);         // Modify the document contents except for page management (document attrubutes)
+@property (nonatomic, readonly) BOOL allowsDocumentAssembly PDFKIT_AVAILABLE(10_13, 11_0);        // Page management: insert, delete, and rotate pages
+@property (nonatomic, readonly) BOOL allowsContentAccessibility PDFKIT_AVAILABLE(10_13, 11_0);    // Extract content, but only for the purpose of accessibility
+@property (nonatomic, readonly) BOOL allowsCommenting PDFKIT_AVAILABLE(10_13, 11_0);              // Create or modify annotations, including form field entries
+@property (nonatomic, readonly) BOOL allowsFormFieldEntry PDFKIT_AVAILABLE(10_13, 11_0);          // Modify form field entries, even if allowsCommenting is NO
 
 // Returns the permissions status of the PDF document. You have kPDFDocumentPermissionsNone status for an encrypted 
 // document that you have not supplied either a valid user or owner password. For a document with no encryption, you 
@@ -157,9 +157,9 @@
 // may provide an owner and user password via the keys PDFDocumentWriteOption, where the values should be non-zero length
 // strings.
 - (BOOL)writeToFile:(NSString *)path;
-- (BOOL)writeToFile:(NSString *)path withOptions:(nullable NSDictionary *)options;
+- (BOOL)writeToFile:(NSString *)path withOptions:(nullable NSDictionary<PDFDocumentWriteOption, id> *)options;
 - (BOOL)writeToURL:(NSURL *)url;
-- (BOOL)writeToURL:(NSURL *)url withOptions:(nullable NSDictionary *)options;
+- (BOOL)writeToURL:(NSURL *)url withOptions:(nullable NSDictionary<PDFDocumentWriteOption, id> *)options;
 
 // -------- outline
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKit.apinotes /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKit.apinotes
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKit.apinotes	2017-05-20 02:55:16.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKit.apinotes	2017-06-12 01:18:23.000000000 -0400
@@ -53,4 +53,8 @@
       - Selector:        "findString:fromSelection:withOptions:"
         MethodKind:      Instance
         SwiftName:       "findString(_:fromSelection:withOptions:)"
-
+Enumerators:
+    - Name: PDFDocumentOwnerPasswordOption
+      SwiftName: PDFDocumentWriteOption.ownerPassword
+    - Name: PDFDocumentUserPasswordOption
+      SwiftName: PDFDocumentWriteOption.userPassword
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h	2017-05-20 02:55:16.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h	2017-06-12 01:18:23.000000000 -0400
@@ -11,6 +11,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+// Layout mode for thumbnail view.
+PDFKIT_ENUM_AVAILABLE(NA, 11_0)
+typedef NS_ENUM(NSInteger, PDFThumbnailLayoutMode)
+{
+    PDFThumbnailLayoutModeVertical = 0,
+    PDFThumbnailLayoutModeHorizontal = 1
+};
+
 @class PDFView, PDFPage, PDFThumbnailViewPrivateVars;
 
 // Notification when PDFDocument is modified.
@@ -36,8 +44,12 @@
 @property (nonatomic) PDFSize thumbnailSize;
 
 
+// Defines if the thumbnail view is to be displayed vertically or horizontally.
+// Default PDFThumbnailLayoutModeVertical.
+@property (nonatomic) PDFThumbnailLayoutMode layoutMode PDFKIT_AVAILABLE(NA, 11_0);
+
 // Default UIEdgeInsetsZero. Add additional scroll area around content
-@property (nonatomic) UIEdgeInsets contentInset;
+@property (nonatomic) UIEdgeInsets contentInset PDFKIT_AVAILABLE(NA, 11_0);;
 
 
 @end
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2017-05-20 04:08:08.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2017-06-12 01:19:10.000000000 -0400
@@ -205,7 +205,7 @@
 // Regardless of current autoScales mode, this returns the "size to fit" scale factor that autoScales would use
 // for scaling the current document and layout. For continuous modes this is a "fit width" scale, for
 // non-continuous modes it is a "best fit" scale.
-@property (nonatomic, readonly) CGFloat sizeToFitScaleFactor PDFKIT_AVAILABLE(10_13, 11_0);
+@property (nonatomic, readonly) CGFloat scaleFactorForSizeToFit PDFKIT_AVAILABLE(10_13, 11_0);
 
 // Zooming changes the scaling by root-2.
 - (IBAction)zoomIn:(nullable id)sender;

```