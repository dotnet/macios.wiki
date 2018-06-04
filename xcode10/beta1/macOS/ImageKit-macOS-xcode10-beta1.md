#ImageKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2018-05-15 14:12:09.000000000 -0700
@@ -5,10 +5,12 @@
 //  Copyright 2008 Apple Inc.. All rights reserved.
 //
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_6
+#ifndef IKCameraDeviceView_h
+#define IKCameraDeviceView_h
 
 #import <Cocoa/Cocoa.h>
 #import <ImageCaptureCore/ImageCaptureCore.h>
+#import <ImageKit/ImageKitBase.h>
 
 @class IKCameraDeviceView;
 
@@ -65,7 +67,7 @@
  @class IKCameraDeviceView
  @abstract IKCameraDeviceView displays content of a Image Capture supported camera.
  */
-
+IK_CLASS_AVAILABLE(10.6)
 @interface IKCameraDeviceView : NSView
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h	2018-05-15 14:12:09.000000000 -0700
@@ -6,10 +6,12 @@
 //
 
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_6
+#ifndef IKDeviceBrowserView_h
+#define IKDeviceBrowserView_h
 
 #import <Cocoa/Cocoa.h>
 #import <ImageCaptureCore/ImageCaptureCore.h>
+#import <ImageKit/ImageKitBase.h>
 
 @class IKDeviceBrowserView;
 
@@ -51,6 +53,7 @@
  @abstract IKDeviceBrowserView displays Image Capture cameras and scanners.
  */
 
+IK_CLASS_AVAILABLE(10.6)
 @interface IKDeviceBrowserView : NSView
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserPanel.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserPanel.h	2018-05-15 14:12:09.000000000 -0700
@@ -18,6 +18,7 @@
 
 
 #import <AppKit/AppKit.h>
+#import <ImageKit/ImageKitBase.h>
 
 @class IKFilterBrowserView;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserView.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterBrowserView.h	2018-05-15 14:12:09.000000000 -0700
@@ -6,6 +6,8 @@
 
 #import <AppKit/AppKit.h>
 #import <QuartzCore/QuartzCore.h>
+#import <ImageKit/ImageKitBase.h>
+
 /*!
     @header IKFilterBrowserView
 	@copyright 2006 Apple Inc. All rights reserved.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUI.h	2018-05-15 14:12:09.000000000 -0700
@@ -41,7 +41,8 @@
 
 #import <Foundation/Foundation.h>
 #import <QuartzCore/QuartzCore.h>
-#import "IKFilterUIView.h"
+#import <ImageKit/ImageKitBase.h>
+#import <ImageKit/IKFilterUIView.h>
 
 /*!
     @const      IKUISizeFlavor
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUIView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUIView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUIView.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKFilterUIView.h	2018-05-15 14:12:09.000000000 -0700
@@ -12,7 +12,7 @@
 
 #import <AppKit/AppKit.h>
 #import <QuartzCore/QuartzCore.h>
-
+#import <ImageKit/ImageKitBase.h>
 
 @interface IKFilterUIView : NSView 
 {
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h	2018-05-15 14:12:09.000000000 -0700
@@ -12,6 +12,7 @@
  */
 
 #import <AppKit/AppKit.h>
+#import <ImageKit/ImageKitBase.h>
 
 
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_6
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserView.h	2018-05-15 14:12:09.000000000 -0700
@@ -11,6 +11,7 @@
 */
 
 #import <AppKit/AppKit.h>
+#import <ImageKit/ImageKitBase.h>
 
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5
 
@@ -168,7 +169,7 @@
   @abstract An IKImageBrowserView object is a view that display and browse images and movies. It supports scrolling and zooming.  
   @discussion The IKImageBrowserView is deprecated. Please switch to NSCollectionView.
  */
