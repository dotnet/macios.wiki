#AVKit.framework
## Alex PR3310

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h	2017-11-10 00:51:36.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h	2018-01-12 01:26:55.000000000 -0500
@@ -13,6 +13,25 @@
 
 @class AVDisplayCriteria;
 
+/*!
+	@constant	AVDisplayManagerModeSwitchStartNotification
+	@abstract	Posted when a display begins a display mode switch.
+ */
+AVKIT_EXTERN NSNotificationName const AVDisplayManagerModeSwitchStartNotification API_AVAILABLE(tvos(11.3));
+
+/*!
+	@constant	AVDisplayManagerModeSwitchEndNotification
+	@abstract	Posted when a display mode switch has completed.
+ */
+AVKIT_EXTERN NSNotificationName const AVDisplayManagerModeSwitchEndNotification API_AVAILABLE(tvos(11.3));
+
+/*!
+	@constant  AVDisplayManagerModeSwitchSettingsChangedNotification
+	@abstract	Posted when the user settings for display criteria matching have changed.
+ */
+AVKIT_EXTERN NSNotificationName const AVDisplayManagerModeSwitchSettingsChangedNotification API_AVAILABLE(tvos(11.3));
+
+
 API_AVAILABLE(tvos(11.2))
 @interface AVDisplayManager : NSObject
 
@@ -30,6 +49,12 @@
  */
 @property (nonatomic, readonly, getter = isDisplayModeSwitchInProgress) BOOL displayModeSwitchInProgress;
 
+/*!
+ @property	displayCriteriaMatchingEnabled
+ @abstract	True if the current user settings allow display mode switches to occur.
+ */
+@property (nonatomic, readonly, getter = isDisplayCriteriaMatchingEnabled) BOOL displayCriteriaMatchingEnabled API_AVAILABLE(tvos(11.3));
+
 @end
 
 NS_ASSUME_NONNULL_END

```