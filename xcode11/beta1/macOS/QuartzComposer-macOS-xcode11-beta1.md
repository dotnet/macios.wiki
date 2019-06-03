#QuartzComposer.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h	2019-05-22 05:47:41.000000000 -0400
@@ -12,14 +12,14 @@
 */
 
 /* Keys for composition attributes */
-extern NSString* const QCCompositionAttributeNameKey; //NSString
-extern NSString* const QCCompositionAttributeDescriptionKey; //NSString
-extern NSString* const QCCompositionAttributeCopyrightKey; //NSString
+extern NSString* const QCCompositionAttributeNameKey QC_DEPRECATED_MAC(10_15); //NSString
+extern NSString* const QCCompositionAttributeDescriptionKey QC_DEPRECATED_MAC(10_15); //NSString
+extern NSString* const QCCompositionAttributeCopyrightKey QC_DEPRECATED_MAC(10_15); //NSString
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
-extern NSString* const QCCompositionAttributeBuiltInKey; //NSNumber - Boolean
-extern NSString* const QCCompositionAttributeIsTimeDependentKey; //NSNumber - Boolean
-extern NSString* const QCCompositionAttributeHasConsumersKey; //NSNumber - Boolean
-extern NSString* const QCCompositionAttributeCategoryKey; //NSString
+extern NSString* const QCCompositionAttributeBuiltInKey QC_DEPRECATED_MAC(10_15); //NSNumber - Boolean
+extern NSString* const QCCompositionAttributeIsTimeDependentKey QC_DEPRECATED_MAC(10_15); //NSNumber - Boolean
+extern NSString* const QCCompositionAttributeHasConsumersKey QC_DEPRECATED_MAC(10_15); //NSNumber - Boolean
+extern NSString* const QCCompositionAttributeCategoryKey QC_DEPRECATED_MAC(10_15); //NSString
 #endif
 
 
@@ -27,37 +27,37 @@
 
 
 /* Standard composition categories */
-extern NSString* const QCCompositionCategoryDistortion;
-extern NSString* const QCCompositionCategoryStylize;
-extern NSString* const QCCompositionCategoryUtility;
+extern NSString* const QCCompositionCategoryDistortion QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCCompositionCategoryStylize QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCCompositionCategoryUtility QC_DEPRECATED_MAC(10_15);
 
 /* Standard composition input port keys */
-extern NSString* const QCCompositionInputImageKey; //Image port
-extern NSString* const QCCompositionInputSourceImageKey; //Image port
-extern NSString* const QCCompositionInputDestinationImageKey; //Image port
+extern NSString* const QCCompositionInputImageKey QC_DEPRECATED_MAC(10_15); //Image port
+extern NSString* const QCCompositionInputSourceImageKey QC_DEPRECATED_MAC(10_15); //Image port
+extern NSString* const QCCompositionInputDestinationImageKey QC_DEPRECATED_MAC(10_15); //Image port
 extern NSString* const QCCompositionInputRSSFeedURLKey QC_GL_DEPRECATED(10_5, 10_14); //String port (must be passed a http or feed scheme URL)
 extern NSString* const QCCompositionInputRSSArticleDurationKey QC_GL_DEPRECATED(10_5, 10_14); //Number port (expressed in seconds)
