#ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/4249

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2018-04-27 20:22:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2018-05-30 21:11:30.000000000 -0700
@@ -124,4 +124,15 @@
 - (void)broadcastController:(RPBroadcastController *)broadcastController didUpdateBroadcastURL:(NSURL *)broadcastURL API_AVAILABLE(ios(11.0), tvos(11.0));
 @end
 
+/*! @class RPBroadcastPickerView
+ @abstract View that presents the user with a button for starting iOS system broadcast using preferred broadcast service.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos)
+@interface RPBroadcastPickerView : UIView <NSCoding>
+/*  @abstract Bundle identifier of extension that should be used for broadcast. Default is nil which means that all extensions will be presented */
+@property (nonatomic, strong, nullable) NSString *preferredExtension;
+/*  @abstract Indicates whether the Microphone button is visible in broadcast picker view. Default is YES. */
+@property (nonatomic, assign) BOOL showsMicrophoneButton;
+@end
+
 NS_ASSUME_NONNULL_END

```