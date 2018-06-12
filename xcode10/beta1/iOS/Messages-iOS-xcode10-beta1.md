#Messages.framework
https://github.com/xamarin/xamarin-macios/pull/4230

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessageError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessageError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessageError.h	2018-05-11 19:02:33.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessageError.h	2018-05-31 01:40:36.000000000 -0700
@@ -24,4 +24,5 @@
     MSMessageErrorCodeURLExceedsMaxSize,
     MSMessageErrorCodeSendWithoutRecentInteraction NS_ENUM_AVAILABLE_IOS(11_0),
     MSMessageErrorCodeSendWhileNotVisible NS_ENUM_AVAILABLE_IOS(11_0),
+    MSMessageErrorCodeAPIUnavailableInPresentationContext NS_ENUM_AVAILABLE_IOS(12_0),
 } NS_ENUM_AVAILABLE_IOS(10_0);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessagesAppViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessagesAppViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessagesAppViewController.h	2018-05-11 19:02:33.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessagesAppViewController.h	2018-05-31 01:40:36.000000000 -0700
@@ -23,6 +23,18 @@
 } NS_ENUM_AVAILABLE_IOS(10_0);
 
 
+/*!
+ @enum       MSMessagesAppPresentationContext
+ @abstract   Describes the context for which the extension was launched
+ @constant   MSMessagesAppPresentationContextMessages   The extension was launched for presentation in Messages
+ @constant   MSMessagesAppPresentationContextMedia      The extension was launched for presentation over media content, such as a photo or camera feed
+ */
+typedef NS_ENUM(NSUInteger, MSMessagesAppPresentationContext) {
+    MSMessagesAppPresentationContextMessages,
+    MSMessagesAppPresentationContextMedia,
+} NS_ENUM_AVAILABLE_IOS(12_0);
+
+
 NS_AVAILABLE_IOS(11_0)
 @protocol MSMessagesAppTranscriptPresentation
 
@@ -53,6 +65,12 @@
 @property (nonatomic, assign, readonly) MSMessagesAppPresentationStyle presentationStyle;
 
 /*!
+ @property   presentationContext
+ @abstract   The context for which the extension was launched
+ */
+@property (nonatomic, readonly) MSMessagesAppPresentationContext presentationContext NS_AVAILABLE_IOS(12_0);
+
+/*!
  @method     requestPresentationStyle:
  @abstract   Requests that Messages transition the extension to the specified presentation style.
  @discussion When the current `presentationStyle` is `MSMessagesAppPresentationStyleTranscript`, a new instance of `MSMessagesAppViewController` will be instantiated with the requested presentation style if needed.

```