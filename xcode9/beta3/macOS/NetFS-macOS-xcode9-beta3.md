#NetFS.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h	2017-06-10 19:10:31.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h	2017-06-29 23:15:29.000000000 -0400
@@ -387,7 +387,7 @@
  * return "smb" which the caller can use to build a URL:
  * "smb://hostname".
  *
- * We start with a list of likely protocols, e.g. "smb", "afp", "nfs"
+ * We start with a list of likely protocols, e.g. "smb", "afp"
  * and initiate a TCP connection to the port for each protocol. These
  * connect attempts run in parallel.  Then wait in a select() call to
  * see which connections are successful, or refused, or do not respond.

```