#FSEvents.framework
https://github.com/xamarin/xamarin-macios/pull/9390

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/FSEvents.framework/Headers/FSEvents.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/FSEvents.framework/Headers/FSEvents.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/FSEvents.framework/Headers/FSEvents.h	2020-02-29 01:47:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/FSEvents.framework/Headers/FSEvents.h	2020-06-06 05:26:21.000000000 -0400
@@ -291,7 +291,20 @@
    * kFSEventStreamEventExtendedData*Key definitions for the set of keys
    * that may be set in the dictionary.  (See also FSEventStreamCallback.)
    */
-  kFSEventStreamCreateFlagUseExtendedData __OSX_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0) = 0x00000040
+  kFSEventStreamCreateFlagUseExtendedData __OSX_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0) = 0x00000040,
+
+  /*
+   * When requesting historical events it is possible that some events
+   * may get skipped due to the way they are stored.  With this flag
+   * all historical events in a given chunk are returned even if their
+   * event-id is less than the sinceWhen id.  Put another way, deliver
+   * all the events in the first chunk of historical events that contains
+   * the sinceWhen id so that none are skipped even if their id is less
+   * than the sinceWhen id.  This overlap avoids any issue with missing
+   * events that happened at/near the time of an unclean restart of the
+   * client process.
+   */
+  kFSEventStreamCreateFlagFullHistory __OSX_AVAILABLE_STARTING(__MAC_10_15, __IPHONE_13_0) = 0x00000080,
 };
 
 /*

```