-extern NSString* const QCCompositionInputPreviewModeKey; //Boolean port
-extern NSString* const QCCompositionInputXKey; //Number port (normalized to the image width with the origin on the left)
-extern NSString* const QCCompositionInputYKey; //Number port (normalized to the image height with the origin at the bottom)
-extern NSString* const QCCompositionInputScreenImageKey; //Image port
-extern NSString* const QCCompositionInputAudioPeakKey; //Number port (in [0,1] range as a mono signal with no decay applied)
-extern NSString* const QCCompositionInputAudioSpectrumKey; //Structure port (contains 16 numbers in [0,1] range representing 16 spectrum bands of the mono signal from low to high frequencies with no decay applied)
-extern NSString* const QCCompositionInputTrackPositionKey; //Number port (expressed in seconds)
-extern NSString* const QCCompositionInputTrackInfoKey; //Structure port (contains the optional entries: "name" of type String, "artist" of type String, "album" of type String, "genre" of type String, "duration" of type Number and "artwork" of type Image)
-extern NSString* const QCCompositionInputTrackSignalKey; //Boolean port
-extern NSString* const QCCompositionInputPrimaryColorKey; //Color port
-extern NSString* const QCCompositionInputSecondaryColorKey; //Color port
+extern NSString* const QCCompositionInputPreviewModeKey QC_DEPRECATED_MAC(10_15); //Boolean port
+extern NSString* const QCCompositionInputXKey QC_DEPRECATED_MAC(10_15); //Number port (normalized to the image width with the origin on the left)
+extern NSString* const QCCompositionInputYKey QC_DEPRECATED_MAC(10_15); //Number port (normalized to the image height with the origin at the bottom)
+extern NSString* const QCCompositionInputScreenImageKey QC_DEPRECATED_MAC(10_15); //Image port
+extern NSString* const QCCompositionInputAudioPeakKey QC_DEPRECATED_MAC(10_15); //Number port (in [0,1] range as a mono signal with no decay applied)
+extern NSString* const QCCompositionInputAudioSpectrumKey QC_DEPRECATED_MAC(10_15); //Structure port (contains 16 numbers in [0,1] range representing 16 spectrum bands of the mono signal from low to high frequencies with no decay applied)
+extern NSString* const QCCompositionInputTrackPositionKey QC_DEPRECATED_MAC(10_15); //Number port (expressed in seconds)
+extern NSString* const QCCompositionInputTrackInfoKey QC_DEPRECATED_MAC(10_15); //Structure port (contains the optional entries: "name" of type String, "artist" of type String, "album" of type String, "genre" of type String, "duration" of type Number and "artwork" of type Image)
+extern NSString* const QCCompositionInputTrackSignalKey QC_DEPRECATED_MAC(10_15); //Boolean port
+extern NSString* const QCCompositionInputPrimaryColorKey QC_DEPRECATED_MAC(10_15); //Color port
+extern NSString* const QCCompositionInputSecondaryColorKey QC_DEPRECATED_MAC(10_15); //Color port
 extern NSString* const QCCompositionInputPaceKey; //Number port (in [0,1] range)
 #ifdef __QUARTZCOMPOSER_CORE3D__
-extern NSString* const QCCompositionInputMeshKey; //Mesh port
+extern NSString* const QCCompositionInputMeshKey QC_DEPRECATED_MAC(10_15); //Mesh port
 #endif
 
 /* Standard composition output port keys */
-extern NSString* const QCCompositionOutputImageKey; //Image port
-extern NSString* const QCCompositionOutputWebPageURLKey; //String port
+extern NSString* const QCCompositionOutputImageKey QC_DEPRECATED_MAC(10_15); //Image port
+extern NSString* const QCCompositionOutputWebPageURLKey QC_DEPRECATED_MAC(10_15); //String port
 #ifdef __QUARTZCOMPOSER_CORE3D__
-extern NSString* const QCCompositionOutputMeshKey; //Mesh port
+extern NSString* const QCCompositionOutputMeshKey QC_DEPRECATED_MAC(10_15); //Mesh port
 #endif
 
 /* Composition graphic animation protocol (the composition renders a generic graphical animation):
@@ -66,7 +66,7 @@
 - QCCompositionInputPaceKey (optional): The global pace of the animation
 - QCCompositionInputPreviewModeKey (optional): Indicates if the animation should run in lower-quality for preview purposes
 */
-extern NSString* const QCCompositionProtocolGraphicAnimation;
+extern NSString* const QCCompositionProtocolGraphicAnimation QC_DEPRECATED_MAC(10_15);
 
 /* Composition image transition protocol (the composition renders a transition between two images for time in [0,1] range):
 - QCCompositionInputSourceImageKey: Image to transition from
@@ -75,7 +75,7 @@
 - QCCompositionInputSecondaryColorKey (optional): The secondary color of the transition
 - QCCompositionInputPreviewModeKey (optional): Indicates if the transition should run in lower-quality for preview purposes
 */
