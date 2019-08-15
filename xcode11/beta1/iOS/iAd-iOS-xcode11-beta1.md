# iAd.framework
https://github.com/xamarin/xamarin-macios/pull/6780

``` diff
diff -ruN /tmp/68177-12107/iAd.framework/Headers/UIViewControlleriAdAdditions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h
--- /tmp/68177-12107/iAd.framework/Headers/UIViewControlleriAdAdditions.h	2019-06-05 16:45:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h	2019-06-01 13:42:55.000000000 -0700
@@ -99,7 +99,7 @@
  * disabled, the view controller's content view will remain embedded - that operation
  * will not be reversed.
  */
-@property (nullable, nonatomic, retain, readonly) UIView *originalContentView NS_DEPRECATED_IOS(7_0, 10_0);
+@property (nullable, nonatomic, strong, readonly) UIView *originalContentView NS_DEPRECATED_IOS(7_0, 10_0);
 
 /*!
  * @property presentingFullScreenAd

```