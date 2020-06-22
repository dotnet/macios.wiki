#ImageKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2020-02-29 04:37:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2020-06-09 06:48:10.000000000 -0400
@@ -37,25 +37,25 @@
  @property delegate
  @abstract Delegate of the IKSaveOptions.
  */
-@property (assign) id delegate;
+@property (assign,nonatomic) id delegate;
 
 /*!
  @property imageProperties
  @abstract current imageProperties (respecting user UI selection).
  */
-@property (readonly) NSDictionary * imageProperties;
+@property (nonatomic, readonly) NSDictionary * imageProperties;
 
 /*!
  @property imageUTType
  @abstract current imageUTType (respecting user UI selection).
  */
-@property (readonly) NSString * imageUTType;
+@property (nonatomic, readonly) NSString * imageUTType;
 
 /*!
  @property userSelection
  @abstract information about the UI settings.
  */
-@property (readonly) NSDictionary * userSelection;
+@property (nonatomic, readonly) NSDictionary * userSelection;
 
 
 /*! 

```