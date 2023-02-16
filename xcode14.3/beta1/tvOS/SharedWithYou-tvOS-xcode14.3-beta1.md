#SharedWithYou.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h	2022-10-06 13:21:14
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h	2023-02-11 22:22:03
@@ -57,6 +57,7 @@
 @property (nonatomic, copy) NSString *headerSubtitle;
 #if TARGET_OS_OSX
 @property (nonatomic, strong) NSImage *headerImage;
+@property (readonly) NSMenuItem *menuFormRepresentation API_AVAILABLE(macos(13.1));
 #else
 @property (nonatomic, strong) UIImage *headerImage;
 #endif

```