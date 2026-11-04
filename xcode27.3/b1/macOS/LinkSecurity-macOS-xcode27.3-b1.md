#LinkSecurity.framework

``` diff
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h	2026-10-11 03:57:46
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h	2026-11-04 09:32:08
@@ -20,6 +20,9 @@
 */
 @property (class, nonatomic, strong, readonly) LSLinkSecurityManager *sharedManager;
 
+
+- (instancetype)init NS_UNAVAILABLE;
+
 /*!
  @property   hasFlaggedURLs
  @abstract   Whether there are any URLs that currently flagged

```