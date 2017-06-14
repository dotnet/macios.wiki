#AppKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2017-05-25 22:46:18.000000000 -0400
@@ -77,7 +79,7 @@
 - (nullable id)draggingSource;
 - (NSInteger)draggingSequenceNumber;
 - (void)slideDraggedImageTo:(NSPoint)screenPoint;
-- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination;
+- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* Controls the dragging formation while the drag is over this destination. The default value is the current drag formation. */
 @property NSDraggingFormation draggingFormation NS_AVAILABLE_MAC(10_7);

@@ -119,7 +121,7 @@
 - (BOOL)performDragOperation:(id <NSDraggingInfo>)sender;
 - (void)concludeDragOperation:(nullable id <NSDraggingInfo>)sender;
 /* draggingEnded: is implemented as of Mac OS 10.5 */
-- (void)draggingEnded:(nullable id <NSDraggingInfo>)sender;
+- (void)draggingEnded:(id<NSDraggingInfo>)sender;
 /* the receiver of -wantsPeriodicDraggingUpdates should return NO if it does not require periodic -draggingUpdated messages (eg. not autoscrolling or otherwise dependent on draggingUpdated: sent while mouse is stationary) */
 - (BOOL)wantsPeriodicDraggingUpdates;
 
@@ -196,11 +198,7 @@
 
 
 @interface NSObject(NSDraggingSourceDeprecated)
-/* The following methods are informally deprecated and are only called if the source does not implement the NSDraggingSource protocol methods. These methods will be formally deprecated in a future OS release
-*/
-- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination;
-
-// Formally deprecated
+- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseProvider objects instead");
 - (NSDragOperation)draggingSourceOperationMaskForLocal:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_7, "Use -draggingSession:sourceOperationMaskForDraggingContext: instead");
 - (void)draggedImage:(null_unspecified NSImage *)image beganAt:(NSPoint)screenPoint NS_DEPRECATED_MAC(10_0, 10_7, "Use -draggingSession:willBeginAtPoint: instead");
 - (void)draggedImage:(null_unspecified NSImage *)image endedAt:(NSPoint)screenPoint operation:(NSDragOperation)operation NS_DEPRECATED_MAC(10_0, 10_7, "Use -draggingSession:endedAtPoint:operation: instead");
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2017-05-25 22:46:18.000000000 -0400

 typedef NS_ENUM(NSUInteger, NSDrawerState) {
-    NSDrawerClosedState			= 0,
-    NSDrawerOpeningState 		= 1,
-    NSDrawerOpenState 			= 2,
-    NSDrawerClosingState 		= 3
+    NSDrawerClosedState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 0,
+    NSDrawerOpeningState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 1,
+    NSDrawerOpenState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 2,
+    NSDrawerClosingState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 3
 };
 
+NS_CLASS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController")
 @interface NSDrawer : NSResponder <NSAccessibilityElement, NSAccessibility>
@@ -82,42 +83,29 @@
 
-@property (nullable, readonly, copy) NSArray<NSDrawer *> *drawers;
+@property (nullable, readonly, copy) NSArray<NSDrawer *> *drawers NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
 
 @end
 
 @protocol NSDrawerDelegate <NSObject>
 @optional
-- (BOOL)drawerShouldOpen:(NSDrawer *)sender;
-- (BOOL)drawerShouldClose:(NSDrawer *)sender;
-- (NSSize)drawerWillResizeContents:(NSDrawer *)sender toSize:(NSSize)contentSize;
-
-/* Notifications */
-- (void)drawerWillOpen:(NSNotification *)notification;
-- (void)drawerDidOpen:(NSNotification *)notification;
-- (void)drawerWillClose:(NSNotification *)notification;
-- (void)drawerDidClose:(NSNotification *)notification;
+- (BOOL)drawerShouldOpen:(NSDrawer *)sender NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (BOOL)drawerShouldClose:(NSDrawer *)sender NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (NSSize)drawerWillResizeContents:(NSDrawer *)sender toSize:(NSSize)contentSize NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+
+- (void)drawerWillOpen:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (void)drawerDidOpen:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (void)drawerWillClose:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (void)drawerDidClose:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
 
 @end
 
-/* Notifications */
-APPKIT_EXTERN NSNotificationName NSDrawerWillOpenNotification;
-APPKIT_EXTERN NSNotificationName NSDrawerDidOpenNotification;
-APPKIT_EXTERN NSNotificationName NSDrawerWillCloseNotification;
-APPKIT_EXTERN NSNotificationName NSDrawerDidCloseNotification;
+APPKIT_EXTERN NSNotificationName NSDrawerWillOpenNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+APPKIT_EXTERN NSNotificationName NSDrawerDidOpenNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+APPKIT_EXTERN NSNotificationName NSDrawerWillCloseNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+APPKIT_EXTERN NSNotificationName NSDrawerDidCloseNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
 
 NS_ASSUME_NONNULL_END
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2017-05-25 22:46:18.000000000 -0400
@@ -409,7 +409,7 @@
 @property (readonly) NSEventType type;
 @property (readonly) NSEventModifierFlags modifierFlags;
 @property (readonly) NSTimeInterval timestamp;
 @property (readonly) NSInteger windowNumber;
 @property (nullable, readonly, strong) NSGraphicsContext *context NS_DEPRECATED_MAC(10_0, 10_12, "This method always returns nil. If you need access to the current drawing context, use [NSGraphicsContext currentContext] inside of a draw operation.");
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2017-05-25 22:46:19.000000000 -0400

@@ -37,7 +37,7 @@
 
 /* A view must register what types it accepts via -registerForDraggedTypes:. Use this class method to get the file promise drag types that NSFilePromiseReceiver can accept, in order to register a view to accept promised files.
  */
-+ (NSArray<NSString *> *)readableDraggedTypes;
+@property (class, readonly, copy) NSArray<NSString *> *readableDraggedTypes;
 
 /* The UTI of the file types promised (Note: The count of fileTypes should tell you the number of promised files, however, that is not guaranteed. Historically, some legacy file promisers only list each unique fileType once and write one or more files per type.
  */


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2017-05-25 22:46:18.000000000 -0400

@@ -142,24 +117,18 @@
 
+/********* Glyph metrics *********/
+- (NSRect)boundingRectForCGGlyph:(CGGlyph)glyph NS_AVAILABLE_MAC(10_13);
+- (NSSize)advancementForCGGlyph:(CGGlyph)glyph NS_AVAILABLE_MAC(10_13);
 
+- (void)getBoundingRects:(NSRectArray)bounds forCGGlyphs:(const CGGlyph *)glyphs count:(NSUInteger)glyphCount NS_AVAILABLE_MAC(10_13);
+- (void)getAdvancements:(NSSizeArray)advancements forCGGlyphs:(const CGGlyph *)glyphs count:(NSUInteger)glyphCount NS_AVAILABLE_MAC(10_13);
 
  
 /********* Deprecated API *********/
