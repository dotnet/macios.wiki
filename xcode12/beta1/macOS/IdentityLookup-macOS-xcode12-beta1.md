# IdentityLookup.framework
https://github.com/xamarin/xamarin-macios/pull/9063

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageFilterAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageFilterAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageFilterAction.h	2020-03-07 11:19:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageFilterAction.h	2020-06-06 06:41:53.000000000 -0400
@@ -17,8 +17,15 @@
     /// Allow the message to be shown normally.
     ILMessageFilterActionAllow = 1,
 
-    /// Prevent the message from being shown normally.
-    ILMessageFilterActionFilter = 2,
+    /// Prevent the message from being shown normally, filtered as Junk message.
+    ILMessageFilterActionJunk = 2,
+    ILMessageFilterActionFilter API_DEPRECATED_WITH_REPLACEMENT("ILMessageFilterActionJunk", ios(11.0, 14.0), macCatalyst(13.0,14.0)) API_UNAVAILABLE(macos, watchos) = ILMessageFilterActionJunk,
+
+    /// Prevent the message from being shown normally, filtered as Promotional message.
+    ILMessageFilterActionPromotion API_AVAILABLE(ios(14.0), macCatalyst(14.0)) API_UNAVAILABLE( tvos) API_UNAVAILABLE(macos, watchos) = 3,
+
+    /// Prevent the message from being shown normally, filtered as Transactional message.
+    ILMessageFilterActionTransaction API_AVAILABLE(ios(14.0), macCatalyst(14.0)) API_UNAVAILABLE( tvos) API_UNAVAILABLE(macos, watchos) = 4,
 } API_AVAILABLE(ios(11.0), macCatalyst(13.0)) API_UNAVAILABLE( tvos) API_UNAVAILABLE(macos, watchos);
 
 NS_ASSUME_NONNULL_END

```