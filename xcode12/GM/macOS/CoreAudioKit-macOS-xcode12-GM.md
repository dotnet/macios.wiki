#CoreAudioKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h	2020-08-13 13:16:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h	2020-08-10 13:39:34.000000000 -0400
@@ -71,7 +71,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.12), ios(9.0)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(watchos)
 @interface AUAudioUnit (AUAudioUnit_ViewController)
 /*!	@method	requestViewControllerWithCompletionHandler:
 	@brief	Obtains an audio unit's view controller (and thereby a view).

```