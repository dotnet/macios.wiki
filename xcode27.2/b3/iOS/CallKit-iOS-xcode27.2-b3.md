#CallKit.framework

``` diff
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXCall.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXCall.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXCall.h	2026-08-15 22:35:47
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXCall.h	2026-10-04 01:44:43
@@ -6,6 +6,9 @@
 //
 
 #import <CallKit/CXBase.h>
+#if APPLE_FEATURE_CALLNOTES && TARGET_OS_IOS && !TARGET_OS_MACCATALYST && !TARGET_OS_VISION
+#import <CallKit/CXCallNotesStatus.h>
+#endif
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -18,6 +21,11 @@
 @property (nonatomic, readonly, assign, getter=isOnHold) BOOL onHold;
 @property (nonatomic, readonly, assign) BOOL hasConnected;
 @property (nonatomic, readonly, assign) BOOL hasEnded;
+
+#if APPLE_FEATURE_CALLNOTES && TARGET_OS_IOS && !TARGET_OS_MACCATALYST && !TARGET_OS_VISION
+/// Whether notes are currently being gathered for this call.
+@property (nonatomic, readonly, assign) CXCallNotesStatus callNotesStatus API_AVAILABLE(ios(27.0));
+#endif
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.h	2026-08-15 22:35:46
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.h	2026-10-04 01:44:41
@@ -26,6 +26,10 @@
 #endif
 #import <CallKit/CXProvider.h>
 #import <CallKit/CXProviderConfiguration.h>
+#if APPLE_FEATURE_CALLNOTES && TARGET_OS_IOS && !TARGET_OS_MACCATALYST && !TARGET_OS_VISION
+#import <CallKit/CXCallNotesStatus.h>
+#import <CallKit/CXSetCallNotesAction.h>
+#endif
 #import <CallKit/CXCall.h>
 #import <CallKit/CXCallObserver.h>
 #import <CallKit/CXCallController.h>

```