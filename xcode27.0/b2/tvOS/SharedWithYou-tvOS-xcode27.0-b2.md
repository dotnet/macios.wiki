#SharedWithYou.framework
https://github.com/dotnet/macios/pull/26285

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h
--- /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h	2026-05-21 09:38:00
+++ /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h	2026-06-09 10:16:16
@@ -51,6 +51,8 @@
 
 @property (nonatomic, assign) NSUInteger activeParticipantCount;
 
+@property (nonatomic, assign) BOOL hasPendingAccessRequests API_UNAVAILABLE(ios, macos, visionos);
+
 @property (nonatomic, weak) id<SWCollaborationViewDelegate> delegate;
 
 @property (nonatomic, copy) NSString *headerTitle;

```