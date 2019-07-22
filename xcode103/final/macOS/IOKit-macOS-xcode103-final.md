#IOKit.framework

``` diff
diff -ruN /tmp/28951-8561/IOKit.framework/Headers/graphics/IOGraphicsTypes.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h
--- /tmp/28951-8561/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2019-07-22 14:16:44.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOKit.framework/Headers/graphics/IOGraphicsTypes.h	2019-06-20 20:58:24.000000000 -0500
@@ -911,6 +911,7 @@
     kConnectionEnable                   = 'enab',
     kConnectionCheckEnable              = 'cena',
     kConnectionProbe                    = 'prob',
+    kConnectionIgnore                   = '\0igr',
     kConnectionChanged                  = 'chng',
     kConnectionPower                    = 'powr',
     kConnectionPostWake                 = 'pwak',
@@ -1230,7 +1231,7 @@
     // MCCS
     kIOFBMCCSInterruptType                  = 'mccs',
     // early vram notification
-    kIOFBWakeInterruptType                  = 'vwak'
+    kIOFBWakeInterruptType                  = 'vwak',
 };
 
 // IOAppleTimingID's

```