#SystemExtensions.framework

``` diff
diff -ruN /tmp/95550-21666/SystemExtensions.framework/Headers/SystemExtensions.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemExtensions.framework/Headers/SystemExtensions.h
--- /tmp/95550-21666/SystemExtensions.framework/Headers/SystemExtensions.h	2019-07-02 15:21:56.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemExtensions.framework/Headers/SystemExtensions.h	2019-06-24 22:44:40.000000000 -0400
@@ -223,6 +223,9 @@
 OS_EXPORT API_AVAILABLE(macos(10.15))
 @interface OSSystemExtensionManager : NSObject
 
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)new NS_UNAVAILABLE;
+
 @property (class, readonly) OSSystemExtensionManager *sharedManager;
 
 /*!

```