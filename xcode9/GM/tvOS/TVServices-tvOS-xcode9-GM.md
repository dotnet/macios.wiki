#TVServices.framework

``` diff
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-08-15 01:13:33.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-08-26 23:41:54.000000000 -0400
@@ -59,6 +59,26 @@
     TVContentItemImageTraitUserInterfaceStyleLight = (1 << 8),
     TVContentItemImageTraitUserInterfaceStyleDark = (2 << 8),
 
+    // If there is no URL for the trait combination describing the system's
+    // current state, the system will try the other scale, then try with the
+    // current interface style alone, then try the current scale with the
+    // other user interface style, then try the other scale with the other
+    // user interface style, then try the other user interface style alone,
+    // then try with no traits (0).  (Thus, the URL for zero traits (0), if
+    // present, matches when a more specific URL hasn't already been found.)
+    //
+    // That is, the system tries all of the newest trait dimension's values,
+    // and none (for backward compatibility), with the current system state
+    // of the other older traits, then begins following the fallback pattern
+    // of the older trait dimensions, trying every value of the new trait
+    // dimension at each step.
+    //
+    // The UserInterfaceStyle trait dimension is the eldest.
+
+    // Specify at most one scale.
+    TVContentItemImageTraitScreenScale1x = (1 << 12), // implied sRGB gamut
+    TVContentItemImageTraitScreenScale2x = (2 << 12), // implied P3 gamut
+
 } API_AVAILABLE(tvos(11.0));
 
 /*!

```