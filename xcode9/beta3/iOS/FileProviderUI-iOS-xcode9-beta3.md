#FileProviderUI.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h	2017-06-11 02:06:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h	2017-06-30 02:29:44.000000000 -0400
@@ -14,12 +14,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-extern NSString *const FPUIErrorDomain API_AVAILABLE(ios(11.0)) __TVOS_PROHIBITED;
+extern NSString *const FPUIErrorDomain API_AVAILABLE(ios(11.0)) __TVOS_UNAVAILABLE;
 
 typedef NS_ENUM(NSUInteger, FPUIExtensionErrorCode) {
     FPUIExtensionErrorCodeUserCancelled,
     FPUIExtensionErrorCodeFailed,
-} API_AVAILABLE(ios(11.0)) __TVOS_PROHIBITED;
+} API_AVAILABLE(ios(11.0)) __TVOS_UNAVAILABLE;
 
 
 FPUI_AVAILABLE @interface FPUIActionExtensionContext : NSExtensionContext
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h	2017-06-11 02:06:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h	2017-06-30 02:29:44.000000000 -0400
@@ -19,10 +19,10 @@
 @property (nonatomic, readonly, strong) FPUIActionExtensionContext *extensionContext;
 
 // To be overridden by the subclass
-- (void)prepareForAuthentication;
+- (void)prepareForError:(NSError *)error NS_SWIFT_NAME( prepare(forError:) );
 
 // To be overridden by the subclass
-- (void)prepareForActionWithIdentifier:(NSString *)actionIdentifier itemIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers;
+- (void)prepareForActionWithIdentifier:(NSString *)actionIdentifier itemIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers NS_SWIFT_NAME( prepare(forAction:itemIdentifiers:) );
     
 @end
 

```