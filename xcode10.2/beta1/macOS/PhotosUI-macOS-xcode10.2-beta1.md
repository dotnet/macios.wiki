#PhotosUI.framework
https://github.com/xamarin/xamarin-macios/pull/5484

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h	2018-09-24 21:16:03.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PhotosUITypes.h	2019-01-16 07:02:16.000000000 -0500
@@ -40,3 +40,6 @@
 extern PHProjectCategory const PHProjectCategorySlideshow API_AVAILABLE(macos(10.14)); // value: slideshow
 extern PHProjectCategory const PHProjectCategoryWallDecor API_AVAILABLE(macos(10.14)); // value: walldecor
 extern PHProjectCategory const PHProjectCategoryOther API_AVAILABLE(macos(10.14)); // value: other
+/// PHProjectCategoryUndefined is used to indicate that -[PHProjectExtensionController typeDescriptionDataSourceForCategory:invalidator:]
+/// should return the data source which provides all project types descriptions.
+extern PHProjectCategory const PHProjectCategoryUndefined API_AVAILABLE(macos(10.14.2)); // value: undefined

```