#AppKit.framework
## Chris

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-06-28 06:31:46.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2018-07-11 04:26:32.000000000 +0200
@@ -5498,6 +5498,12 @@
   - Selector: "validateMenuItem:"
     MethodKind: Instance
     SwiftName: validateMenuItem(_:)
+  - Selector: "validateToolbarItem:"
+    MethodKind: Class
+    SwiftName: validateToolbarItem(_:)
+  - Selector: "validateToolbarItem:"
+    MethodKind: Instance
+    SwiftName: validateToolbarItem(_:)
   - Selector: "valueClassForBinding:"
     MethodKind: Class
     SwiftName: valueClassForBinding(_:)
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-06-28 06:40:11.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2018-07-11 04:41:48.000000000 +0200
@@ -7,6 +7,7 @@
 */
 
 #import <Foundation/NSAttributedString.h>
+#import <Foundation/NSItemProvider.h>
 #import <AppKit/NSFontManager.h>
 #import <AppKit/NSText.h>
 #import <AppKit/NSPasteboard.h>
@@ -185,9 +186,9 @@
 
 typedef NSString * NSAttributedStringDocumentReadingOptionKey NS_TYPED_EXTENSIBLE_ENUM;
 
-APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSDocumentTypeDocumentOption;  // @"DocumentType", NSString indicating a document type to be forced when loading the document, specified as one of the NSDocumentTypeDocumentAttribute constants listed above
-APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSDefaultAttributesDocumentOption;  // @"DefaultAttributes", for plain text only; NSDictionary containing attributes to be applied to plain files
-APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSCharacterEncodingDocumentOption;  // @"CharacterEncoding", for plain text and HTML; NSNumber containing integer specifying NSStringEncoding to be used to interpret the file
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey  NSDocumentTypeDocumentOption;  // @"DocumentType", NSString indicating a document type to be forced when loading the document, specified as one of the NSDocumentTypeDocumentAttribute constants listed above
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey  NSDefaultAttributesDocumentOption;  // @"DefaultAttributes", for plain text only; NSDictionary containing attributes to be applied to plain files
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey  NSCharacterEncodingDocumentOption;  // @"CharacterEncoding", for plain text and HTML; NSNumber containing integer specifying NSStringEncoding to be used to interpret the file
 
 APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSTextEncodingNameDocumentOption;  // @"TextEncodingName", for HTML only; NSString containing a name, IANA or otherwise, specifying an encoding to be used to interpret the file; mutually exclusive with NSCharacterEncodingDocumentOption
 APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSBaseURLDocumentOption;  // @"BaseURL", for HTML only; NSURL containing a URL to be treated as the base URL for the document
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2018-06-28 06:40:12.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2018-07-11 04:41:49.000000000 +0200
@@ -179,7 +179,7 @@
 
 /* An accessibility description can be set on an image.  This description will be used automatically by interface elements that display images.  Like all accessibility descriptions, the string should be a short localized string that does not include the name of the interface element.  For instance, "delete" rather than "delete button". 
 */
-@property (nullable, copy) NSString *accessibilityDescription	NS_AVAILABLE_MAC(10_6);
+@property (nullable, copy) NSString *accessibilityDescription NS_AVAILABLE_MAC(10_6);
 
 /* Make an NSImage referencing a CGImage.  The client should not assume anything about the image, other than that drawing it is equivalent to drawing the CGImage.
  
@@ -276,12 +276,11 @@
 
 @end
 
-#pragma mark -
-#pragma mark Standard Images
+#pragma mark - Standard images
 
 /* Standard images.  
  
- Most images are named by a specific function or situation where they are intended to be used.  In some cases, the artwork may be more generic than the name.  For example, the image for NSImageNameInvalidDataFreestandingTemplate is an arrow in 10.5.  Please do not use an image outside of the function for which it is intended - the artwork can change between releases.  The invalid data image could change to a yellow exclamation-point-in-triangle  icon.  If there is no image available for the situation you're interested in, please file a bug and use your own custom art in the meantime.
+ Most images are named by a specific function or situation where they are intended to be used.  In some cases, the artwork may be more generic than the name.  For example, the image for NSImageNameInvalidDataFreestandingTemplate is an arrow in 10.5.  Please do not use an image outside of the function for which it is intended - the artwork can change between releases.  The invalid data image could change to a yellow exclamation-point-in-triangle icon.  If there is no image available for the situation you're interested in, please file a bug report, and use your own custom art in the meantime.
  
  The size of an image is also not guaranteed to be the same (or maintain the same aspect ratio) between releases, so you should explcitly size the image appropriately for your use.
 
@@ -289,18 +288,48 @@
  
  Some images also contain the word "Freestanding".  This indicates that an image is appropriate for use as a borderless button - it doesn't need any extra bezel artwork behind it.  For example, Safari uses NSImageNameStopProgressTemplate as the stop button in a button on its toolbar, while it uses NSImageNameStopProgressFreestandingTemplate in the downloads window where it appears inline with a progress indicator.
   
- The string value of each symbol is the same as the constant name without the "ImageName" part.  For example, NSImageNameBonjour is @"NSBonjour".  This is documented so that images can be used by name in Interface Builder.
+ The string value of each symbol is typically the same as the constant name without the "ImageName" part.  For example, NSImageNameBonjour is @"NSBonjour".  This is documented so that images can be used by name in Interface Builder.
  */
