#CoreAudioKit.framework
https://github.com/xamarin/xamarin-macios/pull/15418

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericViewController.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericViewController.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericViewController.h	2022-05-31 15:01:47.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericViewController.h	2022-06-17 11:24:14.000000000 -0400
@@ -23,7 +23,6 @@
 @interface AUGenericViewController : AUViewControllerBase
 
 @property (nonatomic, strong, nullable) AUAudioUnit *auAudioUnit;
-@property (nonatomic, strong, nullable) AUViewColor *tintColor;
 
 @end
 

```
