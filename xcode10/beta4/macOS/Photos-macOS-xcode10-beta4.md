#Photos.framework
https://github.com/xamarin/xamarin-macios/pull/4484

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2018-06-25 23:33:10.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2018-07-09 00:44:06.000000000 +0200
@@ -43,6 +43,12 @@
  @param previewImage A rendered project preview, expected dimensions are 1024x1024.
  */
 - (void)setProjectPreviewImage:(NSImage *)previewImage API_AVAILABLE(macos(10.14));
+
+/**
+ Removes the specified assets from the project.
+ @param assets A collection of PHAsset objects to be removed from the project.
+ */
+- (void)removeAssets:(id<NSFastEnumeration>)assets API_AVAILABLE(macos(10.14)) NS_REFINED_FOR_SWIFT;
 @end
 
 NS_ASSUME_NONNULL_END

```