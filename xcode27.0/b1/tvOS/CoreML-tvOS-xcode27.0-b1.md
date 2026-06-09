#CoreML.framework

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h	2026-04-18 19:48:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelConfiguration.h	2026-06-04 00:17:08
@@ -75,6 +75,8 @@
 
 API_AVAILABLE(macos(15.0), ios(18.0), watchos(11.0), tvos(18.0))
 ML_EXPORT
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wobjc-duplicate-category-definition"
 @interface MLModelConfiguration (MultiFunctions)
 
 /// Function name that `MLModel` will use.
@@ -90,5 +92,6 @@
 @property (readwrite, nullable, copy, nonatomic) NSString *functionName API_AVAILABLE(macos(15.0), ios(18.0), watchos(11.0), tvos(18.0));
 
 @end
+#pragma clang diagnostic pop
 
 NS_ASSUME_NONNULL_END

```