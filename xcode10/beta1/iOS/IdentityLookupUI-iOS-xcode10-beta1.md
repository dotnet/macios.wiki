#IdentityLookupUI.framework
https://github.com/xamarin/xamarin-macios/pull/4281

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,24 @@
+//
+//  ILClassificationUIExtensionContext.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <IdentityLookup/IdentityLookup.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ILClassificationResponse;
+
+/// Represents a Classification UI extension request's context.
+IL_EXTERN API_AVAILABLE(ios(12.0))
+
+@interface ILClassificationUIExtensionContext : NSExtensionContext
+
+@property (nonatomic, getter=isReadyForClassificationResponse) BOOL readyForClassificationResponse;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,32 @@
+//
+//  ILClassificationUIExtensionViewController.h
+//  IdentityLookupUI
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ILClassificationUIExtensionContext;
+@class ILClassificationResponse;
+@class ILClassificationRequest;
+
+/// Represents a view controller to subclass for displaying classification UI
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILClassificationUIExtensionViewController : UIViewController
+
+/// The extension context to use for completing the classification request
+@property (nonatomic, readonly, strong) ILClassificationUIExtensionContext *extensionContext;
+
+/// Override to customize UI based on the classification request before the view is loaded
+- (void)prepareForClassificationRequest:(__kindof ILClassificationRequest *)request;
+
+/// Override to provide a classification response for the classification request
+- (ILClassificationResponse *)classificationResponseForRequest:(__kindof ILClassificationRequest *)request;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/IdentityLookupUI.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/IdentityLookupUI.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/IdentityLookupUI.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/IdentityLookupUI.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,11 @@
+//
+//  IdentityLookupUI.h
+//  IdentityLookupUI
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <IdentityLookupUI/ILClassificationUIExtensionContext.h>
+#import <IdentityLookupUI/ILClassificationUIExtensionViewController.h>

```