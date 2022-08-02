#Network.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h	2020-07-17 15:48:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h	2020-07-31 13:12:19.000000000 -0400
@@ -47,7 +47,6 @@
  * @typedef nw_browser_state_t
  * @abstract
  *		Browser states sent by nw_browser_set_state_changed_handler.
- *		States progress forward and do not move backwards.
  */
 typedef enum {
 
@@ -75,6 +74,13 @@
 	 *		browser to restart it. Instead, create a new browser object.
 	 */
 	nw_browser_state_cancelled = 3,
+
+	/*! @const nw_browser_state_waiting The browser is waiting for connectivity.
+	 *		Results will not be delivered until the browser moves into the ready
+	 *		state. A browser can move from the ready state into the waiting state.
+	 *		The associated error indicates why the browser is unable to browse.
+	 */
+	nw_browser_state_waiting = 4,
 } nw_browser_state_t;
 
 /*!

```