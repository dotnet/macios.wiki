#ImageKit.framework

``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h	2018-01-13 02:56:20.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKImageBrowserCell.h	2018-02-26 02:02:38.000000000 -0500
@@ -34,7 +34,7 @@
 @interface IKImageBrowserCell : NSObject
 {
 	__weak id                   _parent;
-	void* __strong              _ibCellReserved;
+	void*                       _ibCellReserved;
 }
 
 /*! 

```