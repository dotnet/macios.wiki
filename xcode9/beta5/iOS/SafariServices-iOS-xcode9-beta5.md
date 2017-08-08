#SafariServices.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2017-07-18 00:59:34.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2017-07-28 04:29:46.000000000 -0400
@@ -91,10 +91,10 @@
 - (NSArray<UIActivity *> *)safariViewController:(SFSafariViewController *)controller activityItemsForURL:(NSURL *)URL title:(nullable NSString *)title;
 
 /*! @abstract Allows you to exclude certain UIActivityTypes from the UIActivityViewController presented when the user taps the action button.
- @discussion Called when the view controller is about to show a UIActivityViewController after the user taps the action button.
- @param URL the URL of the current web page.
- @param title the title of the current web page.
- @result Returns an array of any UIActivityType that you want to be excluded from the UIActivityViewController.
+    @discussion Called when the view controller is about to show a UIActivityViewController after the user taps the action button.
+    @param URL the URL of the current web page.
+    @param title the title of the current web page.
+    @result Returns an array of any UIActivityType that you want to be excluded from the UIActivityViewController.
  */
 - (NSArray<UIActivityType> *)safariViewController:(SFSafariViewController *)controller excludedActivityTypesForURL:(NSURL *)URL title:(nullable NSString *)title API_AVAILABLE(ios(11.0));
 
@@ -108,6 +108,11 @@
  */
 - (void)safariViewController:(SFSafariViewController *)controller didCompleteInitialLoad:(BOOL)didLoadSuccessfully;
 
+/*! @abstract Called when the browser is redirected to another URL before the first page load finishes.
+    @param URL The new URL to which the browser was redirected.
+ */
+- (void)safariViewController:(SFSafariViewController *)controller initialLoadDidRedirectToURL:(NSURL *)URL API_AVAILABLE(ios(11.0));
+
 @end
 
 NS_ASSUME_NONNULL_END

```