+// NSGlyph and related API are soft deprecated. They will be formally deprecated in a future version. Use CGGlyph-based TextKit API instead
+typedef unsigned int NSGlyph; // Use CGGlyph instead
+
+enum {
+    NSControlGlyph = 0x00FFFFFF, // Deprecated. Use NSGlyphPropertyControlCharacter instead
+    NSNullGlyph = 0x0 // Deprecated. Use NSGlyphPropertyNull instead
+};
+
+// NSFontRenderingMode-related API is now deprecated.
+/********* Screen Font Rendering Mode *********/
+typedef NS_ENUM(NSUInteger, NSFontRenderingMode) {
+    NSFontDefaultRenderingMode = 0, // Determines the actual mode based on the user preference settings
+    NSFontAntialiasedRenderingMode = 1, // Antialiased, floating-point advancements rendering mode (synonym to printerFont)
+    NSFontIntegerAdvancementsRenderingMode = 2, // integer advancements rendering mode
+    NSFontAntialiasedIntegerAdvancementsRenderingMode = 3 // Antialiased, integer advancements rendering mode
+};
+
+typedef NS_ENUM(NSUInteger, NSMultibyteGlyphPacking) {
+    NSNativeShortGlyphPacking NS_ENUM_DEPRECATED_MAC(10_0, 10_13) = 5
+} NS_ENUM_DEPRECATED_MAC(10_0, 10_13);
+
+APPKIT_EXTERN NSInteger NSConvertGlyphsToPackedGlyphs(NSGlyph * __nonnull glBuf, NSInteger count, NSMultibyteGlyphPacking packing, char * __nonnull packedGlyphs) NS_DEPRECATED_MAC(10_0, 10_13);
+
+@interface NSFont (NSFont_Deprecated)
+- (NSGlyph)glyphWithName:(NSString *)name;
+- (NSRect)boundingRectForGlyph:(NSGlyph)glyph; // Deprecated. Use -boundingRectForCGGlyph: instead
+- (NSSize)advancementForGlyph:(NSGlyph)glyph; // Deprecated. Use -advancementForCGGlyph: instead
+
+// bulk query
+- (void)getBoundingRects:(NSRectArray)bounds forGlyphs:(const NSGlyph *)glyphs count:(NSUInteger)glyphCount; // Deprecated. Use -getBoundingRects:forCGGlyphs:count: instead
+- (void)getAdvancements:(NSSizeArray)advancements forGlyphs:(const NSGlyph *)glyphs count:(NSUInteger)glyphCount; // Deprecated. Use -getAdvancements:forCGGlyphs:count: insteda
+- (void)getAdvancements:(NSSizeArray)advancements forPackedGlyphs:(const void *)packedGlyphs length:(NSUInteger)length; // Deprecated. Use -getAdvancements:forCGGlyphs:count: instead
+
+/********* Rendering mode *********/
+@property (readonly, copy) NSFont *printerFont;
+@property (readonly, copy) NSFont *screenFont;
+- (NSFont *)screenFontWithRenderingMode:(NSFontRenderingMode)renderingMode;
+@property (readonly) NSFontRenderingMode renderingMode;
+@end
+
+NS_ASSUME_NONNULL_END
+
 // The remaining portion is deprecated on Mac OS X 10.4 and Later.
 #if !__LP64__
 #if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_4
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h	2017-05-25 22:46:18.000000000 -0400
@@ -0,0 +1,57 @@
+/*
+	NSFontAssetRequest.h
+	Application Kit
+	Copyright (c) 2017, Apple Inc.
+	All rights reserved.
+*/
+
+#import <Foundation/NSObject.h>
+#import <Foundation/NSArray.h>
+#import <Foundation/NSProgress.h>
+#import <AppKit/AppKitDefines.h>
+
+#if __OBJC2__
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_OPTIONS(NSUInteger, NSFontAssetRequestOptions) {
+    NSFontAssetRequestOptionUsesStandardUI = 1 << 0, // Use standard system UI for downloading.
+} NS_ENUM_AVAILABLE_MAC(10_13);
+
+/*
+ The NSFontAssetRequest class is used to interact with the on demand font assets.
+
+ The purpose of the system is to allow an application to download certain font assets on demand, when they are required. This also means that the system can purge any asset from disk when it is no longer required, which will save disk space. This class describes which assets are required, makes the request and reports progress, allows the app to specify how long during its execution that they are required.
+
+ Assets are downloaded into the application container for sandboxed applications, or shared by all applications for non-sandboxed applications, and are made available via the standard NSFont lookup API.
+
+ The request object itself is lightweight. You may create as many as you need, for example to request the same set of font descriptors in different components of your application.
+*/
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface NSFontAssetRequest : NSObject <NSProgressReporting>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*
+ An array of font descriptors is required argument to the init method. The fontDescriptors argument describes queries for downloadable font assets (list available at https://support.apple.com/en-us/HT206872#download). Any assets downloaded can be found using the standard NSFont lookup API once the request is completed.
+ */
+- (instancetype)initWithFontDescriptors:(NSArray<NSFontDescriptor *> *)fontDescriptors options:(NSFontAssetRequestOptions)options NS_DESIGNATED_INITIALIZER;
+
+/*
+ The downloaded font descriptors up to this point.
+ */
+@property (readonly, copy) NSArray<NSFontDescriptor *> *downloadedFontDescriptors;
+
+/*
+ Progress for the request. The progress object will be valid at initialization and begin updating after the -downloadFontAssetsWithCompletionHandler: method is called.
+ */
+@property (readonly, strong) NSProgress *progress;
+
+/*
+ Start the download process. completionHandler will be called whenever encounters any error, or when all download has been completed without error. completionHandler should return NO if you wish to stop downloading from that point, or YES if you wish to continue trying downloading the next font.
+ */
+- (void)downloadFontAssetsWithCompletionHandler:(BOOL (^)(NSError * _Nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h	2017-05-25 22:46:19.000000000 -0400

@@ -45,7 +61,7 @@
 + (NSFontCollection *)fontCollectionWithDescriptors:(NSArray<NSFontDescriptor *> *)queryDescriptors;
 
 // Return a font collection matching all registered fonts
-+ (NSFontCollection *)fontCollectionWithAllAvailableDescriptors;
+@property (class, readonly, copy) NSFontCollection *fontCollectionWithAllAvailableDescriptors;
 
 // Return a collection with fonts for the specified locale.
 + (nullable NSFontCollection *)fontCollectionWithLocale:(NSLocale *)locale;
@@ -63,22 +79,22 @@
  */
 
-+ (NSArray<NSString *> *)allFontCollectionNames;
+@property (class, readonly, copy) NSArray<NSFontCollectionName> *allFontCollectionNames;
 

@@ -112,16 +128,16 @@
 + (NSMutableFontCollection *)fontCollectionWithDescriptors:(NSArray<NSFontDescriptor *> *)queryDescriptors;
 
 // Return a font collection matching all registered fonts
-+ (NSMutableFontCollection *)fontCollectionWithAllAvailableDescriptors;
+@property (class, readonly, copy) NSMutableFontCollection *fontCollectionWithAllAvailableDescriptors;
 
 // Return a collection with fonts for the specified locale.
 + (NSMutableFontCollection *)fontCollectionWithLocale:(NSLocale *)locale;
 
 // Return the specified named collection
 
@@ -136,18 +152,6 @@
 @end
 
 /*

  NSFontCollectionDidChangeNotification
  
  This notification is sent to the local notification center when a named, persistent collection is modified.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2017-05-25 22:46:18.000000000 -0400

@@ -21,46 +21,40 
+typedef NS_OPTIONS(uint32_t, NSFontDescriptorSymbolicTraits) {
+    NSFontDescriptorTraitItalic = 1u << 0,
+    NSFontDescriptorTraitBold = 1u << 1,
+    NSFontDescriptorTraitExpanded = 1u << 5,
+    NSFontDescriptorTraitCondensed = 1u << 6,
+    NSFontDescriptorTraitMonoSpace = 1u << 10,
+    NSFontDescriptorTraitVertical = 1u << 11,
+    NSFontDescriptorTraitUIOptimized = 1u << 12,
+    NSFontDescriptorTraitTightLeading = 1u << 15,
+    NSFontDescriptorTraitLooseLeading = 1u << 16,
+    
+    NSFontDescriptorClassMask = 0xF0000000,
+    
+    NSFontDescriptorClassUnknown = 0u << 28,
+    NSFontDescriptorClassOldStyleSerifs = 1u << 28,
+    NSFontDescriptorClassTransitionalSerifs = 2u << 28,
+    NSFontDescriptorClassModernSerifs = 3u << 28,
+    NSFontDescriptorClassClarendonSerifs = 4u << 28,
+    NSFontDescriptorClassSlabSerifs = 5u << 28,
+    NSFontDescriptorClassFreeformSerifs = 7u << 28,
+    NSFontDescriptorClassSansSerif = 8u << 28,
+    NSFontDescriptorClassOrnamentals = 9u << 28,
+    NSFontDescriptorClassScripts = 10u << 28,
+    NSFontDescriptorClassSymbolic = 12u << 28
+} NS_ENUM_AVAILABLE_MAC(10_13);
 
 @class NSAffineTransform;
 
+typedef NSString * NSFontDescriptorAttributeName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSFontDescriptorTraitKey NS_STRING_ENUM;
+typedef NSString * NSFontDescriptorVariationKey NS_STRING_ENUM;
+typedef NSString * NSFontDescriptorFeatureKey NS_EXTENSIBLE_STRING_ENUM;
+typedef CGFloat NSFontWeight _NS_TYPED_EXTENSIBLE_ENUM;
+
 @interface NSFontDescriptor: NSObject <NSCopying, NSSecureCoding> {
 /* All instance variables are private */
     NSMutableDictionary *_attributes;
@@ -75,29 +69,32 @@
 @property (nullable, readonly, copy) NSString *postscriptName;
 @property (readonly) CGFloat pointSize;
 @property (nullable, readonly, copy) NSAffineTransform *matrix;
-@property (readonly) NSFontSymbolicTraits symbolicTraits;
+@property (readonly) NSFontDescriptorSymbolicTraits symbolicTraits;

+/* YES indicates that any fonts matching the descriptor needs to be downloaded prior to instantiating a font. To ensure that the matching fonts are available before use, use NSFontAssetRequest to download. NO indicates that the descriptor is not available for download, has already been downloaded, or is backed by an installed font.
+ */
+@property (readonly) BOOL requiresFontAssetRequest NS_AVAILABLE_MAC(10_13);
 
-- (NSFontDescriptor *)fontDescriptorWithSymbolicTraits:(NSFontSymbolicTraits)symbolicTraits;
+- (NSFontDescriptor *)fontDescriptorWithSymbolicTraits:(NSFontDescriptorSymbolicTraits)symbolicTraits;
 - (NSFontDescriptor *)fontDescriptorWithSize:(CGFloat)newPointSize;
 - (NSFontDescriptor *)fontDescriptorWithMatrix:(NSAffineTransform *)matrix;
 - (NSFontDescriptor *)fontDescriptorWithFace:(NSString *)newFace;
@@ -106,80 +103,113 @@
 
 /* Predefined font attributes not defined in NSAttributedString.h */
 
 /* Font weight trait */
 /* Predefined symbolic weight values used for NSFontWeightTrait and +[NSFont systemFontOfSize:weight:].
  */

+// Deprecated
+typedef uint32_t NSFontSymbolicTraits; // Deprecated. Use NSFontDescriptorSymbolicTraits instead
+typedef uint32_t NSFontFamilyClass; // Deprecated. Use NSFontDescriptorSymbolicTraits instead
+
+// The following enum items are deprecated. Use NSFontDescriptorSymbolicTraits instead
+enum {
+    NSFontUnknownClass = 0 << 28,
+    NSFontOldStyleSerifsClass = 1 << 28,
+    NSFontTransitionalSerifsClass = 2 << 28,
+    NSFontModernSerifsClass = 3 << 28,
+    NSFontClarendonSerifsClass = 4 << 28,
+    NSFontSlabSerifsClass = 5 << 28,
+    NSFontFreeformSerifsClass = 7 << 28,
+    NSFontSansSerifClass = 8 << 28,
+    NSFontOrnamentalsClass = 9 << 28,
+    NSFontScriptsClass = 10 << 28,
+    NSFontSymbolicClass = 12 << 28
+};
+
+enum {
+    NSFontFamilyClassMask = 0xF0000000
+};
+
+enum {
+    NSFontItalicTrait = (1 << 0),
+    NSFontBoldTrait = (1 << 1),
+    NSFontExpandedTrait = (1 << 5),
+    NSFontCondensedTrait = (1 << 6),
+    NSFontMonoSpaceTrait = (1 << 10),
+    NSFontVerticalTrait = (1 << 11),
+    NSFontUIOptimizedTrait = (1 << 12)
+};
+
+APPKIT_EXTERN NSString * NSFontColorAttribute 			NS_DEPRECATED_MAC(10_3, 10_4); // This attribute is obsolete. Use NSForegroundColorAttributeName instead.
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h	2017-05-25 22:46:18.000000000 -0400

@@ -87,7 +87,7 @@
 
 + (void)setFontPanelFactory:(nullable Class)factoryId;
 + (void)setFontManagerFactory:(nullable Class)factoryId;
-+ (NSFontManager *)sharedFontManager;
+@property (class, readonly, strong) NSFontManager *sharedFontManager;
 
 @property (getter=isMultiple, readonly) BOOL multiple;
 @property (nullable, readonly, strong) NSFont *selectedFont;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2017-05-25 22:46:18.000000000 -0400

@@ -12,8 +12,22 @@
 @class NSFontPanel, NSMutableDictionary, NSFontManager, NSMutableArray, NSTableView, NSFontDescriptor, NSFont;
 
 
+typedef NS_OPTIONS(NSUInteger, NSFontPanelModeMask) {
+    NSFontPanelModeMaskFace = 1 << 0,
+    NSFontPanelModeMaskSize = 1 << 1,
+    NSFontPanelModeMaskCollection = 1 << 2,
+    NSFontPanelModeMaskUnderlineEffect = 1<<8,
+    NSFontPanelModeMaskStrikethroughEffect = 1<<9,
+    NSFontPanelModeMaskTextColorEffect = 1<< 10,
+    NSFontPanelModeMaskDocumentColorEffect = 1<<11,
+    NSFontPanelModeMaskShadowEffect = 1<<12,
+    NSFontPanelModeMaskAllEffects = 0XFFF00,
+    NSFontPanelModesMaskStandardModes = 0xFFFF,
+    NSFontPanelModesMaskAllModes = 0xFFFFFFFF
+} NS_ENUM_AVAILABLE_MAC(10_13);
+
 @interface NSObject (NSFontPanelValidationAdditions)
-- (NSUInteger) validModesForFontPanel: (NSFontPanel *) fontPanel;
+- (NSFontPanelModeMask)validModesForFontPanel:(NSFontPanel *)fontPanel;
 @end
 
 
@@ -95,8 +109,8 @@
 #endif /* !__LP64__ */
 }
 
 @property (nullable, strong) NSView *accessoryView;
 - (void)setPanelFont:(NSFont *)fontObj isMultiple:(BOOL)flag;
@@ -111,6 +125,7 @@
 @end
 
 
+// The following enum items are deprecated. Use NSFontPanelModeMask instead
 enum {
     NSFontPanelFaceModeMask = 1 << 0,
     NSFontPanelSizeModeMask = 1 << 1,


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2017-05-25 22:46:18.000000000 -0400

@@ -57,7 +57,7 @@
      -(void)handleGesture;
      -(void)handleGesture:(NSGestureRecognizer*)gestureRecognizer;
 */
-- (instancetype)initWithTarget:(id)target action:(nullable SEL)action NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithTarget:(nullable id)target action:(nullable SEL)action NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 @property (nullable, weak) id target;

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,13 +1,15 @@
 /*
         NSGlyphGenerator.h
         Application Kit
-        Copyright (c) 1993-2016, Apple Inc.
+        Copyright (c) 1993-2017, Apple Inc.
         All rights reserved.
 */
 
 #import <Foundation/NSAttributedString.h>
 #import <AppKit/NSFont.h> // for NSGlyph
 
+// NSGlyphGenerator is now deprecated. It will be formally deprecated in a future version of macOS. Use -layoutManager:shouldGenerateGlyphs:properties:characterIndexes:forGlyphRange: in order to customize the canonical glyph generation mapping
+
 /* NSGlyphStorage layout options */
 NS_ASSUME_NONNULL_BEGIN
 
@@ -30,7 +32,7 @@
 @interface NSGlyphGenerator : NSObject
 - (void)generateGlyphsForGlyphStorage:(id <NSGlyphStorage>)glyphStorage desiredNumberOfCharacters:(NSUInteger)nChars glyphIndex:(nullable NSUInteger *)glyphIndex characterIndex:(nullable NSUInteger *)charIndex;
 
-+ (NSGlyphGenerator *)sharedGlyphGenerator;
+@property (class, readonly, strong) NSGlyphGenerator *sharedGlyphGenerator;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h	2017-05-25 22:46:18.000000000 -0400

@@ -9,6 +9,19 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@interface NSGlyphInfo : NSObject <NSCopying, NSSecureCoding> {
+    @package
+    NSString *_baseString;
+}
+
++ (nullable NSGlyphInfo *)glyphInfoWithCGGlyph:(CGGlyph)glyph forFont:(NSFont *)font baseString:(NSString *)string API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+
+@property (readonly) CGGlyph glyphID API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+@property (readonly, copy) NSString *baseString API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+
+@end
+
+// Non-CGGlyph NSGlyphInfo support is now deprecated. The following API will be formally deprecated in a future version of macOS
 typedef NS_ENUM(NSUInteger, NSCharacterCollection) {
     NSIdentityMappingCharacterCollection = 0, // Identity mapping (CID == NSGlyph)
     NSAdobeCNS1CharacterCollection = 1, // Adobe-CNS1
@@ -16,28 +29,14 @@
     NSAdobeJapan1CharacterCollection = 3, // Adobe-Japan1
     NSAdobeJapan2CharacterCollection = 4, // Adobe-Japan2
     NSAdobeKorea1CharacterCollection = 5, // Adobe-Korea1
-};
+}; // Deprecated.
 
-@interface NSGlyphInfo : NSObject <NSCopying, NSSecureCoding> {
-    NSString *_baseString;
-}
-
-// Returns an NSGlyphInfo object for the glyph name such as "copyright."
+@interface NSGlyphInfo (NSGlyphInfo_Deprecated)
 + (nullable NSGlyphInfo *)glyphInfoWithGlyphName:(NSString *)glyphName forFont:(NSFont *)font baseString:(NSString *)string;
-
-// Returns an NSGlyphInfo object for the NSGlyph glyph
 + (nullable NSGlyphInfo *)glyphInfoWithGlyph:(NSGlyph)glyph forFont:(NSFont *)font baseString:(NSString *)string;
-
-// Returns an NSGlyphInfo object for the CID/RO
-+ (nullable NSGlyphInfo *)glyphInfoWithCharacterIdentifier:(NSUInteger)cid collection:(NSCharacterCollection)characterCollection baseString:(NSString *)string;
-
-// Returns the glyph name.  If the receiver is instantiated without glyph name, returns nil
++ (nullable NSGlyphInfo *)glyphInfoWithCharacterIdentifier:(NSUInteger)cid collection:(NSCharacterCollection)characterCollection baseString:(NSString *)string ;
 @property (nullable, readonly, copy) NSString *glyphName;
-
-// Returns CID
 @property (readonly) NSUInteger characterIdentifier;
-
-// Returns RO (character collection).  Returns NSIdentityMappingCharacterCollection if instantiated with NSGlyph or glyph name
 @property (readonly) NSCharacterCollection characterCollection;
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2017-05-25 22:46:18.000000000 -0400

@@ -56,45 +54,48 @@
 };
 
 
 typedef NS_ENUM(NSUInteger, NSBackingStoreType) {
-    NSBackingStoreRetained	 = 0,
-    NSBackingStoreNonretained	 = 1,
-    NSBackingStoreBuffered	 = 2
+    /* NSBackingStoreRetained and NSBackingStoreNonretained have effectively been synonyms of NSBackingStoreBuffered since OS X Mountain Lion.  Please switch to the equivalent NSBackingStoreBuffered.
+     */
+    NSBackingStoreRetained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10.0, 10.13) = 0,
+    NSBackingStoreNonretained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10.0, 10.13) = 1,
+    NSBackingStoreBuffered = 2,
 };
 
 /* ways to order windows */
 
