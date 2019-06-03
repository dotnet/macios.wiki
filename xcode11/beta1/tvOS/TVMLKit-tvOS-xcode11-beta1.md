# TVMLKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVBrowserViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVBrowserViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVBrowserViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVBrowserViewController.h	2019-06-02 01:38:34.000000000 -0400
@@ -0,0 +1,76 @@
+//
+//  TVFullScreenBrowserShelfViewController.h
+//  TVMLKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+#import <TVMLKit/TVDocumentViewController.h>
+#import <TVMLKit/TVViewElement.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class TVBrowserViewController;
+
+API_AVAILABLE(tvos(13.0))
+// Provides animations to and from a full screen browser
+@interface TVBrowserTransitionAnimator : NSObject <UIViewControllerAnimatedTransitioning>
+@end
+
+API_AVAILABLE(tvos(13.0))
+@protocol TVBrowserViewControllerDataSource <NSObject>
+
+// Provides the document view controller to be used for a particular child of the originating full screen browser
+- (nullable TVDocumentViewController *)browserViewController:(TVBrowserViewController *)browserViewController documentViewControllerForElement:(TVViewElement *)viewElement;
+
+@end
+
+API_AVAILABLE(tvos(13.0))
+@protocol TVBrowserViewControllerDelegate <NSObject>
+
+@optional
+
+- (void)browserViewController:(TVBrowserViewController *)browserViewController willCenterOnViewElement:(TVViewElement *)viewElement;
+
+- (void)browserViewController:(TVBrowserViewController *)browserViewController didCenterOnViewElement:(TVViewElement *)viewElement;
+
+@end
+
+API_AVAILABLE(tvos(13.0))
+@interface TVBrowserViewController : UIViewController
+
+// The view element that the full screen browser is constructed from
+@property (nonatomic, strong, readonly) TVViewElement *viewElement;
+
+// Adjusts the corner radius on the individual full screen browser items.
+// Defaults to 36.0
+@property (nonatomic, assign) CGFloat cornerRadius;
+
+// Adjusts the spacing between full screen browser items.
+// Defaults to 20.0
+@property (nonatomic, assign) CGFloat interitemSpacing;
+
+// Adjusts the insets from full screen that represents the full screen browser item.
+// Defaults to UIEdgeInsetsMake(32.0, 120.0, 0.0, 120.0)
+@property (nonatomic, assign) UIEdgeInsets maskInset;
+
+// Gets/sets the full screen browser item that's supposed to be centered based on its view element
+@property (nonatomic, strong) TVViewElement *centeredViewElement;
+
+// For delegate call backs
+@property (nonatomic, weak) id<TVBrowserViewControllerDelegate> delegate;
+
+// To provide data to the full screen browser
+@property (nonatomic, weak) id<TVBrowserViewControllerDataSource> dataSource;
+
+// Create a full screen browser from a view element unless its a view element that's not supported
++ (nullable instancetype)viewControllerForElement:(TVViewElement *)viewElement NS_SWIFT_NAME(init(viewElement:));
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
+- (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVDocumentViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVDocumentViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVDocumentViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVDocumentViewController.h	2019-06-02 01:38:35.000000000 -0400
@@ -0,0 +1,69 @@
+//
+//  TVDocumentViewController.h
+//  TVMLKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+#import <TVMLKit/TVApplicationController.h>
+#import <TVMLKit/TVViewElement.h>
+
+NS_ASSUME_NONNULL_BEGIN
+@class TVDocumentViewController;
+
+extern NSErrorDomain const TVDocumentErrorDomain API_AVAILABLE(tvos(13.0));
+
+typedef NS_ERROR_ENUM(TVDocumentErrorDomain, TVDocumentError) {
+    TVDocumentErrorFailed,
+    TVDocumentErrorCancelled
+} API_AVAILABLE(tvos(13.0));
+
+API_AVAILABLE(tvos(13.0))
+typedef NSString* TVDocumentEvent NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(TVDocumentViewController.Event);
+
+extern TVDocumentEvent const TVDocumentEventPlay API_AVAILABLE(tvos(13.0));
+extern TVDocumentEvent const TVDocumentEventSelect API_AVAILABLE(tvos(13.0));
+extern TVDocumentEvent const TVDocumentEventHoldSelect API_AVAILABLE(tvos(13.0));
+extern TVDocumentEvent const TVDocumentEventHighlight API_AVAILABLE(tvos(13.0));
+extern TVDocumentEvent const TVDocumentEventLoad API_AVAILABLE(tvos(13.0));
+extern TVDocumentEvent const TVDocumentEventUnload API_AVAILABLE(tvos(13.0));
+extern TVDocumentEvent const TVDocumentEventAppear API_AVAILABLE(tvos(13.0));
+extern TVDocumentEvent const TVDocumentEventDisappear API_AVAILABLE(tvos(13.0));
+
+API_AVAILABLE(tvos(13.0))
+@protocol TVDocumentViewControllerDelegate <NSObject>
+@optional
+// When the doucment view controller is going to be updated with a new/updated template
+- (void)documentViewControllerWillUpdate:(TVDocumentViewController *)documentViewController;
+- (void)documentViewControllerDidUpdate:(TVDocumentViewController *)documentViewController;
+
+// Events for a document update that is requested with a context
+- (void)documentViewController:(TVDocumentViewController *)documentViewController didUpdateWithContext:(NSDictionary<NSString *,id> *)context;
+- (void)documentViewController:(TVDocumentViewController *)documentViewController didFailUpdateWithError:(NSError *)error;
+
+// Return YES to stop JS from handling the event as well
+- (BOOL)documentViewController:(TVDocumentViewController *)documentViewController handleEvent:(TVDocumentEvent)event withElement:(TVViewElement *)element;
+@end
+
+API_AVAILABLE(tvos(13.0))
+@interface TVDocumentViewController : UIViewController
+
+// Current document context whether its brand new or updated
+@property (nonatomic, strong, readonly) NSDictionary<NSString *,id> *documentContext;
+
+// Associated App Controller
+@property (nonatomic, weak, readonly) TVApplicationController *appController;
+
+// Delegate for handling document events
+@property (nonatomic, weak) id<TVDocumentViewControllerDelegate> delegate;
+
++ (instancetype)viewControllerWithContext:(NSDictionary<NSString *,id> *)context forAppController:(TVApplicationController *)appController NS_SWIFT_NAME(init(context:for:));
+- (void)updateUsingContext:(NSDictionary<NSString *,id> *)context NS_SWIFT_NAME(update(using:));
+
+- (instancetype)init API_UNAVAILABLE(ios, tvos, watchos, macos);
+- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil API_UNAVAILABLE(ios, tvos, watchos, macos);
+- (instancetype)initWithCoder:(NSCoder *)coder API_UNAVAILABLE(ios, tvos, watchos, macos);
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVMLKit.h	2019-06-02 01:38:35.000000000 -0400
@@ -8,7 +8,9 @@
 #import <TVMLKit/TVMLKitDefines.h>
 
 #import <TVMLKit/TVApplicationController.h>
+#import <TVMLKit/TVBrowserViewController.h>
 #import <TVMLKit/TVColor.h>
+#import <TVMLKit/TVDocumentViewController.h>
 #import <TVMLKit/TVElementFactory.h>
 #import <TVMLKit/TVImageElement.h>
 #import <TVMLKit/TVInterfaceFactory.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVPlayback.h	2019-06-02 01:38:34.000000000 -0400
@@ -234,6 +234,9 @@
 - (void)next;
 - (void)previous;
 
+// Present the playback user interface for this player
+- (void)presentWithAnimation:(BOOL)animated NS_SWIFT_NAME(present(animated:)) NS_CLASS_AVAILABLE_IOS(13_0);
+
 // Move to the media item at the index in the playlist
 - (void)changeToMediaItemAtIndex:(NSInteger)index NS_SWIFT_NAME(setCurrentMediaItem(toItemAtIndex:));
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElement.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElement.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElement.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVMLKit.framework/Headers/TVViewElement.h	2019-06-02 01:38:34.000000000 -0400
@@ -87,6 +87,7 @@
 @property (nonatomic, getter = isDisabled) BOOL disabled;
 // Defines the update type after a DOM re-parse. Initial state is TVElementUpdateTypeNone.
 @property (nonatomic, readonly) TVElementUpdateType updateType;
+@property (nonatomic, readonly) NSDictionary<NSString *, id> *elementData NS_AVAILABLE_IOS(13_0);
 
 /*!
  @abstract Resets the property to its default value. This API can be used to reset 

```
