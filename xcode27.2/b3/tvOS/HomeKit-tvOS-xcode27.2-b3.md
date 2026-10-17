#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2026-08-12 00:07:48
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2026-09-13 23:13:34
@@ -14,7 +14,7 @@
 
 /*!
  * @brief This enumeration describes the possible error constants that can be
- *        returned from the the HomeKit APIs.
+ *        returned from the HomeKit APIs.
  */
 typedef NS_ENUM(NSInteger, HMErrorCode) {
     HMErrorCodeUnexpectedError API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) = -1,

```