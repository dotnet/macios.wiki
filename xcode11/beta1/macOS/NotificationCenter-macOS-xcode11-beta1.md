#NotificationCenter.framework
https://github.com/xamarin/xamarin-macios/pull/6579

``` diff
diff -ruN /tmp/70810-24984/NotificationCenter.framework/Headers/NCWidgetListViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h
--- /tmp/70810-24984/NotificationCenter.framework/Headers/NCWidgetListViewController.h	2019-06-05 16:45:34.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h	2019-05-20 23:15:31.000000000 -0700
@@ -52,7 +52,7 @@
 
 @end
 
-
+NS_AVAILABLE_MAC(10_10)
 @protocol NCWidgetListViewDelegate <NSObject>
 
 /* Required delegate method to create new content view controllers. */
diff -ruN /tmp/70810-24984/NotificationCenter.framework/Headers/NCWidgetProviding.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h
--- /tmp/70810-24984/NotificationCenter.framework/Headers/NCWidgetProviding.h	2019-06-05 16:45:34.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h	2019-05-20 23:15:31.000000000 -0700
@@ -31,6 +31,7 @@
 
 /* NCWidgetProviding is an optional protocol for further customizing aspects
    of the widget's behavior. */
+NS_AVAILABLE_MAC(10_10)
 @protocol NCWidgetProviding <NSExtensionRequestHandling>
 
 @optional
@@ -58,7 +59,7 @@
 
 @end
 
-
+NS_AVAILABLE_MAC(10_10)
 @interface NSViewController (NCWidgetProvidingPresentationStyles)
 
 /* Presents the viewController modally within the Notification Center widget.
diff -ruN /tmp/70810-24984/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h
--- /tmp/70810-24984/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h	2019-06-05 16:45:34.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h	2019-05-20 23:15:31.000000000 -0700
@@ -35,7 +35,7 @@
 
 @end
 
-
+NS_AVAILABLE_MAC(10_10)
 @protocol NCWidgetSearchViewDelegate <NSObject>
 
 /* Called as new search terms are typed.

```