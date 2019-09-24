#Foundation.framework

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2019-09-03 21:27:54.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2019-08-17 01:41:09.000000000 -0400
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
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2019-09-05 18:36:38.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2019-08-17 01:41:11.000000000 -0400
@@ -72,6 +72,11 @@
 */
 @property (nullable, weak) id<NSUserActivityDelegate> delegate;
 
+/*  A string that identifies the content of this NSUserActivity, for matching against existing documents when re-opening to see if they are the same.
+    Setting this property is optional and does not automatically set .needsSave to YES.
+ */
+@property (nullable, copy) NSString* targetContentIdentifier API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 /* Marks the receiver as the activity currently in use by the user, for example, the activity associated with the active window. A newly created activity is eligible for continuation on another device after the first time it becomes current.
 */
 - (void)becomeCurrent;

```