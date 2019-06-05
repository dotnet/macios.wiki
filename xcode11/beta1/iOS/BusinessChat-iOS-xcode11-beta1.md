#BusinessChat.framework

``` diff
diff -ruN /tmp/68177-12107/BusinessChat.framework/Headers/BCChatButton.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h
--- /tmp/68177-12107/BusinessChat.framework/Headers/BCChatButton.h	2019-06-05 16:44:56.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h	2019-06-01 13:44:16.000000000 -0700
@@ -6,7 +6,7 @@
 //
 
 #import <TargetConditionals.h>
-#if TARGET_OS_OSX
+#if TARGET_OS_OSX && !TARGET_OS_UIKITFORMAC
 #import <Cocoa/Cocoa.h>
 #else
 #import <UIKit/UIKit.h>
@@ -23,7 +23,7 @@
  BCChatButton is a button allowing users to initiate a conversation with a business.
  */
 API_AVAILABLE(macos(10.13.4), ios(11.3))
-#if TARGET_OS_OSX
+#if TARGET_OS_OSX && !TARGET_OS_UIKITFORMAC
 @interface BCChatButton : NSControl
 #else
 @interface BCChatButton : UIControl

```