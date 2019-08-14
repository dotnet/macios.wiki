# FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/6759

``` diff
diff -ruN /tmp/95550-21666/FileProviderUI.framework/Headers/FPUIActionExtensionController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionController.h
--- /tmp/95550-21666/FileProviderUI.framework/Headers/FPUIActionExtensionController.h	2019-07-02 15:21:53.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FPUIActionExtensionController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,28 +0,0 @@
-//
-//  FPUIActionExtensionController.h
-//  FileProviderUI
-//
-//  Created by Rony Fadel on 3/21/19.
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <FileProvider/FileProvider.h>
-#import <FileProviderUI/FPUIBase.h>
-#import <FileProviderUI/FPUIActionExtensionContext.h>
-
-@class FPUIActionExtensionContext;
-
-NS_ASSUME_NONNULL_BEGIN
-
-FPUI_AVAILABLE(ios(13.0), macos(10.15))
-@interface FPUIActionExtensionController : NSObject
-
-@property (nonatomic, readonly, strong) FPUIActionExtensionContext *extensionContext;
-
-// To be overridden by the subclass
-- (NSProgress *_Nullable)performActionWithIdentifier:(FPUIActionIdentifier)actionIdentifier itemIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers NS_SWIFT_NAME( perform(_:itemIdentifiers:) );
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /tmp/95550-21666/FileProviderUI.framework/Headers/FileProviderUI.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FileProviderUI.h
--- /tmp/95550-21666/FileProviderUI.framework/Headers/FileProviderUI.h	2019-07-02 15:21:53.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProviderUI.framework/Headers/FileProviderUI.h	2019-06-22 06:40:12.000000000 -0400
@@ -8,6 +8,5 @@
 #import <Foundation/Foundation.h>
 
 #import <FileProviderUI/FPUIBase.h>
-#import <FileProviderUI/FPUIActionExtensionController.h>
 #import <FileProviderUI/FPUIActionExtensionViewController.h>
 #import <FileProviderUI/FPUIActionExtensionContext.h>

```