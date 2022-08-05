#PushToTalk.framework
https://github.com/xamarin/xamarin-macios/pull/15645

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTBase.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTBase.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTBase.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTBase.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,6 @@
+//
+//  PTBase.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelDescriptor.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelDescriptor.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelDescriptor.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,6 @@
+//
+//  PTChannelDescriptor.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManager.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManager.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManager.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,6 @@
+//
+//  PTChannelProvider.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManagerDelegate.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManagerDelegate.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManagerDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelManagerDelegate.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,6 @@
+//
+//  PTChannelEventDelegate.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelRestorationDelegate.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelRestorationDelegate.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelRestorationDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTChannelRestorationDelegate.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,8 @@
+//
+//  PTChannelRestorationDelegate.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
+
+
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTErrors.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTErrors.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTErrors.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTErrors.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,7 @@
+//
+//  PTErrors.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
+
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTParticipant.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTParticipant.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTParticipant.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTParticipant.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,6 @@
+//
+//  PTParticipant.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTPushResult.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTPushResult.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTPushResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PTPushResult.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,7 @@
+//
+//  PTPushResult.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//
+
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PushToTalk.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PushToTalk.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PushToTalk.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PushToTalk.framework/Headers/PushToTalk.h	2022-05-21 05:22:25.000000000 -0400
@@ -0,0 +1,6 @@
+//
+//  PushToTalk.h
+//  PushToTalk
+//
+//  Copyright © 2022 Apple. All rights reserved.
+//

```
