#CoreMedia.framework
https://github.com/xamarin/xamarin-macios/pull/6858

``` diff
diff -ruN /tmp/25765-3964/CoreMedia.framework/Headers/CMSync.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h
--- /tmp/25765-3964/CoreMedia.framework/Headers/CMSync.h	2019-07-17 15:22:46.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h	2019-07-11 10:31:17.000000000 -0400
@@ -3,7 +3,7 @@
  
 	Framework:  CoreMedia
  
-	Copyright © 2006-2018 Apple Inc. All rights reserved.
+	Copyright © 2006-2019 Apple Inc. All rights reserved.
  
 */
 
@@ -320,7 +320,41 @@
 CMTimebaseGetUltimateMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
 			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyUltimateMasterClock", macos(10.8, 10.11), ios(6.0, 9.0), tvos(9.0, 9.0)) API_UNAVAILABLE(watchos);
-		
+
+/*!
+	@function	0
+	@abstract
+		Sets the master clock of a timebase.
+	@discussion
+		The timebase will stop being mastered by its current master clock or master
+		timebase, and will change to be mastered by the new master clock.  Prior to
+		the change a kCMTimebaseNotification_MasterWillChange will be posted.  When
+		the change has completed, a kCMTimebaseNotification_MasterDidChange notification
+		will be posted.  The current master clock or master timebase of the timebase
+		being modified will be released.
+*/
+CM_EXPORT OSStatus CMTimebaseSetMasterClock(
+		CMTimebaseRef CM_NONNULL timebase,
+		CMClockRef CM_NONNULL newMasterClock)
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
+
+/*!
+	@function	CMTimebaseSetMasterTimebase
+	@abstract
+		Sets the master timebase of a timebase.
+	@discussion
+		The timebase will stop being mastered by its current master clock or master
+		timebase, and will change to be mastered by the new master timebase.  Prior to
+		the change a kCMTimebaseNotification_MasterWillChange will be posted.  When
+		the change has completed, a kCMTimebaseNotification_MasterDidChange notification
+		will be posted.  The current master clock or master timebase of the timebase
+		being modified will be released.
+*/
+CM_EXPORT OSStatus CMTimebaseSetMasterTimebase(
+		CMTimebaseRef CM_NONNULL timebase,
+		CMTimebaseRef CM_NONNULL newMasterTimebase)
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
+
 /*!
 	@function	CMTimebaseGetTime
 	@abstract	Retrieves the current time from a timebase.

```