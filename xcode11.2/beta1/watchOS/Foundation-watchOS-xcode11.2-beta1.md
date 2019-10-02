#Foundation.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2019-09-11 21:43:51.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2019-09-26 05:48:19.000000000 -0400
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
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInvocation.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInvocation.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInvocation.h	2019-09-11 21:45:29.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInvocation.h	2019-09-26 05:50:05.000000000 -0400
@@ -10,15 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 NS_SWIFT_UNAVAILABLE("NSInvocation and related APIs not available")
-@interface NSInvocation : NSObject {
-@private
-    void *_frame;
-    void *_retdata;
-    id _signature;
-    id _container;
-    uint8_t _retainedArgs;
-    uint8_t _reserved[15];
-}
+@interface NSInvocation : NSObject
 
 + (NSInvocation *)invocationWithMethodSignature:(NSMethodSignature *)sig;
 
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMethodSignature.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMethodSignature.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMethodSignature.h	2019-09-11 21:45:28.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMethodSignature.h	2019-09-26 05:50:04.000000000 -0400
@@ -8,14 +8,6 @@
 
 NS_SWIFT_UNAVAILABLE("NSInvocation and related APIs not available")
 @interface NSMethodSignature : NSObject
-#if !__OBJC2__
-{
-@private
-    void *_private;
-    void *_reserved[5];
-    unsigned long _flags;
-}
-#endif
 
 + (nullable NSMethodSignature *)signatureWithObjCTypes:(const char *)types;
 
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h	2019-09-11 23:16:14.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h	2019-09-27 07:02:15.000000000 -0400
@@ -385,14 +385,14 @@
     NSURLBookmarkCreationPreferFileIDResolution API_DEPRECATED("Not supported", macos(10.6,10.9), ios(4.0,7.0), watchos(2.0,2.0), tvos(9.0,9.0)) = ( 1UL << 8 ), /* This option does nothing and has no effect on bookmark resolution */
     NSURLBookmarkCreationMinimalBookmark = ( 1UL << 9 ), /* creates bookmark data with "less" information, which may be smaller but still be able to resolve in certain ways */
     NSURLBookmarkCreationSuitableForBookmarkFile = ( 1UL << 10 ), /* include the properties required by writeBookmarkData:toURL:options: in the bookmark data created */
-    NSURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 11 ), /* include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched */
-    NSURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 12 ), /* if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted */
+    NSURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 11 ), /* include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched */
+    NSURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 12 ), /* if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted */
 } API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 typedef NS_OPTIONS(NSUInteger, NSURLBookmarkResolutionOptions) {
     NSURLBookmarkResolutionWithoutUI = ( 1UL << 8 ), /* don't perform any user interaction during bookmark resolution */
     NSURLBookmarkResolutionWithoutMounting = ( 1UL << 9 ), /* don't mount a volume during bookmark resolution */
-    NSURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 10 ) /* use the secure information included at creation time to provide the ability to access the resource in a sandboxed process */
+    NSURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 10 ) /* use the secure information included at creation time to provide the ability to access the resource in a sandboxed process */
 } API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 typedef NSUInteger NSURLBookmarkFileCreationOptions;
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2019-09-11 21:45:29.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2019-09-26 05:50:05.000000000 -0400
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