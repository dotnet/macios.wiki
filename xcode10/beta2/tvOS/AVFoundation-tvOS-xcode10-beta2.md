#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/4313

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h	2018-05-19 05:18:58.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h	2018-06-14 00:57:32.000000000 -0400
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2010-2016 Apple Inc. All rights reserved.
+	Copyright 2010-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -203,6 +203,26 @@
 */
 - (BOOL)validateTrackSegments:(NSArray<AVCompositionTrackSegment *> *)trackSegments error:(NSError * _Nullable * _Nullable)outError;
 
+/*!
+	@method			addTrackAssociationToTrack:type:
+	@abstract		Establishes a track association of a specific type between two tracks.
+	@param			compositionTrack
+					An AVCompositionTrack object that is to be associated with the receiver.
+	@param			trackAssociationType
+					The type of track association to add between the receiver and the specified compositionTrack (for instance, AVTrackAssociationTypeChapterList).
+*/
+- (void)addTrackAssociationToTrack:(AVCompositionTrack *)compositionTrack type:(AVTrackAssociationType)trackAssociationType API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
+
+/*!
+	@method			removeTrackAssociationToTrack:type:
+	@abstract		Removes a track association of a specific type between two tracks.
+	@param			compositionTrack
+					An AVCompositionTrack object that is associated with the receiver.
+	@param			trackAssociationType
+					The type of track association to remove between the receiver and the specified compositionTrack (for instance, AVTrackAssociationTypeChapterList).
+*/
+- (void)removeTrackAssociationToTrack:(AVCompositionTrack *)compositionTrack type:(AVTrackAssociationType)trackAssociationType API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-05-23 02:34:14.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-11 00:37:04.000000000 -0400
@@ -2364,6 +2364,20 @@
       PropertyKind: Instance
       Type: 'NSString *'
       Nullability: N
+  - Name: AVMutableMovieTrack
+    Methods:
+    - Selector: 'addTrackAssociationToTrack:type:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: 'NSString *'
+        Nullability: N
+    - Selector: 'removeTrackAssociationToTrack:type:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: 'NSString *'
+        Nullability: N
   - Name: AVPlayerMediaSelectionCriteria
     Properties:
     - Name: preferredMediaCharacteristics

```