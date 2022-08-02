# FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9581

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-07-01 15:12:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-07-17 21:42:40.000000000 -0400
@@ -128,7 +128,7 @@
  An item should implement at least one of typeIdentifier and contentType. Note
  that typeIdentifier is required on iOS 13 and earlier.
  */
-@property (nonatomic, readonly, copy) UTType *contentType API_AVAILABLE(ios(14.0), macos(10.16));
+@property (nonatomic, readonly, copy) UTType *contentType API_AVAILABLE(ios(14.0), macos(11.0));
 
 /**
  Uniform type identifier (UTI) for the item.
@@ -288,8 +288,8 @@
             - `Continue` *string*, the string for the continue button - default value if not specified
             - `Cancel` *string*, the string for the cancel button - default value if not specified
         - `RecoveryOptions` (optional)
-            - Can only remove continue button
             - `Continue` *bool*, the boolean for whether to have a continue button - default value is YES if not specified
+            - `Destructive` *bool*, the boolean for whether continuing is a destructive action - default value is NO if not specified
     - `SubInteractions `: *dictionary* (same as `NSFileProviderUserInteractions`)
 
  For each interaction, either Alert or SubInteractions must be specified. SubInteractions will be evaluated if the main ActivationRule evaluates to

```