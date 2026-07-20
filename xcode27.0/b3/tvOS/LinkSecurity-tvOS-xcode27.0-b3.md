#LinkSecurity.framework
https://github.com/dotnet/macios/pull/26174

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LSLinkSecurityManager.h	2026-06-28 01:35:51
@@ -0,0 +1,53 @@
+/*!
+ @header     LSLinkSecurityManager
+ @copyright  Copyright (c) 2026 Apple Inc. All rights reserved.
+ */
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @class         LSLinkSecurityManager
+ @abstract      Store and check links to be handled with additional security
+ */
+API_AVAILABLE(ios(27.0), macCatalyst(27.0), visionos(27.0), macos(27.0), watchos(27.0), tvos(27.0))
+@interface LSLinkSecurityManager: NSObject
+
+/*!
+ @property   sharedManager
+ @abstract   Shared instance of LSLinkSecurityManager
+*/
+@property (class, nonatomic, strong, readonly) LSLinkSecurityManager *sharedManager;
+
+/*!
+ @property   hasFlaggedURLs
+ @abstract   Whether there are any URLs that currently flagged
+*/
+@property (nonatomic, assign, readonly) BOOL hasFlaggedURLs;
+
+/*!
+@method     addFlaggedURL:
+@abstract   Flags a given URL for additional security considerations
+@param      url  The URL to flag
+*/
+- (void)addFlaggedURL:(NSURL *)url;
+
+/*!
+@method     addFlaggedURLs:
+@abstract   Marks Flags a given URLs for additional security considerations
+@param      urls  A list of URLs to flag
+*/
+- (void)addFlaggedURLs:(NSArray<NSURL *> *)urls;
+
+/*!
+@method     checkIsFlaggedURL:completion:
+@abstract   Check if a given URL is flagged
+@param      url  The URL to check
+@param      completion  A completion handler with an argument indicating if the URL is flagged
+*/
+- (void)checkIsFlaggedURL:(NSURL *)url completion:(void (^)(BOOL))completion NS_SWIFT_ASYNC_NAME(isFlaggedURL(_:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LinkSecurity.h /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LinkSecurity.h
--- /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LinkSecurity.h	2026-06-13 22:30:22
+++ /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkSecurity.framework/Headers/LinkSecurity.h	2026-06-28 01:35:51
@@ -4,3 +4,5 @@
 //
 //  Copyright © 2026 Apple Inc. All rights reserved.
 //
+
+#import <LinkSecurity/LSLinkSecurityManager.h>

```