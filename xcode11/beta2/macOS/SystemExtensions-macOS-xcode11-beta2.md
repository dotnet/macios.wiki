#SystemExtensions.framework

``` diff
diff -ruN /tmp/62023-8627/SystemExtensions.framework/Headers/SystemExtensions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemExtensions.framework/Headers/SystemExtensions.h
--- /tmp/62023-8627/SystemExtensions.framework/Headers/SystemExtensions.h	2019-06-17 14:07:42.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemExtensions.framework/Headers/SystemExtensions.h	2019-06-08 16:21:21.000000000 -0400
@@ -14,6 +14,26 @@
 OS_EXPORT API_AVAILABLE(macos(10.15))
 NSErrorDomain const OSSystemExtensionErrorDomain;
 
+/*!
+ @brief A property of a Driver Extension bundle containing a message that tells
+ the user why the app is requesting to install it.
+
+ @discussion The 'OSBundleUsageDescription' key is required in your Driver
+ Extension if your app uses APIs that install them.
+ */
+OS_EXPORT API_AVAILABLE(macos(10.15))
+NSString* const OSBundleUsageDescriptionKey;
+
+/*!
+ @brief A property of a System Extension bundle containing a message that tells
+ the user why the app is requesting to install it.
+
+ @discussion The 'NSSystemExtensionUsageDescription' key is required in your
+ System Extension if your app uses APIs that install them.
+ */
+OS_EXPORT API_AVAILABLE(macos(10.15))
+NSString* const NSSystemExtensionUsageDescriptionKey;
+
 typedef NS_ERROR_ENUM(OSSystemExtensionErrorDomain, OSSystemExtensionErrorCode) {
     OSSystemExtensionErrorUnknown = 1,
     OSSystemExtensionErrorMissingEntitlement,

```