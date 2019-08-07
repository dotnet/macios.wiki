# CoreText.framework
https://github.com/xamarin/xamarin-macios/pull/6731

``` diff
diff -ruN /tmp/22092-5719/CoreText.framework/Headers/CTFontManager.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h
--- /tmp/22092-5719/CoreText.framework/Headers/CTFontManager.h	2019-07-29 14:47:43.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManager.h	2019-07-25 17:44:03.000000000 -0400
@@ -420,7 +420,7 @@
  */
 CFArrayRef  CTFontManagerCopyRegisteredFontDescriptors(
 	CTFontManagerScope      scope,
-	bool                    enabled ) CT_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+	bool                    enabled ) CT_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 #if defined(__BLOCKS__)
 /*!

```