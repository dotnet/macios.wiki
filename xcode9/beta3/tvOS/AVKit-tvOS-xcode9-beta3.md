#AVKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h	2017-06-16 00:13:58.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h	2017-06-30 04:21:48.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2016 Apple Inc. All rights reserved.
+	Copyright © 2015-2017 Apple Inc. All rights reserved.
 	
  */
 
@@ -30,6 +30,12 @@
 AVKIT_EXTERN NSString *const AVKitMetadataIdentifierExternalUserProfileIdentifier API_AVAILABLE(tvos(10.1));
 
 /*!
+ @constant AVKitMetadataIdentifierServiceIdentifier
+ @abstract AVKit will publish the value of this metadata item to MPNowPlayingInfoPropertyServiceIdentifier.
+ */
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierServiceIdentifier API_AVAILABLE(tvos(11.0));
+
+/*!
  @constant AVKitMetadataIdentifierPlaybackProgress
  @abstract AVKit will publish the value of this metadata item to MPNowPlayingInfoPropertyPlaybackProgress.
  */
@@ -63,6 +69,7 @@
  */
 AVKIT_EXTERN NSString *const AVKitMetadataIdentifierApproximateEndDate API_AVAILABLE(tvos(11.0));
 
+
 @interface AVPlayerItem (AVPlayerViewControllerAdditions)
 
 /*!
@@ -81,10 +88,17 @@
 		 AVMetadataIdentifieriTunesMetadataContentRating
 		 AVMetadataIdentifierQuickTimeMetadataGenre
 	 Values are normally strings. Poster artwork can be provided with AVMetadataCommonIdentifierArtwork.
+	 These may be used to constrain and/or label the displayed time range of live and event streams:
+ 		 AVKitMetadataIdentifierExactStartDate
+ 		 AVKitMetadataIdentifierApproximateStartDate
+ 		 AVKitMetadataIdentifierExactEndDate
+ 		 AVKitMetadataIdentifierApproximateEndDate
+	 The duration that is displayed and published to Now Playing Info is modified to reflect these dates.
 	 The following are not displayed, but will be published through Now Playing Info:
 		 AVKitMetadataIdentifierExternalContentIdentifier
 		 AVKitMetadataIdentifierExternalProfileIdentifier
 		 AVKitMetadataIdentifierPlaybackProgress
+		 AVKitMetadataIdentifierServiceIdentifier
  */
 @property (nonatomic, copy) NSArray<AVMetadataItem *> *externalMetadata;
 

```