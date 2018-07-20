#QuartzComposer.framework


Did review this but not sure it is worth adding something already dead and that has been under the covers since 10.5, also no a blocker for beta 4 preview
``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h	2018-06-23 08:07:42.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuartzComposer.framework/Headers/QCComposition.h	2018-07-08 08:55:54.000000000 +0200
@@ -1,7 +1,7 @@
 /*
 	Copyright:	(c) 2003-2008 by Apple, Inc., all rights reserved.
 */
-
+#import <QuartzComposer/QuartzComposerDefines.h>
 #import <Foundation/Foundation.h>
 
 /* HIGH-LEVEL NOTES:
@@ -35,6 +35,8 @@
 extern NSString* const QCCompositionInputImageKey; //Image port
 extern NSString* const QCCompositionInputSourceImageKey; //Image port
 extern NSString* const QCCompositionInputDestinationImageKey; //Image port
+extern NSString* const QCCompositionInputRSSFeedURLKey QC_GL_DEPRECATED(10_5, 10_14); //String port (must be passed a http or feed scheme URL)
+extern NSString* const QCCompositionInputRSSArticleDurationKey QC_GL_DEPRECATED(10_5, 10_14); //Number port (expressed in seconds)
 extern NSString* const QCCompositionInputPreviewModeKey; //Boolean port
 extern NSString* const QCCompositionInputXKey; //Number port (normalized to the image width with the origin on the left)
 extern NSString* const QCCompositionInputYKey; //Number port (normalized to the image height with the origin at the bottom)
@@ -91,6 +93,12 @@
 */
 extern NSString* const QCCompositionProtocolScreenSaver;
 
+/* Composition RSS visualizer protocol (the composition acts as a visualizer for a RSS feed):
+- QCCompositionInputRSSFeedURLKey: RSS Feed URL
+- QCCompositionInputRSSArticleDurationKey (optional): The display duration of each feed article
+*/
+extern NSString* const QCCompositionProtocolRSSVisualizer QC_GL_DEPRECATED(10_5, 10_14);
+
 /* Composition music visualizer protocol (the composition acts as a visualizer for music):
 - QCCompositionInputAudioPeakKey: the instantaneous audio peak
 - QCCompositionInputAudioSpectrumKey: the instantaneous audio spectrum

```