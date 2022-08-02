#ImageKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h	2020-08-13 09:33:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h	2020-06-06 01:53:40.000000000 -0400
@@ -5,7 +5,6 @@
 //  Copyright 2008 Apple. All rights reserved.
 //
 
-#pragma once
 
 /*!
  @header IKImageBrowserCell
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2020-08-13 13:17:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2020-08-10 13:40:11.000000000 -0400
@@ -37,25 +37,25 @@
  @property delegate
  @abstract Delegate of the IKSaveOptions.
  */
-@property (assign,nonatomic) id delegate;
+@property (assign) id delegate;
 
 /*!
  @property imageProperties
  @abstract current imageProperties (respecting user UI selection).
  */
-@property (nonatomic, readonly) NSDictionary * imageProperties;
+@property (readonly) NSDictionary * imageProperties;
 
 /*!
  @property imageUTType
  @abstract current imageUTType (respecting user UI selection).
  */
-@property (nonatomic, readonly) NSString * imageUTType;
+@property (readonly) NSString * imageUTType;
 
 /*!
  @property userSelection
  @abstract information about the UI settings.
  */
-@property (nonatomic, readonly) NSDictionary * userSelection;
+@property (readonly) NSDictionary * userSelection;
 
 
 /*! 

```