-extern NSString* const QCCompositionProtocolGraphicTransition;
+extern NSString* const QCCompositionProtocolGraphicTransition QC_DEPRECATED_MAC(10_15);
 
 /* Composition image filter protocol (the composition applies an effect to a source image):
 - QCCompositionInputImageKey: Source image
@@ -84,14 +84,14 @@
 - QCCompositionInputPreviewModeKey (optional): Indicates if the filter should run in lower-quality for preview purposes
 - QCCompositionOutputImageKey: New image with the applied effect
 */
-extern NSString* const QCCompositionProtocolImageFilter;
+extern NSString* const QCCompositionProtocolImageFilter QC_DEPRECATED_MAC(10_15);
 
 /* Composition screen saver protocol (the composition can be used as a screen saver):
 - QCCompositionInputScreenImageKey (optional): Receives a screenshot image of the screen the screen saver will run on
 - QCCompositionInputPreviewModeKey (optional): Indicates if the screen saver is rendering in preview mode
 - QCCompositionOutputWebPageURLKey (optional): Web page URL to open in default web browser when screen saver exits (only allowed if screen saver password is disabled)
 */
-extern NSString* const QCCompositionProtocolScreenSaver;
+extern NSString* const QCCompositionProtocolScreenSaver QC_DEPRECATED_MAC(10_15);
 
 /* Composition RSS visualizer protocol (the composition acts as a visualizer for a RSS feed):
 - QCCompositionInputRSSFeedURLKey: RSS Feed URL
@@ -105,17 +105,18 @@
 - QCCompositionInputTrackInfoKey (optional): Receives information about the currently playing track
 - QCCompositionInputTrackSignalKey (optional): Indicates a new track has started playing
 */
-extern NSString* const QCCompositionProtocolMusicVisualizer;
+extern NSString* const QCCompositionProtocolMusicVisualizer QC_DEPRECATED_MAC(10_15);
 
 #ifdef __QUARTZCOMPOSER_CORE3D__
 /* Composition mesh filter protocol (the composition applies an effect to a source image):
 - QCCompositionInputMeshKey: Source image
 - QCCompositionOutputMeshKey: New image with the applied effect
 */
