# EventKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKObject.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKObject.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKObject.h	2020-03-09 19:12:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/EventKit.framework/Headers/EKObject.h	2020-06-18 10:56:46.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 
-
+NS_CLASS_AVAILABLE(10_8, 13_0)
 @interface EKObject : NSObject
 
 // Returns YES if this object or any sub-object (alarm, etc.) has uncommitted changes.

```