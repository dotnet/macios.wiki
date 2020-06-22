#DiscRecordingUI.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h	2020-06-13 21:04:34.000000000 -0400
@@ -37,6 +37,11 @@
 #import <Cocoa/Cocoa.h>
 #import <DiscRecording/DiscRecording.h>
 #import <AvailabilityMacros.h>
+#import <Availability.h>
+
+
+API_UNAVAILABLE_BEGIN(ios)
+
 
 /*!
 	@const		DRBurnProgressPanelWillBeginNotification
@@ -231,3 +236,6 @@
 - (BOOL) burnProgressPanel:(DRBurnProgressPanel*)theBurnPanel burnDidFinish:(DRBurn*)burn;
 
 @end
+
+
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSession.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSession.h	2020-06-13 21:04:34.000000000 -0400
@@ -24,13 +24,17 @@
 #ifndef _H_DRBurnSession
 #define _H_DRBurnSession
 
+#include <Availability.h>
+
 #ifndef _H_DiscRecording
 #import <DiscRecording/DiscRecording.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __CARBON__
 #import <Carbon/Carbon.h>
 #endif
+#endif
 
 #include <AvailabilityMacros.h>
 
@@ -43,6 +47,9 @@
 #endif
 
 
+API_UNAVAILABLE_BEGIN(ios)
+
+
 /*!
 	@typedef DRBurnSessionRef
 	This is the type of a reference to DRBurnSession instances.
@@ -366,3 +373,7 @@
 #endif
 
 #endif /* _H_DRBurnSession */
+
+
+API_UNAVAILABLE_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h	2020-06-13 21:04:34.000000000 -0400
@@ -23,6 +23,11 @@
 
 #import <DiscRecording/DiscRecording.h>
 #import <DiscRecordingUI/DRSetupPanel.h>
+#import <Availability.h>
+
+
+API_UNAVAILABLE_BEGIN(ios)
+
 
 /*!
 	@class		DRBurnSetupPanel
@@ -158,3 +163,6 @@
 				default button title.
 */ 
 extern NSString* const DRBurnSetupPanelDefaultButtonDefaultTitle AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER;
+
+
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h	2020-06-13 21:04:34.000000000 -0400
@@ -37,6 +37,11 @@
 #import <Cocoa/Cocoa.h>
 #import <DiscRecording/DiscRecording.h>
 #import <AvailabilityMacros.h>
+#import <Availability.h>
+
+
+API_UNAVAILABLE_BEGIN(ios)
+
 
 /*! 	
 	@const			DREraseProgressPanelWillBeginNotification
@@ -194,3 +199,6 @@
 - (BOOL) eraseProgressPanel:(DREraseProgressPanel*)theErasePanel eraseDidFinish:(DRErase*)erase;
 
 @end
+
+
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSession.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSession.h	2020-06-13 21:04:34.000000000 -0400
@@ -24,13 +24,17 @@
 #ifndef _H_DREraseSession
 #define _H_DREraseSession
 
+#include <Availability.h>
+
 #ifndef _H_DiscRecording
 #import <DiscRecording/DiscRecording.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __CARBON__
 #import <Carbon/Carbon.h>
 #endif
+#endif
 
 #include <AvailabilityMacros.h>
 
@@ -43,6 +47,9 @@
 #endif
 
 
+API_UNAVAILABLE_BEGIN(ios)
+
+
 /*!
 	@typedef DREraseSessionRef
 	This is the type of a reference to DREraseSession instances.
@@ -352,3 +359,6 @@
 #endif
 
 #endif /* _H_DREraseSession */
+
+
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h	2020-06-13 21:04:34.000000000 -0400
@@ -23,6 +23,11 @@
 
 #import <DiscRecording/DiscRecording.h>
 #import <DiscRecordingUI/DRSetupPanel.h>
+#import <Availability.h>
+
+
+API_UNAVAILABLE_BEGIN(ios)
+
 
 /*!
 	@class			DREraseSetupPanel
@@ -89,3 +94,6 @@
 - (IBAction) eraseType:(id) sender;
 
 @end
+
+
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRSetupPanel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRSetupPanel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRSetupPanel.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRSetupPanel.h	2020-06-13 21:04:34.000000000 -0400
@@ -24,8 +24,11 @@
 #import <Cocoa/Cocoa.h>
 #import <DiscRecording/DiscRecording.h>
 #import <AvailabilityMacros.h>
+#import <Availability.h>
 
 
+API_UNAVAILABLE_BEGIN(ios)
+
 
 /*!
 	@class		DRSetupPanel
@@ -249,3 +252,6 @@
 - (BOOL) setupPanel:(DRSetupPanel*)aPanel deviceContainsSuitableMedia:(DRDevice*)device promptString:(NSString**)prompt;
 
 @end
+
+
+API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DiscRecordingUIResources.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DiscRecordingUIResources.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DiscRecordingUIResources.h	2020-02-29 04:25:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DiscRecordingUIResources.h	2020-06-13 21:04:34.000000000 -0400
@@ -22,6 +22,11 @@
 
 #import <Cocoa/Cocoa.h>
 #import <AvailabilityMacros.h>
+#include <Availability.h>
+
+
+API_UNAVAILABLE_BEGIN(ios)
+
 
 /*!
 	@const		DRBurnIcon
@@ -36,3 +41,7 @@
 	@discussion	The icon is available to applications through the @link //apple_ref/occ/instm/NSImage/imageNamed: -[NSImage imageNamed:] @/link method.
 */
 extern NSString* const DREraseIcon		AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER;
+
+
+API_UNAVAILABLE_END
+

```