#LinkSecurity.framework

``` diff
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h	2026-10-08 08:54:44
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h	2026-11-04 09:32:01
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