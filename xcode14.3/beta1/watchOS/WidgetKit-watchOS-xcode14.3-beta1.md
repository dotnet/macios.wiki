#WidgetKit.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2022-09-30 08:53:31
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2023-02-10 15:46:23
@@ -11,4 +11,14 @@
 extern NSString * const WGWidgetUserInfoKeyFamily NS_REFINED_FOR_SWIFT;
 extern NSString * const WGWidgetUserInfoKeyActivityID NS_REFINED_FOR_SWIFT;
 
+/// A string that the system passes to the app on launch from a Live Activity that doesn't provide
+/// a URL.
+///
+/// In many cases, you use  <doc://com.apple.documentation/documentation/swiftui/view/widgeturl(_:)>
+/// to allow users to tap a Live Activity and open a screen in the app with functionality that best fits the
+/// Live Activity. If you don't use the `widgetURL(_:)` modifier to provide a URL, the system launches
+/// your app and passes `NSUserActivityTypeLiveActivity` as the <doc://com.apple.documentation/documentation/foundation/nsuseractivity/1409611-activitytype>
+/// of <doc://com.apple.documentation/documentation/foundation/nsuseractivity>
+/// upon launch. Check for this value on launch to open a screen in your app that fits the context of the
+/// active Live Activity.
 extern NSString * const NSUserActivityTypeLiveActivity;

```