-APPKIT_EXTERN NSImageName const NSImageNameQuickLookTemplate NS_AVAILABLE_MAC(10_5);
+
+APPKIT_EXTERN NSImageName const NSImageNameAddTemplate NS_AVAILABLE_MAC(10_5);
 APPKIT_EXTERN NSImageName const NSImageNameBluetoothTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameBonjour NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameBookmarksTemplate NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameCaution NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameComputer NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameEnterFullScreenTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameExitFullScreenTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFolder NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameFolderBurnable NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFolderSmart NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFollowLinkFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameHomeTemplate NS_AVAILABLE_MAC(10_6);
 APPKIT_EXTERN NSImageName const NSImageNameIChatTheaterTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameLockLockedTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameLockUnlockedTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameNetwork NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNamePathTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameQuickLookTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRefreshFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRefreshTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRemoveTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRevealFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameShareTemplate NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSImageName const NSImageNameSlideshowTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameStatusAvailable NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStatusNone NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStatusPartiallyAvailable NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStatusUnavailable NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStopProgressFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameStopProgressTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameTrashEmpty NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameTrashFull NS_AVAILABLE_MAC(10_6);
 
-/*  This image is appropriate on an 'action' button.  An action button is a popup that has the same contents as the contextual menu for a related control.
+/* This image is appropriate on an 'action' button.  An action button is a popup that has the same contents as the contextual menu for a related control.
  */
 APPKIT_EXTERN NSImageName const NSImageNameActionTemplate NS_AVAILABLE_MAC(10_5); 
 
-/*  This image can be used as a badge for a 'smart' item.  In 10.5, this and the 'action' image are both gears.  Please avoid using a gear for other situations, and if you do, use custom art.
+/* This image can be used as a badge for a 'smart' item.  In 10.5, this and the 'action' image are both gears.  Please avoid using a gear for other situations, and if you do, use custom art.
  */
 APPKIT_EXTERN NSImageName const NSImageNameSmartBadgeTemplate NS_AVAILABLE_MAC(10_5);
 
@@ -311,13 +340,9 @@
 APPKIT_EXTERN NSImageName const NSImageNameColumnViewTemplate NS_AVAILABLE_MAC(10_5);
 APPKIT_EXTERN NSImageName const NSImageNameFlowViewTemplate NS_AVAILABLE_MAC(10_5);
 
-APPKIT_EXTERN NSImageName const NSImageNamePathTemplate NS_AVAILABLE_MAC(10_5);
-
 /* Place this image to the right of invalid data.  For example, use it if the user tries to commit a form when it's missing a required name field.
  */
 APPKIT_EXTERN NSImageName const NSImageNameInvalidDataFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameLockLockedTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameLockUnlockedTemplate NS_AVAILABLE_MAC(10_5);
 
 /* Use these images for "go forward" or "go back" functions, as seen in Safari's toolbar.  These images will automatically mirror when the user interface layout direction is right to left.
  */
@@ -334,24 +359,6 @@
 APPKIT_EXTERN NSImageName const NSImageNameRightFacingTriangleTemplate NS_AVAILABLE_MAC(10_5);
 APPKIT_EXTERN NSImageName const NSImageNameLeftFacingTriangleTemplate NS_AVAILABLE_MAC(10_5);
 
-APPKIT_EXTERN NSImageName const NSImageNameAddTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameRemoveTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameRevealFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameFollowLinkFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameEnterFullScreenTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameExitFullScreenTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameStopProgressTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameStopProgressFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameRefreshTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameRefreshFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-
-APPKIT_EXTERN NSImageName const NSImageNameBonjour NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameComputer NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameFolderBurnable NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameFolderSmart NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSImageName const NSImageNameFolder NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameNetwork NS_AVAILABLE_MAC(10_5);
-
 /* NSImageNameDotMac will continue to work for the forseeable future, and will return the same image as NSImageNameMobileMe.
  */
 APPKIT_EXTERN NSImageName const NSImageNameDotMac NS_DEPRECATED_MAC(10_5, 10_7);
@@ -389,18 +396,9 @@
  */
 APPKIT_EXTERN NSImageName const NSImageNameApplicationIcon NS_AVAILABLE_MAC(10_6);
 
-APPKIT_EXTERN NSImageName const NSImageNameTrashEmpty NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameTrashFull NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameHomeTemplate NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameBookmarksTemplate NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameCaution NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameStatusAvailable NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameStatusPartiallyAvailable NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameStatusUnavailable NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameStatusNone NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSImageName const NSImageNameShareTemplate NS_AVAILABLE_MAC(10_8);
+#pragma mark - NSTouchBar images
 
