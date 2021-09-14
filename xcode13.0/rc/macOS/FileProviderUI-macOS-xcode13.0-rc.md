#FileProviderUI.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h	2021-08-07 05:22:24.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h	2021-08-03 21:51:54.000000000 -0400
@@ -14,18 +14,17 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-extern NSString *const FPUIErrorDomain API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macCatalyst, tvos);
+extern NSString *const FPUIErrorDomain API_AVAILABLE(ios(11.0)) __TVOS_UNAVAILABLE;
 
 typedef NSString * FPUIActionIdentifier NS_EXTENSIBLE_STRING_ENUM;
 
 typedef NS_ENUM(NSUInteger, FPUIExtensionErrorCode) {
     FPUIExtensionErrorCodeUserCancelled,
     FPUIExtensionErrorCodeFailed,
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macCatalyst, tvos);
+} API_AVAILABLE(ios(11.0)) __TVOS_UNAVAILABLE;
 
 
 FPUI_AVAILABLE(ios(11.0), macos(10.15))
-API_UNAVAILABLE(macCatalyst)
 @interface FPUIActionExtensionContext : NSExtensionContext
 
 @property (readonly, copy, nullable) NSFileProviderDomainIdentifier domainIdentifier;
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h	2021-08-07 05:22:24.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h	2021-08-03 21:51:54.000000000 -0400
@@ -24,7 +24,6 @@
 NS_ASSUME_NONNULL_BEGIN
 
 FPUI_AVAILABLE(ios(11.0), macos(10.15))
-API_UNAVAILABLE(macCatalyst)
 #if TARGET_OS_OSX
 @interface FPUIActionExtensionViewController : NSViewController
 #else

```