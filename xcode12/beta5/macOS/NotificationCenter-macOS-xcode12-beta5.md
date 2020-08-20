# NotificationCenter.framework
https://github.com/xamarin/xamarin-macios/pull/9416

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h	2020-07-30 08:15:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h	2020-08-13 13:18:26.000000000 -0400
@@ -18,7 +18,7 @@
    Later, should the providing app determine that the widget should have content
    it can update the widget, even if the widget is no longer running. */
 
-NS_CLASS_AVAILABLE_MAC(10_10)
+API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 @interface NCWidgetController : NSObject
 
 + (instancetype)widgetController;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h	2020-07-30 08:15:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h	2020-08-13 13:18:25.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_MAC(10_10)
+API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 @interface NCWidgetListViewController : NSViewController
 
 @property (nullable, weak) IBOutlet id<NCWidgetListViewDelegate> delegate;
@@ -52,7 +52,7 @@
 
 @end
 
-NS_AVAILABLE_MAC(10_10)
+API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 @protocol NCWidgetListViewDelegate <NSObject>
 
 /* Required delegate method to create new content view controllers. */
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h	2020-07-30 08:15:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h	2020-08-13 13:18:25.000000000 -0400
@@ -19,11 +19,12 @@
    implementing viewWillTransitionToSize: and supply-
    ing the animations to the provided transition coordinator. */
 
+API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 typedef NS_ENUM(NSUInteger, NCUpdateResult) {
     NCUpdateResultNewData, // The update resulted in new data.
     NCUpdateResultNoData,  // The update did not result in any new data since the last update.
     NCUpdateResultFailed   // The update attempt failed.
-} NS_ENUM_AVAILABLE_MAC(10_10);
+};
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -31,7 +32,7 @@
 
 /* NCWidgetProviding is an optional protocol for further customizing aspects
    of the widget's behavior. */
-NS_AVAILABLE_MAC(10_10)
+API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 @protocol NCWidgetProviding <NSExtensionRequestHandling>
 
 @optional
@@ -40,31 +41,30 @@
    a snapshot or possibly other operations. Clients should call the block
    provided when the work is complete, passing the appropriate NCUpdateResult
    value. */
-- (void)widgetPerformUpdateWithCompletionHandler:(void (^)(NCUpdateResult result))completionHandler;
+- (void)widgetPerformUpdateWithCompletionHandler:(void (^)(NCUpdateResult result))completionHandler API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0));
 
 /* Implement this method to cutomize the margin insets of the widget content. */
-- (NSEdgeInsets)widgetMarginInsetsForProposedMarginInsets:(NSEdgeInsets)defaultMarginInset;
+- (NSEdgeInsets)widgetMarginInsetsForProposedMarginInsets:(NSEdgeInsets)defaultMarginInset  API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0));
 
 /* Return YES to indicate that the widget supports editing mode.
    A button to begin and end editing will be created in the widget's header. */
-@property (readonly) BOOL widgetAllowsEditing;
+@property (readonly) BOOL widgetAllowsEditing API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0));
 
 /* Called in response to the begin editing button when widgetAllowsEditing. */
-- (void)widgetDidBeginEditing;
+- (void)widgetDidBeginEditing  API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0));
 
 /* Called in response to the end editing button when widgetAllowsEditing.
    This will also be called when the widget is deactivated in response to
    another widget being edited. */
-- (void)widgetDidEndEditing;
+- (void)widgetDidEndEditing  API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0));
 
 @end
 
-NS_AVAILABLE_MAC(10_10)
 @interface NSViewController (NCWidgetProvidingPresentationStyles)
 
 /* Presents the viewController modally within the Notification Center widget.
    Use dismissViewController: to end the presentation of the view controller. */
-- (void)presentViewControllerInWidget:(NSViewController *)viewController NS_AVAILABLE_MAC(10_10);
+- (void)presentViewControllerInWidget:(NSViewController *)viewController  API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h	2020-07-30 08:15:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h	2020-08-13 13:18:25.000000000 -0400
@@ -10,7 +10,7 @@
 
 @protocol NCWidgetSearchViewDelegate;
 
-NS_CLASS_AVAILABLE_MAC(10_10)
+API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 @interface NCWidgetSearchViewController : NSViewController
 
 /* The delegate is responsible for performing the search based on the
@@ -35,7 +35,7 @@
 
 @end
 
-NS_AVAILABLE_MAC(10_10)
+API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 @protocol NCWidgetSearchViewDelegate <NSObject>
 
 /* Called as new search terms are typed.

```