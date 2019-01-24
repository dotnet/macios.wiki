#Social.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/SLComposeServiceViewController.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/SLComposeServiceViewController.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/SLComposeServiceViewController.h	2018-10-19 17:06:44.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/SLComposeServiceViewController.h	2019-01-22 12:27:19.000000000 -0500
@@ -16,10 +16,10 @@
 
 
 #if TARGET_OS_IPHONE
-SOCIAL_CLASS_AVAILABLE_IOS(8_0)
+API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos)
 @interface SLComposeServiceViewController : UIViewController <UITextViewDelegate>
 #else
-SOCIAL_CLASS_AVAILABLE_MAC(10_10)
+API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios)
 @interface SLComposeServiceViewController : NSViewController <NSTextViewDelegate>
 #endif
 
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/Social.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/Social.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/Social.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Social.framework/Headers/Social.h	2019-01-22 12:26:40.000000000 -0500
@@ -8,6 +8,7 @@
 #import <Social/SLServiceTypes.h>
 #import <Social/SLRequest.h>
 #import <Social/SLComposeServiceViewController.h>
+
 #if TARGET_OS_IPHONE
 #import <Social/SLComposeViewController.h>
 #import <Social/SLComposeSheetConfigurationItem.h>

```