@@ -152,20 +154,18 @@
 
 On Mac OS X 10.6 and later, you can pass one of the explicit bit depths below to -[NSWindow setDepthLimit:].  NSWindowDepthTwentyfourBitRGB is the default.
 */
-enum {
+typedef NS_ENUM(int32_t, NSWindowDepth) {
     NSWindowDepthTwentyfourBitRGB = 0x208,
     NSWindowDepthSixtyfourBitRGB = 0x210,
     NSWindowDepthOnehundredtwentyeightBitRGB = 0x220
 } NS_ENUM_AVAILABLE_MAC(10_6);
 
-typedef int NSWindowDepth;
  
 /* Graphics functions
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2017-05-25 22:46:18.000000000 -0400

++ (instancetype)groupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier items:(NSArray<NSTouchBarItem *> *)items allowedCompressionOptions:(NSUserInterfaceCompressionOptions *)allowedCompressionOptions NS_AVAILABLE_MAC(10_13);
+
+/*
+    Creates a NSGroupTouchBarItem with the appropriate settings to match system style alerts in NSTouchBar.
+    Spacing between items is under control of the client, but in general NSTouchBarItemIdentifierFixedSpaceLarge is recommended anywhere additional spacing is required.
+    The groupUserInterfaceLayoutDirection will be set to [NSApp userInterfaceLayoutDirection].
+ */
++ (instancetype)alertStyleGroupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier NS_AVAILABLE_MAC(10_13);
+
 @property (strong) NSTouchBar *groupTouchBar;
 
@@ -36,6 +59,38 @@
 */
 @property (readwrite, copy, null_resettable) NSString *customizationLabel;
 
+/*
+    Get and set the user interface layout direction of the groupTouchBar, which defines the order in which the items should be laid out.
+    By default, this value is NSUserInterfaceLayoutDirectionLeftToRight.
+    To flip the layout direction of the group to the user’s preferred layout, this should be set to [NSApp userInterfaceLayoutDirection].
+ */
+@property NSUserInterfaceLayoutDirection groupUserInterfaceLayoutDirection NS_AVAILABLE_MAC(10_13);
+
+/*
+    When set, items in the associated groupTouchBar will be sized to have equal widths when possible.
+    Defaults to NO.
+ */
+@property BOOL prefersEqualWidths NS_AVAILABLE_MAC(10_13);
+
+/*
+    The preferred width for items in the group when prefersEqualWidths is YES. This is the width that items will be set to if they fit, and the item doesn't clip.
+    Optional; ignored if <0. Defaults to -1.
+ */
+@property CGFloat preferredItemWidth NS_AVAILABLE_MAC(10_13);
+
+/*
+    The currently active NSUserInterfaceCompressionOptions on the group.
+ */
+@property (readonly) NSUserInterfaceCompressionOptions *effectiveCompressionOptions NS_AVAILABLE_MAC(10_13);
+
+/*
+    The allowed compression options in the order they will be exercised.
+    Client defined options should be added to specify the order in which they will be exercised.
+    Options not included will be ignored.
+    Defaults to an array containing all standard AppKit options in the order AppKit defines.
+ */
+@property (copy) NSArray<NSUserInterfaceCompressionOptions *> *prioritizedCompressionOptions NS_AVAILABLE_MAC(10_13);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2016-11-28 23:51:05.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2017-05-25 22:46:18.000000000 -0400

@@ -141,12 +142,12 @@
 /* These return union of all the types registered with NSImageRep.
 */
-+ (NSArray<NSString *> *)imageTypes NS_AVAILABLE_MAC(10_5);
-+ (NSArray<NSString *> *)imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 
 + (BOOL)canInitWithPasteboard:(NSPasteboard *)pasteboard;
@@ -294,195 +291,198 @@

+/* If you have an NSTouchBarItem with a seekable media control, NSImageNameTouchBarPlayheadTemplate is suitable for use in displaying the playhead.
+ */
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarPlayheadTemplate NS_AVAILABLE_MAC(10_12_2);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2017-05-25 22:46:18.000000000 -0400

@@ -80,9 +83,9 @@
 */
 + (void)registerImageRepClass:(Class)imageRepClass;
 + (void)unregisterImageRepClass:(Class)imageRepClass;
-+ (NSArray<Class> *)registeredImageRepClasses;
+@property (class, readonly, copy) NSArray<Class> *registeredImageRepClasses;
 + (nullable Class)imageRepClassForFileType:(NSString *)type NS_DEPRECATED_MAC(10_0, 10_10, "Use +imageRepClassForType: instead");
 + (nullable Class)imageRepClassForType:(NSString *)type NS_AVAILABLE_MAC(10_5);
 + (nullable Class)imageRepClassForData:(NSData *)data;
 	
@@ -93,21 +96,21 @@
 /* Implemented by subclassers to indicate what data types they can deal with.
 */
 + (NSArray<NSString *> *)imageUnfilteredFileTypes NS_DEPRECATED_MAC(10_0, 10_10, "Use +imageUnfilteredTypes instead");
 
 /* These expand the unfiltered lists returned by imageUnfilteredFileTypes and imageUnfilteredPasteboardTypes.
 */
 + (NSArray<NSString *> *)imageFileTypes NS_DEPRECATED_MAC(10_0, 10_10, "Use +imageTypes instead");
 
 /* Implemented by subclassers to indicate what UTI-identified data types they can deal with.
 */
-+ (NSArray<NSString *> *)imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 
 /* This expands the unfiltered list returned by imageUnfilteredTypes.
 */
-+ (NSArray<NSString *> *)imageTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageTypes NS_AVAILABLE_MAC(10_5);
 
 
 /* Convenience method: Checks to see if any of the types on the pasteboard can be understood by a registered imagerep class after filtering or if the pasteboard contains a filename that can be understood by a registered imagerep class after filtering. If sent to a subclass, does this for just the types understood by the subclass.
@@ -133,7 +136,7 @@
  
  The CGImageRef returned is guaranteed to live as long as the current autorelease pool.  The caller should not release the CGImage.  This is the standard Cocoa convention, but people may not realize that it applies to CFTypes.
  */
-- (nullable CGImageRef)CGImageForProposedRect:(nullable NSRect *)proposedDestRect context:(nullable NSGraphicsContext *)context hints:(nullable NSDictionary<NSString *, id> *)hints NS_AVAILABLE_MAC(10_6) CF_RETURNS_NOT_RETAINED;
+- (nullable CGImageRef)CGImageForProposedRect:(nullable NSRect *)proposedDestRect context:(nullable NSGraphicsContext *)context hints:(nullable NSDictionary<NSImageHintKey, id> *)hints NS_AVAILABLE_MAC(10_6) CF_RETURNS_NOT_RETAINED;
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2017-05-25 22:46:18.000000000 -0400

@@ -42,16 +42,32 @@
 - (NSLayoutConstraint*)constraintEqualToAnchor:(NSLayoutAnchor<AnchorType>*)anchor constant:(CGFloat)c;
 - (NSLayoutConstraint*)constraintGreaterThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType>*)anchor constant:(CGFloat)c;
 - (NSLayoutConstraint*)constraintLessThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType>*)anchor constant:(CGFloat)c;
+
+
+// These properties are for debugging only:
+@property (readonly, copy) NSString *name NS_AVAILABLE(10_12, 10_0);
+@property (readonly, nullable, weak) id item NS_AVAILABLE(10_12, 10_0);
+@property (readonly) BOOL hasAmbiguousLayout NS_AVAILABLE(10_12, 10_0);
+@property (readonly) NSArray<NSLayoutConstraint *> *constraintsAffectingLayout NS_AVAILABLE(10_12, 10_0);
+
 @end
 
 
 // Axis-specific subclasses for location anchors: top/bottom, leading/trailing, baseline, etc.
 @class NSLayoutXAxisAnchor, NSLayoutYAxisAnchor;
+
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface NSLayoutXAxisAnchor : NSLayoutAnchor<NSLayoutXAxisAnchor*>
+
+// Creation of composite anchors:
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutXAxisAnchor *)otherAnchor NS_AVAILABLE(10_12, 10_0);
 @end
+
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface NSLayoutYAxisAnchor : NSLayoutAnchor<NSLayoutYAxisAnchor*>
+
+// Creation of composite anchors:
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutYAxisAnchor *)otherAnchor NS_AVAILABLE(10_12, 10_0);
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2017-05-25 22:46:19.000000000 -0400
    
@@ -383,7 +383,7 @@
 @interface NSWindow (NSConstraintBasedLayoutDebugging)
 /* This draws a visual representation of the given constraints in the receiver window.  It's a nice way to understand exactly what a collection of constraints specifies.  
  */
-- (void)visualizeConstraints:(NSArray<NSLayoutConstraint *> *)constraints NS_AVAILABLE_MAC(10_7);
+- (void)visualizeConstraints:(nullable NSArray<NSLayoutConstraint *> *)constraints NS_AVAILABLE_MAC(10_7);
 @end
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2017-05-25 22:46:18.000000000 -0400

@@ -418,7 +418,7 @@
 - (void)drawGlyphsForGlyphRange:(NSRange)glyphsToShow atPoint:(NSPoint)origin;
 
 // This is the glyph rendering primitive method.  Renders glyphs at positions into the graphicsContext.  The positions are in the user space coordinate system.  graphicsContext that passed in is already configured according to the text attributes arguments: font, textMatrix, and attributes.  The font argument represents the font applied to the graphics state.  The value can be different from the NSFontAttributeName value in the attributes argument because of various font substitutions that the system automatically executes.  The textMatrix is the affine transform mapping the text space coordinate system to the user space coordinate system.  The tx and ty components of textMatrix are ignored since Quartz overrides them with the glyph positions.
-- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const NSPoint *)positions count:(NSUInteger)glyphCount font:(NSFont *)font matrix:(NSAffineTransform *)textMatrix attributes:(NSDictionary<NSString *, id> *)attributes inContext:(NSGraphicsContext *)graphicsContext NS_AVAILABLE(10_7, 7_0);
+- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const NSPoint *)positions count:(NSUInteger)glyphCount font:(NSFont *)font matrix:(NSAffineTransform *)textMatrix attributes:(NSDictionary<NSAttributedStringKey, id> *)attributes inContext:(NSGraphicsContext *)graphicsContext NS_AVAILABLE(10_7, 7_0);
 
 // This is the primitive used by -drawBackgroundForGlyphRange:atPoint: for actually filling rects with a particular background color, whether due to a background color attribute, a selected or marked range highlight, a block decoration, or any other rect fill needed by that method.  As with -showCGGlyphs:..., the character range and color are merely for informational purposes; the color will already be set in the graphics state.  If for any reason you modify it, you must restore it before returning from this method.  You should never call this method, but you might override it.  The default implementation will simply fill the specified rect array.
 - (void)fillBackgroundRectArray:(const NSRect *)rectArray count:(NSUInteger)rectCount forCharacterRange:(NSRange)charRange color:(NSColor *)color NS_AVAILABLE(10_6, 7_0);
@@ -449,15 +449,15 @@
 
 /************************ Temporary attribute support ************************/
 // Temporary attributes provide a way to override attributes for drawing on a per-layout manager basis, without affecting the underlying stored text.  Clients may set any attributes they wish, but the only attributes that the layout manager will recognize for drawing are those that do not affect layout (color, underline, etc.).
