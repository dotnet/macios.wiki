#Photos.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2017-07-13 21:58:53.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2017-07-28 01:48:48.000000000 -0400
@@ -8,6 +8,8 @@
 #ifndef Photos_PhotosTypes_h
 #define Photos_PhotosTypes_h
 
+#import <Foundation/Foundation.h>
+
 #pragma mark - PHCollectionListTypes
 
 typedef NS_ENUM(NSInteger, PHImageContentMode) {

```