#ImageKit.framework
https://github.com/xamarin/xamarin-macios/pull/10914
``` diff
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2021-02-12 12:28:24.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKSaveOptions.h	2021-02-25 11:13:43.000000000 -0500
@@ -78,6 +78,14 @@
 - (void)addSaveOptionsToView: (NSView *)view;
 #endif
 
+#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_11_3
+/*!
+ @property rememberLastSetting
+ @abstract If set, the last used UI choices are preserved for the next time IKSaveOptions is used. [default is YES]
+ */
+@property (assign,nonatomic) BOOL rememberLastSetting;
+#endif
+
 @end
     
 #endif

```