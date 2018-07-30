#Foundation.framework
https://github.com/xamarin/xamarin-macios/pull/4527

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h	2018-07-12 05:48:37.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileWrapper.h	2018-07-27 12:34:51.000000000 -0400
@@ -34,7 +34,7 @@
 } API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 NS_CLASS_AVAILABLE(10_0, 4_0)
-@interface NSFileWrapper : NSObject<NSCoding> {
+@interface NSFileWrapper : NSObject<NSSecureCoding> {
     @private
     NSDictionary *_fileAttributes;
     NSString *_preferredFileName;

```