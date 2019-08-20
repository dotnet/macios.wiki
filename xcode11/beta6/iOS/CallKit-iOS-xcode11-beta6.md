# CallKit.framework
https://github.com/xamarin/xamarin-macios/pull/6798

``` diff
diff -ruN /tmp/91619-30413/CallKit.framework/Headers/CXProvider.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXProvider.h
--- /tmp/91619-30413/CallKit.framework/Headers/CXProvider.h	2019-08-19 19:25:47.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXProvider.h	2019-08-08 04:09:12.000000000 -0400
@@ -76,9 +76,6 @@
 CX_EXTERN API_AVAILABLE(ios(10.0), macCatalyst(13.0)) API_UNAVAILABLE( tvos) API_UNAVAILABLE(macos, watchos)
 @interface CXProvider : NSObject
 
-/// In some regions, this functionality may not be supported. Query this value to determine whether your application is allowed to use CXProvider or not.
-@property (class, readonly, getter=isSupported) BOOL supported API_AVAILABLE(ios(13.0));
-
 /// Initialize a new provider instance with the supplied configuration
 - (instancetype)initWithConfiguration:(CXProviderConfiguration *)configuration NS_DESIGNATED_INITIALIZER;
 - (instancetype)init NS_UNAVAILABLE;

```