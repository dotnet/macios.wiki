#QuickLook.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h	2017-07-14 20:11:06.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h	2017-07-27 23:49:06.000000000 -0400
@@ -18,6 +18,7 @@
 NS_CLASS_AVAILABLE_IOS(11_0) QL_EXPORT @interface QLFileThumbnailRequest : NSObject
 
 @property (nonatomic, readonly) CGSize maximumSize;
+@property (nonatomic, readonly) CGSize minimumSize;
 @property (nonatomic, readonly) CGFloat scale;
 @property (nonatomic, copy, readonly) NSURL* fileURL;
 

```