# Photos.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	2017-05-23 21:55:49.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAsset.h	2017-06-13 22:48:13.000000000 -0400
@@ -38,6 +38,9 @@
 // a hidden asset will be excluded from moment collections, but may still be included in other smart or regular album collections
 @property (nonatomic, assign, readonly, getter=isHidden) BOOL hidden;
 
+// for UI to hide the failure
+@property (nonatomic, assign, readonly, getter=isSyncFailureHidden) BOOL syncFailureHidden;
+
 @property (nonatomic, assign, readonly, getter=isFavorite) BOOL favorite;
 
 @property (nonatomic, assign, readonly) PHAssetSourceType sourceType NS_AVAILABLE(10_13, 9_0);
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h	2017-05-23 21:55:49.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/Photos.h	2017-06-13 22:48:13.000000000 -0400
@@ -11,6 +11,7 @@
 #import <Photos/PHAsset.h>
 #import <Photos/PHLivePhoto.h>
 
+#import <Photos/PHChange.h>
 #import <Photos/PHFetchOptions.h>
 #import <Photos/PHFetchResult.h>
 

```