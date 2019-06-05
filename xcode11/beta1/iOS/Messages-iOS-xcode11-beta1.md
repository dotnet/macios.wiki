#Messages.framework

``` diff
diff -ruN /tmp/56682-11169/Messages.framework/Headers/MSMessagesAppViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessagesAppViewController.h
--- /tmp/56682-11169/Messages.framework/Headers/MSMessagesAppViewController.h	2019-06-05 16:01:47.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Messages.framework/Headers/MSMessagesAppViewController.h	2019-06-01 13:39:50.000000000 -0700
@@ -87,7 +87,7 @@
 
 /*!
  @method     didBecomeActiveWithConversation:
- @abstract   Called when the extension has become active active.
+ @abstract   Called when the extension has become active.
  @param      conversation   The current conversation.
  */
 - (void)didBecomeActiveWithConversation:(MSConversation *)conversation;

```