-/* These images are appropriate for use only in NSTouchBarItems.
+/* These images are appropriate for use only in NSTouchBar.
  */
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarAddDetailTemplate NS_AVAILABLE_MAC(10_12_2);
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarAddTemplate NS_AVAILABLE_MAC(10_12_2);
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2018-06-28 06:40:12.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2018-07-11 04:41:49.000000000 +0200
@@ -15,10 +15,9 @@
     /* All instance variables are private */
     struct __IVFlags {
         unsigned int _hasImageSubview:1;
-        unsigned int _usesCachedImage:1;
         unsigned int _usesSubview:1;
         unsigned int _hasCachedUsesSubview:1;
-        unsigned int _unused:22;
+        unsigned int _unused:23;
         unsigned int _rejectsMultiFileDrops:1;
         unsigned int _compatibleScalingAndAlignment:1;
         unsigned int _reserved:1;
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2018-06-28 06:40:12.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2018-07-11 04:41:49.000000000 +0200
@@ -1,7 +1,7 @@
 /*
         NSLayoutManager.h
         Application Kit
-        Copyright (c) 1994-2017, Apple Inc.
+        Copyright (c) 1994-2018, Apple Inc.
         All rights reserved.
 */
 
@@ -231,6 +231,9 @@
 // Even if non-contiguous layout is allowed, it may not always be used, and there may not always be layout holes.  This method returns YES if there might currently be non-contiguous portions of the text laid out.
 @property (readonly) BOOL hasNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
 
+// When YES, enables internal security analysis for malicious inputs and activates defensive behaviors. By enabling this functionality, it's possible certain text such as a very long paragraph might result in unexpected layout. NO by default.
+@property BOOL limitsLayoutForSuspiciousContents API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 // These methods allow you to set/query whether the NSLayoutManager will lay out text in the background, i.e. on the main thread when it is idle.  The default is YES, but this should be set to NO whenever the layout manager is being accessed from other threads.
 @property BOOL backgroundLayoutEnabled;
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-06-28 06:40:13.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-07-11 04:41:49.000000000 +0200
@@ -11,95 +11,105 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+#ifndef GL_SILENCE_DEPRECATION
+#define NS_OPENGL_DEPRECATED(minVers, maxVers, ...) NS_DEPRECATED_MAC(minVers, maxVers, __VA_ARGS__)
+#define NS_OPENGL_ENUM_DEPRECATED(minVers, maxVers, ...) NS_ENUM_DEPRECATED_MAC(minVers, maxVers, __VA_ARGS__)
+#define NS_OPENGL_CLASS_DEPRECATED(minVers, maxVers, ...) NS_CLASS_DEPRECATED_MAC(minVers, maxVers, __VA_ARGS__)
+#else
+#define NS_OPENGL_DEPRECATED(minVers, maxVers, ...) NS_AVAILABLE_MAC(minVers)
+#define NS_OPENGL_ENUM_DEPRECATED(minVers, maxVers, ...) NS_ENUM_AVAILABLE_MAC(minVers)
+#define NS_OPENGL_CLASS_DEPRECATED(minVers, maxVers, ...) NS_CLASS_AVAILABLE_MAC(minVers)
+#endif
+
 @class NSData, NSView, NSScreen;
 
 /* Option names for NSOpenGLSetOption() and NSOpenGLGetOption() */
 typedef NS_ENUM(uint32_t, NSOpenGLGlobalOption) {
-	NSOpenGLGOFormatCacheSize  = 501,	/* Set the size of the pixel format cache        */
-	NSOpenGLGOClearFormatCache = 502,	/* Reset the pixel format cache if true          */
-	NSOpenGLGORetainRenderers  = 503,	/* Whether to retain loaded renderers in memory  */
-	NSOpenGLGOUseBuildCache    = 506,	/* Enable the function compilation block cache.  Off by default.  Must be enabled at startup. */
-
-	NSOpenGLGOResetLibrary NS_ENUM_DEPRECATED_MAC(10_0, 10_4) = 504
-};
+    NSOpenGLGOFormatCacheSize  NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 501,	/* Set the size of the pixel format cache        */
+    NSOpenGLGOClearFormatCache NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 502,	/* Reset the pixel format cache if true          */
+    NSOpenGLGORetainRenderers  NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 503,	/* Whether to retain loaded renderers in memory  */
+    NSOpenGLGOUseBuildCache    NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 506,	/* Enable the function compilation block cache.  Off by default.  Must be enabled at startup. */
+    
+    NSOpenGLGOResetLibrary     NS_ENUM_DEPRECATED_MAC(10_0, 10_4) = 504
+} NS_OPENGL_DEPRECATED(10_0, 10_14);
 
 
 /*
-** Library global options.
-*/
-extern void NSOpenGLSetOption(NSOpenGLGlobalOption pname, GLint param);
-extern void NSOpenGLGetOption(NSOpenGLGlobalOption pname, GLint * param);
+ ** Library global options.
+ */
+APPKIT_EXTERN void NSOpenGLSetOption(NSOpenGLGlobalOption pname, GLint param)   NS_OPENGL_DEPRECATED(10_0, 10_14);
+APPKIT_EXTERN void NSOpenGLGetOption(NSOpenGLGlobalOption pname, GLint * param) NS_OPENGL_DEPRECATED(10_0, 10_14);
 
 /*
-** Library version.
-*/
-extern void NSOpenGLGetVersion(GLint * __nullable major, GLint * __nullable minor);
+ ** Library version.
+ */
+APPKIT_EXTERN void NSOpenGLGetVersion(GLint * __nullable major, GLint * __nullable minor) NS_OPENGL_DEPRECATED(10_0, 10_14);
 
 
 /*********************
-** NSOpenGLPixelFormat
-*********************/
+ ** NSOpenGLPixelFormat
+ *********************/
 
 /*
-** Attribute names for [NSOpenGLPixelFormat initWithAttributes]
-** and [NSOpenGLPixelFormat getValues:forAttribute:forVirtualScreen].
-*/
+ ** Attribute names for [NSOpenGLPixelFormat initWithAttributes]
+ ** and [NSOpenGLPixelFormat getValues:forAttribute:forVirtualScreen].
+ */
 enum {
-	NSOpenGLPFAAllRenderers       =   1,	/* choose from all available renderers          */
-	NSOpenGLPFATripleBuffer       =   3,	/* choose a triple buffered pixel format        */
-	NSOpenGLPFADoubleBuffer       =   5,	/* choose a double buffered pixel format        */
-	NSOpenGLPFAAuxBuffers         =   7,	/* number of aux buffers                        */
-	NSOpenGLPFAColorSize          =   8,	/* number of color buffer bits                  */
-	NSOpenGLPFAAlphaSize          =  11,	/* number of alpha component bits               */
-	NSOpenGLPFADepthSize          =  12,	/* number of depth buffer bits                  */
-	NSOpenGLPFAStencilSize        =  13,	/* number of stencil buffer bits                */
-	NSOpenGLPFAAccumSize          =  14,	/* number of accum buffer bits                  */
-	NSOpenGLPFAMinimumPolicy      =  51,	/* never choose smaller buffers than requested  */
-	NSOpenGLPFAMaximumPolicy      =  52,	/* choose largest buffers of type requested     */
-	NSOpenGLPFASampleBuffers      =  55,	/* number of multi sample buffers               */
-	NSOpenGLPFASamples            =  56,	/* number of samples per multi sample buffer    */
-	NSOpenGLPFAAuxDepthStencil    =  57,	/* each aux buffer has its own depth stencil    */
-	NSOpenGLPFAColorFloat         =  58,	/* color buffers store floating point pixels    */
-	NSOpenGLPFAMultisample        =  59,    /* choose multisampling                         */
-	NSOpenGLPFASupersample        =  60,    /* choose supersampling                         */
-	NSOpenGLPFASampleAlpha        =  61,    /* request alpha filtering                      */
-	NSOpenGLPFARendererID         =  70,	/* request renderer by ID                       */
-	NSOpenGLPFANoRecovery         =  72,	/* disable all failure recovery systems         */
-	NSOpenGLPFAAccelerated        =  73,	/* choose a hardware accelerated renderer       */
-	NSOpenGLPFAClosestPolicy      =  74,	/* choose the closest color buffer to request   */
-	NSOpenGLPFABackingStore       =  76,	/* back buffer contents are valid after swap    */
-	NSOpenGLPFAScreenMask         =  84,	/* bit mask of supported physical screens       */
-	NSOpenGLPFAAllowOfflineRenderers NS_ENUM_AVAILABLE_MAC(10_5) = 96,  /* allow use of offline renderers               */
-	NSOpenGLPFAAcceleratedCompute =  97,	/* choose a hardware accelerated compute device */
-	NSOpenGLPFAVirtualScreenCount = 128,	/* number of virtual screens in this format     */
- 	NSOpenGLPFAOpenGLProfile NS_ENUM_AVAILABLE_MAC(10_7)     =  99,	/* specify an OpenGL Profile to use             */
-   
-	NSOpenGLPFAStereo NS_ENUM_DEPRECATED_MAC(10_0, 10_12)        =   6,
-	NSOpenGLPFAOffScreen NS_ENUM_DEPRECATED_MAC(10_0, 10_7)        =  53,
-	NSOpenGLPFAFullScreen NS_ENUM_DEPRECATED_MAC(10_0, 10_6)       =  54,
-	NSOpenGLPFASingleRenderer  NS_ENUM_DEPRECATED_MAC(10_0, 10_9)  =  71,
-	NSOpenGLPFAWindow NS_ENUM_DEPRECATED_MAC(10_0, 10_9)           =  80,
-	NSOpenGLPFACompliant NS_ENUM_DEPRECATED_MAC(10_0, 10_9)        =  83,
-	NSOpenGLPFAPixelBuffer NS_ENUM_DEPRECATED_MAC(10_3, 10_7)      =  90,
-	NSOpenGLPFARemotePixelBuffer NS_ENUM_DEPRECATED_MAC(10_3, 10_7) =  91,
-
-	NSOpenGLPFARobust NS_ENUM_DEPRECATED_MAC(10_0, 10_5)           =  75,
-	NSOpenGLPFAMPSafe NS_ENUM_DEPRECATED_MAC(10_0, 10_5)           =  78,
-	NSOpenGLPFAMultiScreen NS_ENUM_DEPRECATED_MAC(10_0, 10_5)      =  81,
+    NSOpenGLPFAAllRenderers          NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =   1,	/* choose from all available renderers          */
+    NSOpenGLPFATripleBuffer          NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =   3,	/* choose a triple buffered pixel format        */
+    NSOpenGLPFADoubleBuffer          NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =   5,	/* choose a double buffered pixel format        */
+    NSOpenGLPFAAuxBuffers            NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =   7,	/* number of aux buffers                        */
+    NSOpenGLPFAColorSize             NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =   8,	/* number of color buffer bits                  */
+    NSOpenGLPFAAlphaSize             NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  11,	/* number of alpha component bits               */
+    NSOpenGLPFADepthSize             NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  12,	/* number of depth buffer bits                  */
+    NSOpenGLPFAStencilSize           NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  13,	/* number of stencil buffer bits                */
+    NSOpenGLPFAAccumSize             NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  14,	/* number of accum buffer bits                  */
+    NSOpenGLPFAMinimumPolicy         NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  51,	/* never choose smaller buffers than requested  */
+    NSOpenGLPFAMaximumPolicy         NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  52,	/* choose largest buffers of type requested     */
+    NSOpenGLPFASampleBuffers         NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  55,	/* number of multi sample buffers               */
+    NSOpenGLPFASamples               NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  56,	/* number of samples per multi sample buffer    */
+    NSOpenGLPFAAuxDepthStencil       NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  57,	/* each aux buffer has its own depth stencil    */
+    NSOpenGLPFAColorFloat            NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  58,	/* color buffers store floating point pixels    */
+    NSOpenGLPFAMultisample           NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  59,    /* choose multisampling                         */
+    NSOpenGLPFASupersample           NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  60,    /* choose supersampling                         */
+    NSOpenGLPFASampleAlpha           NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  61,    /* request alpha filtering                      */
+    NSOpenGLPFARendererID            NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  70,	/* request renderer by ID                       */
+    NSOpenGLPFANoRecovery            NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  72,	/* disable all failure recovery systems         */
+    NSOpenGLPFAAccelerated           NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  73,	/* choose a hardware accelerated renderer       */
+    NSOpenGLPFAClosestPolicy         NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  74,	/* choose the closest color buffer to request   */
+    NSOpenGLPFABackingStore          NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  76,	/* back buffer contents are valid after swap    */
+    NSOpenGLPFAScreenMask            NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  84,	/* bit mask of supported physical screens       */
+    NSOpenGLPFAAllowOfflineRenderers NS_OPENGL_ENUM_DEPRECATED(10_5, 10_14)  =  96,  /* allow use of offline renderers               */
+    NSOpenGLPFAAcceleratedCompute    NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  =  97,	/* choose a hardware accelerated compute device */
+    NSOpenGLPFAOpenGLProfile         NS_OPENGL_ENUM_DEPRECATED(10_7, 10_14)  =  99,    /* specify an OpenGL Profile to use             */
+    NSOpenGLPFAVirtualScreenCount    NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14)  = 128,	/* number of virtual screens in this format     */
+    
+    NSOpenGLPFAStereo                NS_ENUM_DEPRECATED_MAC(10_0, 10_12)     =   6,
+    NSOpenGLPFAOffScreen             NS_ENUM_DEPRECATED_MAC(10_0, 10_7)      =  53,
+    NSOpenGLPFAFullScreen            NS_ENUM_DEPRECATED_MAC(10_0, 10_6)      =  54,
+    NSOpenGLPFASingleRenderer        NS_ENUM_DEPRECATED_MAC(10_0, 10_9)      =  71,
+    NSOpenGLPFARobust                NS_ENUM_DEPRECATED_MAC(10_0, 10_5)      =  75,
+    NSOpenGLPFAMPSafe                NS_ENUM_DEPRECATED_MAC(10_0, 10_5)      =  78,
+    NSOpenGLPFAWindow                NS_ENUM_DEPRECATED_MAC(10_0, 10_9)      =  80,
+    NSOpenGLPFAMultiScreen           NS_ENUM_DEPRECATED_MAC(10_0, 10_5)      =  81,
+    NSOpenGLPFACompliant             NS_ENUM_DEPRECATED_MAC(10_0, 10_9)      =  83,
+    NSOpenGLPFAPixelBuffer           NS_ENUM_DEPRECATED_MAC(10_3, 10_7)      =  90,
+    NSOpenGLPFARemotePixelBuffer     NS_ENUM_DEPRECATED_MAC(10_3, 10_7)      =  91,
 };
