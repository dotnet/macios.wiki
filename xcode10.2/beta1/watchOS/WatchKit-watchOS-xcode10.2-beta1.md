#WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/5473

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTable.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTable.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTable.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTable.h	2019-01-22 13:21:10.000000000 -0500
@@ -27,6 +27,9 @@
 
 - (void)performSegueForRow:(NSInteger)row WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
+// curvesAtTop is usually only meaningful when the status bar is hidden
+@property(nonatomic,assign) BOOL curvesAtTop WK_AVAILABLE_WATCHOS_ONLY(5.1); // defaults to NO
+@property(nonatomic,assign) BOOL curvesAtBottom WK_AVAILABLE_WATCHOS_ONLY(5.1); // defaults to NO
 @end
 
 NS_ASSUME_NONNULL_END

```