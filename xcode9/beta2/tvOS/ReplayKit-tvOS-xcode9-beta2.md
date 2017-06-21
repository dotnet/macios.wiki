#ReplayKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2017-05-20 03:18:45.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2017-06-11 02:26:57.000000000 -0400
@@ -21,9 +21,7 @@
 
 @protocol RPBroadcastActivityViewControllerDelegate;
 @protocol RPBroadcastControllerDelegate;
-@protocol RPBroadcastViewControllerDelegate;
 @class RPBroadcastController;
-@class RPBroadcastViewController;
 
 /*! @class RPBroadcastActivityViewController
  @abstract View controller that presents the user with a list of broadcast services installed on the device.
@@ -86,8 +84,6 @@
 @property (nonatomic, weak) id<RPBroadcastControllerDelegate> delegate;
 /*  @abstract bundleID of the broadcast extension which was selected by the user. */
 @property (nonatomic, readonly) NSString *broadcastExtensionBundleID API_DEPRECATED("No longer supported",ios(10.0,11.0),tvos(10.0,11.0));
-/*  @abstract view controller for controlling broadcast service UI. */
-@property (nonatomic, readonly, nullable) RPBroadcastViewController *broadcastViewController API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 /*  @abstract Start the broadcast.
  @param error Optional error in the RPRecordingErrorCode domain. A nil error signifies that broadcasting has started successfully.
  */
@@ -128,19 +124,4 @@
 - (void)broadcastController:(RPBroadcastController *)broadcastController didUpdateBroadcastURL:(NSURL *)broadcastURL API_AVAILABLE(ios(11.0), tvos(11.0));
 @end
 
-/*! @class RPBroadcastViewController
- @abstract View controller that allows host app to present view from broadcast extension.
- */
-API_AVAILABLE(ios(11.0))
-@interface RPBroadcastViewController : UIViewController
-/* @abstract Delegate that is notified when the activity view controller is complete. */
-@property (nonatomic, weak, nullable) id<RPBroadcastViewControllerDelegate>delegate;
-@end
-
-API_AVAILABLE(ios(11.0))
-@protocol RPBroadcastViewControllerDelegate <NSObject>
-/* @abstract Called when the view controller is finished. */
-- (void)broadcastViewController:(RPBroadcastViewController *)broadcastViewController didFinishWithError:(nullable NSError *)error;
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-05-20 03:18:45.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-06-11 03:00:33.000000000 -0400
@@ -114,15 +114,5 @@
 - (void)finishBroadcastWithError:(NSError *)error;
 
 @end
-
-/*!
- @class RPBroadcastExtensionViewController
- @abstract Subclass this class to implement UIViewController for broadcast extension that can be presented by the host app during broadcast.
- */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos)
-@interface RPBroadcastExtensionViewController : UIViewController
-/*! @abstract Method that should be used to initialize super in subclass's init method */
-- (instancetype)initWithBroadcastHandler:(RPBroadcastHandler * _Nonnull)broadcastHandler;
-@end
 NS_ASSUME_NONNULL_END
 

```