#ExtensionKit.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXAppExtensionBrowserViewController.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXAppExtensionBrowserViewController.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXAppExtensionBrowserViewController.h	2022-08-05 12:41:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXAppExtensionBrowserViewController.h	1969-12-31 18:00:00.000000000 -0600
@@ -1,33 +0,0 @@
-//
-//  EXAppExtensionBrowserViewController.h
-//  ExtensionKit
-//
-
-#import <ExtensionFoundation/ExtensionFoundation.h>
-#import <Foundation/Foundation.h>
-#import <TargetConditionals.h>
-
-#if !TARGET_OS_WATCH
-
-#if TARGET_OS_OSX
-#import <AppKit/AppKit.h>
-#else
-#import <UIKit/UIKit.h>
-#endif // TARGET_OS_OSX
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(13.0))
-API_UNAVAILABLE(ios, watchos, tvos)
-EXTENSIONKIT_EXPORT
-#if TARGET_OS_OSX
-@interface EXAppExtensionBrowserViewController : NSViewController
-@end
-#else
-@interface EXAppExtensionBrowserViewController : UIViewController
-@end
-#endif // TARGET_OS_OSX
-
-NS_ASSUME_NONNULL_END
-
-#endif // !TARGET_OS_WATCH
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h	2022-08-05 12:41:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h	1969-12-31 18:00:00.000000000 -0600
@@ -1,66 +0,0 @@
-//
-//  EXHostViewController.h
-//  ExtensionKit
-//
-
-#import <ExtensionFoundation/ExtensionFoundation.h>
-#import <Foundation/Foundation.h>
-
-#if !TARGET_OS_WATCH
-
-#if TARGET_OS_OSX
-#import <AppKit/AppKit.h>
-#else
-#import <UIKit/UIKit.h>
-#endif
-
-NS_ASSUME_NONNULL_BEGIN
-
-@protocol EXHostViewControllerDelegate;
-
-/// A view controller that will host remote UI provided by an extension.
-API_AVAILABLE(macos(13.0))
-API_UNAVAILABLE(ios, watchos, tvos)
-EXTENSIONKIT_EXPORT
-#if TARGET_OS_OSX
-@interface EXHostViewController : NSViewController
-#else
-@interface EXHostViewController : UIViewController
-#endif
-
-/// The view controller's delegate. The delegate will receive callbacks when the hosting state changes.
-@property (weak, nonatomic, nullable) id<EXHostViewControllerDelegate> delegate;
-
-/// A placeholder view that will be displayed while the remote UI is being loaded or if the remote process exits.
-#if TARGET_OS_OSX
-@property (strong, nonatomic) NSView* placeholderView;
-#else
-@property (strong, nonatomic) UIView* placeholderView;
-#endif
-
-/// Returns the connection, the caller is responsible for configuring the connection.
--(nullable NSXPCConnection*)makeXPCConnectionWithError:(NSError* __nullable*)error;
-
-@end
-
-/// The host view controller delegate will receive callbacks when the host view controller's state changes.
-API_AVAILABLE(macos(13.0))
-API_UNAVAILABLE(ios, watchos, tvos)
-@protocol EXHostViewControllerDelegate <NSObject>
-@optional
-
-/// Called when extension process has launched and the remote scene is connected. After this delegate method has been called the host view controller can establish an XPC connection with the scene in the extension process.
--(void)hostViewControllerDidActivate:(EXHostViewController*)viewController;
-
-/// Called when the view controller will stop hosting the remote user interface. This can occur when the extension exits or when the view controller's `configuration` property is changed.
--(void)hostViewControllerWillDeactivate:(EXHostViewController*)viewController error:(nullable NSError *)error;
-
-
-/// Called when the extension attempts to establish and XPC connection back to the host
--(BOOL)shouldAcceptXPCConnection:(NSXPCConnection*)connection;
-
-@end
-
-NS_ASSUME_NONNULL_END
-
-#endif // !TARGET_OS_WATCH
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/ExtensionKit.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/ExtensionKit.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/ExtensionKit.h	2022-08-01 09:03:58.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/ExtensionKit.h	1969-12-31 18:00:00.000000000 -0600
@@ -1,15 +0,0 @@
-//
-//  ExtensionKit.h
-//  ExtensionKit
-//
-
-#ifndef ExtensionKit_h
-#define ExtensionKit_h
-
-#import <Foundation/Foundation.h>
-#import <ExtensionFoundation/ExtensionFoundation.h>
-
-#import <ExtensionKit/EXHostViewController.h>
-#import <ExtensionKit/EXAppExtensionBrowserViewController.h>
-
-#endif /* ExtensionKit_h */

```