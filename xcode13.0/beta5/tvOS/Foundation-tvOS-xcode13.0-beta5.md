#Foundation.framework
## chamons
``` diff
diff -ruN /Applications/Xcode_13.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h
--- /Applications/Xcode_13.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h	2021-07-22 14:18:51.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h	2021-08-06 23:44:43.000000000 -0400
@@ -245,11 +245,18 @@
 #else
 #  define NS_SWIFT_ASYNC_NAME(NAME)
 #endif
+
 #if __has_attribute(swift_attr)
-#  define NS_SWIFT_UI_ACTOR __attribute__((swift_attr("@UIActor")))
+#  define NS_SWIFT_MAIN_ACTOR __attribute__((swift_attr("@MainActor")))
+#  define NS_SWIFT_NONISOLATED __attribute__((swift_attr("nonisolated")))
 #else
-#  define NS_SWIFT_UI_ACTOR
+#  define NS_SWIFT_MAIN_ACTOR
+#  define NS_SWIFT_NONISOLATED
 #endif
+
+#define NS_SWIFT_UI_ACTOR NS_SWIFT_MAIN_ACTOR
+#define NS_SWIFT_ACTOR_INDEPENDENT NS_SWIFT_NONISOLATED
+
 #if __has_attribute(swift_async_error)
 #  define NS_SWIFT_ASYNC_NOTHROW __attribute__((swift_async_error(none)))
 #  define NS_SWIFT_ASYNC_THROWS_ON_TRUE(TRUE_PARAMETER_INDEX) __attribute__((swift_async_error(nonzero_argument, TRUE_PARAMETER_INDEX)))
diff -ruN /Applications/Xcode_13.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h
--- /Applications/Xcode_13.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h	2021-07-23 13:30:16.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h	2021-08-09 03:21:56.000000000 -0400
@@ -10,11 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@interface NSThread : NSObject  {
-@private
-    id _private;
-    uint8_t _bytes[44];
-}
+@interface NSThread : NSObject
 
 @property (class, readonly, strong) NSThread *currentThread;
 

```