-typedef uint32_t NSOpenGLPixelFormatAttribute;
+typedef uint32_t NSOpenGLPixelFormatAttribute NS_OPENGL_DEPRECATED(10_0, 10_14);
 
 /* NSOpenGLPFAOpenGLProfile values */
 enum {
-	NSOpenGLProfileVersionLegacy    NS_ENUM_AVAILABLE_MAC(10_7)     = 0x1000,   /* choose a Legacy/Pre-OpenGL 3.0 Implementation */
-	NSOpenGLProfileVersion3_2Core   NS_ENUM_AVAILABLE_MAC(10_7)     = 0x3200,   /* choose an OpenGL 3.2 Core Implementation      */
-        NSOpenGLProfileVersion4_1Core   NS_ENUM_AVAILABLE_MAC(10_10)    = 0x4100    /* choose an OpenGL 4.1 Core Implementation      */
+    NSOpenGLProfileVersionLegacy     NS_OPENGL_ENUM_DEPRECATED(10_7, 10_14)  = 0x1000,   /* choose a Legacy/Pre-OpenGL 3.0 Implementation */
+    NSOpenGLProfileVersion3_2Core    NS_OPENGL_ENUM_DEPRECATED(10_7, 10_14)  = 0x3200,   /* choose an OpenGL 3.2 Core Implementation      */
+    NSOpenGLProfileVersion4_1Core    NS_OPENGL_ENUM_DEPRECATED(10_10, 10_14) = 0x4100    /* choose an OpenGL 4.1 Core Implementation      */
 };
 
 /*
-** NSOpenGLPixelFormat interface.
-*/
+ ** NSOpenGLPixelFormat interface.
+ */
 
