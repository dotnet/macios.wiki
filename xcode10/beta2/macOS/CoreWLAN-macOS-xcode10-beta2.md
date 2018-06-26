#CoreWLAN.framework
## Chris

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2018-05-15 15:06:26.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2018-06-09 02:41:12.000000000 -0400
@@ -59,6 +59,8 @@
 		dispatch_queue_t		_eventQueue;
 
         NSXPCConnection         *_xpcConnection;
+    
+        BOOL                    _ownsXPCConnection;
 }
 
 /*!

```
