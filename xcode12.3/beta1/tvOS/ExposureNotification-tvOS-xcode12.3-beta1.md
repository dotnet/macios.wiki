#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-10-13 06:50:04.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-11-10 17:14:37.000000000 -0500
@@ -34,10 +34,10 @@
 #endif
 
 /// Indicates the platforms this API is available for version 1 of the API. Used for non-exportable items, such as typedefs.
-#define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
+#define EN_API_AVAILABLE			API_AVAILABLE( ios( 12.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
 /// Indicates the platforms this API is available for version 2 of the API. Used for non-exportable items, such as typedefs.
-#define EN_API_AVAILABLE_V2			API_AVAILABLE( ios( 13.7 ) ) API_UNAVAILABLE(macos, tvos, watchos)
+#define EN_API_AVAILABLE_V2			API_AVAILABLE( ios( 12.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
 /// Indicates the platforms this API is available for version 1 of the API and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )

```