#NotificationCenter.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h	2020-08-13 13:18:26.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetController.h	2020-09-14 12:40:39.000000000 -0400
@@ -7,6 +7,7 @@
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 /* The NCWidgetController provides an interface available to both the widget
    and the providing app can coordinate whether there is widget content
@@ -33,4 +34,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h	2020-08-13 13:18:25.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetListViewController.h	2020-09-14 12:40:39.000000000 -0400
@@ -9,6 +9,7 @@
 @protocol NCWidgetListViewDelegate;
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 API_DEPRECATED("Use WidgetKit instead. Today View extensions have been deprecated.", macos(10.10, 11.0))
 @interface NCWidgetListViewController : NSViewController
@@ -88,4 +89,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h	2020-08-13 13:18:25.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h	2020-09-14 12:40:39.000000000 -0400
@@ -7,6 +7,8 @@
 #import <AppKit/AppKit.h>
 #import <Foundation/NSExtensionRequestHandling.h>
 
+API_UNAVAILABLE_BEGIN(ios)
+
 /* Set the height value of the NSViewController's preferredContentSize property
    to indicate the preferred height of the widget's content instead of directly
    resizing the view.
@@ -68,4 +70,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h	2020-08-13 13:18:25.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetSearchViewController.h	2020-09-14 12:40:39.000000000 -0400
@@ -7,6 +7,7 @@
 #import <AppKit/AppKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @protocol NCWidgetSearchViewDelegate;
 
@@ -52,5 +53,5 @@
 - (void)widgetSearch:(NCWidgetSearchViewController *)controller resultSelected:(id)object;
 
 @end
-
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END

```