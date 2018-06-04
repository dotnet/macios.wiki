#Messages.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSConversation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSConversation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSConversation.h	2018-05-11 19:28:43.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSConversation.h	2018-05-31 01:41:12.000000000 -0700
@@ -45,12 +45,13 @@
 
 /*!
  @method     insertMessage:completionHandler:
- @abstract   Stages provided the MSMessage for sending.
+ @abstract   Stages the provided MSMessage object for sending.
  @discussion This method inserts a MSMessage object into the Messages input field,
  Subsequent calls to this method will replace any existing message on the input field. 
  If the message was successfully inserted on the input field, the completion handler
  will be called with a nil error parameter otherwise the error parameter will be
  populated with an NSError object describing the failure.
+ Calling this method when the presentation context is `MSMessagesAppPresentationContextMedia` will result in the completion handler getting called with an error object whose error code is `MSMessageErrorCodeAPIUnavailableInPresentationContext`.
  @param      message            The MSMessage instance describing the message to be sent.
  @param      completionHandler  A completion handler called when the message has been staged or if there was an error.
  */
@@ -67,6 +68,7 @@
 /*!
  @method     insertText:completionHandler:
  @abstract   The NSString instance provided in the text parameter is inserted into the Messages.app input field.
+ @discussion Calling this method when the presentation context is `MSMessagesAppPresentationContextMedia` will result in the completion handler getting called with an error object whose error code is `MSMessageErrorCodeAPIUnavailableInPresentationContext`.
  @param      text               The text to be inserted.
  @param      completionHandler  A completion handler called when the insert is complete.
  */
@@ -76,6 +78,7 @@
  @method     insertAttachment:withAlternateFilename:completionHandler:
  @abstract   The NSURL instance provided in the URL parameter is inserted into the Messages.app
  input field. This must be a file URL.
+ @discussion Calling this method when the presentation context is `MSMessagesAppPresentationContextMedia` will result in the completion handler getting called with an error object whose error code is `MSMessageErrorCodeAPIUnavailableInPresentationContext` if the attachment type is not an image type supported by `MSSticker`.
  @param      URL                The URL to the media file to be inserted.
  @param      filename           If you supply a string here, the message UI uses it for the attachment. Use an alternate filename to better describe the attachment or to make the name more readable.
  @param      completionHandler  A completion handler called when the insert is complete.
@@ -86,6 +89,7 @@
  @method     sendMessage:completionHandler:
  @abstract   Start sending a message
  @discussion This method begins sending the provided MSMessage. The app must be visible and have had a recent touch interaction since either last launch or last send to succeed. If the message started sending successfully, the completion handler will be called with a nil error parameter. Otherwise the error parameter will be populated with an NSError object describing the failure.
+ Calling this method when the presentation context is `MSMessagesAppPresentationContextMedia` will result in the completion handler getting called with an error object whose error code is `MSMessageErrorCodeAPIUnavailableInPresentationContext`.
  @param      message            The MSMessage instance describing the message to be sent.
  @param      completionHandler  A completion handler called when the message has been staged or if there was an error.
  */
@@ -94,6 +98,7 @@
 /*!
  @method     sendSticker:completionHandler:
  @abstract   Start sending a sticker
+ @discussion Calling this method when the presentation context is `MSMessagesAppPresentationContextMedia` will result in the completion handler getting called with an error object whose error code is `MSMessageErrorCodeAPIUnavailableInPresentationContext`.
  @param      sticker            The sticker to be inserted.
  @param      completionHandler  A completion handler called when the insert is complete.
  */
@@ -103,6 +108,7 @@
  @method     sendText:completionHandler:
  @abstract   Start sending text
  @discussion This method begins sending the provided NSString. The app must be visible and have had a recent touch interaction since either last launch or last send to succeed. If the message started sending successfully, the completion handler will be called with a nil error parameter. Otherwise the error parameter will be populated with an NSError object describing the failure.
+ Calling this method when the presentation context is `MSMessagesAppPresentationContextMedia` will result in the completion handler getting called with an error object whose error code is `MSMessageErrorCodeAPIUnavailableInPresentationContext`.
  @param      text               The text to be inserted.
  @param      completionHandler  A completion handler called when the insert is complete.
  */
@@ -112,6 +118,7 @@
  @method     sendAttachment:withAlternateFilename:completionHandler:
  @abstract   Start sending a file located at the provided URL. This must be a file URL.
  @discussion This method begins sending the file at the provided file URL. The app must be visible and have had a recent touch interaction since either last launch or last send to succeed. If the message started sending successfully, the completion handler will be called with a nil error parameter. Otherwise the error parameter will be populated with an NSError object describing the failure.
+ Calling this method when the presentation context is `MSMessagesAppPresentationContextMedia` will result in the completion handler getting called with an error object whose error code is `MSMessageErrorCodeAPIUnavailableInPresentationContext`.
  @param      URL                The URL to the media file to be inserted.
  @param      filename           If you supply a string here, the message UI uses it for the attachment. Use an alternate filename to better describe the attachment or to make the name more readable.
  @param      completionHandler  A completion handler called when the insert is complete.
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
@@ -103,7 +121,7 @@
 /*!
  @method     willSelectMessage:conversation:
  @abstract   Informs the extension that a new message will be selected in the conversation.
- @discussion This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript`.
+ @discussion This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript` or the `presentationContext` is `MSMessagesAppPresentationContextMedia`.
  @param      message    The message selected.
  @param      conversation    The conversation.
  */
@@ -112,7 +130,7 @@
 /*!
  @method     didSelectMessage:conversation:
  @abstract   Informs the extension that a new message has been selected in the conversation.
- @discussion This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript`.
+ @discussion This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript` or the `presentationContext` is `MSMessagesAppPresentationContextMedia`.
  @param      message    The message selected.
  @param      conversation    The conversation.
  */
@@ -121,7 +139,7 @@
 /*!
  @method     didReceiveMessage:conversation:
  @abstract   Informs the extension that a new message has arrived.
- @discussion This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript`.
+ @discussion This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript` or the `presentationContext` is `MSMessagesAppPresentationContextMedia`.
  @param      message    The message received.
  @param      conversation    The conversation.
  */
@@ -130,7 +148,7 @@
 /*!
  @method     didStartSendingMessage:conversation:
  @abstract   Informs the extension that the message send has been triggered.
- @discussion This is called when a user interaction with Messages start the message send process. It does not guarantee the message will be successfully sent or delivered. This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript`.
+ @discussion This is called when a user interaction with Messages start the message send process. It does not guarantee the message will be successfully sent or delivered. This method will not be called when the `presentationStyle` is `MSMessagesAppPresentationStyleTranscript` or the `presentationContext` is `MSMessagesAppPresentationContextMedia`.
  @param      message    The message being sent.
  @param      conversation    The conversation the message belongs to.
  */
@@ -139,7 +157,7 @@
 /*!
  @method     didCancelSendingMessage:conversation:
  @abstract   Informs the extension that the user has removed the message from the input field.
- @discussion This method will not be called when the `presentationStyle` is MSMessagesAppPresentationStyleTranscript.
+ @discussion This method will not be called when the `presentationStyle` is MSMessagesAppPresentationStyleTranscript or the `presentationContext` is `MSMessagesAppPresentationContextMedia`.
  @param      message    The message sent.
  @param      conversation    The conversation.
  */

```