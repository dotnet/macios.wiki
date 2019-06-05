#HIToolbox.framework

``` diff
diff -ruN /tmp/59329-18111/Carbon.framework/Frameworks/HIToolbox.framework/Headers/TextInputSources.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/HIToolbox.framework/Headers/TextInputSources.h
--- /tmp/59329-18111/Carbon.framework/Frameworks/HIToolbox.framework/Headers/TextInputSources.h	2019-06-05 16:02:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/HIToolbox.framework/Headers/TextInputSources.h	2019-05-18 19:15:07.000000000 -0700
@@ -98,6 +98,12 @@
  *    does not affect any other input source. Input methods that
  *    provide associated input palettes may programmatically deselect
  *    the palette when the input method is deselected, for example.
+ *
+ *
+ *    Mac OS X threading:
+ *    TextInputSources API is not thread safe. If you are a UI application, you must call TextInputSources API on the main thread.
+ *    If you are a non-UI application (such as a cmd-line tool or a launchagent that does not run an event loop), you must not call TextInputSources API from multiple
+ *    threads concurrently.
  */
 /*
 *===============================================================================

```