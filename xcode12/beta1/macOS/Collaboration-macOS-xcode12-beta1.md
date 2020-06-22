#Collaboration.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Collaboration.framework/Headers/CBIdentityPicker.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Collaboration.framework/Headers/CBIdentityPicker.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Collaboration.framework/Headers/CBIdentityPicker.h	2020-02-29 04:50:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Collaboration.framework/Headers/CBIdentityPicker.h	2020-06-09 05:26:19.000000000 -0400
@@ -37,7 +37,7 @@
    The didEndSelector should have the following signature:
     - (void)identityPickerDidEnd:(CBIdentityPicker *)identityPicker returnCode:(NSInteger)returnCode contextInfo:(void *)contextInfo;
 */
-- (void)runModalForWindow:(NSWindow *)window modalDelegate:(nullable id)delegate didEndSelector:(nullable SEL)didEndSelector contextInfo:(nullable void *)contextInfo NS_DEPRECATED(10_5, 10_11, NA, NA "Use runModalForWindow:completionHandler: instead.");
+- (void)runModalForWindow:(NSWindow *)window modalDelegate:(nullable id)delegate didEndSelector:(nullable SEL)didEndSelector contextInfo:(nullable void *)contextInfo NS_DEPRECATED(10_5, 10_11, NA, NA, "Use runModalForWindow:completionHandler: instead.");
 
 /* Run the Identity Picker as a sheet.  The completionHandler will be invoked after the return value is known but before the sheet is dismissed. */
 - (void)runModalForWindow:(NSWindow *)window completionHandler:(nullable void (^)(NSModalResponse returnCode))completionHandler;

```