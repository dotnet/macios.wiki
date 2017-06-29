#FileProviderUI.framework
## Alex
``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionContext.h	2017-05-30 01:53:41.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  FPUIActionExtensionContext.h
+//  FileProviderUI
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <FileProvider/FileProvider.h>
+#import <FileProviderUI/FPUIBase.h>
+#import <FileProviderUI/FPUIActionExtensionContext.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+extern NSString *const FPUIErrorDomain API_AVAILABLE(ios(11.0)) __TVOS_PROHIBITED;
+
+typedef NS_ENUM(NSUInteger, FPUIExtensionErrorCode) {
+    FPUIExtensionErrorCodeUserCancelled,
+    FPUIExtensionErrorCodeFailed,
+} API_AVAILABLE(ios(11.0)) __TVOS_PROHIBITED;
+
+
+FPUI_AVAILABLE @interface FPUIActionExtensionContext : NSExtensionContext
+
+@property (readonly, copy, nullable) NSFileProviderDomainIdentifier domainIdentifier;
+
+/// The extension should call this method when the action did terminate successfully.
+- (void)completeRequest;
+- (void)completeRequestReturningItems:(nullable NSArray *)items completionHandler:(void(^ __nullable)(BOOL expired))completionHandler NS_UNAVAILABLE;
+
+
+/// The extension should call this method when the action failed.
+/// The error's Domain should be FPUIErrorDomain and the code should be a value of type FPUIErrorCode.
+- (void)cancelRequestWithError:(NSError *)error;
+    
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionViewController.h	2017-05-30 01:53:41.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  FPUIActionExtensionViewController.h
+//  FileProviderUI
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+#import <FileProvider/FileProvider.h>
+
+#import <FileProviderUI/FPUIBase.h>
+#import <FileProviderUI/FPUIActionExtensionContext.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+FPUI_AVAILABLE @interface FPUIActionExtensionViewController : UIViewController
+
+@property (nonatomic, readonly, strong) FPUIActionExtensionContext *extensionContext;
+
+// To be overridden by the subclass
+- (void)prepareForAuthentication;
+
+// To be overridden by the subclass
+- (void)prepareForActionWithIdentifier:(NSString *)actionIdentifier itemIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers;
+    
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIBase.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIBase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIBase.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIBase.h	2017-05-30 01:53:41.000000000 -0400
@@ -0,0 +1,11 @@
+//
+//  DOCBase.h
+//  FileProviderUI
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <os/availability.h>
+
+#define FPUI_EXPORT __attribute__((visibility("default")))
+#define FPUI_AVAILABLE FPUI_EXPORT API_AVAILABLE(ios(11.0))
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FileProviderUI.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FileProviderUI.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FileProviderUI.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FileProviderUI.h	2017-05-30 01:53:41.000000000 -0400
@@ -0,0 +1,12 @@
+//
+//  FileProviderUI.h
+//  FileProviderUI
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <FileProviderUI/FPUIBase.h>
+#import <FileProviderUI/FPUIActionExtensionViewController.h>
+#import <FileProviderUI/FPUIActionExtensionContext.h>

```