-extern NSString* const QCCompositionProtocolMeshFilter;
+extern NSString* const QCCompositionProtocolMeshFilter QC_DEPRECATED_MAC(10_15);
 #endif
 
 /* Opaque composition object */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCComposition : NSObject <NSCopying>
 {
 @private
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionParameterView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionParameterView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionParameterView.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionParameterView.h	2019-05-22 05:47:41.000000000 -0400
@@ -2,6 +2,7 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
 #import <AppKit/AppKit.h>
 
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
@@ -13,6 +14,7 @@
 */
 
 /* Quartz Composer composition parameters view */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCCompositionParameterView : NSView
 {
 @private
@@ -55,6 +57,7 @@
 @end
 
 /* Informal protocol for the QCCompositionParameterView delegate */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface NSObject (QCCompositionParameterViewDelegate)
 
 /*
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerPanel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerPanel.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerPanel.h	2019-05-22 05:47:41.000000000 -0400
@@ -2,6 +2,7 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
 #import <AppKit/AppKit.h>
 
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
@@ -17,9 +18,10 @@
 */
 
 /* Notification names */
-extern NSString* const QCCompositionPickerPanelDidSelectCompositionNotification; //QCComposition
+extern NSString* const QCCompositionPickerPanelDidSelectCompositionNotification QC_DEPRECATED_MAC(10_15); //QCComposition
 
 /* Quartz Composer composition picker panel */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCCompositionPickerPanel : NSPanel
 {
 @private
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerView.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionPickerView.h	2019-05-22 05:47:41.000000000 -0400
@@ -1,6 +1,7 @@
 /*
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
+#import <QuartzComposer/QuartzComposerDefines.h>
 #import <AppKit/AppKit.h>
 
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
@@ -13,12 +14,13 @@
 */
 
 /* Notification names */
-extern NSString* const QCCompositionPickerViewDidSelectCompositionNotification; //QCComposition
+extern NSString* const QCCompositionPickerViewDidSelectCompositionNotification QC_DEPRECATED_MAC(10_15); //QCComposition
 
 /* Opaque QCComposition object from QCCompositionRepository */
 @class QCComposition;
 
 /* Quartz Composer composition picker view */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCCompositionPickerView : NSView
 {
 @private
@@ -132,6 +134,7 @@
 @end
 
 /* Informal protocol for the QCCompositionPickerView delegate */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface NSObject (QCCompositionPickerViewDelegate)
 
 /*
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionRepository.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionRepository.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionRepository.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCCompositionRepository.h	2019-05-22 05:47:41.000000000 -0400
@@ -2,6 +2,7 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
 #import <QuartzComposer/QCComposition.h>
 
 /* HIGH-LEVEL NOTES:
@@ -18,9 +19,10 @@
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
 
 /* Notification names */
-extern NSString* const QCCompositionRepositoryDidUpdateNotification;
+extern NSString* const QCCompositionRepositoryDidUpdateNotification QC_DEPRECATED_MAC(10_15);
 
 /* Extensions to QCComposition */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCComposition (QCCompositionRepository)
 
 /*
@@ -31,6 +33,7 @@
 @end
 
 /* System-wide composition repository */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCCompositionRepository : NSObject
 {
 @private
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPatchController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPatchController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPatchController.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPatchController.h	2019-05-22 05:47:41.000000000 -0400
@@ -2,6 +2,7 @@
 	Copyright:	(c) 2003-2010 by Apple Inc.  All rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
 #import <AppKit/AppKit.h>
 
 /* NOTES:
@@ -10,6 +11,7 @@
  - UI elements may be bound to the controller using the keys of published input/output ports to control the parameters of the composition.
 */
 
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCPatchController : NSController
 {
 @private
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugIn.h	2019-05-22 05:47:41.000000000 -0400
@@ -38,66 +38,67 @@
 
 /* Keys for plug-in attributes */
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
-extern NSString* const QCPlugInAttributeNameKey;
-extern NSString* const QCPlugInAttributeDescriptionKey;
-extern NSString* const QCPlugInAttributeCopyrightKey;
+extern NSString* const QCPlugInAttributeNameKey QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPlugInAttributeDescriptionKey QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPlugInAttributeCopyrightKey QC_DEPRECATED_MAC(10_15);
 #endif
 #if defined(MAC_OS_X_VERSION_10_7) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_7)
-extern NSString* const QCPlugInAttributeCategoriesKey; // Return an NSArray with category strings.
-extern NSString* const QCPlugInAttributeExamplesKey; // Return an NSArray of examples. Examples may be NSURLs or NSString paths that are relative to the plug-in's Resources directory.
+extern NSString* const QCPlugInAttributeCategoriesKey QC_DEPRECATED_MAC(10_15); // Return an NSArray with category strings.
+extern NSString* const QCPlugInAttributeExamplesKey QC_DEPRECATED_MAC(10_15); // Return an NSArray of examples. Examples may be NSURLs or NSString paths that are relative to the plug-in's Resources directory.
 #endif
 
 /* Keys for input / output ports attributes */
-extern NSString* const QCPortAttributeTypeKey;
-extern NSString* const QCPortAttributeNameKey;
-extern NSString* const QCPortAttributeMinimumValueKey; //For Number ports only
-extern NSString* const QCPortAttributeMaximumValueKey; //For Index and Number ports only
+extern NSString* const QCPortAttributeTypeKey QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortAttributeNameKey QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortAttributeMinimumValueKey QC_DEPRECATED_MAC(10_15); //For Number ports only
+extern NSString* const QCPortAttributeMaximumValueKey QC_DEPRECATED_MAC(10_15); //For Index and Number ports only
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
-extern NSString* const QCPortAttributeDefaultValueKey; //For value ports only (Boolean, Index, Number, Color and String)
-extern NSString* const QCPortAttributeMenuItemsKey; //For Index ports only
+extern NSString* const QCPortAttributeDefaultValueKey QC_DEPRECATED_MAC(10_15); //For value ports only (Boolean, Index, Number, Color and String)
+extern NSString* const QCPortAttributeMenuItemsKey QC_DEPRECATED_MAC(10_15); //For Index ports only
 #endif
 
 /* Values for QCPortAttributeTypeKey corresponding to the possible types of input / output ports */
-extern NSString* const QCPortTypeBoolean;
-extern NSString* const QCPortTypeIndex;
-extern NSString* const QCPortTypeNumber;
-extern NSString* const QCPortTypeString;
-extern NSString* const QCPortTypeColor;
-extern NSString* const QCPortTypeImage;
-extern NSString* const QCPortTypeStructure;
+extern NSString* const QCPortTypeBoolean QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortTypeIndex QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortTypeNumber QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortTypeString QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortTypeColor QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortTypeImage QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPortTypeStructure QC_DEPRECATED_MAC(10_15);
 
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
 
 /* Supported image pixel formats */
-extern NSString* const QCPlugInPixelFormatARGB8; //Recommended on PPC for optimal performances
-extern NSString* const QCPlugInPixelFormatBGRA8; //Recommended on X86 for optimal performances
-extern NSString* const QCPlugInPixelFormatRGBAf;
-extern NSString* const QCPlugInPixelFormatI8;
-extern NSString* const QCPlugInPixelFormatIf;
+extern NSString* const QCPlugInPixelFormatARGB8 QC_DEPRECATED_MAC(10_15); //Recommended on PPC for optimal performances
+extern NSString* const QCPlugInPixelFormatBGRA8 QC_DEPRECATED_MAC(10_15); //Recommended on X86 for optimal performances
+extern NSString* const QCPlugInPixelFormatRGBAf QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPlugInPixelFormatI8 QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPlugInPixelFormatIf QC_DEPRECATED_MAC(10_15);
 
 /* Optional arguments received by -execute:atTime:withArguments: */
-extern NSString* const QCPlugInExecutionArgumentEventKey;
-extern NSString* const QCPlugInExecutionArgumentMouseLocationKey;
+extern NSString* const QCPlugInExecutionArgumentEventKey QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCPlugInExecutionArgumentMouseLocationKey QC_DEPRECATED_MAC(10_15);
 
 /* Supported execution modes for plug-ins */
 typedef enum {
 	kQCPlugInExecutionModeProvider = 1,
 	kQCPlugInExecutionModeProcessor,
 	kQCPlugInExecutionModeConsumer
-} QCPlugInExecutionMode;
+} QCPlugInExecutionMode QC_DEPRECATED_MAC(10_15);;
 
 /* Supported time modes for plug-ins */
 typedef enum {
 	kQCPlugInTimeModeNone = 0,
 	kQCPlugInTimeModeIdle,
 	kQCPlugInTimeModeTimeBase
-} QCPlugInTimeMode;
+} QCPlugInTimeMode QC_DEPRECATED_MAC(10_15);;
 
 /* Callbacks */
-typedef void (*QCPlugInBufferReleaseCallback)(const void* address, void* context);
-typedef void (*QCPlugInTextureReleaseCallback)(CGLContextObj cgl_ctx, GLuint name, void* context);
+typedef void (*QCPlugInBufferReleaseCallback)(const void* address, void* context) QC_DEPRECATED_MAC(10_15);;
+typedef void (*QCPlugInTextureReleaseCallback)(CGLContextObj cgl_ctx, GLuint name, void* context) QC_DEPRECATED_MAC(10_15);;
 
 /* Protocol for plug-ins execution context (do not retain context object) */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @protocol QCPlugInContext
 
 /*
@@ -154,6 +155,7 @@
 @end
 
 /* Protocol for images received as inputs */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @protocol QCPlugInInputImageSource
 
 /*
@@ -258,6 +260,7 @@
 @end
 
 /* Protocol for images produced as outputs */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @protocol QCPlugInOutputImageProvider
 
 /*
@@ -327,6 +330,7 @@
 @end
 
 /* The abstract plug-in class */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCPlugIn : NSObject
 {
 @private
@@ -423,6 +427,7 @@
 
 @end
 
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCPlugIn (Ports)
 
 /*
@@ -470,6 +475,7 @@
 @end
 
 /* The plug-in registry */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCPlugIn (Registry)
 
 /*
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugInViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugInViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugInViewController.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCPlugInViewController.h	2019-05-22 05:47:41.000000000 -0400
@@ -2,6 +2,7 @@
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
 
+#import <QuartzComposer/QuartzComposerDefines.h>
 #import <AppKit/AppKit.h>
 
 #if defined(MAC_OS_X_VERSION_10_5) && (MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5)
@@ -19,6 +20,7 @@
 */
 
 /* The view controller for QCPlugIn user-interface */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCPlugInViewController : NSViewController
 {
 @private
@@ -38,6 +40,7 @@
 @end
 
 /* Extension to QCPlugIn for user-interface support */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCPlugIn (QCPlugInViewController)
 
 /*
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCRenderer.h	2019-05-22 05:47:41.000000000 -0400
@@ -19,13 +19,14 @@
 */
 
 /* Keys for optional arguments passed to the renderer */
-extern NSString* const QCRendererEventKey;
-extern NSString* const QCRendererMouseLocationKey;
+extern NSString* const QCRendererEventKey QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCRendererMouseLocationKey QC_DEPRECATED_MAC(10_15);
 
 /* Defined in AppKit */
 @class NSOpenGLContext, NSOpenGLPixelFormat, NSImage;
 
 /* Protocol for Quartz Composer composition renderers */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @protocol QCCompositionRenderer
 
 /*
@@ -125,6 +126,7 @@
 @end
 
 /* Quartz Composer Composition Renderer */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCRenderer : NSObject <QCCompositionRenderer>
 {
 @private
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCView.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCView.h	2019-05-22 05:47:41.000000000 -0400
@@ -18,10 +18,11 @@
 */
 
 /* Notification names */
-extern NSString* const QCViewDidStartRenderingNotification;
-extern NSString* const QCViewDidStopRenderingNotification;
+extern NSString* const QCViewDidStartRenderingNotification QC_DEPRECATED_MAC(10_15);
+extern NSString* const QCViewDidStopRenderingNotification QC_DEPRECATED_MAC(10_15);
 
 /* Quartz Composer Composition View */
+QC_CLASS_DEPRECATED_MAC(10_15)
 @interface QCView : NSView <QCCompositionRenderer>
 {
 @private
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h	2018-08-17 20:34:58.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QuartzComposerDefines.h	2019-05-22 05:47:41.000000000 -0400
@@ -10,3 +10,11 @@
 #define QC_GL_DEPRECATED(from, to) NS_DEPRECATED_MAC(from, to, "Quartz Composer OpenGL API deprecated. (Define QC_SILENCE_GL_DEPRECATION to silence these warnings)")
 #define QC_GL_CLASS_DEPRECATED(from, to) NS_CLASS_DEPRECATED_MAC(from, to, "Quartz Composer OpenGL API deprecated. (Define QC_SILENCE_GL_DEPRECATION to silence these warnings)")
 #endif
+
+#ifdef QC_SILENCE_DEPRECATION
+#define QC_DEPRECATED_MAC(to)  NS_AVAILABLE_MAC(10_4)
+#define QC_CLASS_DEPRECATED_MAC(to)  NS_CLASS_AVAILABLE_MAC(10_4)
+#else
+#define QC_DEPRECATED_MAC(to)  NS_DEPRECATED_MAC(10_4, to, "QuartzComposer API deprecated. (Define QC_SILENCE_DEPRECATION to silence these warnings)")
+#define QC_CLASS_DEPRECATED_MAC(to)  NS_CLASS_DEPRECATED_MAC(10_4, to, "QuartzComposer API deprecated. (Define QC_SILENCE_DEPRECATION to silence these warnings)")
+#endif

```