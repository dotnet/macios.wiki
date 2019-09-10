#Intents.framework

``` diff
diff -ruN /tmp/4000-14591/Intents.framework/Headers/INUserContext.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h
--- /tmp/4000-14591/Intents.framework/Headers/INUserContext.h	2019-09-10 16:32:06.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h	2019-08-19 22:39:28.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(tvos, macosx)
-@interface INUserContext : NSObject
+@interface INUserContext : NSObject<NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
 

```