+NS_OPENGL_CLASS_DEPRECATED(10_0, 10_14, "Please use Metal or MetalKit.")
 @interface NSOpenGLPixelFormat : NSObject <NSCoding>
 {
 @private
@@ -125,11 +135,11 @@
 @end
 
 /*********************
-** NSOpenGLPixelBuffer
-*********************/
+ ** NSOpenGLPixelBuffer
+ *********************/
 
 /* NOTE: PBuffers should be considered deprecated as of 10.7.  Use GL_EXT_framebuffer_object instead.
-*/
+ */
 NS_CLASS_DEPRECATED_MAC(10_2, 10_7, "Use GL_EXT_framebuffer_object instead")
 @interface NSOpenGLPixelBuffer : NSObject
 {
@@ -140,13 +150,13 @@
 }
 
 /*
-** size width and height must be powers of two for 1D or 2D or CUBE_MAP targets
-** size width and height must also be equal for CUBE_MAP target
-** target should be one of GL_TEXTURE_1D, GL_TEXTURE_2D, GL_TEXTURE_CUBE_MAP or GL_TEXTURE_RECTANGLE_EXT
-** internalFormat should be GL_RGB, GL_RGBA or GL_DEPTH_COMPONENT
-** maxLevel specifies the desired maximum mipmap level, starting with 0.  Must be 0 for
-** TEXTURE_RECTANGLE targets.
-*/
+ ** size width and height must be powers of two for 1D or 2D or CUBE_MAP targets
+ ** size width and height must also be equal for CUBE_MAP target
+ ** target should be one of GL_TEXTURE_1D, GL_TEXTURE_2D, GL_TEXTURE_CUBE_MAP or GL_TEXTURE_RECTANGLE_EXT
+ ** internalFormat should be GL_RGB, GL_RGBA or GL_DEPTH_COMPONENT
+ ** maxLevel specifies the desired maximum mipmap level, starting with 0.  Must be 0 for
+ ** TEXTURE_RECTANGLE targets.
+ */
 - (nullable instancetype)initWithTextureTarget:(GLenum)target textureInternalFormat:(GLenum)format textureMaxMipMapLevel:(GLint)maxLevel pixelsWide:(GLsizei)pixelsWide pixelsHigh:(GLsizei)pixelsHigh NS_DEPRECATED_MAC(10_2, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
 - (nullable NSOpenGLPixelBuffer *)initWithCGLPBufferObj:(null_unspecified struct _CGLPBufferObject *)pbuffer NS_DEPRECATED_MAC(10_6, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
 - (nullable struct _CGLPBufferObject *)CGLPBufferObj NS_RETURNS_INNER_POINTER NS_AVAILABLE_MAC(10_6) NS_DEPRECATED_MAC(10_6, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
@@ -159,35 +169,36 @@
 
 
 /*****************
-** NSOpenGLContext
-*****************/
+ ** NSOpenGLContext
+ *****************/
 
 /* Parameter names for NSOpenGLContext -setValues:forParameter: and -getValues:forParameter: */
 typedef NS_ENUM(NSInteger, NSOpenGLContextParameter) {
-    NSOpenGLContextParameterSwapInterval           = 222, /* 1 param.  0 -> Don't sync, 1 -> Sync to vertical retrace     */
-    NSOpenGLContextParameterSurfaceOrder           = 235, /* 1 param.  1 -> Above Window (default), -1 -> Below Window    */
-    NSOpenGLContextParameterSurfaceOpacity         = 236, /* 1 param.  1-> Surface is opaque (default), 0 -> non-opaque   */
-    NSOpenGLContextParameterSurfaceBackingSize     = 304, /* 2 params.  Width/height of surface backing size              */
-    NSOpenGLContextParameterReclaimResources       = 308, /* 0 params.                                                    */
-    NSOpenGLContextParameterCurrentRendererID      = 309, /* 1 param.   Retrieves the current renderer ID                 */
-    NSOpenGLContextParameterGPUVertexProcessing    = 310, /* 1 param.   Currently processing vertices with GPU (get)      */
-    NSOpenGLContextParameterGPUFragmentProcessing  = 311, /* 1 param.   Currently processing fragments with GPU (get)     */
-    NSOpenGLContextParameterHasDrawable            = 314, /* 1 param.   Boolean returned if drawable is attached          */
-    NSOpenGLContextParameterMPSwapsInFlight        = 315, /* 1 param.   Max number of swaps queued by the MP GL engine    */
-
+    NSOpenGLContextParameterSwapInterval           NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 222, /* 1 param.  0 -> Don't sync, 1 -> Sync to vertical retrace     */
+    NSOpenGLContextParameterSurfaceOrder           NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 235, /* 1 param.  1 -> Above Window (default), -1 -> Below Window    */
+    NSOpenGLContextParameterSurfaceOpacity         NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 236, /* 1 param.  1-> Surface is opaque (default), 0 -> non-opaque   */
+    NSOpenGLContextParameterSurfaceBackingSize     NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 304, /* 2 params.  Width/height of surface backing size              */
+    NSOpenGLContextParameterReclaimResources       NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 308, /* 0 params.                                                    */
+    NSOpenGLContextParameterCurrentRendererID      NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 309, /* 1 param.   Retrieves the current renderer ID                 */
+    NSOpenGLContextParameterGPUVertexProcessing    NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 310, /* 1 param.   Currently processing vertices with GPU (get)      */
+    NSOpenGLContextParameterGPUFragmentProcessing  NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 311, /* 1 param.   Currently processing fragments with GPU (get)     */
+    NSOpenGLContextParameterHasDrawable            NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 314, /* 1 param.   Boolean returned if drawable is attached          */
+    NSOpenGLContextParameterMPSwapsInFlight        NS_OPENGL_ENUM_DEPRECATED(10_0, 10_14) = 315, /* 1 param.   Max number of swaps queued by the MP GL engine    */
+    
     NSOpenGLContextParameterSwapRectangle NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 200, /* 4 params.  Set or get the swap rectangle {x, y, w, h} */
     NSOpenGLContextParameterSwapRectangleEnable NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 201, /* Enable or disable the swap rectangle */
     NSOpenGLContextParameterRasterizationEnable NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 221, /* Enable or disable all rasterization */
     NSOpenGLContextParameterStateValidation NS_ENUM_DEPRECATED_MAC(10_0, 10_14) = 301, /* Validate state for multi-screen functionality */
     NSOpenGLContextParameterSurfaceSurfaceVolatile NS_ENUM_DEPRECATED_MAC(10_0, 10_14)  = 306, /* 1 param.   Surface volatile state */
-};
+} NS_OPENGL_DEPRECATED(10_0, 10_14);
 
 
 /*
-** NSOpenGLContext interface.
-*/
+ ** NSOpenGLContext interface.
+ */
 typedef struct _CGLContextObject NSOpenGLContextAuxiliary;
 
+NS_OPENGL_CLASS_DEPRECATED(10_0, 10_14, "Please use Metal or MetalKit.")
 @interface NSOpenGLContext : NSObject <NSLocking>
 {
 @private
@@ -207,7 +218,7 @@
 - (void)setFullScreen NS_DEPRECATED_MAC(10_0, 10_7, "Use a fullscreen NSOpenGLView instead");
 
 /* Deprecated in 10.7.  The -setOffScreen:width:height:rowbytes: API forces use of the software rasterizer, which is much slower than GPU rendering.  It is generally much better nowadays to use a normal pixel format with either an off-screen window or an FBO (GL_EXT_framebuffer_object), and then call glReadPixels() to read the rendered result back to CPU memory (if that's where it is needed).
-*/
+ */
 - (void)setOffScreen:(void *)baseaddr width:(GLsizei)width height:(GLsizei)height rowbytes:(GLint)rowbytes NS_DEPRECATED_MAC(10_0, 10_7);
 
 - (void)clearDrawable;
@@ -241,28 +252,28 @@
 
 @interface NSOpenGLContext (NSOpenGLPixelBufer)
 /*
-** NOTE: PBuffers have been Deprecated as of 10.7.  Use GL_EXT_framebuffer_object instead.
-**
-** Attach context to an NSOpenGLPixelBuffer instance.
-** For GL_CUBE_MAP target pixel buffers, face should be one of GL_TEXTURE_CUBE_MAP_POSITIVE_X, 
-** GL_TEXTURE_CUBE_MAP_POSITIVE_Y, etc.  Otherwise it should be 0.
-** Level specifies the desired mipmap level you want to render to.  It must less than or equal to the maxLevel
-** parameter of the pixel buffer.
-** If applicable, the virtual screen should be set to the same value as the current virtual screen you are using
-** to render on-screen with.
-*/
+ ** NOTE: PBuffers have been Deprecated as of 10.7.  Use GL_EXT_framebuffer_object instead.
+ **
+ ** Attach context to an NSOpenGLPixelBuffer instance.
+ ** For GL_CUBE_MAP target pixel buffers, face should be one of GL_TEXTURE_CUBE_MAP_POSITIVE_X,
+ ** GL_TEXTURE_CUBE_MAP_POSITIVE_Y, etc.  Otherwise it should be 0.
+ ** Level specifies the desired mipmap level you want to render to.  It must less than or equal to the maxLevel
+ ** parameter of the pixel buffer.
+ ** If applicable, the virtual screen should be set to the same value as the current virtual screen you are using
+ ** to render on-screen with.
+ */
 - (void)setPixelBuffer:(NSOpenGLPixelBuffer *)pixelBuffer cubeMapFace:(GLenum)face mipMapLevel:(GLint)level currentVirtualScreen:(GLint)screen NS_DEPRECATED_MAC(10_3, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
 - (nullable NSOpenGLPixelBuffer *)pixelBuffer NS_DEPRECATED_MAC(10_3, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
 - (GLenum)pixelBufferCubeMapFace NS_DEPRECATED_MAC(10_3, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
 - (GLint)pixelBufferMipMapLevel NS_DEPRECATED_MAC(10_3, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
 
 /*
-** NOTE: PBuffers have been Deprecated as of 10.7.  Use GL_EXT_framebuffer_object instead.
-**
-** This call is a mirror of CGLTexImagePBuffer.  This essentially "binds" the given pixel buffer's image data
-** to the currently bound texture object.   Source specifies which of the PBuffer's color buffers should be used,
-** and should be one of GL_FRONT, GL_BACK, GL_AUX0, etc.
-*/
+ ** NOTE: PBuffers have been Deprecated as of 10.7.  Use GL_EXT_framebuffer_object instead.
+ **
+ ** This call is a mirror of CGLTexImagePBuffer.  This essentially "binds" the given pixel buffer's image data
+ ** to the currently bound texture object.   Source specifies which of the PBuffer's color buffers should be used,
+ ** and should be one of GL_FRONT, GL_BACK, GL_AUX0, etc.
+ */
 - (void)setTextureImageToPixelBuffer:(NSOpenGLPixelBuffer *)pixelBuffer colorBuffer:(GLenum)source NS_DEPRECATED_MAC(10_3, 10_7); /* Use IOSurface instead of NSOpenGLPixelBuffer on Mac OS 10.7 and newer. */
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2018-06-28 06:40:13.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2018-07-11 04:41:49.000000000 +0200
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_6, NA)
+NS_OPENGL_CLASS_DEPRECATED(10_6, 10_14, "Please use CAMetalLayer instead.")
 @interface NSOpenGLLayer : CAOpenGLLayer
 {
 @private
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2018-06-28 06:40:13.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2018-07-11 04:41:49.000000000 +0200
@@ -6,11 +6,13 @@
 */
 
 #import <AppKit/NSView.h>
+#import <AppKit/NSOpenGL.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSOpenGLContext, NSOpenGLPixelFormat;
 
+NS_OPENGL_CLASS_DEPRECATED(10_0, 10_14, "Please use MTKView instead.")
 @interface NSOpenGLView : NSView {
   @private
     NSOpenGLContext*     _openGLContext APPKIT_IVAR;
@@ -45,7 +47,7 @@
 
 For testing purposes only, the effect of this property can be overridden globally for all views in a process, using the "NSSurfaceResolution" user default.  If NSSurfaceResolution is set to "Device", all views that have surfaces (including not only OpenGL surfaces, but layer tree render surfaces as well) will be opted into using the best resolution surface for the primary display the view is presented on.  This can be used to quickly assess whether an apps view's are ready for non-1x surfaces.  If NSSurfaceResolution is set to "1x", all views that have surfaces will be opted into using 1x (1 pixel per point) surfaces, independent of the display or backing scale factor.  If NSSurfaceResolution is set to any other value, or no value is present for it, then wantsBestResolutionOpenGLSurface will be consulted as described above for views that perform NSOpenGL rendering, and AppKit will separately determine the appropriate resolution for other surfaces, as also described above.
 */
-@property BOOL wantsBestResolutionOpenGLSurface NS_AVAILABLE_MAC(10_7);
+@property BOOL wantsBestResolutionOpenGLSurface NS_OPENGL_DEPRECATED(10_7, 10_14);
 
 @end
 
@@ -53,7 +55,7 @@
 
 /* When set to YES on a view with an attached OpenGL context, the NSScreen in which that views resides may have its maximumExtendedDynamicRangeColorComponentValue increased.  When composited by the Window Server, color values rendered by this OpenGL surface will be clamped to the NSScreen’s maximumExtendedDynamicRangeColorComponentValue rather than 1.0.
  */
-@property BOOL wantsExtendedDynamicRangeOpenGLSurface NS_AVAILABLE_MAC(10_11);
+@property BOOL wantsExtendedDynamicRangeOpenGLSurface NS_OPENGL_DEPRECATED(10_11, 10_14);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2018-06-28 06:40:13.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2018-07-11 04:41:49.000000000 +0200
@@ -1,6 +1,6 @@
 /*
         NSParagraphStyle.h
-        Copyright (c) 1994-2017, Apple Inc.  All rights reserved.
+        Copyright (c) 1994-2018, Apple Inc.  All rights reserved.
  
 	NSParagraphStyle and NSMutableParagraphStyle hold paragraph style information
 	NSTextTab holds information about a single tab stop
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h	2018-06-28 06:40:13.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h	2018-07-11 04:41:50.000000000 +0200
@@ -8,7 +8,7 @@
 #import <AppKit/NSTextField.h>
 #import <AppKit/NSTextFieldCell.h>
 
-@interface NSSecureTextField : NSTextField <NSViewToolTipOwner> {
+@interface NSSecureTextField : NSTextField {
 /*All instance variables are private*/
 }
 @end
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h	2018-06-28 06:40:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStringDrawing.h	2018-07-11 04:41:50.000000000 +0200
@@ -1,6 +1,6 @@
 /*
         NSStringDrawing.h
-        Copyright (c) 1994-2017, Apple Inc.  All rights reserved.
+        Copyright (c) 1994-2018, Apple Inc.  All rights reserved.
 */
 
 #import <Foundation/NSString.h>
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h	2018-06-28 06:40:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAttachment.h	2018-07-11 04:41:50.000000000 +0200
@@ -1,6 +1,6 @@
 /*
         NSTextAttachment.h
-        Copyright (c) 1994-2017, Apple Inc.
+        Copyright (c) 1994-2018, Apple Inc.
         All rights reserved.
 */
 
@@ -118,8 +118,6 @@
     /*All instance variables are private*/
     NSTextAttachment *_attachment APPKIT_IVAR;
 }
-
-- (void)setCellBaselineOffset:(NSPoint)offset;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h	2018-06-28 06:40:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h	2018-07-11 04:41:50.000000000 +0200
@@ -1,7 +1,7 @@
 /*
         NSTextContainer.h
         Application Kit
-        Copyright (c) 1994-2017, Apple Inc.
+        Copyright (c) 1994-2018, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h	2018-06-28 06:40:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h	2018-07-11 04:41:50.000000000 +0200
@@ -1,6 +1,6 @@
 /*
         NSTextStorage.h
-        Copyright (c) 1994-2017, Apple Inc.
+        Copyright (c) 1994-2018, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2018-06-28 06:40:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2018-07-11 04:41:50.000000000 +0200
@@ -62,9 +62,10 @@
         unsigned int stateWasDisabledBeforeSheet:1;
         unsigned int wantsToBeCentered:1;
         unsigned int isMeasuring:1;
-        unsigned int ignoresMinMax:1;
+        unsigned int ignoresEncodedMinMaxValue:1;
+        unsigned int usesStaticMinMaxValues:1;
 
-        unsigned int RESERVED:5;
+        unsigned int RESERVED:4;
     } _tbiFlags APPKIT_IVAR;
     id                  _tbiReserved APPKIT_IVAR;
         
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-06-28 06:40:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2018-07-11 04:41:50.000000000 +0200
@@ -41,7 +41,7 @@
     
     /* Specifies a window with textured background. Textured windows generally don't draw a top border line under the titlebar/toolbar. To get that line, use the NSUnifiedTitleAndToolbarWindowMask mask.
      */
-    NSWindowStyleMaskTexturedBackground = 1 << 8,
+    NSWindowStyleMaskTexturedBackground NS_ENUM_DEPRECATED_MAC(10_2, API_TO_BE_DEPRECATED, "Textured window style should no longer be used") = 1 << 8,
     
     /* Specifies a window whose titlebar and toolbar have a unified look - that is, a continuous background. Under the titlebar and toolbar a horizontal separator line will appear.
      */

```