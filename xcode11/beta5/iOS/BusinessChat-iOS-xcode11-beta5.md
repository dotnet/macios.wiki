#BusinessChat.framework

``` diff
diff -ruN /tmp/13627-3954/BusinessChat.framework/Headers/BCChatButton.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h
--- /tmp/13627-3954/BusinessChat.framework/Headers/BCChatButton.h	2019-07-29 14:46:22.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h	2019-07-25 17:47:34.000000000 -0400
@@ -6,7 +6,7 @@
 //
 
 #import <TargetConditionals.h>
-#if TARGET_OS_OSX && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_OSX && !TARGET_OS_MACCATALYST
 #import <Cocoa/Cocoa.h>
 #else
 #import <UIKit/UIKit.h>
@@ -23,7 +23,7 @@
  BCChatButton is a button allowing users to initiate a conversation with a business.
  */
 API_AVAILABLE(macos(10.13.4), ios(11.3))
-#if TARGET_OS_OSX && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_OSX && !TARGET_OS_MACCATALYST
 @interface BCChatButton : NSControl
 #else
 @interface BCChatButton : UIControl

```