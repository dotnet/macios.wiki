#Foundation.framework
##mandel

``` diff
diff -ruN /tmp/4000-14591/Foundation.framework/Headers/NSUserActivity.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h
--- /tmp/4000-14591/Foundation.framework/Headers/NSUserActivity.h	2019-09-10 16:33:02.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUserActivity.h	2019-08-17 01:41:11.000000000 -0400
@@ -72,6 +72,11 @@
 */
 @property (nullable, weak) id<NSUserActivityDelegate> delegate;
 
+/*  A string that identifies the content of this NSUserActivity, for matching against existing documents when re-opening to see if they are the same.
+    Setting this property is optional and does not automatically set .needsSave to YES.
+ */
+@property (nullable, copy) NSString* targetContentIdentifier API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 /* Marks the receiver as the activity currently in use by the user, for example, the activity associated with the active window. A newly created activity is eligible for continuation on another device after the first time it becomes current.
 */
 - (void)becomeCurrent;

```