-- (NSDictionary<NSString *, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange;
-- (void)setTemporaryAttributes:(NSDictionary<NSString *, id> *)attrs forCharacterRange:(NSRange)charRange;
-- (void)addTemporaryAttributes:(NSDictionary<NSString *, id> *)attrs forCharacterRange:(NSRange)charRange;
-- (void)removeTemporaryAttribute:(NSString *)attrName forCharacterRange:(NSRange)charRange;
-
-- (nullable id)temporaryAttribute:(NSString *)attrName atCharacterIndex:(NSUInteger)location effectiveRange:(nullable NSRangePointer)range NS_AVAILABLE_MAC(10_5);
-- (nullable id)temporaryAttribute:(NSString *)attrName atCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
-- (NSDictionary<NSString *, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
-- (void)addTemporaryAttribute:(NSString *)attrName value:(id)value forCharacterRange:(NSRange)charRange NS_AVAILABLE_MAC(10_5);
+- (NSDictionary<NSAttributedStringKey, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange;
+- (void)setTemporaryAttributes:(NSDictionary<NSAttributedStringKey, id> *)attrs forCharacterRange:(NSRange)charRange;
+- (void)addTemporaryAttributes:(NSDictionary<NSAttributedStringKey, id> *)attrs forCharacterRange:(NSRange)charRange;
+- (void)removeTemporaryAttribute:(NSAttributedStringKey)attrName forCharacterRange:(NSRange)charRange;
+
+- (nullable id)temporaryAttribute:(NSAttributedStringKey)attrName atCharacterIndex:(NSUInteger)location effectiveRange:(nullable NSRangePointer)range NS_AVAILABLE_MAC(10_5);
+- (nullable id)temporaryAttribute:(NSAttributedStringKey)attrName atCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
+- (NSDictionary<NSAttributedStringKey, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
+- (void)addTemporaryAttribute:(NSAttributedStringKey)attrName value:(id)value forCharacterRange:(NSRange)charRange NS_AVAILABLE_MAC(10_5);
 
 
 /******************************* Font metrics ******************************/
@@ -467,10 +467,6 @@
 - (CGFloat)defaultBaselineOffsetForFont:(NSFont *)theFont;
 @end
 
-@interface NSLayoutManager (NSGlyphGeneration) <NSGlyphStorage>
-@property(strong) NSGlyphGenerator *glyphGenerator;
-@end
-
 @interface NSLayoutManager (NSTextViewSupport)
 /***************************** Ruler support *****************************/
 // These return, respectively, an array of text ruler objects for the current selection, and the accessory view that the text system uses for its ruler.  If you have turned off automatic ruler updating through the use of setUsesRulers: so that you can do more complex things, but you still want to display the appropriate text ruler objects and/or accessory view, you can use these methods.
@@ -534,24 +530,24 @@
 - (void)layoutManager:(NSLayoutManager *)layoutManager textContainer:(NSTextContainer *)textContainer didChangeGeometryFromSize:(NSSize)oldSize NS_AVAILABLE(10_11, 7_0);
 
 // This is sent when the layout manager is drawing and needs to decide whether to use temporary attributes or not.  The delegate returns a dictionary of temporary attributes to be used, or nil to suppress the use of temporary attributes altogether.  The effectiveCharRange argument is both an in and out by-reference effective range for those attributes.  The default behavior if this method is not implemented is to use temporary attributes only when drawing to the screen, so an implementation to match that behavior would return attrs if toScreen is YES and nil otherwise, without changing effectiveCharRange.
-- (nullable NSDictionary<NSString *, id> *)layoutManager:(NSLayoutManager *)layoutManager shouldUseTemporaryAttributes:(NSDictionary<NSString *, id> *)attrs forDrawingToScreen:(BOOL)toScreen atCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange NS_AVAILABLE_MAC(10_5);
+- (nullable NSDictionary<NSAttributedStringKey, id> *)layoutManager:(NSLayoutManager *)layoutManager shouldUseTemporaryAttributes:(NSDictionary<NSAttributedStringKey, id> *)attrs forDrawingToScreen:(BOOL)toScreen atCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange NS_AVAILABLE_MAC(10_5);
 @end
 
 
 /************************ Deprecated ************************/
 enum {
-    NSGlyphAttributeSoft        = 0,
-    NSGlyphAttributeElastic     = 1,
-    NSGlyphAttributeBidiLevel   = 2,
-    NSGlyphAttributeInscribe    = 5
+    NSGlyphAttributeSoft NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 0,
+    NSGlyphAttributeElastic NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 1,
+    NSGlyphAttributeBidiLevel NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 2,
+    NSGlyphAttributeInscribe NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 5
 } NS_DEPRECATED_MAC(10_0, 10_11, "Use NSGlyphProperty instead");
 
 typedef NS_ENUM(NSUInteger, NSGlyphInscription) {
-    NSGlyphInscribeBase         = 0,
-    NSGlyphInscribeBelow        = 1,
-    NSGlyphInscribeAbove        = 2,
-    NSGlyphInscribeOverstrike   = 3,
-    NSGlyphInscribeOverBelow    = 4
+    NSGlyphInscribeBase NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 0,
+    NSGlyphInscribeBelow NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 1,
+    NSGlyphInscribeAbove NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 2,
+    NSGlyphInscribeOverstrike NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 3,
+    NSGlyphInscribeOverBelow NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 4
 } NS_DEPRECATED_MAC(10_0, 10_11, "Use NSGlyphProperty instead");
 
 @interface NSLayoutManager (NSLayoutManagerDeprecated)
@@ -589,4 +585,9 @@
 
 @end
 
+// NSGlyph-based API is now deprecated. Use -layoutManager:shouldGenerateGlyphs:properties:characterIndexes:forGlyphRange: instead
+@interface NSLayoutManager (NSGlyphGeneration) <NSGlyphStorage>
+@property (strong) NSGlyphGenerator *glyphGenerator;
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h	2017-05-25 22:46:18.000000000 -0400

+typedef NS_ENUM(NSInteger, NSLevelIndicatorPlaceholderVisibility) {
+    /* Placeholders are always displayed for standalone indicators. For level indicators inside a table view, placeholders draw only in the selected row and while the control is being edited. */
+    NSLevelIndicatorPlaceholderVisibilityAutomatic = 0,
+    
+    /* Always display placeholders */
+    NSLevelIndicatorPlaceholderVisibilityAlways = 1,
+    
+    /* Only display placeholders while the control is being edited */
+    NSLevelIndicatorPlaceholderVisibilityWhileEditing = 2
+};
 
+#pragma mark Custom Colors
+
+/*! Sets the fill color used by Continuous and Discrete Capacity indicators when drawing the "normal" state, and by the Rating indicator when drawing stars. The default value is a system-defined color which may vary between level indicator styles and OS releases. */
+@property (copy, null_resettable) NSColor *fillColor NS_AVAILABLE_MAC(10_13);
+
+/*! Sets the fill color used by Continuous and Discrete Capacity indicators when drawing values above the "warning" threshold. The default value is a system-defined color which may vary between level indicator styles and OS releases. */
+@property (copy, null_resettable) NSColor *warningFillColor NS_AVAILABLE_MAC(10_13);
+
+/*! Sets the fill color used by Continuous and Discrete Capacity indicators when drawing values above the "critical" threshold. The default value is a system-defined color which may vary between level indicator styles and OS releases. */
+@property (copy, null_resettable) NSColor *criticalFillColor NS_AVAILABLE_MAC(10_13);
+
+#pragma mark Capacity Indicator Options
 
+@property BOOL drawsTieredCapacityLevels NS_AVAILABLE_MAC(10_13);
+
+#pragma mark Rating Indicator Options
+
+/*! For a Rating-style indicator, sets the conditions under which Rating placeholders are displayed. This property currently has no effect for other indicator styles. The default value is \c NSLevelIndicatorPlaceholderVisibilityAutomatic. */
+@property NSLevelIndicatorPlaceholderVisibility placeholderVisibility NS_AVAILABLE_MAC(10_13);
+
+/*! If non-nil, sets the image used by the Rating indicator style in place of the default star image. The default value is nil. */
+@property (strong, nullable) NSImage *ratingImage NS_AVAILABLE_MAC(10_13);
+
+/*! If non-nil, sets the image used by the Rating indicator style in place of the default faded placeholder image. The default value is nil.
+ 
+ If the custom placeholder is a template image, its fill opacity can be adjusted by modifying the opacity of the template image.
+ 
+ If both a ratingImage and ratingPlaceholderImage are set, each rating position is sized such that either image will fit without scaling (i.e. sized to the maximum width and height of both images). */
+@property (strong, nullable) NSImage *ratingPlaceholderImage NS_AVAILABLE_MAC(10_13);
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,25 +1,24 @@
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NS_ENUM(NSUInteger, NSLevelIndicatorStyle) {
-    NSRelevancyLevelIndicatorStyle,
-    NSContinuousCapacityLevelIndicatorStyle,
-    NSDiscreteCapacityLevelIndicatorStyle,
-    NSRatingLevelIndicatorStyle
+    NSLevelIndicatorStyleRelevancy,
+    NSLevelIndicatorStyleContinuousCapacity,
+    NSLevelIndicatorStyleDiscreteCapacity,
+    NSLevelIndicatorStyleRating
 };
 
@@ -62,9 +63,13 @@
 - (NSRect)rectOfTickMarkAtIndex:(NSInteger)index;
 - (double)tickMarkValueAtIndex:(NSInteger)index;
 
-- (void)setImage:(nullable NSImage*)image;
-
 @end
 
+/* Legacy style names. These constants will be deprecated in a future release. */
+static const NSLevelIndicatorStyle NSRelevancyLevelIndicatorStyle = NSLevelIndicatorStyleRelevancy;
+static const NSLevelIndicatorStyle NSContinuousCapacityLevelIndicatorStyle = NSLevelIndicatorStyleContinuousCapacity;
+static const NSLevelIndicatorStyle NSDiscreteCapacityLevelIndicatorStyle = NSLevelIndicatorStyleDiscreteCapacity;
+static const NSLevelIndicatorStyle NSRatingLevelIndicatorStyle = NSLevelIndicatorStyleRating;
+
 NS_ASSUME_NONNULL_END

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2017-05-25 22:46:18.000000000 -0400

@@ -122,7 +122,7 @@
 /* Returns the first item in the menu that matches the given property, or -1 if no item in the menu matches. */
 - (NSInteger)indexOfItemWithTitle:(NSString *)title;
 - (NSInteger)indexOfItemWithTag:(NSInteger)tag;
-- (NSInteger)indexOfItemWithRepresentedObject:(id)object;
+- (NSInteger)indexOfItemWithRepresentedObject:(nullable id)object;
 - (NSInteger)indexOfItemWithSubmenu:(nullable NSMenu *)submenu;
 - (NSInteger)indexOfItemWithTarget:(nullable id)target andAction:(nullable SEL)actionSelector;
 
@@ -203,7 +203,7 @@
 - (NSInteger)numberOfItemsInMenu:(NSMenu*)menu;
 - (BOOL)menu:(NSMenu*)menu updateItem:(NSMenuItem*)item atIndex:(NSInteger)index shouldCancel:(BOOL)shouldCancel;
     // implement either the first one or the next two to populate the menu
-- (BOOL)menuHasKeyEquivalent:(NSMenu*)menu forEvent:(NSEvent*)event target:(__nullable id* __nullable)target action:(__nullable SEL* __nullable)action;
+- (BOOL)menuHasKeyEquivalent:(NSMenu*)menu forEvent:(NSEvent*)event target:(__nullable id* __nonnull)target action:(__nullable SEL* __nonnull)action;
     // bypasses populating the menu for checking for key equivalents. set target and action on return
 
 /* indicates that the menu is being opened (displayed) or closed (hidden).  Do not modify the structure of the menu or the menu items from within these callbacks. */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2017-05-25 22:46:18.000000000 -0400

@@ -99,11 +98,12 @@
 
 @property (readonly, copy) NSString *userKeyEquivalent;
 
+@property BOOL allowsKeyEquivalentWhenHidden NS_AVAILABLE_MAC(10_13);
 
 @property (nullable, strong) NSImage *image;
 
 @property (null_resettable, strong) NSImage *onStateImage; // checkmark by default
 @property (nullable, strong) NSImage *offStateImage; // none by default
 @property (null_resettable, strong) NSImage *mixedStateImage; // horizontal line by default?
@@ -159,6 +159,7 @@
 - (void)setMnemonicLocation:(NSUInteger)location NS_DEPRECATED_MAC(10_0, 10_6);
 - (NSUInteger)mnemonicLocation NS_DEPRECATED_MAC(10_0, 10_6);
 - (null_unspecified NSString *)mnemonic NS_DEPRECATED_MAC(10_0, 10_6);
+- (void)setTitleWithMnemonic:(NSString *)stringWithAmpersand NS_DEPRECATED_WITH_REPLACEMENT_MAC("setTitle:", 10_0, 10_13);
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2017-05-25 22:46:18.000000000 -0400

@@ -57,7 +59,7 @@
 // objects should be strong (retain) to demonstrate ownership and prevent deallocation.
 // Alternatively, one may hold a strong reference to the top level objects array.
 //
-- (BOOL)instantiateWithOwner:(nullable id)owner topLevelObjects:(NSArray * __nonnull * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
+- (BOOL)instantiateWithOwner:(nullable id)owner topLevelObjects:(NSArray * __nullable * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2017-05-25 22:46:18.000000000 -0400

@@ -14,7 +15,7 @@
 
 @interface NSBundle(NSNibLoading)
 
-- (BOOL)loadNibNamed:(NSString *)nibName owner:(nullable id)owner topLevelObjects:(NSArray * __nonnull * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
+- (BOOL)loadNibNamed:(NSNibName)nibName owner:(nullable id)owner topLevelObjects:(NSArray * __nullable * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
     /* Load a nib from this bundle with the specified file name and owner. Upon success, the method returns YES and the optional out-parameter topLevelObjects is populated with the top level objects of the nib. The objects adhere to the standard Cocoa memory management rules and are autoreleased. IBOutlet properties to top level objects should be strong (retain) to demonstrate ownership and prevent deallocation. Alternatively, one may hold a strong reference to the top level objects array. */
 
 @end

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2017-05-25 22:46:18.000000000 -0400

-- (NSArray<NSString *> *)outlineView:(NSOutlineView *)outlineView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedItems:(NSArray *)items;
+- (NSArray<NSString *> *)outlineView:(NSOutlineView *)outlineView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedItems:(NSArray *)items NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2017-05-25 22:46:18.000000000 -0400
 
@@ -82,40 +83,40 @@
 
-+ (NSParagraphStyle *)defaultParagraphStyle; // This class method returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
+@property (class, readonly, copy) NSParagraphStyle *defaultParagraphStyle; // This class property returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2017-05-25 22:46:18.000000000 -0400

@@ -70,11 +83,11 @@

+- (NSPasteboardWritingOptions)writingOptionsForType:(NSPasteboardType)type pasteboard:(NSPasteboard *)pasteboard;
 
 
@@ -318,32 +319,38 @@

+APPKIT_EXTERN NSPasteboardName NSGeneralPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameGeneral", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSFontPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFont", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSRulerPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameRuler", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSFindPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFind", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSDragPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameDrag", 10.0, 10.13);
+

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2017-05-25 22:46:19.000000000 -0400

-- (BOOL)setData:(nullable NSData *)data forType:(NSString *)type;
-- (BOOL)setString:(nullable NSString *)string forType:(NSString *)type;
-- (BOOL)setPropertyList:(nullable id)propertyList forType:(NSString *)type;
+- (BOOL)setData:(NSData *)data forType:(NSPasteboardType)type;
+- (BOOL)setString:(NSString *)string forType:(NSPasteboardType)type;
+- (BOOL)setPropertyList:(id)propertyList forType:(NSPasteboardType)type;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2017-05-25 22:46:19.000000000 -0400

-@property (nullable, copy) NSImage *image;
+@property (nullable, strong) NSImage *image;
 
 @property (nullable, copy) NSURL *URL;


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2017-05-25 22:46:18.000000000 -0400

@ -86,22 +96,21 @@
 
 /* Set or get the "shared" instance of NSPrintInfo. The shared print info object is the one that is used automatically by -[NSPageLayout runModal] and +[NSPrintOperation printOperationWithView:].
 */
-+ (void)setSharedPrintInfo:(NSPrintInfo *)printInfo;
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2017-05-25 22:46:18.000000000 -0400

 @interface NSPrinter: NSObject<NSCopying, NSCoding> {
     @private
     NSString *_printerName;
@@ -39,11 +43,11 @@
 
 /* Return an array of strings that contain the human-readable names of all available printers.
 */
-+ (NSArray<NSString *> *)printerNames;
+@property (class, readonly, copy) NSArray<NSString *> *printerNames;
 
 /* Return an array of strings that contain the human-readable descriptions of the makes and models of all available printers. The array may contain fewer entries than the array that would be returned by an invocation of +printerNames.
 */
-+ (NSArray<NSString *> *)printerTypes;
+@property (class, readonly, copy) NSArray<NSPrinterTypeName> *printerTypes;
 
 /* Given a human-readable printer name of the sort that appears in a Print panel's "Printer:" popup menu, return an instance of NSPrinter if the named printer is available, nil otherwise.
 */

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2017-05-25 22:46:18.000000000 -0400

@@ -11,59 +11,26 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-struct __NSProgressIndicatorThreadInfo;
-typedef struct __NSProgressIndicatorThreadInfo _NSProgressIndicatorThreadInfo;
-
-//================================================================================
-//	NSprogressIndicator can support any size (for both determinate and indeterminate).
-//	But to get the best result the height of a progress indicator should be as follow:
-//
-//           	    with bezel    without bezel
-//	small		10		8	
-//	regular		14		12	
-//	large		18		16
-//	Aqua		12		12
-
-typedef NS_ENUM(NSUInteger, NSProgressIndicatorThickness) {
-    NSProgressIndicatorPreferredThickness 	= 14,
-    NSProgressIndicatorPreferredSmallThickness 	= 10,
-    NSProgressIndicatorPreferredLargeThickness	= 18,
-    NSProgressIndicatorPreferredAquaThickness	= 12
-};
-
 typedef NS_ENUM(NSUInteger, NSProgressIndicatorStyle) {
-    NSProgressIndicatorBarStyle = 0,
-    NSProgressIndicatorSpinningStyle = 1
+    NSProgressIndicatorStyleBar = 0,
+    NSProgressIndicatorStyleSpinning = 1
 };
 
+#pragma mark Deprecated declarations
+
+/* These constants do not accurately represent the geometry of NSProgressIndicator.  Use `controlSize` and `sizeToFit` instead.  These declarations will be formally marked deprecated in a future release.
+ */
+typedef NS_ENUM(NSUInteger, NSProgressIndicatorThickness) {
+    NSProgressIndicatorPreferredThickness      = 14,
+    NSProgressIndicatorPreferredSmallThickness = 10,
+    NSProgressIndicatorPreferredLargeThickness = 18,
+    NSProgressIndicatorPreferredAquaThickness  = 12
+};
+
+/* These declarations will be formally marked deprecated in a future release.
+ */
+static const NSProgressIndicatorStyle NSProgressIndicatorBarStyle = NSProgressIndicatorStyleBar;
+static const NSProgressIndicatorStyle NSProgressIndicatorSpinningStyle = NSProgressIndicatorStyleSpinning;
+
 @interface NSProgressIndicator (NSProgressIndicatorDeprecated)
 - (NSTimeInterval)animationDelay NS_DEPRECATED_MAC(10_0, 10_6);
 - (void)setAnimationDelay:(NSTimeInterval)delay NS_DEPRECATED_MAC(10_0, 10_6);

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2017-03-03 20:14:11.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2017-05-25 22:46:18.000000000 -0400

@@ -12,15 +12,20 @@
 
 @class NSScrollView, NSRulerMarker;
 
 typedef NS_ENUM(NSUInteger, NSRulerOrientation) {
     NSHorizontalRuler,
     NSVerticalRuler
 };
 
+typedef NSString * NSRulerViewUnitName NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitInches NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitCentimeters NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitPoints NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitPicas NS_AVAILABLE_MAC(10_13);

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2017-05-25 22:46:18.000000000 -0400

@@ -17,8 +17,8 @@
 /* Return codes from the open/save panel.
 */
 enum {
-    NSFileHandlingPanelCancelButton	= NSModalResponseCancel,
-    NSFileHandlingPanelOKButton	= NSModalResponseOK,
+    NSFileHandlingPanelCancelButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSModalResponseCancel", 10_0, 10_13) = NSModalResponseCancel,
+    NSFileHandlingPanelOKButton	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSModalResponseOK", 10_0, 10_13) = NSModalResponseOK,

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2017-05-25 22:46:18.000000000 -0400
@@ -27,18 +27,18 @@
     id _auxiliaryStorage;
 }
 
-+ (nullable NSArray<NSScreen *> *)screens;		/* All screens; first one is "zero" screen */
+@property (class, readonly, copy) NSArray<NSScreen *> *screens;	/* All screens; first one is "zero" screen */

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2016-11-28 23:51:07.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2017-05-25 22:46:18.000000000 -0400
@@ -27,12 +28,27 @@
     NSSegmentStyleSmallSquare = 6,
     NSSegmentStyleSeparated NS_ENUM_AVAILABLE_MAC(10_10) = 8,
     
     NSSegmentStyleTexturedRounded NS_ENUM_AVAILABLE_MAC(10_5) = 2,
     NSSegmentStyleCapsule NS_ENUM_AVAILABLE_MAC(10_5) = 5
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
-@interface NSSegmentedControl : NSControl {
+typedef NS_ENUM(NSInteger, NSSegmentDistribution) {
+    /// Dynamically sized segments will be sized to fit their contents, any remaining space will be left blank. Default value.
+    NSSegmentDistributionFit = 0,
+    
+    /// Dynamically sized segments will be sized to fill the available space, with extra space being distributed equally among them
+    NSSegmentDistributionFill,
+    
+    /// Dynamically sized segments will be sized to fill the available space, and kept the same size as each other
+    NSSegmentDistributionFillEqually,
+    
+    /// Dynamically sized segments will be sized to fill the available space, and kept proportional to their fitting size
+    NSSegmentDistributionFillProportionally,
+    
+} NS_ENUM_AVAILABLE_MAC(10_13);
+
+@interface NSSegmentedControl : NSControl <NSUserInterfaceCompression> {
   @private
     NSInteger _reserved1;
     NSInteger _reserved2;

@@ -69,6 +83,15 @@
 - (void)setEnabled:(BOOL)enabled forSegment:(NSInteger)segment;
 - (BOOL)isEnabledForSegment:(NSInteger)segment;
 
+- (void)setToolTip:(nullable NSString *)toolTip forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+- (nullable NSString *)toolTipForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
+- (void)setTag:(NSInteger)tag forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+- (NSInteger)tagForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
+- (void)setShowsMenuIndicator:(BOOL)showsMenuIndicator forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+- (BOOL)showsMenuIndicatorForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
 @property NSSegmentStyle segmentStyle NS_AVAILABLE_MAC(10_5);
 
 @property (getter=isSpringLoaded) BOOL springLoaded NS_AVAILABLE_MAC(10_10_3); // sends action on deep-press or extended hover while dragging. Defaults to NO.
@@ -81,6 +104,13 @@
 
 @property (nullable, copy) NSColor *selectedSegmentBezelColor NS_AVAILABLE_MAC(10_12_2); // The color of the selected segment's bevel, in appearances that support it
 
+@property (readonly) NSInteger indexOfSelectedItem NS_AVAILABLE_MAC(10_4); // same as selectedSegment, but useful for connecting a segmented control to -[NSTabView takeSelectedTabViewItemFromSender:]
+
+- (void)setAlignment:(NSTextAlignment)alignment forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13); // Controls the content alignment of the specified segment. Defaults to NSTextAlignmentNatural and results in the standard centered cluster of content
+- (NSTextAlignment)alignmentForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
+@property NSSegmentDistribution segmentDistribution NS_AVAILABLE_MAC(10_13); // Defaults to NSSegmentDistributionFill
+
 @end
 
 @interface NSSegmentedControl (NSSegmentedControlConvenience)

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2017-05-25 22:46:18.000000000 -0400

@@ -213,8 +213,6 @@
 - (void)breakLineAtIndex:(NSUInteger)location;
 - (NSUInteger)glyphIndexToBreakLineByHyphenatingWordAtIndex:(NSUInteger)charIndex;
 - (NSUInteger)glyphIndexToBreakLineByWordWrappingAtIndex:(NSUInteger)charIndex;
-- (void)layoutTab;
-- (NSLayoutStatus)layoutControlGlyphForLineFragment:(NSRect)lineFrag;
 
 - (void)fullJustifyLineAtGlyphIndex:(NSUInteger)glyphIndexForLineBreak;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2017-05-25 22:46:18.000000000 -0400

@@ -42,12 +45,12 @@
 */
 - (nullable instancetype)initWithData:(NSData *)data;
 
 // Pasteboard support
 + (BOOL)canInitWithPasteboard:(NSPasteboard *)pasteboard;
-+ (NSArray<NSString *> *)soundUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *soundUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 - (nullable instancetype)initWithPasteboard:(NSPasteboard *)pasteboard;
 - (void)writeToPasteboard:(NSPasteboard *)pasteboard;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2017-05-25 22:46:18.000000000 -0400
@@ -26,7 +26,7 @@
  * NSViewController's methods \c -addChildViewController:, \c -insertViewController:atIndex:, and \c -removeChildViewControllerAtIndex: can all be used as convience methods to add children; default SplitViewItems will be appropriately created or destroyed.
  */
 NS_CLASS_AVAILABLE_MAC(10_10)
-@interface NSSplitViewController : NSViewController <NSSplitViewDelegate> {
+@interface NSSplitViewController : NSViewController <NSSplitViewDelegate, NSUserInterfaceValidations> {
 @private
     NSSplitView *_splitView;
     id _splitViewControllerPrivateData;
@@ -76,6 +76,9 @@
  */
 @property CGFloat minimumThicknessForInlineSidebars NS_AVAILABLE_MAC(10_11);
 
+/// Validates items with an action of `toggleSidebar:` to reflect the status of the sidebar item contained within the receiver.
+- (BOOL)validateUserInterfaceItem:(id<NSValidatedUserInterfaceItem>)item NS_AVAILABLE_MAC(10_11);
+
 /* Overridden methods from NSViewController. These require a call to super if overriden by a subclass */
 - (void)viewDidLoad NS_REQUIRES_SUPER;

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h	2017-05-25 22:46:18.000000000 -0400

@@ -18,14 +21,17 @@
     };
 }
 
+/* The main UI storyboard for the application, specified by the "NSMainStoryboardFile" key in its Info.plist */
+@property (class, readonly, strong, nullable) NSStoryboard *mainStoryboard NS_AVAILABLE_MAC(10_13);
+

 @interface NSAttributedString(NSStringDrawing)

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h	2017-05-25 22:46:19.000000000 -0400

@@ -609,6 +611,11 @@
  */
 @property NSUserInterfaceLayoutDirection userInterfaceLayoutDirection; // NS_AVAILABLE_MAC(10_12);
 
+/* View Based TableViews: When set to YES, the table will utilize autolayout for the row heights. Set the rowHeight property to provide an estimated row height for views that are not yet loaded. This is not required, but it is recommended in order to provide a proper estimate for the scroll bars. The delegate method -tableView:heightOfRow: can still be used to provide a more specific estimated row height. Note that a rowView's height is set to the rowHeight plus intercellSpacing.height, so an estimated rowHeight should have the intercellSpacing.height subtracted from it. The default value is NO. This value is encoded.
+ */
+@property BOOL usesAutomaticRowHeights NS_AVAILABLE_MAC(10_13);
+
+
 @end
 
 #pragma mark -

@@ -813,7 +820,7 @@
 
 /* Dragging Destination Support - NSTableView data source objects can support file promised drags by adding NSFilesPromisePboardType to the pasteboard in tableView:writeRowsWithIndexes:toPasteboard:.  NSTableView implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this data source method.  This method should returns an array of filenames for the created files (filenames only, not full paths).  The URL represents the drop location.  For more information on file promise dragging, see documentation on the NSDraggingSource protocol and -namesOfPromisedFilesDroppedAtDestination:.
 */
-- (NSArray<NSString *> *)tableView:(NSTableView *)tableView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedRowsWithIndexes:(NSIndexSet *)indexSet;
+- (NSArray<NSString *> *)tableView:(NSTableView *)tableView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedRowsWithIndexes:(NSIndexSet *)indexSet NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
@@ -50,18 +50,17 @@
 
 /* Movement codes for movement between fields; these codes are the integer values of the NSTextMovement key in NSTextDidEndEditing notifications, and are used when completions change in the NSTextView method insertCompletion:forPartialWordRange:movement:isFinal:.  Note that the value 0 is used for movements that do not fall under any of the other values, hence NSOtherTextMovement is a more appropriate name than the previous NSIllegalTextMovement.
 */
-enum {
-    NSIllegalTextMovement		= 0,
-    NSReturnTextMovement		= 0x10,
-    NSTabTextMovement			= 0x11,
-    NSBacktabTextMovement		= 0x12,
-    NSLeftTextMovement			= 0x13,
-    NSRightTextMovement			= 0x14,
-    NSUpTextMovement			= 0x15,
-    NSDownTextMovement			= 0x16,
-    NSCancelTextMovement		= 0x17,
-    NSOtherTextMovement			= 0
-};
+typedef NS_ENUM(NSInteger, NSTextMovement) {
+    NSTextMovementReturn        = 0x10,
+    NSTextMovementTab           = 0x11,
+    NSTextMovementBacktab       = 0x12,
+    NSTextMovementLeft          = 0x13,
+    NSTextMovementRight         = 0x14,
+    NSTextMovementUp            = 0x15,
+    NSTextMovementDown          = 0x16,
+    NSTextMovementCancel        = 0x17,
+    NSTextMovementOther         = 0
+} NS_ENUM_AVAILABLE_MAC(10_13);
 
 @interface NSText : NSView <NSChangeSpelling, NSIgnoreMisspelledWords> {
     /*All instance variables are private*/
@@ -71,7 +70,7 @@
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-@property (nullable, copy) NSString *string;
+@property (copy) NSString *string;
 
 - (void)replaceCharactersInRange:(NSRange)range withString:(NSString *)string;
 - (void)replaceCharactersInRange:(NSRange)range withRTF:(NSData *)rtfData;
@@ -150,21 +149,37 @@
 
 /* Notifications */
 APPKIT_EXTERN NSNotificationName NSTextDidBeginEditingNotification;
-APPKIT_EXTERN NSNotificationName NSTextDidEndEditingNotification;    // userInfo key:  @"NSTextMovement"
+APPKIT_EXTERN NSNotificationName NSTextDidEndEditingNotification;    // userInfo key:  NSTextMovementUserInfoKey
 APPKIT_EXTERN NSNotificationName NSTextDidChangeNotification;
 
+// The user info dictionary key for NSTextDidEndEditingNotification
+APPKIT_EXTERN NSString * const NSTextMovementUserInfoKey NS_AVAILABLE_MAC(10_13);
 
 /* Deprecated */
+// The following enum items are deprecated. Use NSTextMovement instead
+enum {
+    NSIllegalTextMovement = 0,
+    NSReturnTextMovement = 0x10,
+    NSTabTextMovement = 0x11,
+    NSBacktabTextMovement = 0x12,
+    NSLeftTextMovement = 0x13,
+    NSRightTextMovement = 0x14,
+    NSUpTextMovement = 0x15,
+    NSDownTextMovement = 0x16,
+    NSCancelTextMovement = 0x17,
+    NSOtherTextMovement = 0
+};
+

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h	2017-05-25 22:46:19.000000000 -0400

 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSTextListMarkerFormat NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerBox NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerCheck NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerCircle NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerDiamond NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerDisc NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerHyphen NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerSquare NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseHexadecimal NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseHexadecimal NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerOctal NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseAlpha NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseAlpha NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseLatin NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseLatin NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseRoman NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseRoman NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerDecimal NS_AVAILABLE_MAC(10_13);

@@ -253,7 +255,7 @@
 + (void)registerForServices;
 
 // This method is part of the services protocol and is implemented in such a way that if you extend the type support correctly you should not need to override it.  You should never need to call it either.
-- (nullable id)validRequestorForSendType:(NSString *)sendType returnType:(NSString *)returnType;
+- (nullable id)validRequestorForSendType:(nullable NSPasteboardType)sendType returnType:(nullable NSPasteboardType)returnType;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h	2017-05-25 22:46:19.000000000 -0400
@@ -34,7 +34,7 @@
 // editing string = display string = represented object
 - (nullable NSString *)tokenField:(NSTokenField *)tokenField displayStringForRepresentedObject:(id)representedObject;
 - (nullable NSString *)tokenField:(NSTokenField *)tokenField editingStringForRepresentedObject:(id)representedObject;
-- (id)tokenField:(NSTokenField *)tokenField representedObjectForEditingString: (NSString *)editingString;
+- (nullable id)tokenField:(NSTokenField *)tokenField representedObjectForEditingString:(NSString *)editingString;
 
 // We put the string on the pasteboard before calling this delegate method.
 // By default, we write the NSStringPboardType as well as an array of NSStrings.

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h	2017-05-25 22:46:19.000000000 -0400

@@ -90,7 +90,7 @@
 // editing string = display string = represented object
 - (nullable NSString *)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell displayStringForRepresentedObject:(id)representedObject;
 - (nullable NSString *)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell editingStringForRepresentedObject:(id)representedObject;
-- (id)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell representedObjectForEditingString: (NSString *)editingString;
+- (nullable id)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell representedObjectForEditingString: (NSString *)editingString;
 
 // We put the string on the pasteboard before calling this delegate method. 
 // By default, we write the NSStringPboardType as well as an array of NSStrings.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h	2017-05-25 22:46:19.000000000 -0400
@@ -87,14 +90,17 @@
 }
 
 /* The identifier is used to form the toolbar's autosave name.  Also, toolbars with the same identifier are implicitly synchronized so that they maintain the same state. */
+/* Calls through to -initWithIdentifier: with an empty string identifier.  Customizable toolbars should use -initWithIdentifier: with a unique identifier instead. */
+- (instancetype)init NS_AVAILABLE_MAC(10_13);
 
-@property (nullable, strong) NSView *fullScreenAccessoryView NS_AVAILABLE_MAC(10_7);
+@property (nullable, strong) NSView *fullScreenAccessoryView NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
 
@@ -211,8 +217,8 @@
  
  By default, the min height is 0 and the max height gets set to the height of the accessory view's frame when it is set.
  */
-@property CGFloat fullScreenAccessoryViewMinHeight NS_AVAILABLE_MAC(10_7);
-@property CGFloat fullScreenAccessoryViewMaxHeight NS_AVAILABLE_MAC(10_7);
+@property CGFloat fullScreenAccessoryViewMinHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
+@property CGFloat fullScreenAccessoryViewMaxHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
 
 
 @end

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h	2017-05-25 22:46:19.000000000 -0400
@@ -45,8 +45,7 @@
 
 - (void)rearrangeObjects; // triggers rearranging the content objects for the user interface, including sorting (and filtering if provided by subclasses); subclasses can invoke this method if any parameter that affects the arranged objects changes
 
-// proxy for the root tree node responds to -childNodes and -descendantNodeAtIndexPath:(NSIndexPath *)indexPath
-@property (readonly, strong) id arrangedObjects; 
+@property (readonly, strong) NSTreeNode *arrangedObjects; // proxy for the root tree node
 @property (nullable, copy) NSString *childrenKeyPath; // key used to find the children of a model object.
 @property (nullable, copy) NSString *countKeyPath; // optional for performance
 @property (nullable, copy) NSString *leafKeyPath; // optional. inserting/adding children disabled for leaf nodes

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h	2017-05-25 22:46:19.000000000 -0400
@@ -14,15 +14,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
 @interface NSTypesetter : NSObject {
 #if __LP64__
     void *_reserved;
@@ -95,13 +86,9 @@
 /* Extra line fragment handling */
 /* This method returns the attributes used to layout the extra line fragment. The default implementation tries to use -[NSTextView typingAttributes] if possible; otherwise, uses attributes for the last character.
 */
-@property (nullable, readonly, copy) NSDictionary<NSString *, id> *attributesForExtraLineFragment;
+@property (readonly, copy) NSDictionary<NSAttributedStringKey, id> *attributesForExtraLineFragment;
 
 /* Control/format character handling */
-/* This method returns the action associated with a control character.
-*/
-- (NSTypesetterControlCharacterAction)actionForControlCharacterAtIndex:(NSUInteger)charIndex;
-
 /* Cocoa Text System specific interface methods */
 /* Friend class accessors */
 @property (nullable, readonly, assign) NSLayoutManager *layoutManager;
@@ -164,9 +150,6 @@
 
 // Layout storage
 - (void)setLineFragmentRect:(NSRect)fragmentRect forGlyphRange:(NSRange)glyphRange usedRect:(NSRect)usedRect baselineOffset:(CGFloat)baselineOffset;
 - (void)setNotShownAttribute:(BOOL)flag forGlyphRange:(NSRange)glyphRange;
 - (void)setDrawsOutsideLineFragment:(BOOL)flag forGlyphRange:(NSRange)glyphRange;
 - (void)setLocation:(NSPoint)location withAdvancements:(null_unspecified const CGFloat *)advancements forStartOfGlyphRange:(NSRange)glyphRange;
@@ -174,6 +157,25 @@
 - (void)setBidiLevels:(null_unspecified const uint8_t *)levels forGlyphRange:(NSRange)glyphRange;
 @end
 
+@interface NSTypesetter (NSTypesetter_Deprecated)
+- (NSTypesetterControlCharacterAction)actionForControlCharacterAtIndex:(NSUInteger)charIndex; // Deprecated. Use -layoutManager:shouldUseAction:forControlCharacterAtIndex: instead
+- (NSUInteger)getGlyphsInRange:(NSRange)glyphsRange glyphs:(null_unspecified NSGlyph *)glyphBuffer characterIndexes:(null_unspecified NSUInteger *)charIndexBuffer glyphInscriptions:(null_unspecified NSGlyphInscription *)inscribeBuffer elasticBits:(null_unspecified BOOL *)elasticBuffer bidiLevels:(null_unspecified unsigned char *)bidiLevelBuffer NS_DEPRECATED_MAC(10_3, 10_13);
+
+- (void)substituteGlyphsInRange:(NSRange)glyphRange withGlyphs:(null_unspecified NSGlyph *)glyphs  NS_DEPRECATED_MAC(10_3, 10_13);
+- (void)insertGlyph:(NSGlyph)glyph atGlyphIndex:(NSUInteger)glyphIndex characterIndex:(NSUInteger)characterIndex NS_DEPRECATED_MAC(10_3, 10_13);
+- (void)deleteGlyphsInRange:(NSRange)glyphRange NS_DEPRECATED_MAC(10_3, 10_13);
+@end
+
 NS_ASSUME_NONNULL_END
 
 #if !__LP64__ && MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_4

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	2017-05-25 22:46:18.000000000 -0400
@@ -0,0 +1,120 @@
+/*
+ NSUserInterfaceCompression.h
+ Application Kit
+ Copyright (c) 2015-2016, Apple Inc.
+ All rights reserved.
+ */
+
+#import <Foundation/NSObjCRuntime.h>
+#import <Foundation/NSGeometry.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface NSUserInterfaceCompressionOptions : NSObject <NSCopying, NSCoding> {
+    NSSet *_identifiers;
+}
+
+/*
+ Returns an option with an empty set of identifiers. This represents the absence of any options.
+ */
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+/*
+ -initWithCoder: is a designated initializer
+ */
+- (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+/*
+ Returns a singleton option with the given identifier.
+*/
+- (instancetype)initWithIdentifier:(NSString *)identifier NS_DESIGNATED_INITIALIZER;
+
+/*
+ Returns a singleton option which is the union of the given set of options.
+ */
+- (instancetype)initWithCompressionOptions:(NSSet<NSUserInterfaceCompressionOptions *> *)options NS_DESIGNATED_INITIALIZER;
+
+/*
+ Returns YES if the all the given options are present in the receiver's options.
+ */
+- (BOOL)containsOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Returns YES if at least one of the given options are present in the receiver's options.
+ */
+- (BOOL)intersectsOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Returns YES if the option is equivalent to the empty set option.
+ */
+@property (readonly, getter=isEmpty) BOOL empty;
+
+/*
+ Returns a new NSCompressibleUserInterfaceOptions object which is the union of the caller and the provided options.
+ */
+- (NSUserInterfaceCompressionOptions *)optionsByAddingOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Returns a new NSCompressibleUserInterfaceOptions object with the given options removed from the receiver's set of options.
+ */
+- (NSUserInterfaceCompressionOptions *)optionsByRemovingOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Option specifying views should hide their images if applicable.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *hideImagesOption;
+
+/*
+ Option specifying views should hide their text if applicable.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *hideTextOption;
+
+/*
+ Option specifying views should reduce their internal metrics when possible to reduce padding around contents. The system will handle this for system controls when available.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *reduceMetricsOption;
+
+/*
+ Option specifying views will no longer maintain equal widths. This is handled by the system and no action is required by the views.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *breakEqualWidthsOption;
+
+/*
+ Option which is the composite of all standard options provided by AppKit.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *standardOptions;
+
+@end
+
+/*
+ NSButton, NSSegmentedControl, NSSliderTouchBarItem currently conform to this protocol
+ */
+@protocol NSUserInterfaceCompression
+@required
+/*
+ Called when the view should apply the provided compression options, if applicable.
+ Options handled by the system are not included.
+ Subclasses that do not recognize a provided option should provide that option in a call to super.
+ In case of conflict where one or more options are mutually exclusive, they should be satisfied in the order given.
+ Options that are not supported by the client can be left unhandled.
+ */
+- (void)compressWithPrioritizedCompressionOptions:(NSArray<NSUserInterfaceCompressionOptions *> *)prioritizedOptions;
+
+/*
+ Returns the minimum size alignment rect a view can achieve by applying the provided compression options.
+ Options handled by the system are not included.
+ Subclasses that do not recognize a provided option should provide that option in a call to super.
+ In case of conflict where one or more options are mutually exclusive, they should be satisfied in the order given.
+ */
+- (NSSize)minimumSizeWithPrioritizedCompressionOptions:(NSArray<NSUserInterfaceCompressionOptions *> *)prioritizedOptions;
+
+/*
+ Returns the NSCompressibleUserInterfaceOptions currently applied to the view.
+ Only options that have been applied and are actively being respected are included.
+ */
+@property (readonly, copy) NSUserInterfaceCompressionOptions *activeCompressionOptions;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2016-11-28 23:51:08.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2017-05-25 22:46:19.000000000 -0400

@@ -258,8 +235,8 @@
 - (void)lockFocus;
 - (void)unlockFocus;
 - (BOOL)lockFocusIfCanDraw;
-- (BOOL)lockFocusIfCanDrawInContext:(NSGraphicsContext *)context;
-+ (nullable NSView *)focusView;
+- (BOOL)lockFocusIfCanDrawInContext:(NSGraphicsContext *)context NS_DEPRECATED_MAC(10_4, 10_13, "Use -[NSView displayRectIgnoringOpacity:inContext:] to draw a view subtree into a graphics context.");
+@property (class, readonly, nullable, strong) NSView *focusView;
 @property (readonly) NSRect visibleRect;

 @@ -525,25 +501,33 @@
 */
 - (NSDraggingSession *)beginDraggingSessionWithItems:(NSArray<NSDraggingItem *> *)items event:(NSEvent *)event source:(id<NSDraggingSource>)source NS_AVAILABLE_MAC(10_7);
 
-@property (readonly, copy) NSArray<NSString *> *registeredDraggedTypes;
-- (void)registerForDraggedTypes:(NSArray<NSString *> *)newTypes;
+@property (readonly, copy) NSArray<NSPasteboardType> *registeredDraggedTypes;
+- (void)registerForDraggedTypes:(NSArray<NSPasteboardType> *)newTypes;
 - (void)unregisterDraggedTypes;
-
-- (BOOL)dragFile:(NSString *)filename fromRect:(NSRect)rect slideBack:(BOOL)flag event:(NSEvent *)event;
-- (BOOL)dragPromisedFilesOfTypes:(NSArray<NSString *> *)typeArray fromRect:(NSRect)rect source:(id)sourceObject slideBack:(BOOL)flag event:(NSEvent *)event;
 
@@ -600,6 +578,9 @@
  */
 - (void)dragImage:(NSImage *)image at:(NSPoint)viewLocation offset:(NSSize)initialOffset event:(NSEvent *)event pasteboard:(NSPasteboard *)pboard source:(id)sourceObj slideBack:(BOOL)slideFlag NS_DEPRECATED_MAC(10_0, 10_7, "Use -beginDraggingSessionWithItems:event:source: instead");
 
+- (BOOL)dragFile:(NSString *)filename fromRect:(NSRect)rect slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: instead");
+- (BOOL)dragPromisedFilesOfTypes:(NSArray<NSString *> *)typeArray fromRect:(NSRect)rect source:(id)sourceObject slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: with an NSFilePromiseProvider instead");
+
 /* These methods are deprecated on 10.7 and later. */
 - (NSPoint)convertPointToBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);
 - (NSPoint)convertPointFromBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);

@@ -632,7 +613,7 @@
 /* Sent when the frame changes for a view. This is only sent if postsFrameChangedNotifications is set to YES.
  */
 APPKIT_EXTERN NSNotificationName NSViewFrameDidChangeNotification;
-APPKIT_EXTERN NSNotificationName NSViewFocusDidChangeNotification;
+APPKIT_EXTERN NSNotificationName NSViewFocusDidChangeNotification NS_DEPRECATED_MAC(10_0, 10_4);
 
 /* This notification is sent whenever the views bounds change and the frame does not.  That is, it is sent whenever the view's bounds are translated, scaled or rotated, but NOT when the bounds change as a result of, for example, setFrameSize:.
  */

@@ -126,7 +124,7 @@
 
 
 /* Options used in +windowNumbersWithOptions:.  If no options are specified, the returned list contains window numbers for visible windows on the active space belonging to the calling application. */
-enum {
+typedef NS_OPTIONS(NSUInteger, NSWindowNumberListOptions) {
     NSWindowNumberListAllApplications = 1 << 0,
     NSWindowNumberListAllSpaces = 1 << 4
 } NS_ENUM_AVAILABLE_MAC(10_6);

 + (NSRect)frameRectForContentRect:(NSRect)cRect styleMask:(NSWindowStyleMask)style;
 + (NSRect)contentRectForFrameRect:(NSRect)fRect styleMask:(NSWindowStyleMask)style;
 + (CGFloat)minFrameWidthWithTitle:(NSString *)title styleMask:(NSWindowStyleMask)style;
-+ (NSWindowDepth)defaultDepthLimit;
+@property (class, readonly) NSWindowDepth defaultDepthLimit;
 
 - (NSRect)frameRectForContentRect:(NSRect)contentRect;
 - (NSRect)contentRectForFrameRect:(NSRect)frameRect;
 
-- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)bufferingType defer:(BOOL)flag NS_DESIGNATED_INITIALIZER;
-- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)bufferingType defer:(BOOL)flag screen:(nullable NSScreen *)screen;
+- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)backingStoreType defer:(BOOL)flag NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)backingStoreType defer:(BOOL)flag screen:(nullable NSScreen *)screen;
 - (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE; // Use initWithContentRect:. This method will throw an exception for coders that support allowsKeyedCoding, and is only available for compatability with non keyed coding.
 
 @property (copy) NSString *title;

@@ -387,9 +384,9 @@
 
-@property (readonly) NSInteger resizeFlags;
+@property (readonly) NSEventModifierFlags resizeFlags;
 - (void)keyDown:(NSEvent *)event;
 - (void)close;
 @property (getter=isReleasedWhenClosed) BOOL releasedWhenClosed;
@@ -517,6 +514,9 @@
 
 @property BOOL displaysWhenScreenProfileChanges;
 
+/*
+ In recent macOS versions this method does not do anything and should not be called. 
+ */
 - (void)disableScreenUpdatesUntilFlush;
 
 /* This API controls whether the receiver is permitted onscreen before the user has logged in.  This property is off by default.  Alert panels and windows presented by input managers are examples of windows which should have this property set.
@@ -535,24 +535,19 @@
 /* Returns YES if this window is associated with the active space.  For visible windows, this API indicates whether the window is currently visible on the active space.  For offscreen windows, it indicates whether ordering the window onscreen would make it bring it onto the active space */
 @property (getter=isOnActiveSpace, readonly) BOOL onActiveSpace NS_AVAILABLE_MAC(10_6);
 
  */
 - (void)toggleFullScreen:(nullable id)sender NS_AVAILABLE_MAC(10_7);
 
 @property (readonly, copy) NSString *stringWithSavedFrame;
 - (void)setFrameFromString:(NSString *)string;
 // Set force=YES to use setFrameUsingName on a non-resizable window
-- (void)cacheImageInRect:(NSRect)rect;
-- (void)restoreCachedImage;
-- (void)discardCachedImage;
 
 /* NOTE: minSize/contentMinSize and maxSize/contentMaxSize are ignored when using autolayout.
  */
@@ -694,15 +689,26 @@
 - (IBAction)moveTabToNewWindow:(nullable id)sender NS_AVAILABLE_MAC(10_12);
 - (IBAction)mergeAllWindows:(nullable id)sender NS_AVAILABLE_MAC(10_12);
 - (IBAction)toggleTabBar:(nullable id)sender NS_AVAILABLE_MAC(10_12);
+/* Toggle the Tab Picker / Tab Overview UI which is invoked via "Show All Tabs". Performs the toggle in an animated fashion. Use tabOverviewVisible to find out if it is visible or not at a given time.
+ */
+- (IBAction)toggleTabOverview:(nullable id)sender NS_AVAILABLE_MAC(10_13);
 
  */
 @property (readonly, copy, nullable) NSArray<NSWindow *> *tabbedWindows NS_AVAILABLE_MAC(10_12);
 
 - (void)addTabbedWindow:(NSWindow *)window ordered:(NSWindowOrderingMode)ordered NS_AVAILABLE_MAC(10_12);
 
+/* Access the properties for this window when it is a tabbed window environment. See the NSWindowTab header and comments for more information.
+ */
+@property (strong, readonly) NSWindowTab *tab NS_AVAILABLE_MAC(10_13);
+
+/* Represents a tab group of windows. This tabGroup is lazily created on demand.
+ */
+@property (readonly, weak) NSWindowTabGroup *tabGroup NS_AVAILABLE_MAC(10_13);
+
 #pragma mark - Other
 
 /* Retrieve the layout direction of the window titlebar: this includes the standard window buttons (close/minimize/maximize buttons) and the title for this window. In general, this will return "right to left" (RTL) if the primary system language is RTL. The layout direction may be RTL even in applications that do not have a RTL language localization. This value should be utilized if an application uses titlebarAppearsTransparent and places controls underneath the titlebar.
@@ -749,7 +753,7 @@
 @interface NSWindow(NSDrag)
 - (void)dragImage:(NSImage *)image at:(NSPoint)baseLocation offset:(NSSize)initialOffset event:(NSEvent *)event pasteboard:(NSPasteboard *)pboard source:(id)sourceObj slideBack:(BOOL)slideFlag;
 
-- (void)registerForDraggedTypes:(NSArray<NSString *> *)newTypes;
+- (void)registerForDraggedTypes:(NSArray<NSPasteboardType> *)newTypes;
 - (void)unregisterDraggedTypes;
 @end
 
@@ -819,12 +823,10 @@
+- (void)cacheImageInRect:(NSRect)rect NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
+- (void)restoreCachedImage NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
+- (void)discardCachedImage NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
+
 + (void)menuChanged:(NSMenu *)menu NS_DEPRECATED_MAC(10_0, 10_11, "This method does not do anything and should not be called.");
 
 /* gState is unused and should not be called.
@@ -930,38 +936,33 @@
 - (NSPoint)convertBaseToScreen:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectToScreen: instead");
 - (NSPoint)convertScreenToBase:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectFromScreen: instead");
 
-/* -setCanBeVisibleOnAllSpaces: controls whether a window can be visible on all spaces (YES) or is associated with one space at a time (NO).  The default setting is NO.
- */
--(BOOL)canBeVisibleOnAllSpaces NS_DEPRECATED_MAC(10_5, 10_5);
--(void)setCanBeVisibleOnAllSpaces:(BOOL)flag NS_DEPRECATED_MAC(10_5, 10_5);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2017-05-25 22:46:18.000000000 -0400

-@property(nullable, copy) NSString *windowFrameAutosaveName;
+@property(copy) NSWindowFrameAutosaveName windowFrameAutosaveName;
 
 /* If this is set to YES then new windows loaded from nibs (only windows from nibs) will be cascaded based on the original frame of the window from the nib.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h	2017-05-25 22:46:19.000000000 -0400

@@ -69,10 +69,15 @@
 
+/* A variant of encodeRestorableStateWithCoder:. This method is also called on the main thread, and the receiver may use the provided thread-safe NSCoder to encode restorable state synchronously. In addition, the receiver may enqueue asynchronous work that will encode additional restorable state using the provided serial background NSOperationQueue, if that state is safe to be accessed and encoded in such a fashion. Encoding will be considered finished once the enqueued operations are finished. If you override this method, you should call through to super. You should not otherwise invoke this method.
+ */
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue NS_AVAILABLE_MAC(10_13);
+
+
 /* Method called to restore state.  The receiver is passed an NSCoder that supports keyed decoding (but not encoding).  The receiver should decode any previously stored state.  If you override this method, you should call through to super.  You should not otherwise invoke this method.
 */
 - (void)restoreStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
@@ -85,7 +90,7 @@
 
 /* Returns a set of key paths, representing paths of properties that should be persistent.  The frameworks will observe these key paths via KVO and automatically persist their values as part of the persistent state, and restore them on relaunch.  The values of the key paths should implement keyed archiving.  The base implementation returns an empty array.
 */
-+ (NSArray<NSString *> *)restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
 
 @end
 
@@ -113,13 +118,14 @@
 
 If your document has variable or optional windows, you may override this to create the requested window, and then call the completion handler with it.  This allows you to use the default document reopening behavior, but intervene at the point of creating the windows.  The parameters are the same as in the class method +restoreWindowWithIdentifier:state:completionHandler:. 
 */
 
 /* NSDocument implements the NSRestorableState methods, even though it itself is not an NSResponder. */
 - (void)encodeRestorableStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue NS_AVAILABLE_MAC(10_13);
 - (void)restoreStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
 - (void)invalidateRestorableState NS_AVAILABLE_MAC(10_7);
-+ (NSArray<NSString *> *)restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h	2017-05-25 22:46:19.000000000 -0400
@@ -0,0 +1,49 @@
+/*
+    NSWindowTab.h
+    Application Kit
+    Copyright (c) 2016-2017, Apple Inc.
+    All rights reserved.
+*/
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class NSWindow, NSView, NSTabBarItem, NSImage;
+
+/* This class encapsulates all the state and properties for a window when it exists in a tabbed window environment. See [NSWindow allowsAutomaticWindowTabbing] and [NSWindow tabbingIdentifier]. These properties can be set at anytime, but will only take effect when the window is shown in a tab.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface NSWindowTab : NSObject {
+@private
+    NSString *_title;
+    NSAttributedString *_attributedTitle;
+    NSString *_toolTip;
+    NSImage *_image;
+    NSView *_accessoryView;
+    NSTabBarItem *_tabBarItem;
+    __weak NSWindow *_window;
+    
+#if !__OBJC2__
+    void *_extraReserved[2] __unused;
+#endif
+}
+
+/* The tab title for this window when in a tab. By default it follows the window.title. You can override this by explicitly setting it to something custom. Setting it to nil will make it follow the window.title again. */
+@property (copy, null_resettable) NSString *title;
+
+/* The attributed string tab title for this window when in a tab. This value is only used when non-nil; otherwise the title is used. The attributedTitle will use the provided attributes that are explicitly given. Attributes not given, such as the font type, color and size, will default to the correct values for the window tab. */
+@property (copy, nullable) NSAttributedString *attributedTitle;
+
+/* The tool tip for this window when in a tab. By default, it is self.title but can be set to something custom. Setting it back to nil will make it follow self.title again.
+ */
+@property (copy, null_resettable) NSString *toolTip;
+
+/* Get and set the accessory view for this window when it is in a tabbed window. translatesAutoresizingMaskIntoConstraints will automatically be set to NO on the view. Constraints can be created and activated to specify the view's width and height values. A constraint will automatically be added to y-center the view, and to right align the view.
+ */
+@property (strong, nullable) NSView *accessoryView;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h	2017-05-25 22:46:18.000000000 -0400
@@ -0,0 +1,51 @@
+/*
+    NSWindowTabGroup.h
+    Application Kit
+    Copyright (c) 2017, Apple Inc.
+    All rights reserved.
+*/
+
+#import <Foundation/Foundation.h>
+#import <AppKit/NSWindow.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* NSWindowTabGroup represents a group of windows that are shown together in one tab group. See NSWindow's tabGroup property.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface NSWindowTabGroup : NSObject {
+@private
+    NSWindowTabbingIdentifier _identifier;
+}
+
+/* The identifier for this group; all windows in the group will have the same identifier.
+ */
+@property (readonly, copy) NSWindowTabbingIdentifier identifier;
+
+/* Returns the entire group (stack) of windows that are all visually shown together in one virtual tabbed window and associated with this particular window tab group. Operations can then be done on each window, as necessary. For instance, iterating over each window in the group and calling performClose: will close the entire stack. The order of items in the array is the same order as the tabs visually shown (leading to trailing). This property is KVO compliant
+ */
+@property (readonly, copy) NSArray<NSWindow *> *windows;
+
+/* Determines if the Tab Picker / Tab Overview UI is visible, and can be set to make it explicitly visible or hidden. KVO compliant and can be observed so that UI can be updated or disabled when the tab overview is visible.
+ */
+@property (getter=isOverviewVisible) BOOL overviewVisible;
+
+/* Returns YES when the tab bar is visible.
+ */
+@property (readonly, getter=isTabBarVisible) BOOL tabBarVisible;
+
+/* Returns the current window that is selected. This is KVO compliant. Assignments can only work for a window in the tab group, otherwise an exception will be thrown.
+ */
+@property (weak) NSWindow *selectedWindow;
+
+/* Allows adding a new window to this tab group. Adding a window will first remove it from its existing tab window group.
+ A window can implicitly be removed by ordering it out, or it can be explicitly be removed by calling removeWindow.
+ */
+- (void)addWindow:(NSWindow *)window;
+- (void)insertWindow:(NSWindow *)window atIndex:(NSInteger)index;
+- (void)removeWindow:(NSWindow *)window;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
```
