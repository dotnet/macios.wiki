#Intents.framework
## Alex

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h	2017-08-04 23:31:56.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpatialEventTrigger.h	2018-01-11 11:27:51.000000000 -0500
@@ -14,7 +14,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macosx(10.13), ios(11.0), watchos(4.0))
-@interface INSpatialEventTrigger : NSObject
+@interface INSpatialEventTrigger : NSObject <NSSecureCoding>
 
 - (instancetype)initWithPlacemark:(CLPlacemark *)placemark event:(INSpatialEvent)event;
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2017-08-04 23:31:56.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2018-01-11 11:27:51.000000000 -0500
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.2))
-@interface INSpeakableString : NSObject <INSpeakable>
+@interface INSpeakableString : NSObject <INSpeakable, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
 

```