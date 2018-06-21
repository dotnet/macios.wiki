#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/4313

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h	2018-05-19 05:18:58.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h	2018-06-14 00:57:32.000000000 -0400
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
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-05-23 02:34:14.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-11 00:37:04.000000000 -0400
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
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h	2018-05-19 05:18:58.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h	2018-06-14 01:03:34.000000000 -0400
@@ -3,7 +3,7 @@
 
 	Framework:		AVFoundation
  
-	Copyright 2009-2017 Apple Inc. All rights reserved.
+	Copyright 2009-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -49,7 +49,10 @@
 	@property       alternateGroupID
 	@abstract       An integer indicating the track as a member of a particular alternate group.
 */
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wavailability"
 @property (nonatomic, readonly) NSInteger alternateGroupID NS_AVAILABLE_MAC(10_11);
+#pragma clang diagnostic pop
 
 @end
 
@@ -328,7 +331,7 @@
 	@param			trackAssociationType
 					The type of track association to add between the receiver and the specified movieTrack (for instance, AVTrackAssociationTypeChapterList).
 */
-- (void)addTrackAssociationToTrack:(AVMovieTrack *)movieTrack type:(NSString *)trackAssociationType;
+- (void)addTrackAssociationToTrack:(AVMovieTrack *)movieTrack type:(AVTrackAssociationType)trackAssociationType;
 
 /*!
 	@method			removeTrackAssociationToTrack:type:
@@ -338,7 +341,7 @@
 	@param			trackAssociationType
 					The type of track association to remove between the receiver and the specified movieTrack (for instance, AVTrackAssociationTypeChapterList).
 */
-- (void)removeTrackAssociationToTrack:(AVMovieTrack *)movieTrack type:(NSString *)trackAssociationType;
+- (void)removeTrackAssociationToTrack:(AVMovieTrack *)movieTrack type:(AVTrackAssociationType)trackAssociationType;
 
 @end
 

```