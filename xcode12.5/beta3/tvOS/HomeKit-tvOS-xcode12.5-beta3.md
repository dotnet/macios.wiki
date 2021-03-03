#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2021-02-15 02:32:15.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2021-02-25 02:53:01.000000000 -0500
@@ -30,7 +30,6 @@
 #import <HomeKit/HMCharacteristicEvent.h>
 #import <HomeKit/HMLocationEvent.h>
 #import <HomeKit/HMCalendarEvent.h>
-#import <HomeKit/HMCalendarEvent.h>
 
 #import <HomeKit/HMEventTrigger.h>
 #import <HomeKit/HMError.h>
@@ -61,4 +60,3 @@
 
 #import <HomeKit/HMCameraSettingsControl.h>
 #import <HomeKit/HMCameraAudioControl.h>
-

```