-API_DEPRECATED("Deprecated - Please use NSCollectionView instead", macos(10.5, 10.14))
+IK_API_DEPRECATED("Deprecated - Please use NSCollectionView instead", macos(10.5, 10.14))
 @interface IKImageBrowserView : NSView <NSDraggingSource> {
 @private
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageEditPanel.h	2018-05-15 14:12:09.000000000 -0700
@@ -5,10 +5,12 @@
     All rights reserved.
  */
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5
+#ifndef IKImageEditPanel_h
+#define IKImageEditPanel_h
 
 #import <AppKit/NSPanel.h>
 #import <ApplicationServices/ApplicationServices.h>
+#import <ImageKit/ImageKitBase.h>
 
 @class IKImageEditPanel;
 
@@ -71,6 +73,7 @@
  @class IKImageEditPanel
  @abstract The IKImageEditPanel class provides a panel, that is, a utility window that floats on top of document windows, optimized for image editing.
  */
+IK_CLASS_AVAILABLE(10.5)
 @interface IKImageEditPanel : NSPanel
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageView.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageView.h	2018-05-15 14:12:09.000000000 -0700
@@ -5,10 +5,12 @@
     All rights reserved.
  */
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5
+#ifndef IKImageView_h
+#define IKImageView_h
 
 #import <AppKit/NSView.h>
 #import <QuartzCore/QuartzCore.h>
+#import <ImageKit/ImageKitBase.h>
 
 extern NSString *const IKToolModeNone;
 extern NSString *const IKToolModeMove;
@@ -28,6 +30,7 @@
  @class IKImageView
  @abstract The IKImageView class provides an efficient way to display images in a view while at the same time supporting a number of image editing operations.
  */
+IK_CLASS_AVAILABLE(10.5)
 @interface IKImageView : NSView
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKPictureTaker.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKPictureTaker.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKPictureTaker.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKPictureTaker.h	2018-05-15 14:12:09.000000000 -0700
@@ -11,6 +11,7 @@
 */
 
 #import <AppKit/AppKit.h>
+#import <ImageKit/ImageKitBase.h>
 
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2018-05-15 14:12:09.000000000 -0700
@@ -6,17 +6,18 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <ImageKit/ImageKitBase.h>
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_5
+#ifndef IKSaveOptions_h
+#define IKSaveOptions_h
 
 @class IKSaveOptions;
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_6
+IK_CLASS_AVAILABLE(10.6)
 @interface NSObject(IKSaveOptionsDelegate)
 - (BOOL)saveOptions: (IKSaveOptions *)saveOptions
    shouldShowUTType: (NSString *)utType;
 @end
-#endif
 
 @class NSSavePanel, NSView;
 
@@ -24,6 +25,7 @@
  @class IKSaveOptions
  @abstract The IKSaveOptions class initializes, adds, and manages user interface options for saving image data.
  */
+IK_CLASS_AVAILABLE(10.5)
 @interface IKSaveOptions : NSObject
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h	2018-05-15 14:12:09.000000000 -0700
@@ -5,10 +5,12 @@
 //  Copyright 2008 Apple Inc.. All rights reserved.
 //
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_6
+#ifndef IKScannerView_h
+#define IKScannerView_h
 
 #import <Cocoa/Cocoa.h>
 #import <ImageCaptureCore/ImageCaptureCore.h>
+#import <ImageKit/ImageKitBase.h>
 
 @class IKScannerDeviceView;
 
@@ -98,6 +100,7 @@
  @class IKScannerDeviceView
  @abstract IKScannerDeviceView displays a UI to work with Image Capture supported scanners.
  */
+IK_CLASS_AVAILABLE(10.6)
 @interface IKScannerDeviceView : NSView 
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSlideshow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSlideshow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSlideshow.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSlideshow.h	2018-05-15 14:12:09.000000000 -0700
@@ -9,6 +9,7 @@
 
 #import <Foundation/Foundation.h>
 #import <ApplicationServices/ApplicationServices.h>
+#import <ImageKit/ImageKitBase.h>
 
 /*! 
  @protocol IKSlideshowDataSource
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitBase.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitBase.h	2018-05-15 14:12:09.000000000 -0700
@@ -0,0 +1,31 @@
+//
+//  ImageKit.h
+//  ImageKit
+//
+//  Copyright 2006-2018 Apple. All rights reserved.
+//
+#ifndef __IMAGEKITBASE__
+#define __IMAGEKITBASE__
+
+#include <os/availability.h>
+#include <TargetConditionals.h>
+
+#if IMAGEKIT_BUILDING_IMAGEKIT
+
+#	define IK_API_DEPRECATED(...)
+#	define IK_AVAILABLE(_macIntro)
+#	define IK_CLASS_AVAILABLE(_macIntro)
+#	define IK_ENUM_AVAILABLE(_macIntro)
+
+#else
+
+#	define IK_API_DEPRECATED API_DEPRECATED
+#	define IK_AVAILABLE(_macIntro)  NS_AVAILABLE_MAC(_macIntro)
+#	define IK_CLASS_AVAILABLE(_macIntro) NS_CLASS_AVAILABLE_MAC(_macIntro)
+#	define IK_ENUM_AVAILABLE(_macIntro) NS_ENUM_AVAILABLE_MAC(_macIntro)
+
+#endif
+
+#endif // __IMAGEKITBASE__
+
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitDeprecated.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitDeprecated.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitDeprecated.h	2018-02-26 21:25:33.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/ImageKitDeprecated.h	2018-05-15 14:12:09.000000000 -0700
@@ -6,8 +6,10 @@
 //
 
 #import <AvailabilityMacros.h>
+#import <ImageKit/ImageKitBase.h>
+
 @class NSString;
 
-extern NSString *const IKPictureTakerShowAddressBookPicture DEPRECATED_ATTRIBUTE; 
-extern NSString *const IKPictureTakerShowEmptyPicture       DEPRECATED_ATTRIBUTE;
+extern NSString *const IKPictureTakerShowAddressBookPicture 	DEPRECATED_ATTRIBUTE; 
+extern NSString *const IKPictureTakerShowEmptyPicture       	DEPRECATED_ATTRIBUTE;
 extern NSString *const IKPictureTakerCropAreaSizeKey			DEPRECATED_ATTRIBUTE;

```