# MessageUI.framework
https://github.com/xamarin/xamarin-macios/pull/6377

``` diff
diff -ruN /tmp/68177-12107/MessageUI.framework/Headers/MFMailComposeViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMailComposeViewController.h
--- /tmp/68177-12107/MessageUI.framework/Headers/MFMailComposeViewController.h	2019-06-05 16:44:50.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMailComposeViewController.h	2019-06-01 13:42:32.000000000 -0700
@@ -85,7 +85,7 @@
     @property   mailComposeDelegate
     @abstract   This property is the delegate for the MFMailComposeViewControllerDelegate method callbacks.
  */
-@property (nonatomic, nullable, assign) id<MFMailComposeViewControllerDelegate> mailComposeDelegate;
+@property (nonatomic, nullable, weak) id<MFMailComposeViewControllerDelegate> mailComposeDelegate;
 
 /*!
     @method     setSubject: 

```