#Foundation.framework

``` diff
diff -ruN /tmp/343-10916/Foundation.framework/Headers/Foundation.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h
--- /tmp/343-10916/Foundation.framework/Headers/Foundation.h	2019-08-19 19:27:42.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2019-08-06 21:05:02.000000000 -0400
@@ -128,7 +128,16 @@
 #import <Foundation/NSURLSession.h>
 #import <Foundation/NSUserActivity.h>
 #import <Foundation/NSUUID.h>
-#endif
+
+#endif /* TARGET_OS_OSX || TARGET_OS_IPHONE */
+
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
+
+#import <Foundation/NSAffineTransform.h>
+#import <Foundation/NSAppleScript.h>
+#import <Foundation/NSGeometry.h>
+
+#endif /* TARGET_OS_OSX || TARGET_OS_MACCATALYST */
 
 #if TARGET_OS_OSX
 
@@ -138,7 +147,6 @@
 #import <Foundation/NSConnection.h>
 #import <Foundation/NSDistantObject.h>
 #import <Foundation/NSDistributedNotificationCenter.h>
-#import <Foundation/NSGeometry.h>
 #import <Foundation/NSPortCoder.h>
 #import <Foundation/NSPortMessage.h>
 #import <Foundation/NSPortNameServer.h>
@@ -153,14 +161,12 @@
 #import <Foundation/NSURLDownload.h>
 #import <Foundation/NSURLHandle.h>
 
-#endif
+#endif /* TARGET_OS_OSX */
 
 #if TARGET_OS_OSX
 
-#import <Foundation/NSAffineTransform.h>
 #import <Foundation/NSAppleEventDescriptor.h>
 #import <Foundation/NSAppleEventManager.h>
-#import <Foundation/NSAppleScript.h>
 #import <Foundation/NSClassDescription.h>
 #import <Foundation/NSDistributedLock.h>
 #import <Foundation/NSGarbageCollector.h>
@@ -181,6 +187,6 @@
 #import <Foundation/NSUserNotification.h>
 #import <Foundation/NSUserScriptTask.h>
 
-#endif
+#endif /* TARGET_OS_OSX */
 
 #import <Foundation/FoundationLegacySwiftCompatibility.h>

```