#SharedWithYou.framework
https://github.com/dotnet/macios/pull/26947

``` diff
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h	2026-08-08 23:23:19
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SharedWithYou.framework/Headers/SWCollaborationView.h	2026-10-08 05:12:38
@@ -51,6 +51,9 @@
 
 @property (nonatomic, assign) NSUInteger activeParticipantCount;
 
+/// Whether the collaboration button should show the participant count. Defaults to YES.
+@property (nonatomic, assign) BOOL showsParticipantCount API_AVAILABLE(ios(27.2), macos(27.2), visionos(27.2));
+
 @property (nonatomic, assign) NSUInteger pendingAccessRequestsCount API_AVAILABLE(ios(27.0), macos(27.0), visionos(27.0));
 
 @property (nonatomic, weak) id<SWCollaborationViewDelegate> delegate;

```