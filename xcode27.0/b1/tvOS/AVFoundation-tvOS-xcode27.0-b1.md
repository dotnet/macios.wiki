#AVFoundation.framework
https://github.com/dotnet/macios/pull/25828

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2026-04-18 19:24:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2026-05-27 01:19:13
@@ -4,7 +4,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2010-2024 Apple Inc. All rights reserved.
+	Copyright 2010-2026 Apple Inc. All rights reserved.
 
 */
 
@@ -105,6 +105,11 @@
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0), visionos(1.0));
 #endif
 
+/// The list of file URLs that collectively represent the media asset.
+///
+/// The list of file URLs that constitute the asset are returned only for QuickTime reference movies, or if the MediaExtension format reader implements this property [MEFileInfo setConstituentFileNames:].
+@property (nonatomic, readonly) NSArray< NSURL * >* constituentFileURLs API_AVAILABLE(macos(27.0)) API_UNAVAILABLE(ios, tvos, watchos, visionos) NS_SWIFT_UNAVAILABLE("Use load(.constituentFileURLs) instead");
+
 @end
 
 
@@ -642,7 +647,7 @@
 /// Provides the file types the AVURLAsset class understands.
 /// 
 /// - Returns: An NSArray of UTIs identifying the file types the AVURLAsset class understands.
-+ (NSArray<AVFileType> *)audiovisualTypes API_DEPRECATED("Use audiovisualContentTypes instead", macos(10.7, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED));
++ (NSArray<AVFileType> *)audiovisualTypes API_DEPRECATED("Use audiovisualContentTypes instead", macos(10.7, 27.0), ios(5.0, 27.0), tvos(9.0, 27.0), watchos(1.0, 27.0), visionos(1.0, 27.0));
 
 /// Provides the MIME types the AVURLAsset class understands.
 /// 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2026-04-18 19:15:34
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2026-05-27 00:09:45
@@ -28,41 +28,77 @@
 /// The value for this key should be a NSNumber.
 ///
 /// By default, the highest media bitrate will be selected for download.
-AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredMediaBitrateKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with assetVariantQualifierWithPredicate using desired comparison value against averageBitRate/peakBitRate instead", macos(10.15, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredMediaBitrateKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with assetVariantQualifierWithPredicate using desired comparison value against averageBitRate/peakBitRate instead", macos(10.15, 27.0), ios(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// The lowest media presentation size greater than or equal to this value will be selected. If no suitable media presentation size is found, the highest media presentation size will be selected.
 /// The value for this key should be a NSValue of CGSize.
 ///
 /// By default, the highest media presentation size will be selected for download.
-AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredPresentationSizeKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with predicateForPresentationWidth and predicateForPresentationHeight instead", macos(11.0, API_TO_BE_DEPRECATED), ios(14.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredPresentationSizeKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with predicateForPresentationWidth and predicateForPresentationHeight instead", macos(11.0, 27.0), ios(14.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// The media selection for this download.
 /// The value for this key should be an AVMediaSelection.
 ///
 /// By default, media selections for AVAssetDownloadTask will be automatically selected.
-AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionKey API_DEPRECATED("Use AVAssetDownloadConfiguration:mediaSelections instead", macos(10.15, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionKey API_DEPRECATED("Use AVAssetDownloadConfiguration:mediaSelections instead", macos(10.15, 27.0), ios(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Download the specified media selections with or without support for multichannel playback.
 /// The value for this key should be an NSNumber representing a BOOL.
 ///
 /// By default AVAssetDownloadTask will prefer multichannel by downloading the most capable multichannel rendition available in additon to stereo.
-AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionPrefersMultichannelKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with predicateForChannelCount instead", macos(10.15, API_TO_BE_DEPRECATED), ios(13.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionPrefersMultichannelKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with predicateForChannelCount instead", macos(10.15, 27.0), ios(13.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Download the specified media selections in lossless audio representation.
 /// The value for this key should be an NSNumber representing a BOOL.
 ///
 /// By default AVAssetDownloadTask will prefer lossy audio representation.
-AVF_EXPORT NSString *const AVAssetDownloadTaskPrefersLosslessAudioKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with assetVariantQualifierWithPredicate using [NSPredicate predicateWithFormat:@'%d in audioAttributes.formatIDs', kAudioFormatAppleLossless]", macos(11.3, API_TO_BE_DEPRECATED), ios(14.5, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskPrefersLosslessAudioKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with assetVariantQualifierWithPredicate using [NSPredicate predicateWithFormat:@'%d in audioAttributes.formatIDs', kAudioFormatAppleLossless]", macos(11.3, 27.0), ios(14.5, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Download the specified media selections with or without HDR content.
 /// The value for this key should be an NSNumber representing a BOOL.
 ///
 /// By default AVAssetDownloadTask will prefer HDR content.
-AVF_EXPORT NSString *const AVAssetDownloadTaskPrefersHDRKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with assetVariantQualifierWithPredicate using [NSPredicate predicateWithFormat:@'videoAttributes.videoRange == %@', AVVideoRangePQ]", macos(11.0, API_TO_BE_DEPRECATED), ios(14.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskPrefersHDRKey API_DEPRECATED("Use AVAssetDownloadConfiguration:variantQualifiers with assetVariantQualifierWithPredicate using [NSPredicate predicateWithFormat:@'videoAttributes.videoRange == %@', AVVideoRangePQ]", macos(11.0, 27.0), ios(14.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
-/// A NSURLSessionTask that accepts remote AVURLAssets to download locally.
-/// 
-/// Should be created with -[AVAssetDownloadURLSession assetDownloadTaskWithURLAsset:assetTitle:assetArtworkData:options:]. To utilize local data for playback for downloads that are in-progress, re-use the URLAsset supplied in initialization. An AVAssetDownloadTask may be instantiated with a destinationURL pointing to an existing asset on disk, for the purpose of completing or augmenting a downloaded asset.
+/// An NSURLSessionTask that downloads a remote AVURLAsset to the device for offline playback.
+///
+/// To play an asset while its download is in progress, re-use the AVURLAsset supplied to the
+/// download configuration. The asset may read locally cached segments as they become available
+/// during concurrent playback (segments are used when the streaming variant matches the
+/// downloading variant).
+///
+/// Adopt the AVAssetDownloadDelegate protocol to receive progress and completion callbacks. Use
+/// NSURLSessionTask.progress for numeric download progress updates. The delegate method
+/// URLSession:assetDownloadTask:willDownloadToURL: provides the local file URL at which the asset
+/// will be stored; save this URL to instantiate an offline AVURLAsset later.
+///
+/// A download task initialized with an AVURLAsset whose URL references an existing downloaded asset
+/// on disk may augment that asset's download — for example, by adding media selections that were
+/// not part of the original download.
+///
+/// ## Live Activity
+///
+/// On available platforms, non-discretionary asset downloads display a Live Activity on the Lock
+/// Screen and in the Dynamic Island, providing real-time download progress to the user.
+///
+/// Discretionary downloads — those created with a discretionary `NSURLSessionConfiguration` — do
+/// not display a Live Activity.
+///
+/// When multiple downloads are active from the same application, they are aggregated
+/// into a single Live Activity that shows combined progress across all downloads.
+/// For a single active download, the activity title displays the asset title.
+///
+/// If any downloads in the group fail, the Live Activity transitions to a failure state once all
+/// downloads have finished. The user may also cancel all active and queued downloads for the
+/// application directly from the Live Activity. When the user cancels downloads from the Live
+/// Activity, the tasks fail with an error in the `NSCocoaErrorDomain` domain with code
+/// `NSUserCancelledError`.
+///
+/// Download tasks are not reflected in the Live Activity until they are resumed. Tasks that are
+/// resumed while the application is running in the background may be demoted to discretionary.
+/// The system will queue downloads in the order they are resumed.
+///
+/// Subclasses of this type that are used from Swift must fulfill the requirements of a Sendable type.
 API_AVAILABLE(macos(10.15), ios(9.0), watchos(10.0), visionos(1.0)) API_UNAVAILABLE(tvos)
 @interface AVAssetDownloadTask : NSURLSessionTask
 
@@ -75,12 +111,12 @@
 @property (nonatomic, readonly) NSURL *destinationURL API_DEPRECATED("Use the URL property of URLAsset instead", ios(9.0, 10.0)) API_UNAVAILABLE(tvos, watchos, visionos) API_UNAVAILABLE(macos);
 
 /// The options supplied to the download task upon initialization.
-@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *options API_DEPRECATED("Use AVAssetDownloadConfiguration instead", macos(10.15, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, readonly, nullable) NSDictionary<NSString *, id> *options API_DEPRECATED("Use AVAssetDownloadConfiguration instead", macos(10.15, 27.0), ios(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// This property provides a collection of time ranges for which the download task has media data already downloaded and playable. The ranges provided might be discontinuous.
 /// 
 /// Returns an NSArray of NSValues containing CMTimeRanges.
-@property (nonatomic, readonly) NSArray<NSValue *> *loadedTimeRanges API_DEPRECATED("Use NSURLSessionTask.progress instead", macos(10.15, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, readonly) NSArray<NSValue *> *loadedTimeRanges API_DEPRECATED("Use NSURLSessionTask.progress instead", macos(10.15, 27.0), ios(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 // NSURLRequest and NSURLResponse objects are not available for AVAssetDownloadTask
 AV_INIT_UNAVAILABLE
@@ -166,7 +202,7 @@
 /// Should be created with -[AVAssetDownloadURLSession aggregateAssetDownloadTaskWithURLAsset:mediaSelections:assetTitle:assetArtworkData:options:. For progress tracking, monitor the delegate callbacks for each childAssetDownloadTask.
 /// 
 /// Subclasses of this type that are used from Swift must fulfill the requirements of a Sendable type.
-API_DEPRECATED("Use assetDownloadTaskWithConfiguration: instead", macos(10.15, API_TO_BE_DEPRECATED), ios(11.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos)
+API_DEPRECATED("Use assetDownloadTaskWithConfiguration: instead", macos(10.15, 27.0), ios(11.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos)
 @interface AVAggregateAssetDownloadTask : NSURLSessionTask
 
 /// The asset supplied to the download task upon initialization.
@@ -193,7 +229,7 @@
 /// - Parameter session: The session the asset download task is on.
 /// - Parameter assetDownloadTask: The AVAssetDownloadTask whose downloaded completed.
 /// - Parameter location: The location the asset has been downloaded to.
-- (void)URLSession:(NSURLSession *)session assetDownloadTask:(AVAssetDownloadTask *)assetDownloadTask didFinishDownloadingToURL:(NSURL *)location API_DEPRECATED("Use URLSession:assetDownloadTask:willDownloadToURL: instead", macos(10.15, API_TO_BE_DEPRECATED), ios(10.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED), watchos(10.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos);
+- (void)URLSession:(NSURLSession *)session assetDownloadTask:(AVAssetDownloadTask *)assetDownloadTask didFinishDownloadingToURL:(NSURL *)location API_DEPRECATED("Use URLSession:assetDownloadTask:willDownloadToURL: instead", macos(10.15, 27.0), ios(10.0, 27.0), visionos(1.0, 27.0), watchos(10.0, 27.0)) API_UNAVAILABLE(tvos);
 
 /// Method to adopt to subscribe to progress updates of an AVAssetDownloadTask.
 /// 
@@ -202,7 +238,7 @@
 /// - Parameter timeRange: A CMTimeRange indicating the time range loaded since the last time this method was called.
 /// - Parameter loadedTimeRanges: A NSArray of NSValues of CMTimeRanges indicating all the time ranges loaded by this asset download task.
 /// - Parameter timeRangeExpectedToLoad: A CMTimeRange indicating the single time range that is expected to be loaded when the download is complete.
-- (void)URLSession:(NSURLSession *)session assetDownloadTask:(AVAssetDownloadTask *)assetDownloadTask didLoadTimeRange:(CMTimeRange)timeRange totalTimeRangesLoaded:(NSArray<NSValue *> *)loadedTimeRanges timeRangeExpectedToLoad:(CMTimeRange)timeRangeExpectedToLoad API_DEPRECATED("Use NSURLSessionTask.progress instead", macos(10.15, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+- (void)URLSession:(NSURLSession *)session assetDownloadTask:(AVAssetDownloadTask *)assetDownloadTask didLoadTimeRange:(CMTimeRange)timeRange totalTimeRangesLoaded:(NSArray<NSValue *> *)loadedTimeRanges timeRangeExpectedToLoad:(CMTimeRange)timeRangeExpectedToLoad API_DEPRECATED("Use NSURLSessionTask.progress instead", macos(10.15, 27.0), ios(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Method called when the media selection for the download is fully resolved, including any automatic selections.
 /// 
@@ -227,14 +263,14 @@
 /// - Parameter session: The session the aggregate asset download task is on.
 /// - Parameter aggregateAssetDownloadTask: The AVAggregateAssetDownloadTask.
 /// - Parameter location: The file URL this task will download media data to.
-- (void)URLSession:(NSURLSession *)session aggregateAssetDownloadTask:(AVAggregateAssetDownloadTask *)aggregateAssetDownloadTask willDownloadToURL:(NSURL *)location API_DEPRECATED("Use URLSession:assetDownloadTask:willDownloadToURL: instead", macos(10.15, API_TO_BE_DEPRECATED), ios(11.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+- (void)URLSession:(NSURLSession *)session aggregateAssetDownloadTask:(AVAggregateAssetDownloadTask *)aggregateAssetDownloadTask willDownloadToURL:(NSURL *)location API_DEPRECATED("Use URLSession:assetDownloadTask:willDownloadToURL: instead", macos(10.15, 27.0), ios(11.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Method called when a child AVAssetDownloadTask completes.
 /// 
 /// - Parameter session: The session the aggregate asset download task is on.
 /// - Parameter aggregateAssetDownloadTask: The AVAggregateAssetDownloadTask.
 /// - Parameter mediaSelection: The AVMediaSelection which is now fully available for offline use.
-- (void)URLSession:(NSURLSession *)session aggregateAssetDownloadTask:(AVAggregateAssetDownloadTask *)aggregateAssetDownloadTask didCompleteForMediaSelection:(AVMediaSelection *)mediaSelection API_DEPRECATED("Use the NSURLSessionDownloadDelegate method instead, URLSession:task:didCompleteWithError:" ,macos(10.15, API_TO_BE_DEPRECATED), ios(11.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+- (void)URLSession:(NSURLSession *)session aggregateAssetDownloadTask:(AVAggregateAssetDownloadTask *)aggregateAssetDownloadTask didCompleteForMediaSelection:(AVMediaSelection *)mediaSelection API_DEPRECATED("Use the NSURLSessionDownloadDelegate method instead, URLSession:task:didCompleteWithError:" ,macos(10.15, 27.0), ios(11.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Method to adopt to subscribe to progress updates of an AVAggregateAssetDownloadTask
 /// 
@@ -244,7 +280,7 @@
 /// - Parameter loadedTimeRanges: A NSArray of NSValues of CMTimeRanges indicating all the time ranges loaded for the media selection being downloaded.
 /// - Parameter timeRangeExpectedToLoad: A CMTimeRange indicating the single time range that is expected to be loaded when the download is complete for the media selection being downloaded.
 /// - Parameter mediaSelection: The media selection which has additional media data loaded for offline use.
-- (void)URLSession:(NSURLSession *)session aggregateAssetDownloadTask:(AVAggregateAssetDownloadTask *)aggregateAssetDownloadTask didLoadTimeRange:(CMTimeRange)timeRange totalTimeRangesLoaded:(NSArray<NSValue *> *)loadedTimeRanges timeRangeExpectedToLoad:(CMTimeRange)timeRangeExpectedToLoad forMediaSelection:(AVMediaSelection *)mediaSelection API_DEPRECATED("Use NSURLSessionTask.progress: instead", macos(10.15, API_TO_BE_DEPRECATED), ios(11.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+- (void)URLSession:(NSURLSession *)session aggregateAssetDownloadTask:(AVAggregateAssetDownloadTask *)aggregateAssetDownloadTask didLoadTimeRange:(CMTimeRange)timeRange totalTimeRangesLoaded:(NSArray<NSValue *> *)loadedTimeRanges timeRangeExpectedToLoad:(CMTimeRange)timeRangeExpectedToLoad forMediaSelection:(AVMediaSelection *)mediaSelection API_DEPRECATED("Use NSURLSessionTask.progress: instead", macos(10.15, 27.0), ios(11.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 @optional
 
@@ -264,7 +300,32 @@
 
 @end
 
-/// A subclass of NSURLSession to support AVAssetDownloadTask.
+/// A subclass of NSURLSession specialized for creating and managing AVAssetDownloadTasks.
+///
+/// AVAssetDownloadURLSession must be configured with a background NSURLSessionConfiguration to
+/// support reliable downloading while the app is suspended. Use
+/// sessionWithConfiguration:assetDownloadDelegate:delegateQueue: to create a session; standard
+/// NSURLSession initializers and task-creation methods are not available on this class.
+///
+/// Background sessions persist across app launches. Downloads are managed out-of-process by the
+/// system, allowing them to continue while the app is suspended. If the system terminates the app
+/// while downloads are in progress, it will relaunch the app and call
+/// -[UIApplicationDelegate application:handleEventsForBackgroundURLSession:completionHandler:]
+/// with the session identifier. Recreate the AVAssetDownloadURLSession using the same background
+/// configuration identifier to reconnect to the running session and receive pending delegate
+/// callbacks. Call the provided completion handler once all callbacks have been delivered.
+/// If the user force-quits the application, all active downloads are cancelled and the system
+/// will not relaunch the app.
+///
+/// The background session configuration can be marked as discretionary, allowing the system to
+/// schedule downloads at an optimal time based on network conditions and battery level.
+/// Non-discretionary download tasks can only be initiated while the application is running in the
+/// foreground. Reserve non-discretionary sessions for downloads that are explicitly initiated by
+/// the user; any opportunistic downloading that occurs without the user's direct awareness should
+/// use a discretionary session.
+///
+/// Assign an AVAssetDownloadDelegate to the session to receive download progress, media selection
+/// resolution, and completion callbacks across all tasks created by the session.
 API_AVAILABLE(macos(10.15), ios(9.0), watchos(10.0), visionos(1.0)) API_UNAVAILABLE(tvos)
 @interface AVAssetDownloadURLSession : NSURLSession
 
@@ -292,7 +353,7 @@
 /// - Parameter title: A human readable title for this asset, expected to be as suitable as possible for the user's preferred languages. Will show up in the usage pane of the settings app.
 /// - Parameter artworkData: NSData representing artwork data for this asset. Optional. Will show up in the usage pane of the settings app. Must work with +[UIImage imageWithData:].
 /// - Parameter options: See AVAssetDownloadTask*Key above. Configures non-default behavior for the download task. Using this parameter is required for downloading non-default media selections for HLS assets.
-- (nullable AVAssetDownloadTask *)assetDownloadTaskWithURLAsset:(AVURLAsset *)URLAsset assetTitle:(NSString *)title assetArtworkData:(nullable NSData *)artworkData options:(nullable NSDictionary<NSString *, id> *)options API_DEPRECATED("Use assetDownloadTaskWithConfiguration: instead", macos(10.15, API_TO_BE_DEPRECATED), ios(10.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+- (nullable AVAssetDownloadTask *)assetDownloadTaskWithURLAsset:(AVURLAsset *)URLAsset assetTitle:(NSString *)title assetArtworkData:(nullable NSData *)artworkData options:(nullable NSDictionary<NSString *, id> *)options API_DEPRECATED("Use assetDownloadTaskWithConfiguration: instead", macos(10.15, 27.0), ios(10.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Creates and initializes an AVAggregateAssetDownloadTask to download multiple AVMediaSelections on an AVURLAsset.
 /// 
@@ -303,12 +364,12 @@
 /// - Parameter title: A human readable title for this asset, expected to be as suitable as possible for the user's preferred languages. Will show up in the usage pane of the settings app.
 /// - Parameter artworkData: Artwork data for this asset. Optional. Will show up in the usage pane of the settings app.
 /// - Parameter options: See AVAssetDownloadTask*Key above. Configures non-default behavior for the download task.
-- (nullable AVAggregateAssetDownloadTask *)aggregateAssetDownloadTaskWithURLAsset:(AVURLAsset *)URLAsset mediaSelections:(NSArray <AVMediaSelection *> *)mediaSelections assetTitle:(NSString *)title assetArtworkData:(nullable NSData *)artworkData options:(nullable NSDictionary<NSString *, id> *)options API_DEPRECATED("Use assetDownloadTaskWithConfiguration: instead", macos(10.15, API_TO_BE_DEPRECATED), ios(11.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos);
+- (nullable AVAggregateAssetDownloadTask *)aggregateAssetDownloadTaskWithURLAsset:(AVURLAsset *)URLAsset mediaSelections:(NSArray <AVMediaSelection *> *)mediaSelections assetTitle:(NSString *)title assetArtworkData:(nullable NSData *)artworkData options:(nullable NSDictionary<NSString *, id> *)options API_DEPRECATED("Use assetDownloadTaskWithConfiguration: instead", macos(10.15, 27.0), ios(11.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos, watchos);
 
 /// Creates and initializes an AVAssetDownloadTask to be used with this AVAssetDownloadURLSession.
-/// 
+///
 /// This method will throw an exception if the URLSession has been invalidated.
-/// 
+///
 /// - Parameter downloadConfiguration: The configuration to be used to create the download task.
 - (AVAssetDownloadTask *)assetDownloadTaskWithConfiguration:(AVAssetDownloadConfiguration *)downloadConfiguration API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0), watchos(8.0), visionos(1.0));
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetExportSession.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetExportSession.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetExportSession.h	2026-04-18 21:55:11
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetExportSession.h	2026-05-27 01:19:11
@@ -4,7 +4,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2010-2025 Apple Inc. All rights reserved.
+	Copyright 2010-2026 Apple Inc. All rights reserved.
 
 */
 
@@ -125,6 +125,57 @@
 } API_AVAILABLE(macos(13.0), ios(16.0), tvos(16.0), visionos(1.0)) API_UNAVAILABLE(watchos);
 
 /*!
+ @typedef	AVAssetExportSessionResumptionFailureReason
+ @abstract	An enum that identifies various reasons why resumable export configuration has failed.
+ */
+typedef NSString * AVAssetExportSessionResumptionFailureReason NS_SWIFT_NAME(AVAssetExportSession.ResumptionFailureReason) NS_EXTENSIBLE_STRING_ENUM API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
+
+AVF_EXPORT AVAssetExportSessionResumptionFailureReason const AVAssetExportSessionResumptionFailureReasonIncompatiblePreset API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVAssetExportSessionResumptionFailureReason const AVAssetExportSessionResumptionFailureReasonUnsupportedForPresetOnPlatform API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVAssetExportSessionResumptionFailureReason const AVAssetExportSessionResumptionFailureReasonTemporaryDirectoryDoesNotExist API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVAssetExportSessionResumptionFailureReason const AVAssetExportSessionResumptionFailureReasonIncompatibleSessionSettings  API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVAssetExportSessionResumptionFailureReason const AVAssetExportSessionResumptionFailureReasonIncompatibleTemporaryDirectoryContents API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
+
+/*!
+	@class		AVAssetExportSessionResumptionState
+
+	@abstract	AVAssetExportSessionResumptionState details the current resumption state
+				of the export session.
+				A resumable export session is configured via configureForResumableExportWithCompletionHandler:.
+ */
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+NS_REFINED_FOR_SWIFT
+@interface AVAssetExportSessionResumptionState : NSObject
+
+/*!
+	@property	resumptionConfigured
+	@abstract	Reports whether or not the export session has been successfully configure as resumable.
+	@discussion	If YES, the export session in configured as resumable.  If NO, the export session will remain
+				as non-resumable (default).  exportAsynchronouslyWithCompletionHandler may still be called
+				if this returns as NO.
+ */
+@property (readonly, getter=isResumptionConfigured) BOOL resumptionConfigured;
+
+/*!
+	@property	resumingFromPreviousState
+	@abstract	Reports whether or not a resuming export is continuing from a previous state.
+	@discussion	This indicates whether or not the export is resuming (YES) or starting from the beginning (NO).
+				Valid only if resumptionConfigured is YES.
+ */
+@property (readonly, getter=isResumingFromPreviousState) BOOL resumingFromPreviousState;
+
+/*!
+	@property	configurationFailureReason
+	@abstract	Provides details on why the session was not able to be configured as resumable.
+	@discussion	Reasons for failure include incompatible session settings and incompatible
+				directoryForTemporaryFiles contents.
+				Valid only if resumptionConfigured is NO.
+ */
+@property (readonly, nullable) AVAssetExportSessionResumptionFailureReason configurationFailureReason;
+
+@end // AVAssetExportSessionResumptionState
+
+/*!
 	@class		AVAssetExportSession
 
 	@abstract	An AVAssetExportSession creates a new timed media resource from the contents of an
@@ -198,13 +249,13 @@
    Setting the value of this property to a file type that's not among the session's supported file types will result in an NSInvalidArgumentException. See supportedFileTypes. */
 @property (nonatomic, copy, nullable) AVFileType outputFileType
 #if defined(__swift__)
-API_DEPRECATED("Use export(to:as:) async throws instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use export(to:as:) async throws instead", macos(10.7, 27.0), ios(4.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 /* Indicates the URL of the export session's output. You may use [[UTType typeWithIdentifier:outputFileType] preferredFilenameExtension] to obtain an appropriate path extension for the outputFileType you have specified. For more information, see <UniformTypeIdentifiers/UTType.h>.  */
 @property (nonatomic, copy, nullable) NSURL *outputURL
 #if defined(__swift__)
-API_DEPRECATED("Use export(to:as:) async throws instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use export(to:as:) async throws instead", macos(10.7, 27.0), ios(4.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 /* indicates that the output file should be optimized for network use, e.g. that a QuickTime movie file should support "fast start" */
@@ -258,7 +309,7 @@
 /* Specifies the progress of the export on a scale from 0 to 1.0.  A value of 0 means the export has not yet begun, A value of 1.0 means the export is complete. This property is not key-value observable. */
 @property (nonatomic, readonly) float progress
 #if defined(__swift__)
-API_DEPRECATED("Use states(updateInterval:) instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use states(updateInterval:) instead", macos(10.7, 27.0), ios(4.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
@@ -269,7 +320,7 @@
 */
 - (void)cancelExport
 #if defined(__swift__)
-API_DEPRECATED("Use Task.cancel() instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use Task.cancel() instead", macos(10.7, 27.0), ios(4.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
@@ -451,6 +502,50 @@
 @property (nonatomic, copy, nullable) NSURL *directoryForTemporaryFiles API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos);
 
 @end // AVAssetExportSessionMultipass
+
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+@interface AVAssetExportSession (AVAssetExportSessionResumable)
+/*!
+	@method		configureForResumableExportWithCompletionHandler:
+	@abstract	Attempt to configure the exportSession into resumption mode.
+	@discussion	For select encoders, an export can be performed in temporal segments, and then
+				stitched together at the end.
+
+				The client is responsible for configuring the export session identically for subsequent
+				sessions, if the export is to be resumed from partial results from a previous run.
+				
+				IMPORTANT:  directoryForTemporaryFiles MUST be specified for resumable exports.
+				This directory holds the temporary files for resumable exports which allows the export to
+				resume on a subsequent instantiation.  The client is responsible for making the
+				directoryForTemporaryFiles unique and deterministic across app launches or device reboots
+				if the session is intended to be resumable after such events.  The client must ensure that
+				it does not re-use a temporary directory corresponding to a different resumable export
+				session, or the contents between different exports may be erroneously combined.
+
+				This method validates that the currently configured export properties allow resumption,
+				and interrogates the contents of directoryForTemporaryFiles to determine if this is a resuming
+				session or a new one.  As such, this should be called after all settings are finalized for this
+				export session, i.e. just prior to exportAsynchronouslyWithCompletionHandler.
+
+				resumptionState details the currently configured resumption state of the export session.
+				Even if resumptionState indicates not all conditions for resumption are met, a client may still
+				call exportAsynchronouslyWithCompletionHandler using the current session, and the export
+				will be performed in the default (non-resuming) manner.
+
+				This method cannot be called after the export has started.
+
+				cancelExport may be called if an in-flight export needs to be interrupted.  The partial results
+				will be maintained.
+				
+				The client is responsible for deleting the temporary directory if the export will never be
+				resumed in the future.
+ 
+				Since intermediate files are written to support the resume functionality, resumable exports
+				will typically double the NAND accesses, since the samples need to be written to disk twice.
+*/
+- (void)configureForResumableExportWithCompletionHandler:(void (^)(AVAssetExportSessionResumptionState * resumptionState))completionHandler NS_REFINED_FOR_SWIFT;
+
+@end // AVAssetExportSessionResumable
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReader.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReader.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReader.h	2026-04-18 23:17:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReader.h	2026-05-27 01:34:42
@@ -180,7 +180,7 @@
  */
 - (void)addOutput:(AVAssetReaderOutput *)output
 #if __swift__
-API_DEPRECATED("Use the appropriate AVAssetReader.outputProvider(for:...) overload for your output and optional adaptor instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use the appropriate AVAssetReader.outputProvider(for:...) overload for your output and optional adaptor instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -204,7 +204,7 @@
  */
 - (BOOL)startReading
 #if __swift__
-API_DEPRECATED("Use start() instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use start() instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReaderOutput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReaderOutput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReaderOutput.h	2026-04-18 21:56:05
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetReaderOutput.h	2026-05-27 01:19:12
@@ -70,7 +70,7 @@
  */
 @property (nonatomic) BOOL alwaysCopiesSampleData
 #if __swift__
-API_DEPRECATED("It is not necessary to copy the sample data in order to make it safe to use the vended buffer", macos(10.8, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("It is not necessary to copy the sample data in order to make it safe to use the vended buffer", macos(10.8, 27.0), ios(5.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.8), ios(5.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -94,7 +94,7 @@
  */
 - (nullable CMSampleBufferRef)copyNextSampleBuffer CF_RETURNS_RETAINED
 #if __swift__
-API_DEPRECATED("Use AVAssetReaderOutput.Provider.next() instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetReaderOutput.Provider.next() instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #endif
 ;
@@ -119,7 +119,7 @@
  */
 @property (nonatomic) BOOL supportsRandomAccess
 #if __swift__
-API_DEPRECATED("Use AVAssetReader.outputProviderWithRandomAccess(for:) instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetReader.outputProviderWithRandomAccess(for:) instead", macos(10.10, 27.0), ios(8.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -157,7 +157,7 @@
  */
 - (void)resetForReadingTimeRanges:(NSArray<NSValue *> *)timeRanges
 #if __swift__
-API_DEPRECATED("Use RandomAccessController.resetForReading(timeRanges:) instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use RandomAccessController.resetForReading(timeRanges:) instead", macos(10.10, 27.0), ios(8.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -178,7 +178,7 @@
  */
 - (void)markConfigurationAsFinal
 #if __swift__
-API_DEPRECATED("Use RandomAccessController.markConfigurationAsFinal() instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use RandomAccessController.markConfigurationAsFinal() instead", macos(10.10, 27.0), ios(8.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -237,6 +237,14 @@
 	ProRes encoded media can contain up to 12bits/ch. If your source is ProRes encoded and you wish to preserve more than 8bits/ch during decompression then use one of the following pixel formats: kCVPixelFormatType_4444AYpCbCr16, kCVPixelFormatType_422YpCbCr16, kCVPixelFormatType_422YpCbCr10, or kCVPixelFormatType_64ARGB.  AVAssetReader does not support scaling with any of these high bit depth pixel formats. If you use them then do not specify kCVPixelBufferWidthKey or kCVPixelBufferHeightKey in your outputSettings dictionary. If you plan to append these sample buffers to an AVAssetWriterInput then note that only the ProRes encoders support these pixel formats.
 
 	ProRes 4444 encoded media can contain a mathematically lossless alpha channel. To preserve the alpha channel during decompression use a pixel format with an alpha component such as kCVPixelFormatType_4444AYpCbCr16 or kCVPixelFormatType_64ARGB. To test whether your source contains an alpha channel check that the track's format description has kCMFormatDescriptionExtension_Depth and that its value is 32.
+
+	Video Orientation and Transforms:
+
+	AVAssetReaderTrackOutput does not automatically apply the video track's transform when reading sample buffers. Sample buffers are returned in their encoded orientation, which may differ from the display orientation indicated by the track's preferredTransform property. The preferredTransform describes how the video frames should be rotated, scaled, and offset for display purposes.
+
+	Rotation information can be obtained from the AVAssetTrack's preferredTransform property. Clients can choose to apply this transform manually if needed for their specific use case, such as when processing frames for display or analysis.
+
+	For workflows that use AVAssetReader to read samples and AVAssetWriter to write them (such as transcoding or remuxing), it is generally more efficient to pass through the preferredTransform to the output file without modifying the pixel data. This avoids the computational cost and potential quality loss from rotating every frame. In such cases, the same transform matrix should be used when configuring the AVAssetWriterInput to maintain the correct display orientation in the output file.
  */
 + (instancetype)assetReaderTrackOutputWithTrack:(AVAssetTrack *)track outputSettings:(nullable NSDictionary<NSString *, id> *)outputSettings;
 
@@ -272,7 +280,15 @@
 	ProRes encoded media can contain up to 12bits/ch. If your source is ProRes encoded and you wish to preserve more than 8bits/ch during decompression then use one of the following pixel formats: kCVPixelFormatType_4444AYpCbCr16, kCVPixelFormatType_422YpCbCr16, kCVPixelFormatType_422YpCbCr10, or kCVPixelFormatType_64ARGB.  AVAssetReader does not support scaling with any of these high bit depth pixel formats. If you use them then do not specify kCVPixelBufferWidthKey or kCVPixelBufferHeightKey in your outputSettings dictionary. If you plan to append these sample buffers to an AVAssetWriterInput then note that only the ProRes encoders support these pixel formats.
 
 	ProRes 4444 encoded media can contain a mathematically lossless alpha channel. To preserve the alpha channel during decompression use a pixel format with an alpha component such as kCVPixelFormatType_4444AYpCbCr16 or kCVPixelFormatType_64ARGB.  To test whether your source contains an alpha channel check that the track's format description has kCMFormatDescriptionExtension_Depth and that its value is 32.
- 
+
+	Video Orientation and Transforms:
+
+	AVAssetReaderTrackOutput does not automatically apply the video track's transform when reading sample buffers. Sample buffers are returned in their encoded orientation, which may differ from the display orientation indicated by the track's preferredTransform property. The preferredTransform describes how the video frames should be rotated, scaled, and offset for display purposes.
+
+	Rotation information can be obtained from the AVAssetTrack's preferredTransform property. Clients can choose to apply this transform manually if needed for their specific use case, such as when processing frames for display or analysis.
+
+	For workflows that use AVAssetReader to read samples and AVAssetWriter to write them (such as transcoding or remuxing), it is generally more efficient to pass through the preferredTransform to the output file without modifying the pixel data. This avoids the computational cost and potential quality loss from rotating every frame. In such cases, the same transform matrix should be used when configuring the AVAssetWriterInput to maintain the correct display orientation in the output file.
+
 	This method throws an exception for any of the following reasons:
 		- the output settings dictionary contains an unsupported key mentioned above
 		- the output settings dictionary does not contain any recognized key
@@ -343,7 +359,7 @@
  @abstract
 	Returns an instance of AVAssetReaderAudioMixOutput for reading mixed audio from the specified audio tracks, with optional audio settings.
 
- @param tracks
+ @param audioTracks
 	An NSArray of AVAssetTrack objects from which the created object should read sample buffers to be mixed.
  @param audioSettings
 	An NSDictionary of audio settings to be used for audio output.
@@ -364,7 +380,7 @@
  @abstract
 	Creates an instance of AVAssetReaderAudioMixOutput for reading mixed audio from the specified audio tracks, with optional audio settings.
 
- @param tracks
+ @param audioTracks
 	An NSArray of AVAssetTrack objects from which the created object should read sample buffers to be mixed.
  @param audioSettings
 	An NSDictionary of audio settings to be used for audio output.
@@ -459,7 +475,7 @@
  @abstract
 	Creates an instance of AVAssetReaderVideoCompositionOutput for reading composited video from the specified video tracks and supplying media data according to the specified video settings.
 
- @param tracks
+ @param videoTracks
 	An NSArray of AVAssetTrack objects from which the resulting AVAssetReaderVideoCompositionOutput should read video frames for compositing.
  @param videoSettings
 	An NSDictionary of video settings to be used for video output.  See AVVideoSettings.h for more information about how to construct a video settings dictionary.
@@ -484,7 +500,7 @@
  @abstract
 	Creates an instance of AVAssetReaderVideoCompositionOutput for reading composited video from the specified video tracks and supplying media data according to the specified video settings.
 
- @param tracks
+ @param videoTracks
 	An NSArray of AVAssetTrack objects from which the resulting AVAssetReaderVideoCompositionOutput should read video frames for compositing.
  @param videoSettings
 	An NSDictionary of video settings to be used for video output.  See AVVideoSettings.h for more information about how to construct a video settings dictionary.
@@ -565,7 +581,7 @@
  */
 NS_SWIFT_NONSENDABLE
 #if __swift__
-API_DEPRECATED("Use AVAssetReader.outputMetadataProvider(for:) instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetReader.outputMetadataProvider(for:) instead", macos(10.10, 27.0), ios(8.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -582,7 +598,7 @@
  @abstract
 	Creates a new timed metadata group adaptor for retrieving timed metadata group objects from an asset reader output.
 
- @param	assetReaderOutput
+ @param	trackOutput
 	An instance of AVAssetReaderTrackOutput that vends sample buffers containing metadata, e.g. an AVAssetReaderTrackOutput object initialized with a track of media type AVMediaTypeMetadata and nil outputSettings.
  @result
 	An instance of AVAssetReaderOutputMetadataAdaptor
@@ -599,7 +615,7 @@
  @abstract
 	Creates a new timed metadata group adaptor for retrieving timed metadata group objects from an asset reader output.
 
- @param	assetReaderOutput
+ @param	trackOutput
 	An instance of AVAssetReaderTrackOutput that vends sample buffers containing metadata, e.g. an AVAssetReaderTrackOutput object initialized with a track of media type AVMediaTypeMetadata and nil outputSettings.
  @result
 	An instance of AVAssetReaderOutputMetadataAdaptor
@@ -649,7 +665,7 @@
  */
 NS_SWIFT_NONSENDABLE
 #if __swift__
-API_DEPRECATED("Use AVAssetReader.outputCaptionProvider(for:validationDelegate:) instead", macos(12.0, API_TO_BE_DEPRECATED), ios(18.0, API_TO_BE_DEPRECATED), macCatalyst(15.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetReader.outputCaptionProvider(for:validationDelegate:) instead", macos(12.0, 27.0), ios(18.0, 27.0), macCatalyst(15.0, 27.0))
 API_UNAVAILABLE(tvos, watchos, visionos)
 #else
 API_AVAILABLE(macos(12.0), ios(18.0), macCatalyst(15.0)) API_UNAVAILABLE(tvos, watchos, visionos)
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriter.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriter.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriter.h	2026-04-18 21:56:05
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriter.h	2026-05-27 00:09:45
@@ -75,9 +75,9 @@
  @abstract
 	Returns an instance of AVAssetWriter configured to write to a file in a specified container format.
  
- @param URL
+ @param outputURL
 	The location of the file to be written. The URL must be a file URL.
- @param fileType
+ @param outputFileType
 	A UTI indicating the format of the file to be written.
  @param outError
 	On return, if initialization of the AVAssetWriter fails, points to an NSError describing the nature of the failure.
@@ -96,9 +96,9 @@
  @abstract
 	Creates an instance of AVAssetWriter configured to write to a file in a specified container format.
  
- @param URL
+ @param outputURL
 	The location of the file to be written. The URL must be a file URL.
- @param fileType
+ @param outputFileType
 	A UTI indicating the format of the file to be written.
  @param outError
 	On return, if initialization of the AVAssetWriter fails, points to an NSError describing the nature of the failure.
@@ -281,7 +281,7 @@
  */
 - (void)addInput:(AVAssetWriterInput *)input
 #if __swift__
-API_DEPRECATED("Use the appropriate AVAssetWriter.inputReceiver(for:...) overload for your input and optional adaptor instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use the appropriate AVAssetWriter.inputReceiver(for:...) overload for your input and optional adaptor instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -305,7 +305,7 @@
  */
 - (BOOL)startWriting
 #if __swift__
-API_DEPRECATED("Use start() instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use start() instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -750,6 +750,25 @@
 	If clients implement the -assetWriter:didOutputSegmentData:segmentType:segmentReport: method, that method is called instead of this one.
  */
 - (void)assetWriter:(AVAssetWriter *)writer didOutputSegmentData:(NSData *)segmentData segmentType:(AVAssetSegmentType)segmentType;
+
+@end
+
+API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+@interface AVAssetWriter (AVAssetWriterProVideoStorage)
+
+/// Indicates whether the receiver supports writing to pre-allocated storage on this device for high data rate video capture formats such as ProRes.
+///
+/// Check this value prior to setting the `usesProVideoStorage` property to avoid exceptions when pre-allocated storage is not supported.
+@property(nonatomic, readonly, getter=isProVideoStorageSupported) BOOL proVideoStorageSupported API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/// Indicates whether to use pre-allocated storage.
+///
+/// The default value is `NO`. See more detailed description of ProVideoStorage in `AVProVideoStorage.h`.
+///
+/// An exception will be thrown if clients try to set `YES` if the value of the `proVideoStorageSupported` property is `NO`.
+///
+/// An exception will be thrown if clients try to set this property after `-startWriting` has been called on the receiver.
+@property (nonatomic) BOOL usesProVideoStorage API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriterInput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriterInput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriterInput.h	2026-04-18 20:48:39
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWriterInput.h	2026-05-27 01:19:11
@@ -157,7 +157,7 @@
 /// This property is key value observable. Observers should not assume that they will be notified of changes on a specific thread.
 @property (nonatomic, readonly, getter=isReadyForMoreMediaData) BOOL readyForMoreMediaData
 #if __swift__
-API_DEPRECATED("Use the input receiver's async append(...) method instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use the input receiver's async append(...) method instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -173,7 +173,7 @@
 /// This property cannot be set after writing on the receiver's AVAssetWriter has started.
 @property (nonatomic) BOOL expectsMediaDataInRealTime
 #if __swift__
-API_DEPRECATED("Use the input receiver's appendImmediately(...) method instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use the input receiver's appendImmediately(...) method instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -215,7 +215,7 @@
 /// - Parameter block: The block the input should invoke to obtain media data.
 - (void)requestMediaDataWhenReadyOnQueue:(dispatch_queue_t)queue usingBlock:(void (^ NS_SWIFT_SENDABLE)(void))block
 #if __swift__
-API_DEPRECATED("Use the input receiver's async append(...) method on its own task instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use the input receiver's async append(...) method on its own task instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -258,7 +258,7 @@
 /// - Returns: A BOOL value indicating success of appending the sample buffer. If a result of NO is returned, clients can check the value of AVAssetWriter.status to determine whether the writing operation completed, failed, or was cancelled.  If the status is AVAssetWriterStatusFailed, AVAsset.error will contain an instance of NSError that describes the failure.
 - (BOOL)appendSampleBuffer:(CMSampleBufferRef)sampleBuffer
 #if __swift__
-API_DEPRECATED("Use SampleBufferReceiver.append(_:) instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use SampleBufferReceiver.append(_:) instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -546,7 +546,7 @@
 /// Instances of AVAssetWriterInputPixelBufferAdaptor provide a CVPixelBufferPool that can be used to allocate pixel buffers for writing to the output file. Using the provided pixel buffer pool for buffer allocation is typically more efficient than appending pixel buffers allocated using a separate pool.
 NS_SWIFT_NONSENDABLE
 #if __swift__
-API_DEPRECATED("Use AVAssetWriter.inputPixelBufferReceiver(for:pixelBufferAttributes:) instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.1, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetWriter.inputPixelBufferReceiver(for:pixelBufferAttributes:) instead", macos(10.7, 27.0), ios(4.1, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.7), ios(4.1), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -640,7 +640,7 @@
 /// Instances of AVAssetWriterInputTaggedPixelBufferGroupAdaptor provide a CVPixelBufferPool that can be used to allocate the pixel buffers of tagged buffer groups for writing to the output file. Using the provided pixel buffer pool for buffer allocation is typically more efficient than appending pixel buffers allocated using a separate pool.
 NS_SWIFT_NONSENDABLE
 #if __swift__
-API_DEPRECATED("Use AVAssetWriter.inputTaggedPixelBufferGroupReceiver(for:pixelBufferAttributes:) instead", macos(14.0, API_TO_BE_DEPRECATED), ios(17.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetWriter.inputTaggedPixelBufferGroupReceiver(for:pixelBufferAttributes:) instead", macos(14.0, 27.0), ios(17.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(tvos, watchos)
 #else
 API_AVAILABLE(macos(14.0), ios(17.0), visionos(1.0)) API_UNAVAILABLE(tvos, watchos)
@@ -704,7 +704,8 @@
 /// Before calling this method, you must ensure that the input that underlies the receiver is attached to an AVAssetWriter via a prior call to -addInput: and that -startWriting has been called on the asset writer. It is an error to invoke this method before starting a session (via -[AVAssetWriter startSessionAtSourceTime:]) or after ending a session (via -[AVAssetWriter endSessionAtSourceTime:]).
 /// 
 /// In an AVAssetWriterInput instance creation with AVMediaTypeVideo, kVTCompressionPropertyKey_MVHEVCVideoLayerIDs key must be specified as part of the dictionary given for AVVideoCompressionPropertiesKey. It sets video layer IDs to a target multi-image video encoder. This method checks the values for kCMTagCategory_VideoLayerID tag in tag collections of taggedPixelBufferGroup over the array values for kVTCompressionPropertyKey_MVHEVCVideoLayerIDs key. An NSInvalidArgumentException will be raised if the video layer IDs mismatch between the value of kVTCompressionPropertyKey_MVHEVCVideoLayerIDs in the AVVideoCompressionPropertiesKey sub-dictionary of the input's outputSettings property and tag collections of taggedPixelBufferGroup.
-/// 
+/// For MVHEVC encoding, it is recommended to set the boolean values to true for kVTCompressionPropertyKey_HasLeftStereoEyeView and kVTCompressionPropertyKey_HasRightStereoEyeView in the AVVideoCompressionPropertiesKey sub-dictionary. This will ensure that the values are included in the output stream's format description with the kCMFormatDescriptionExtension_HasLeftStereoEyeView and kCMFormatDescriptionExtension_HasRightStereoEyeView keys.
+///
 /// Below is a sample code sketch focusing on data flow that illustrates how you might append a taggedPixelBufferGroup instance.
 /// ```objc
 /// // Set up an AVAssetWriterInput and AVAssetWriterInputTaggedPixelBufferGroupAdaptor instance
@@ -743,7 +744,7 @@
 /// Defines an interface for writing metadata, packaged as instances of AVTimedMetadataGroup, to a single AVAssetWriterInput object.
 NS_SWIFT_NONSENDABLE
 #if __swift__
-API_DEPRECATED("Use AVAssetWriter.inputMetadataReceiver(for:) instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetWriter.inputMetadataReceiver(for:) instead", macos(10.10, 27.0), ios(8.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0))
 API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
@@ -806,7 +807,7 @@
 /// An adaptor class for appending instances of AVCaption to an asset writer input. -[AVAssetWriterInput -appendSampleBuffer:] will throw an exception if used when this adaptor is attached.
 NS_SWIFT_NONSENDABLE
 #if __swift__
-API_DEPRECATED("Use AVAssetWriter.inputCaptionReceiver(for:) instead", macos(12.0, API_TO_BE_DEPRECATED), ios(18.0, API_TO_BE_DEPRECATED), macCatalyst(15.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use AVAssetWriter.inputCaptionReceiver(for:) instead", macos(12.0, 27.0), ios(18.0, 27.0), macCatalyst(15.0, 27.0))
 API_UNAVAILABLE(tvos, watchos, visionos)
 #else
 API_AVAILABLE(macos(12.0), ios(18.0), macCatalyst(15.0)) API_UNAVAILABLE(tvos, watchos, visionos)
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWritingPlanner.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWritingPlanner.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWritingPlanner.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetWritingPlanner.h	2026-05-27 00:09:43
@@ -0,0 +1,689 @@
+#if !__has_include(<AVFCore/AVAssetWritingPlanner.h>)
+/*
+	File:  AVAssetWritingPlanner.h
+
+	Framework:  AVFoundation
+
+	Copyright (c) 2025-2026 Apple Inc. All rights reserved.
+
+	AVAssetWritingPlanner orchestrates an incremental and resumable asset file
+	writing session, breaking exports into discrete segments that can be written
+	independently and resumed after interruption. Not intended for real-time
+	applications. See class documentation below for the full workflow.
+
+*/
+
+
+#import <AVFoundation/AVBase.h>
+#import <Foundation/Foundation.h>
+#import <CoreFoundation/CFBase.h>
+#import <AVFoundation/AVVideoSettings.h>
+#import <AVFoundation/AVComposition.h>
+#import <AVFoundation/AVAssetWriterInput.h>
+
+#import <CoreMedia/CMTime.h>
+#import <CoreMedia/CMTimeRange.h>
+
+#define AVF_VTCOMPRESSIONSESSION_AVAILABLE (__has_include(<VideoToolbox/VTCompressionSession.h>))
+
+#if AVF_VTCOMPRESSIONSESSION_AVAILABLE
+#import <VideoToolbox/VTCompressionSession.h>
+#endif // AVF_VTCOMPRESSIONSESSION_AVAILABLE
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @struct AVPlannedVideoSegmentBoundaryGuidelines
+ @abstract
+	AVPlannedVideoSegmentBoundaryGuidelines provides guidance on determining planned segment boundaries for a video track in an incremental writing session executed by the AVAssetWritingPlanner.
+
+ @field	minimumFrameCount
+		The minimum number of frames in each incremental segment
+		0 means that incremental segmentation is not supported for this codecType.
+		1 means there is no frame count restriction for incremental encoding for this codecType.
+		Using 1 for segment frame count is not recommended because of the performance overhead, so the client should choose a value that represents a reasonable amount of work.
+ @field	minimumDuration
+		The minimum duration of each incremental segment
+		kCMTimeZero means there is no minimum segment duration requirement.
+		kCMTimePositiveInfinity means that incremental segmentation is not supported for this codecType.
+
+ @discussion
+	The properties provide guidance on determining segment boundaries for a video track in an incremental writing session. All conditions should be supported for best results. The client should choose frame count and minimum duration that meet the minimum requirement. However, the client should also consider the balance between overhead caused by completing and saving states for small segments, and the cost of having to redo a large segment if the incremental session stopped in the middle of a segment due to errors or crashes. For example, use 1 minute segments for 4K60fps video.
+ */
+typedef struct {
+	NSInteger	minimumFrameCount;
+	CMTime		minimumDuration;
+} AVPlannedVideoSegmentBoundaryGuidelines API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+NS_SWIFT_NAME(AVAssetWritingPlanner.SegmentBoundaryGuidelines);
+
+@class AVAssetTrackPlan, AVPlannedVideoSegmentConfiguration, AVPlannedSegmentWritingRequest, AVAssetWritingPlannerProgress;
+
+/*!
+ @class AVAssetWritingPlanner
+ @abstract
+	AVAssetWritingPlanner orchestrates incremental writing of media files.
+
+ @discussion
+	AVAssetWritingPlanner orchestrates an incremental and resumable asset file
+	writing session. It keeps track of the progress of the incremental segments,
+	and can resume the writing from the last checkpoint. This is NOT intended for
+	any real time applications. Also, not all tracks can be written incrementally.
+	The workflow is as follows:
+	1. The client creates the planner with a unique directoryForTemporaryFiles.
+	2. The client tells the planner which tracks are to be written incrementally
+	   by calling the "planTrack:withSegmentsGeneratedBy:" method, providing a
+	   callback block that writes one segment per block invocation.
+	3. The client kicks off the incremental writing session by calling the
+	   "executePlanWithCompletionHandler" method.
+	4. The planner will call the writingSegmentCallbackBlock to ask the client to
+	   write one incremental segment of one track at a time. The client code
+	   should write one incremental segment according to the
+	   "AVPlannedSegmentWritingRequest" object passed in to the callback block.
+	   Clients must call "finish" or "finishWithError" or "finishWithClientState"
+	   or "cancel" methods on the request object when it finishes the segment
+	   successfully, or encountered an error, or wants to cancel the writing of
+	   the segment.
+	5. At the end of the writing, after all incremental segments are finished,
+	   the planner calls the completionHandler. The client can use the
+	   "assemblyComposition" object passed in to the completionHandler to
+	   assemble the incremental segments into full tracks and export it to a
+	   final output file. The completionHandler will also be called when there
+	   is any irrecoverable error.
+	6. The client is responsible for cleaning all files in the
+	   directoryForTemporaryFiles after the incremental session is done and the
+	   final output file is written.
+
+	AVAssetWritingPlanner is able to recognize when a plan-in-progress matching
+	the plan was already saved at directoryForTemporaryFiles, presumably by a
+	previous invocation of the client, and possibly aborted due to that client
+	being terminated abruptly, and will assist by resuming the plan at the first
+	step that wasn't previously completed.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+NS_SWIFT_NONSENDABLE
+@interface AVAssetWritingPlanner : NSObject
+
+/*!
+ @method initWithDirectoryForTemporaryFiles:
+ @abstract
+	Creates an instance of AVAssetWritingPlanner given a unique file directory to host all incremental segment files and other intermediate files.
+
+ @param directoryForTemporaryFiles
+	The file directory to host all incremental segment files and other intermediate files for the current AVAssetWritingPlanner operation.
+
+ @result
+	An instance of AVAssetWritingPlanner.
+
+ @discussion
+	The directoryForTemporaryFiles must differ between export operations, but remain identical when resuming the same export operation.  The client is responsible for ensuring that this NSURL can be re-synthesized exactly across multiple launches of the app and device reboots (if desired).  For example, if there are multiple source assets that need to be exported concurrently, these should result in unique NSURLs so that the planner can correctly identify each one.
+	Another example is if the same source asset is being output with different compression configurations, they also should be uniquely identifiable so that they do not alias to the same output file.
+	Source assets, compression configs, and video composition settings should all be taken into account when generating the unique URL.
+	A resuming planner instance can only find the files from a previous planner instance if presented with the identical URL.  All intermediate segment files and metadata files are stored in the specified directoryForTemporaryFiles.
+	This initializer throws NSInvalidArgumentException if directoryForTemporaryFiles does not exist, or it is not writable, or it contains a corrupted AVAssetWritingPlanner incremental state file.
+ */
+- (instancetype)initWithDirectoryForTemporaryFiles:(NSURL *)directoryForTemporaryFiles NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+/*!
+ @property progress
+ @abstract
+	The current progress of the AVAssetWritingPlanner.
+
+ @discussion
+	Returns an AVAssetWritingPlannerProgress object that can be queried for per-track and overall progress information.
+*/
+@property (readonly) AVAssetWritingPlannerProgress *progress;
+
+/*!
+ @method segmentBoundaryGuidelinesForVideoCodecType:videoEncoderSpecification:
+ @abstract
+	Returns segment boundary guidelines that help clients determine how to segment compression video tracks with best results.
+
+ @param videoCodecType
+	The output videoCodecType for the video track.
+ @param videoEncoderSpecification
+	The video encoder specification includes options for choosing a specific video encoder. This is a dictionary containing kVTVideoEncoderSpecification_* keys specified in the VideoToolbox framework.
+
+ @result
+	An AVPlannedVideoSegmentBoundaryGuidelines.
+
+ @discussion
+	The videoEncoderSpecification parameter here is the same encoder specification the client uses to compress the video track.
+*/
++ (AVPlannedVideoSegmentBoundaryGuidelines)segmentBoundaryGuidelinesForVideoCodecType:(AVVideoCodecType)videoCodecType videoEncoderSpecification:(NSDictionary *)videoEncoderSpecification
+	NS_REFINED_FOR_SWIFT;
+
+/*!
+ @method segmentBoundaryRecommendationsForVideoAVAssetTrack:minimumSegmentDuration:minimumSegmentFrameCount:
+ @abstract
+	Returns segment boundary recommendations for a given source video asset track.
+
+ @param videoAssetTrack
+	The source video AVAssetTrack to be analyzed.
+ @param minimumSegmentDuration
+	The client selected minimum duration for the segments.
+ @param minimumSegmentFrameCount
+	The minimum number of source frames in a segment.
+
+ @result
+	Array of AVPlannedVideoSegmentConfigurations.
+
+ @discussion
+	This is a convenience method that can help clients to pick optimal segmentation boundaries for a given
+	source video AVAssetTrack based on the structure of the track and the minimumSegmentDuration and
+	minimumSegmentFrameCount values provided.
+
+	The client needs to ensure that the minimumSegmentDuration is greater than or equal to the segment
+	boundary guidelines for the codec type.  The client should also ensure that minimumSegmentFrameCount
+	also exceeds the segment boundary guidelines.
+
+	The segments returned will satisfy both the minimumSegmentDuration and minimumSegmentFrameCount
+	requirements.  The only exception is the very last segment, which may be shorter.
+
+	The returned array will ensure that segment boundaries occur on sample boundaries.
+
+	Clients can use these results to fill in the AVPlannedVideoSegmentConfiguration for this asset track,
+	if the output maintains the source timing.  If the output timing differs from the source, then the
+	returned AVPlannedVideoSegmentConfiguration array's results need to be modified accordingly by the client.
+
+	This method throws NSInvalidArgumentException if minimumSegmentDuration is not numeric or is less than
+	or equal to zero, or if minimumSegmentFrameCount is less than or equal to 0.
+*/
++ (NSArray <AVPlannedVideoSegmentConfiguration *> *)segmentBoundaryRecommendationsForVideoAVAssetTrack:(AVAssetTrack *)videoAssetTrack minimumSegmentDuration:(CMTime)minimumSegmentDuration minimumSegmentFrameCount:(NSInteger)minimumSegmentFrameCount
+	NS_SWIFT_NAME(segmentBoundaryRecommendations(forVideoTrack:minimumSegmentDuration:minimumSegmentFrameCount:));
+
+/*!
+ @method planTrack:withSegmentsGeneratedBy:
+ @abstract
+	Adds an AVAssetTrackPlan to this AVAssetWritingPlanner, with a block to be called by the planner to generate each segment of the track.
+
+ @param trackPlan
+	The track plan contains information about the track and boundaries of all the segments.
+ @param writingSegmentCallbackBlock
+	A block to be called by the AVAssetWritingPlanner on each incremental segment for this track to write the segment to an intermediate file, according to the specifications in the "segmentWriteRequest" object passed to the block.
+
+ @discussion
+	This method throws NSInternalInconsistencyException if a trackPlan with the same assemblyTrackID already exists in the planner, or if called after executePlanWithCompletionHandler: has been invoked.
+*/
+- (void)planTrack:(AVAssetTrackPlan *)trackPlan withSegmentsGeneratedBy:(void (^ NS_SWIFT_SENDABLE)(AVPlannedSegmentWritingRequest * NS_SWIFT_SENDING segmentWriteRequest))writingSegmentCallbackBlock
+NS_REFINED_FOR_SWIFT;
+/*!
+ @method executePlanWithCompletionHandler:
+ @abstract
+	Starts the incremental segment writing.
+
+ @param completionHandler
+	Called when all the incremental segments on all tracks added to the planner have completed, or some error occurs.
+
+ @discussion
+	The planner calls the writingSegmentCallbackBlock sequentially, starting with the first segment work, or at the next unfinished segment if resuming a previously suspended session.
+	The completionHandler is called upon failure or success.  When called with success (error is nil), this means that all segments for all tracks have been completed.  The assemblyComposition will be non-nil and can be used to put the incremental tracks back together.  One way to accomplish this is by feeding the assemblyComposition through AVAssetExportSession with the pass-through preset.
+	The client is responsible for combining any other tracks (those that were not eligible for incremental writing), as well as establishing any track references between the incrementally written tracks and the other tracks in the final asset.
+*/
+-(void)executePlanWithCompletionHandler:
+		(void (^ NS_SWIFT_SENDABLE)(AVComposition * _Nullable NS_SWIFT_SENDING assemblyComposition, NSError * _Nullable error))completionHandler
+NS_REFINED_FOR_SWIFT;
+
+/*!
+ @method executePlanOnQueue:withCompletionHandler:
+ @abstract
+	Starts the incremental segment writing on a given dispatch queue
+
+ @param executionQueue
+	The dispatch queue on which the planner executes the plans. The segment writing callback blocks and the completion handler are called from this queue.
+
+ @param completionHandler
+	Called when all the incremental segments on all tracks added to the planner have completed, or some error occurs.
+
+ @discussion
+	The planner calls the writingSegmentCallbackBlock sequentially, starting with the first segment work, or at the next unfinished segment if resuming a previously suspended export.
+	The completionHandler is called upon failure or success.  When called with success (error is nil), this means that all segments for all tracks have been completed.  The assemblyComposition will be non-nil and can be used to put the incremental tracks back together.  One way to accomplish this is by feeding the assemblyComposition through AVAssetExportSession with the pass-through preset.
+	The client is responsible for combining any other tracks (those that were not eligible for incremental writing), as well as establishing any track references between the incrementally written tracks and the other tracks in the final asset.
+*/
+-(void)executePlanOnQueue:(dispatch_queue_t)executionQueue
+	withCompletionHandler:(void (^ NS_SWIFT_SENDABLE)(AVComposition * _Nullable NS_SWIFT_SENDING assemblyComposition, NSError * _Nullable error))completionHandler
+NS_SWIFT_UNAVAILABLE("Use executePlan(completionHandler:) instead");
+
+AV_INIT_UNAVAILABLE
+
+@end // AVAssetWritingPlanner
+
+
+/*!
+ @class AVAssetWritingPlannerProgress
+ @abstract
+	AVAssetWritingPlannerProgress tracks the progress of incremental writing for each track in an AVAssetWritingPlanner session.
+
+ @discussion
+	This class provides per-track progress information as a percentage of the total duration completed. Progress can be queried by assemblyTrackID.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+NS_SWIFT_SENDABLE
+@interface AVAssetWritingPlannerProgress : NSObject
+
+/*!
+ @method progressForTrack:
+ @abstract
+	Returns the progress for a specific track identified by its assemblyTrackID.
+
+ @param assemblyTrackID
+	The track ID to query progress for.
+
+ @result
+	A float value between 0.0 and 1.0 representing the percentage of duration completed for the track. Returns 0.0 if the track ID is not found.
+
+ @discussion
+	The progress is calculated as the ratio of completed duration to total duration for the track.
+*/
+- (float)progressForTrack:(CMPersistentTrackID)assemblyTrackID
+	NS_SWIFT_NAME(progress(forTrack:));
+
+/*!
+ @property overallProgress
+ @abstract
+	The overall progress across all tracks.
+
+ @discussion
+	Returns a float value between 0.0 and 1.0 representing the overall progress. This is calculated as the average progress of all tracks weighted by their durations.
+*/
+@property (readonly) float overallProgress;
+
+@end // AVAssetWritingPlannerProgress
+
+
+/*!
+ @class AVPlannedSegmentConfiguration
+ @abstract
+	AVPlannedSegmentConfiguration describes the requirements for a planned segment in an incremental writing session executed by the AVAssetWritingPlanner.   Subclasses of this type that are used from Swift must fulfill the requirements of a Sendable type.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+@interface AVPlannedSegmentConfiguration : NSObject
+
+/*!
+ @method initWithDuration
+ @abstract
+	Creates an instance of AVPlannedSegmentConfiguration specifying the duration of the planned segment.
+
+ @param duration
+	The total duration of this planned segment. If an empty edit is included, this duration may be larger than the sum of the durations of the samples in this planned segment.
+
+ @result
+	An instance of AVPlannedSegmentConfiguration, or nil if initialization fails.
+
+ @discussion
+	The duration parameter must be numeric and greater than 0. Otherwise, the initializer throws NSInvalidArgumentException.
+ */
+- (instancetype)initWithDuration:(CMTime)duration NS_DESIGNATED_INITIALIZER;
+
+/*!
+ @property duration
+ @abstract
+	The duration of this planned segment.
+ */
+@property (readonly) CMTime duration;
+
+AV_INIT_UNAVAILABLE
+
+@end // AVPlannedSegmentConfiguration
+
+/*!
+ @class AVPlannedVideoSegmentConfiguration
+ @abstract
+	AVPlannedVideoSegmentConfiguration describes the requirements for a planned video segment in an incremental writing session executed by the AVAssetWritingPlanner.
+
+ @discussion
+	Use this class instead of the base class AVPlannedSegmentConfiguration if you are setting up AVAssetWriterInput to do video compression. AVAssetWritingPlanner will provide required video compression properties in its AVPlannedSegmentWritingRequest that are needed to prevent visual artifacts on segment boundaries.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+@interface AVPlannedVideoSegmentConfiguration : AVPlannedSegmentConfiguration
+
+/*!
+ @method initWithNumberOfFrames:duration:
+ @abstract
+	Creates an instance of AVPlannedVideoSegmentConfiguration specifying the number of frames in and total duration of the segment.
+
+ @param frameCount
+	The number of frames in this planned video segment.
+ @param duration
+	The duration of this planned video segment.
+
+ @result
+	An instance of AVPlannedVideoSegmentConfiguration.
+
+ @discussion
+	For best results, frameCount and duration should be greater or equal to the minimumFrameCount and minimumDuration of AVPlannedVideoSegmentBoundaryGuidelines respectively.
+	This initializer throws NSInvalidArgumentException if frameCount is less than or equal to 0, or duration is not numeric, or duration is less than or equal to 0.
+ */
+- (instancetype)initWithNumberOfFrames:(NSInteger)frameCount duration:(CMTime)duration NS_DESIGNATED_INITIALIZER;
+
+/*!
+ @property frameCount
+ @abstract
+	The number of frames in this planned video segment.
+ */
+@property (readonly) NSInteger frameCount;
+
+AV_INIT_UNAVAILABLE
+
+@end // AVPlannedVideoSegmentConfiguration
+
+/*!
+ @class AVAssetTrackPlan
+ @abstract
+	AVAssetTrackPlan holds information about a track and how it should be segmented and executed in an incremental writing session.
+
+ @discussion
+	Call AVAssetWritingPlanner's "planTrack:withSegmentsGeneratedBy:" method to add an AVAssetTrackPlan to the planner to include it in the incremental writing session.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+@interface AVAssetTrackPlan : NSObject
+
+/*!
+ @property assemblyTrackID
+ @abstract
+	This is the track ID of this track when it is included in the assemblyComposition the planner passes to the completion handler to assemble all planned segments of all tracks into a single AVComposition.
+
+ @discussion
+	The assemblyTrackID serves the purpose as a unique identifier of the track in the incremental writing session. This does not necessarily match the trackID of the source asset.
+	The client is responsible for remembering the relationship between assemblyTrackID and the trackID in the source asset.
+*/
+@property (readonly) CMPersistentTrackID assemblyTrackID;
+
+/*!
+ @property mediaType
+ @abstract
+	The media type of this track.
+ */
+@property (readonly) AVMediaType mediaType;
+
+/*!
+ @property segmentConfigurations
+ @abstract
+	An array of AVPlannedSegmentConfigurations, each element specifying the configuration of a planned segment, ordered in output PTS order.
+ */
+@property (readonly, copy) NSArray<AVPlannedSegmentConfiguration *> *segmentConfigurations;
+
+/*!
+ @method initWithMediaType:segmentConfigurations:assemblyTrackID:
+ @abstract
+	Returns an instance of AVAssetTrackPlan
+
+ @param mediaType
+	Media type of the track
+ @param segmentConfigurations
+	Segment configurations of the track
+ @param trackID
+	The trackID that identifies this track in the assemblyComposition the planner passes to the completion handler of the incremental writing session.
+
+ @discussion
+	This initializer throws NSInvalidArgumentException if trackID is kCMPersistentTrackID_Invalid.
+ */
+- (instancetype)initWithMediaType:(AVMediaType)mediaType segmentConfigurations:(NSArray<AVPlannedSegmentConfiguration *> *)segmentConfigurations assemblyTrackID:(CMPersistentTrackID)trackID NS_DESIGNATED_INITIALIZER;
+
+AV_INIT_UNAVAILABLE
+
+@end // AVAssetTrackPlan
+
+/*!
+ @class AVAssetVideoTrackPlan
+ @abstract
+	AVAssetVideoTrackPlan holds information about a track and how it should be segmented and executed in an incremental writing session.
+
+ @discussion
+	Call AVAssetWritingPlanner's "planTrack:withSegmentsGeneratedBy:" method to add an AVAssetTrackPlan to the planner's plan to include it in the incremental writing session.
+	Use this class instead of the base class AVAssetTrackPlan if you are setting up AVAssetWriter with video compression. This configuration hints to the planner that it
+	must coordinate segment boundaries transitions between segments.  This is abstracted from the client via using either the createResumableAVAssetWriterInputWithMediaType
+	or createResumableCompressionSessionWithAllocator helper functions within the AVPlannedVideoSegmentWritingRequest.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+@interface AVAssetVideoTrackPlan : AVAssetTrackPlan
+
+/*!
+ @property videoCodecType
+ @abstract
+	Video codec type of this track
+ */
+@property (readonly) AVVideoCodecType videoCodecType;
+
+/*!
+ @method initWithVideoCodecType:mediaType:segmentConfigurations:assemblyTrackID:
+ @abstract
+	Returns an instance of AVAssetVideoTrackPlan
+
+ @param videoCodecType
+	Video codec type of the track
+ @param encoderSpecification
+	The encoder specification the client will use to write planned segments of this track
+ @param mediaType
+	Media type of the track. Only AVMediaTypeVideo and AVMediaTypeAuxiliaryPicture are supported.
+ @param segmentConfigurations
+	Segment configurations of the track
+ @param trackID
+	The trackID that identifies this track in the assemblyComposition the planner passes to the completion handler of the incremental writing session.
+
+ @discussion
+	This initializer throws NSInvalidArgumentException in the following cases.
+	1. mediaType is not supported. Supported media types are AVMediaTypeVideo and AVMediaTypeAuxiliaryPicture
+	2. The encoder specified by videoCodecType and encoderSpecification does not support video encoding in segments
+ */
+- (instancetype)initWithVideoCodecType:(AVVideoCodecType)videoCodecType encoderSpecification:(nullable NSDictionary *)encoderSpecification mediaType:(AVMediaType)mediaType segmentConfigurations:(NSArray<AVPlannedSegmentConfiguration *> *)segmentConfigurations assemblyTrackID:(CMPersistentTrackID)trackID NS_REFINED_FOR_SWIFT NS_DESIGNATED_INITIALIZER;
+
+AV_INIT_UNAVAILABLE
+
+@end // AVAssetVideoTrackPlan
+
+
+/*!
+ @class AVPlannedSegmentWritingRequest
+ @abstract
+	AVPlannedSegmentWritingRequest encompasses a request from the AVAssetWritingPlanner to the client code to write one incremental track segment.
+
+ @discussion
+	The client should respond to this request by writing the specified time range of data to a movie file at the specified segmentFileOutputURL, with start PTS zero.  The client's writing work may be completed asynchronously.  If it completes successfully, clients must call the `-finish` or `-finishWithClientState` method on the request object.  If writing the segment fails, clients must call the `-finishWithError:` method on the request object.  If segment writing needs to be stopped before reaching the end of the segment, clients must call `-cancel`.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+@interface AVPlannedSegmentWritingRequest : NSObject
+
+/*!
+ @property segmentFileOutputURL
+ @abstract
+	The URL of the file where this incremental segment should be written to.
+
+ @discussion
+	AVAssetWritingPlanner will request each incremental segment to be written to a different file. If the file already exists from a previous session, the client should delete it to allow the subsequent asset writer session to succeed.
+ */
+@property (readonly) NSURL *segmentFileOutputURL;
+
+/*!
+ @property timeRange
+ @abstract
+	 The PTS range for this segment.
+
+ @discussion
+	 The client is responsible for delivering the appropriate sample corresponding to timeRange.start if we are resuming a previous session that has already made incremental progress for this track.
+ */
+@property (readonly) CMTimeRange timeRange;
+
+/*!
+ @property assemblyTrackID
+ @abstract
+	The trackID identifies which track should be written to this segment file. This is the same track ID in the AVAssetTrackPlan object. This is also the trackID the AVAssetWritingPlanner uses to build the assembled AVComposition before it calls the completion handler.
+ */
+@property (readonly) CMPersistentTrackID assemblyTrackID;
+
+/*!
+ @property clientStateToRestore
+ @abstract
+	The client state persisted from the previous segment, if any. Specifically, this is the NSData provided to the previous segment's finishWithClientState: method. The client is responsible to restore its client state before writing the current segment.
+	For example, clients such as compositors with a temporal element may need some processing history of previous samples in order to generate an output sample at time N.  This will be
+	nil for algorithms that are stateless.
+ */
+@property (readonly, nullable) NSData *clientStateToRestore;
+
+/*!
+ @property progress
+ @abstract
+	The current progress for the track identified by assemblyTrackID.
+
+ @discussion
+	Returns a float value between 0.0 and 1.0 representing the percentage of duration completed for this track. This value is updated as segments are completed.
+*/
+@property (readonly) float progress;
+
+/*!
+ @method finish
+ @abstract
+	Clients must call this method after all writing activities for the intermediate segment file have successfully completed.
+
+ @discussion
+	This method throws NSGenericException if finish, finishWithClientState:, finishWithError:, or cancel has already been called on this request.
+ */
+- (void)finish NS_REFINED_FOR_SWIFT;
+
+/*!
+ @method finishWithClientState:
+ @abstract
+	Clients must call this method after all writing activities for the intermediate segment file have successfully completed.
+	If called with nil, this is equivalent to calling finish.
+
+ @discussion
+	This method throws NSGenericException if finish, finishWithClientState:, finishWithError:, or cancel has already been called on this request.
+ */
+- (void)finishWithClientState:(nullable NSData *)segmentEndingClientState NS_REFINED_FOR_SWIFT;
+
+/*!
+ @method finishWithError:
+ @abstract
+	Clients must call this method if a non-recoverable error occurs while generating the segment file.  The completionHandler of AVAssetWritingPlanner will be called with an error whose code
+	is AVErrorAssetWritingPlannerClientWritingError, and the error provided here will be available in the NSUnderlyingErrorKey of the userInfo dictionary.
+	If called with nil, this is equivalent to calling finish.
+
+ @discussion
+	This method throws NSGenericException if finish, finishWithClientState:, finishWithError:, or cancel has already been called on this request.
+ */
+- (void)finishWithError:(nullable NSError *)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ @method cancel
+ @abstract
+	Clients should call this if the current segment is to be cancelled, but the export is still expected to be resumed at a later time.  For example, this could happen if the export is running in the background
+	and the expiration handler is called due to changes in system conditions.
+
+ @discussion
+	This method throws NSGenericException if finish, finishWithClientState:, finishWithError:, or cancel has already been called on this request.
+ */
+- (void)cancel NS_REFINED_FOR_SWIFT;
+
+AV_INIT_UNAVAILABLE
+
+@end // AVPlannedSegmentWritingRequest
+
+
+/*!
+ @class AVPlannedVideoSegmentWritingRequest
+ @abstract
+	AVPlannedVideoSegmentWritingRequest encompasses a request from the AVAssetWritingPlanner to the client code to write one incremental video track segment with compression.
+
+ @discussion
+	The client should respond to this request by writing the specified time range of data to a movie file at the specified segmentFileOutputURL, with start PTS zero.  The client's writing work may be completed asynchronously.  If it completes successfully, it must call the `-finish` method on the request object.  If writing the segment fails, it must call the `-finishWithError:` method on the request object.
+*/
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+@interface AVPlannedVideoSegmentWritingRequest : AVPlannedSegmentWritingRequest
+
+/*!
+ @property frameCount
+ @abstract
+	The number of frames in this planned video segment.  This is provided for convenience, and is the same value that was configured for the segment in AVPlannedVideoSegmentConfiguration.
+ */
+@property (readonly) NSInteger frameCount;
+
+/*!
+ @method resumableAssetWriterInputWithMediaType:outputSettings:sourceFormatHint:returningError:
+ @abstract
+	Helper function that returns a minimally configured AVAssetWriterInput object for writing the current segment.  The final video encoder state from the previous segment will be restored before writing starts.
+
+ @param mediaType
+	The type of media that an input accepts.
+ @param outputSettings
+	The settings to use for configuring the AVAssetWriterInput object to be returned. Create an output settings dictionary manually, or use AVOutputSettingsAssistant to create preset-based settings.
+ @param sourceFormatHint
+	A hint about the format of the media data to append. The input uses the source format hint to fill in missing output settings. If you specify a hint, you only need to specify AVFormatIDKey for the audio output settings, and AVVideoCodecKey is the only required key for video output settings.
+	The system raises an error if the format description isn't valid for the indicated media type.
+ @param errorOut
+	A pointer where a NSError object may be returned.
+ @return A new writer input. Nil if a writer input cannot be created.
+
+@discussion
+	Clients using AVAssetWriterInput with video compression must use this method to create the writer input for writing the segment. The planner initializes the writer input in such a way that when writing starts, the video encoder's state is restored to the final state of the last segment.
+	The client should perform additional configurations on the returned writer input as needed, but must apply the same configurations for each segment of the track.
+
+	Client cannot call this method more than once on a writing request object.
+	For the same segment writing request, this method and the "createResumableCompressionSessionWithAllocator" method are mutually exclusive. The client can call either one of the two, but not both.
+	This method fails (returns nil) with error if the outputSettings or sourceFormatHint differs from the previous segment.
+
+	The writing request retains the writer input but does not mutate it after this method is returned.
+ */
+- (nullable AVAssetWriterInput *)resumableAssetWriterInputWithMediaType:(AVMediaType)mediaType outputSettings:(nullable NSDictionary<NSString *, id>*)outputSettings sourceFormatHint:(nullable CMFormatDescriptionRef)sourceFormatHint returningError:(NSError * _Nullable * _Nullable)errorOut
+NS_REFINED_FOR_SWIFT;
+
+#if AVF_VTCOMPRESSIONSESSION_AVAILABLE
+/*!
+@method 	createResumableCompressionSessionWithAllocator:width:height:codecType:encoderSpecification:sourceImageBufferAttributes:compressedDataAllocator:outputCallback:outputCallbackRefCon:returningError
+@abstract
+	Helper function to create a VTCompressionSession that restores the video encoder state persisted at the end of the previous segment.
+
+@param allocator
+	An allocator for the session. Pass NULL to use the default allocator.
+@param width
+	The pixel width of video frames.
+@param height
+	The pixel height of video frames.
+@param codecType
+	The codec type.
+@param	encoderSpecification
+	A dictionary describing the characteristics of a video encoder to use. Pass NULL to let the system choose an encoder. If the client provides a specification, it should omit the following keys: kVTCompressionPropertyKey_SourceFrameCount, kVTCompressionPropertyKey_MoreFramesBeforeStart, and kVTCompressionPropertyKey_MoreFramesAfterEnd, since such keys will be overwritten by the underlying implementation.
+@param sourceImageBufferAttributes
+	Required attributes for source pixel buffers, used when creating a pixel buffer pool for source frames. If you don't want the system to create one for you, pass NULL.
+	Using pixel buffers not allocated by the system increases the chance that you'll have to copy image data.
+@param compressedDataAllocator
+	An allocator for the compressed data. Pass NULL to use the default allocator.
+	In macOS 10.12 and later, using a compressedDataAllocator may trigger an extra buffer copy.
+@param outputCallback
+	The callback to invoke with compressed frames. The system may call this function asynchronously, on a different thread from the one that calls VTCompressionSessionEncodeFrame.
+	Pass NULL only if you'll be calling VTCompressionSessionEncodeFrameWithOutputHandler for encoding frames.
+@param outputCallbackRefCon
+	Client-defined reference value for the output callback.
+@param errorOut
+	A pointer where a NSError object may be returned.
+
+@discussion
+	Clients using VTCompressionSession directly to produce encoded video samples for writing the segment must use this method to create the session.
+	The client should perform additional configurations on the returned compression session, but must apply the same configurations for each segment of the track.
+
+	Client cannot call this method more than once on a writing request object.
+	For the same segment writing request, this method and the resumableAssetWriterInputWithMediaType:outputSettings:sourceFormatHint:returningError: method are mutually exclusive. The client can call either one of the two, but not both.
+	This method fails (returns nil) with error if the parameters differ from the previous segment.
+
+	The client should release the session after use.
+	The writing request retains the compression session but does not mutate the session after this method is returned.
+*/
+- (nullable VTCompressionSessionRef)createResumableCompressionSessionWithAllocator:(nullable CFAllocatorRef)allocator
+																			 width:(int32_t)width
+																			height:(int32_t)height
+																		 codecType:(CMVideoCodecType)codecType
+																encoderSpecification:(nullable NSDictionary *)encoderSpecification
+													   sourceImageBufferAttributes:(nullable NSDictionary *)sourceImageBufferAttributes
+														   compressedDataAllocator:(nullable CFAllocatorRef)compressedDataAllocator
+																	outputCallback:(nullable VTCompressionOutputCallback)outputCallback
+																outputCallbackRefCon:(nullable void *)outputCallbackRefCon
+																	returningError:(NSError * _Nullable * _Nullable)errorOut
+CF_RETURNS_RETAINED
+NS_REFINED_FOR_SWIFT;
+#endif // AVF_VTCOMPRESSIONSESSION_AVAILABLE
+
+@end // AVPlannedVideoSegmentWritingRequest
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <AVFCore/AVAssetWritingPlanner.h>
+#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioMix.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioMix.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioMix.h	2026-04-18 23:17:25
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAudioMix.h	2026-05-29 23:09:27
@@ -72,13 +72,23 @@
 
 
 /*!
+ @enum AVAudioMixInputParametersTrackID
+ @abstract
+	Special value for the trackID property of AVAudioMixInputParameters.
+ @constant AVAudioMixInputParametersTrackMixID
+	Indicates that the specified input parameters should be applied to the mix of all audio tracks rather than to a single specific audio track. This is particularly useful for setting up volume ramps or an audio tap for streaming playback.
+*/
+typedef NS_ENUM (CMPersistentTrackID, AVAudioMixInputParametersTrackID) {
+	AVAudioMixInputParametersTrackMixID = 0
+} API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), watchos(27.0), visionos(27.0));
+
+/*!
  
  @class          AVAudioMixInputParameters
  
  @abstract       Provides time-varying parameters to apply to an input of an audio mix. Audio volume is currently supported as a time-varying parameter.
  
- @discussion
- 
+ @discussion 
  Use an instance of AVAudioMixInputParameters to apply audio volume ramps for an input to an audio mix.
  AVAudioMixInputParameters are associated with audio tracks via the trackID property.
  
@@ -119,7 +129,9 @@
 
 /*!
  @property		audioTapProcessor
- @abstract		Indicates the audio processing tap that will be used for the audio track.
+ @abstract		Indicates the audio processing tap that will be used for the audio track or tracks.
+ @discussion
+   If you wish to tap the mix of audio tracks (i.e. if trackID is equal to AVAudioMixInputParametersTrackMixID), use the function MTAudioProcessingTapCreateWithPreferredFormat to create the instance of MTAudioProcessingTap to set as the value of audioTapProcessor. Created otherwise, the processing format of a tap of a track mix is undefined (but may be observed via the use of your MTAudioProcessingTapPrepareCallback).
 */
 @property (nonatomic, readonly, retain, nullable) __attribute__((NSObject)) MTAudioProcessingTapRef audioTapProcessor API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos);
 
@@ -166,13 +178,15 @@
 
 /*  
  @method		audioMixInputParameters
- @abstract		Returns a new instance of AVMutableAudioMixInputParameters with no volume ramps and a trackID initialized to kCMPersistentTrackID_Invalid.
+ @abstract		Returns a new instance of AVMutableAudioMixInputParameters with no volume ramps and a trackID initialized to AVAudioMixInputParametersTrackMixID.
 */
 + (instancetype)audioMixInputParameters;
 
 /*!
  @property		trackID
  @abstract		Indicates the trackID of the audio track to which the parameters should be applied.
+ @discussion
+   To apply your input parameters to a mix of all audio tracks rather than to a single specific track, set trackID to AVAudioMixInputParametersTrackMixID.
 */
 @property (nonatomic) CMPersistentTrackID trackID;
 
@@ -189,7 +203,9 @@
 
 /*!
  @property		audioTapProcessor
- @abstract		Indicates the audio processing tap that will be used for the audio track.
+ @abstract		Indicates the audio processing tap that will be used for the audio track or tracks.
+ @discussion
+   If you wish to tap the mix of audio tracks (i.e. if trackID is equal to AVAudioMixInputParametersTrackMixID), use the function MTAudioProcessingTapCreateWithPreferredFormat to create the instance of MTAudioProcessingTap to set as the value of audioTapProcessor. Created otherwise, the processing format of a tap of a track mix is undefined (but may be observed via the use of your MTAudioProcessingTapPrepareCallback).
 */
 @property (nonatomic, retain, nullable) __attribute__((NSObject)) MTAudioProcessingTapRef audioTapProcessor API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos);
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureBroadcastVideoOutput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureBroadcastVideoOutput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureBroadcastVideoOutput.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureBroadcastVideoOutput.h	2026-05-28 05:30:33
@@ -0,0 +1,178 @@
+#if !__has_include(<AVFCapture/AVCaptureBroadcastVideoOutput.h>)
+/*
+    File:  AVCaptureBroadcastVideoOutput.h
+
+    Framework:  AVFoundation
+
+    Copyright 2025 Apple Inc. All rights reserved.
+ */
+
+#import <AVFoundation/AVCaptureOutputBase.h>
+#import <AVFoundation/AVCaptureTimecodeGenerator.h>
+#import <AVFoundation/AVBase.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol AVCaptureBroadcastVideoOutputDelegate;
+
+/// Constants indicating the replacement policy when a video frame is dropped.
+///
+/// These constants specify how the broadcast video output should handle dropped frames by providing replacement content.
+typedef NS_ENUM(NSInteger, AVCaptureBroadcastVideoOutputDroppedFrameReplacementPolicy) {
+    /// Repeat the previous frame as replacement.
+    /// When a frame is dropped, the most recent successfully output frame is repeated at the expected presentation time. This is the default behavior and provides smoother visual continuity.
+    AVCaptureBroadcastVideoOutputDroppedFrameReplacementPolicyRepeatPreviousFrame = 0,
+    
+    /// Insert a black frame as replacement.
+    /// When a frame is dropped, a black frame is inserted at the expected presentation time. This maintains output timing continuity while providing a clear visual indication of the dropped frame.
+    AVCaptureBroadcastVideoOutputDroppedFrameReplacementPolicyBlackFrame = 1,
+} NS_SWIFT_NAME(AVCaptureBroadcastVideoOutput.DroppedFrameReplacementPolicy) API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/// ``AVCaptureBroadcastVideoOutput`` is a subclass of ``AVCaptureOutput`` that delivers broadcast-quality video and ancillary data through the device's DisplayPort hardware interface (USB-C DP Alt Mode)
+///
+/// Not all ``AVCaptureDeviceFormat`` instances support ``AVCaptureBroadcastVideoOutput``. Before adding this output to a session, check the device format's ``AVCaptureDeviceFormat.unsupportedCaptureOutputClasses`` property to verify that ``AVCaptureBroadcastVideoOutput`` is not listed. If the current format does not support broadcast video output, the connection will be marked inactive and no samples will be delivered.
+///
+/// ## Topics
+/// ### Creating a broadcast video output
+/// - ``init()``
+///
+/// ### Managing the Output
+/// - ``delegate``
+/// - ``delegateCallbackQueue``
+/// - ``setDelegate:queue:``
+///
+/// ### Managing Video Output
+/// - ``videoSettings``
+/// - ``maxBufferedFrameCount``
+/// - ``maxSupportedBufferedFrameCount``
+/// - ``resetFrameBuffer()``
+/// - ``droppedFrameReplacementPolicy``
+///
+/// ### Dropped Frame Replacement
+/// - ``AVCaptureBroadcastVideoOutputDroppedFrameReplacementPolicy``
+///
+/// ## See Also
+/// - ``AVCaptureBroadcastVideoOutputDelegate``
+API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos)
+@interface AVCaptureBroadcastVideoOutput : AVCaptureOutput
+
+- (instancetype)init;
+
++ (instancetype)new;
+
+/// The receiver's delegate.
+///
+/// The value of this property is an object conforming to the ``AVCaptureBroadcastVideoOutputDelegate`` protocol that will be able to monitor the broadcast output operations.
+///
+/// ## See Also
+/// - ``AVCaptureBroadcastVideoOutputDelegate``
+/// - ``setDelegate:queue:``
+@property(nonatomic, readonly, nullable) id<AVCaptureBroadcastVideoOutputDelegate> delegate;
+
+/// The dispatch queue on which all ``AVCaptureBroadcastVideoOutputDelegate`` methods will be called.
+///
+/// The value of this property is a dispatch queue on which all delegate method calls will be serialized. If you have not called the ``setDelegate:queue:`` method, the value of this property will be `nil`.
+///
+/// ## See Also
+/// - ``delegate``
+/// - ``setDelegate:queue:``
+@property(nonatomic, readonly, nullable) dispatch_queue_t delegateCallbackQueue;
+
+/// Sets the receiver's delegate and the dispatch queue on which the delegate will be called.
+///
+/// - Parameter delegate: An object conforming to the ``AVCaptureBroadcastVideoOutputDelegate`` protocol that will receive broadcast video output notifications.
+/// - Parameter delegateCallbackQueue: A dispatch queue on which all ``AVCaptureBroadcastVideoOutputDelegate`` methods will be called.
+///
+/// ## See Also
+/// - ``delegate``
+/// - ``AVCaptureBroadcastVideoOutputDelegate``
+- (void)setDelegate:(nullable id<AVCaptureBroadcastVideoOutputDelegate>)delegate queue:(nullable dispatch_queue_t)delegateCallbackQueue;
+
+/// The current video output settings for the broadcast video output.
+///
+/// This read-only property reports the actual video format and output settings currently being used for broadcast video output. The value is a dictionary containing metadata descriptors conforming to SMPTE ST 377 (Material Exchange Format) using Universal Labels (ULs) for professional broadcast interoperability.
+///
+/// The settings reflect the format negotiated between the camera capture pipeline and the connected broadcast video destination, taking into account:
+/// - Camera native capture format capabilities
+/// - Connected broadcast video destination capabilities
+/// - System performance constraints
+/// - Display transport bandwidth limitations
+///
+/// This property will return `nil` when no broadcast video destination is connected or when the output pipeline is not active.
+///
+/// > Important: The reported settings reflect the actual negotiated format and may differ from the camera's native capture format due to broadcast hardware constraints.
+///
+@property(nonatomic, readonly, nullable) NSDictionary<NSString *, id> *videoSettings;
+
+/// This represents the maximum count of buffered frames. By default the value is 0, which means late frames are immediately dropped to maintain minimal latency.
+///
+/// When set to a value greater than 0, the buffer absorbs minor timing jitter in the capture pipeline, reducing the possibility of dropping frames during temporary processing variations. Frames accumulate in the buffer up to the specified limit. Once the buffer reaches ``maxBufferedFrameCount``, the oldest frame is removed to make room for each new incoming frame, maintaining a rolling window of buffered content.
+///
+/// Calling ``resetFrameBuffer()`` clears all buffered frames and resets the buffer count back to 0, allowing the buffer to fill again from empty.
+///
+/// The maximum supported value can be retrieved using ``maxSupportedBufferedFrameCount``. Setting a value higher than the maximum supported value will raise an `NSInvalidArgumentException`.
+///
+/// > Note: Enabling frame buffering (setting a value > 0) is useful for scenarios where temporary processing delays or timing variations are acceptable, such as when recording or archiving broadcast content. For live broadcast workflows where minimal latency is critical, keep the default value of 0.
+///
+/// ## See Also
+/// - ``resetFrameBuffer()``
+/// - ``maxSupportedBufferedFrameCount``
+@property(nonatomic) NSInteger maxBufferedFrameCount;
+
+/// The maximum value supported for maxBufferedFrameCount.
+///
+/// This class property returns the system-imposed limit for buffered frame count to ensure optimal performance and memory usage in broadcast workflows. The limit is determined based on system capabilities.
+///
+/// ## See Also
+/// - ``maxBufferedFrameCount``
+@property(class, nonatomic, readonly) NSInteger maxSupportedBufferedFrameCount;
+
+/// Tells the broadcast video output to reset the frame buffer and drop all currently buffered frames.
+///
+/// This method can be called when buffered video frames should be dropped. This will force all those frames to be dropped and reset the buffered frame count to 0.
+///
+/// Use this method in scenarios where you need to clear pending frames, such as:
+/// - **Pausing or stopping broadcast**: Drop pending frames that should not be transmitted
+/// - **Reducing accumulated latency**: If buffering has built up significant delay, reset to return to real-time output
+///
+/// ## See Also
+/// - ``maxBufferedFrameCount``
+- (void)resetFrameBuffer;
+
+
+/// The strategy used to replace dropped video frames.
+///
+/// This property determines how the broadcast video output handles dropped frames. The default value is ``AVCaptureBroadcastVideoOutputDroppedFrameReplacementPolicyRepeatPreviousFrame``.
+///
+/// ## See Also
+/// - ``AVCaptureBroadcastVideoOutputDroppedFrameReplacementPolicy``
+@property (nonatomic) AVCaptureBroadcastVideoOutputDroppedFrameReplacementPolicy droppedFrameReplacementPolicy;
+
+@end
+
+/// Protocol for receiving broadcast video output events and data.
+///
+/// Objects conforming to this protocol can be set as delegates to receive notifications about broadcast video output operations, including dropped frames and ancillary data processing.
+///
+API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos)
+@protocol AVCaptureBroadcastVideoOutputDelegate <NSObject>
+
+@optional
+
+/// Called when a video frame is dropped during broadcast video output processing.
+///
+/// This method is called whenever the broadcast video output system needs to drop a video frame due to performance constraints, destination issues, buffer overruns, or encoding failures.
+///
+/// - Parameter output: The ``AVCaptureBroadcastVideoOutput`` instance that dropped the video frame.
+/// - Parameter presentationTimeStamp: The presentation timestamp (PTS) of the dropped video frame.
+/// - Parameter connection: The ``AVCaptureConnection`` associated with the dropped video frame.
+- (void)broadcastVideoOutput:(AVCaptureBroadcastVideoOutput *)output didDropVideoFrameWithPresentationTimeStamp:(CMTime)presentationTimeStamp fromConnection:(AVCaptureConnection *)connection;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <AVFCapture/AVCaptureBroadcastVideoOutput.h>
+#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2026-04-18 22:14:01
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2026-05-23 02:15:50
@@ -51,6 +51,7 @@
 AVF_EXPORT NSNotificationName const AVCaptureDeviceSubjectAreaDidChangeNotification NS_SWIFT_NAME(AVCaptureDevice.subjectAreaDidChangeNotification) API_AVAILABLE(ios(5.0), macCatalyst(14.0), tvos(17.0)) API_UNAVAILABLE(macos, visionos) API_UNAVAILABLE(watchos);
 
 
+
 #pragma mark - AVCaptureDevice
 
 @class AVCaptureDeviceFormat;
@@ -784,6 +785,7 @@
  */
 @property(nonatomic, readonly) NSArray<NSNumber *> *virtualDeviceSwitchOverVideoZoomFactors API_AVAILABLE(ios(13.0), macCatalyst(14.0), tvos(17.0)) API_UNAVAILABLE(macos, visionos) API_UNAVAILABLE(watchos);
 
+
 /*!
  @method setPrimaryConstituentDeviceSwitchingBehavior:restrictedSwitchingBehaviorConditions:
  @abstract
@@ -1272,19 +1274,12 @@
  */
 AVF_EXPORT const float AVCaptureLensPositionCurrent API_AVAILABLE(ios(8.0), macCatalyst(14.0), tvos(17.0)) API_UNAVAILABLE(macos, visionos) API_UNAVAILABLE(watchos);
 
-/*!
- @method setFocusModeLockedWithLensPosition:completionHandler:
- @abstract
-    Sets focusMode to AVCaptureFocusModeLocked and locks lensPosition at an explicit value.
- 
- @param lensPosition
-    The lens position, as described in the documentation for the lensPosition property. A value of AVCaptureLensPositionCurrent can be used to indicate that the caller does not wish to specify a value for lensPosition.
- @param handler
-    A block to be called when lensPosition has been set to the value specified and focusMode is set to AVCaptureFocusModeLocked. If setFocusModeLockedWithLensPosition:completionHandler: is called multiple times, the completion handlers will be called in FIFO order. The block receives a timestamp which matches that of the first buffer to which all settings have been applied. Note that the timestamp is synchronized to the device clock, and thus must be converted to the `AVCaptureSession/synchronizationClock` prior to comparison with the timestamps of buffers delivered via an AVCaptureVideoDataOutput. The client may pass nil for the handler parameter if knowledge of the operation's completion is not required.
- 
- @discussion
-    This is the only way of setting lensPosition. This method throws an NSRangeException if lensPosition is set to an unsupported level. This method throws an NSGenericException if called without first obtaining exclusive access to the receiver using lockForConfiguration:.
- */
+/// Sets focusMode to AVCaptureFocusModeLocked and locks lensPosition at an explicit value.
+///
+/// - Parameter lensPosition: The lens position, as described in the documentation for the ``lensPosition`` property. A value of ``AVCaptureLensPositionCurrent`` can be used to indicate that the caller does not wish to specify a value for ``lensPosition``.
+/// - Parameter handler: A block to be called when ``lensPosition`` has been set to the value specified and ``focusMode`` is set to ``AVCaptureFocusModeLocked``. If ``setFocusModeLockedWithLensPosition:completionHandler:`` is called multiple times, the completion handlers will be called in FIFO order. The block receives a timestamp which matches that of the first buffer to which all settings have been applied. Note that the timestamp is synchronized to the device clock, and thus must be converted to the ``AVCaptureSession/synchronizationClock`` prior to comparison with the timestamps of buffers delivered via an ``AVCaptureVideoDataOutput``. The client may pass nil for the handler parameter if knowledge of the operation's completion is not required.
+///
+/// This is the only way of setting ``lensPosition``. This method throws an NSRangeException if ``lensPosition`` is set to an unsupported level. This method throws an NSGenericException if called without first obtaining exclusive access to the receiver using ``lockForConfiguration:``. Before setting custom lens position value, check ``lockingFocusWithCustomLensPositionSupported`` first.
 - (void)setFocusModeLockedWithLensPosition:(float)lensPosition completionHandler:(nullable void (^)(CMTime syncTime))handler API_AVAILABLE(ios(8.0), macCatalyst(14.0), tvos(17.0)) API_UNAVAILABLE(macos, visionos);
 
 /*!
@@ -1509,7 +1504,6 @@
     A special value that may be passed as the ISO parameter of setExposureModeCustomWithDuration:ISO:completionHandler: to indicate that the caller does not wish to specify a value for the ISO property, and that it should instead be set to its current value. Note that the device may be adjusting ISO at the time of the call, in which case the value to which ISO is set may differ from the value obtained by querying the ISO property.
  */
 AVF_EXPORT const float AVCaptureISOCurrent API_AVAILABLE(ios(8.0), macCatalyst(14.0), tvos(17.0)) API_UNAVAILABLE(macos, visionos) API_UNAVAILABLE(watchos);
-
 /*!
  @method setExposureModeCustomWithDuration:ISO:completionHandler:
  @abstract
@@ -1687,7 +1681,6 @@
 /// Temperature and tint values ideal for scenes illuminated with daylight but in heavy shade.
 AVF_EXPORT AVCaptureWhiteBalanceTemperatureAndTintValues const AVCaptureWhiteBalanceTemperatureAndTintValuesShadow NS_SWIFT_NAME(AVCaptureWhiteBalanceTemperatureAndTintValues.shadow) API_AVAILABLE(ios(26.0), macCatalyst(26.0), tvos(26.0)) API_UNAVAILABLE(macos, visionos) API_UNAVAILABLE(watchos);
 
-
 API_AVAILABLE(macos(10.7), ios(4.0), macCatalyst(14.0), tvos(17.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos)
 @interface AVCaptureDevice (AVCaptureDeviceWhiteBalance)
 
@@ -2824,7 +2817,6 @@
 @property(nonatomic, readonly) float nominalFocalLengthIn35mmFilm API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, visionos) API_UNAVAILABLE(watchos);
 @end
 
-
 #pragma mark - AVCaptureDeviceDiscoverySession
 
 /*!
@@ -3814,6 +3806,7 @@
 ///
 /// Devices may support a limited frame rate range when Cinematic Video capture is active. If this device format does not support Cinematic Video capture, this property returns `nil`.
 @property(nonatomic, readonly, nullable) AVFrameRateRange *videoFrameRateRangeForCinematicVideo API_AVAILABLE(macos(26.0), ios(26.0), macCatalyst(26.0), tvos(26.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureFileOutput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureFileOutput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureFileOutput.h	2026-04-18 21:46:12
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureFileOutput.h	2026-05-28 05:27:27
@@ -575,6 +575,7 @@
     Returns whether or not capturing spatial video to a file is supported. Note that in order to be supported, two conditions must be met. (1) The source AVCaptureDevice's activeFormat.spatialVideoCaptureSupported property must return YES. (2) The video AVCaptureConnection's activeVideoStabilizationMode property must return AVCaptureVideoStabilizationModeCinematic, AVCaptureVideoStabilizationModeCinematicExtended, or AVCaptureVideoStabilizationModeCinematicExtendedEnhanced.
  */
 @property(nonatomic, readonly, getter=isSpatialVideoCaptureSupported) BOOL spatialVideoCaptureSupported API_AVAILABLE(macos(15.0), ios(18.0), macCatalyst(18.0), tvos(18.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
 /*!
  @property spatialVideoCaptureEnabled
  @abstract
@@ -592,6 +593,22 @@
 @property(nonatomic, getter=isSpatialVideoCaptureEnabled) BOOL spatialVideoCaptureEnabled API_AVAILABLE(macos(15.0), ios(18.0), macCatalyst(18.0), tvos(18.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
 
 @end
+
+@interface AVCaptureMovieFileOutput (ProVideoStorage)
+
+/// Whether this movie file output supports writing to Pro Video Storage in its current configuration.
+///
+/// A value of `YES` indicates that Pro Video Storage support is enabled for this output while `NO` indicates it is not.
+/// Check this value prior to setting property usesProVideoStorage to avoid exceptions when Pro Video Storage support is not enabled.
+@property(nonatomic, readonly, getter=isProVideoStorageSupported) BOOL proVideoStorageSupported API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/// Whether this movie file output is configured to write to Pro Video Storage.
+///
+/// Default is `NO`. Raises an exception if set to `YES` while proVideoStorageSupported is `NO`.
+@property(nonatomic) BOOL usesProVideoStorage API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+@end
+
 
 
 #pragma mark - AVCaptureAudioFileOutput
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureInput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureInput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureInput.h	2026-04-18 21:06:15
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureInput.h	2026-05-23 02:15:49
@@ -185,38 +185,30 @@
     AVCaptureDeviceInputInternal *_internal;
 }
 
-/*!
- @method deviceInputWithDevice:error:
- @abstract
-    Returns an AVCaptureDeviceInput instance that provides media data from the given device.
- 
- @param device
-    An AVCaptureDevice instance to be used for capture.
- @param outError
-    On return, if the given device cannot be used for capture, points to an NSError describing the problem.
- @result
-    An AVCaptureDeviceInput instance that provides data from the given device, or nil, if the device could not be used for capture.
- 
- @discussion
-    This method returns an instance of AVCaptureDeviceInput that can be used to capture data from an AVCaptureDevice in an AVCaptureSession. This method attempts to open the device for capture, taking exclusive control of it if necessary. If the device cannot be opened because it is no longer available or because it is in use, for example, this method returns nil, and the optional outError parameter points to an NSError describing the problem.
- */
+/// Returns a capture device input that provides media data from the given device.
+///
+/// This method returns an instance of `AVCaptureDeviceInput` that can be used to capture data from an `AVCaptureDevice` in an `AVCaptureSession`. This method attempts to open the device for capture, taking exclusive control of it if necessary. If the device cannot be opened because it is no longer available or because it is in use, for example, this method returns `nil`, and the optional outError parameter points to an `NSError` describing the problem.
+///
+/// When initializing an `AVCaptureDeviceInput` while the `AVAuthorizationStatus` for the device's media type is `AVAuthorizationStatusNotDetermined`, the system will prompt for access effectively calling `+[AVCaptureDevice requestAccessForMediaType:completionHandler:]` on your behalf.
+///
+/// - Parameter device: An `AVCaptureDevice` instance to be used for capture.
+///
+/// - Parameter outError: On return, if the given device cannot be used for capture, points to an `NSError` describing the problem.
+///
+/// - Returns: An `AVCaptureDeviceInput` instance that provides data from the given device, or `nil`, if the device could not be used for capture.
 + (nullable instancetype)deviceInputWithDevice:(AVCaptureDevice *)device error:(NSError * _Nullable * _Nullable)outError API_UNAVAILABLE(visionos);
 
-/*!
- @method initWithDevice:error:
- @abstract
-    Creates an AVCaptureDeviceInput instance that provides media data from the given device.
- 
- @param device
-    An AVCaptureDevice instance to be used for capture.
- @param outError
-    On return, if the given device cannot be used for capture, points to an NSError describing the problem.
- @result
-    An AVCaptureDeviceInput instance that provides data from the given device, or nil, if the device could not be used for capture.
- 
- @discussion
-    This method creates an instance of AVCaptureDeviceInput that can be used to capture data from an AVCaptureDevice in an AVCaptureSession. This method attempts to open the device for capture, taking exclusive control of it if necessary. If the device cannot be opened because it is no longer available or because it is in use, for example, this method returns nil, and the optional outError parameter points to an NSError describing the problem.
- */
+/// Creates a capture device input that provides media data from the given device.
+///
+/// This method creates an instance of `AVCaptureDeviceInput` that can be used to capture data from an `AVCaptureDevice` in an `AVCaptureSession`. This method attempts to open the device for capture, taking exclusive control of it if necessary. If the device cannot be opened because it is no longer available or because it is in use, for example, this method returns `nil`, and the optional outError parameter points to an `NSError` describing the problem.
+///
+/// When initializing an `AVCaptureDeviceInput` while the `AVAuthorizationStatus` for the device's media type is `AVAuthorizationStatusNotDetermined`, the system will prompt for access effectively calling `+[AVCaptureDevice requestAccessForMediaType:completionHandler:]` on your behalf.
+///
+/// - Parameter device: An `AVCaptureDevice` instance to be used for capture.
+///
+/// - Parameter outError: On return, if the given device cannot be used for capture, points to an `NSError` describing the problem.
+///
+/// - Returns: An `AVCaptureDeviceInput` instance that provides data from the given device, or `nil`, if the device could not be used for capture.
 - (nullable instancetype)initWithDevice:(AVCaptureDevice *)device error:(NSError * _Nullable * _Nullable)outError;
 
 /*!
@@ -303,7 +295,6 @@
 ///
 /// - Important: If you set this property while the receiver's  ``lockedVideoFrameDurationSupported`` property returns `false`, it throws an `NSInvalidArgumentException`.
 @property(nonatomic) CMTime activeLockedVideoFrameDuration API_AVAILABLE(macos(26.0), ios(26.0), macCatalyst(26.0), tvos(26.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
-
 
 /// Indicates whether the device input supports being configured to follow an external sync device.
 ///
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2026-04-18 22:14:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2026-05-29 23:20:14
@@ -51,28 +51,20 @@
 AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelShutdown API_AVAILABLE(ios(11.1), macCatalyst(14.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos);
 
 
-/*!
- @enum AVCaptureSystemPressureFactors
- @abstract
-    Constants indicating factors contributing to the current system pressured state.
- 
- @constant AVCaptureSystemPressureFactorNone
-    Indicates that the system is not currently pressured.
- @constant AVCaptureSystemPressureFactorSystemTemperature
-    Indicates that the entire system is currently experiencing an elevated thermal level.
- @constant AVCaptureSystemPressureFactorPeakPower
-    Indicates that the system's peak power requirements exceed the battery's current capacity and may result in a system power off.
- @constant AVCaptureSystemPressureFactorDepthModuleTemperature
-    Indicates that the module capturing depth information is operating at an elevated temperature. As system pressure increases, depth quality may become degraded.
- @constant AVCaptureSystemPressureFactorCameraTemperature
-    Indicates that the camera module is operating at an elevated temperature.
- */
+/// Constants indicating factors contributing to the current system pressured state.
 typedef NS_OPTIONS(NSUInteger, AVCaptureSystemPressureFactors) {
+    /// Indicates that the system is not currently pressured.
     AVCaptureSystemPressureFactorNone                   = 0UL,
+    /// Indicates that the entire system is currently experiencing an elevated thermal level.
     AVCaptureSystemPressureFactorSystemTemperature      = (1UL << 0),
+    /// Indicates that the system's peak power requirements exceed the battery's current capacity and may result in a system power off.
     AVCaptureSystemPressureFactorPeakPower              = (1UL << 1),
+    /// Indicates that the module capturing depth information is operating at an elevated temperature. As system pressure increases, depth quality may become degraded.
     AVCaptureSystemPressureFactorDepthModuleTemperature = (1UL << 2),
+    /// Indicates that the camera module is operating at an elevated temperature.
     AVCaptureSystemPressureFactorCameraTemperature API_AVAILABLE(ios(17.0), macCatalyst(17.0), tvos(17.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos) = (1UL << 3),
+    /// Indicates that the system is 30 seconds away from unexpected power off.
+    AVCaptureSystemPressureFactorSystemStress           = (1UL << 4),
 } API_AVAILABLE(ios(11.1), macCatalyst(14.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos);
 
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureTimecodeGenerator.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureTimecodeGenerator.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureTimecodeGenerator.h	2026-04-18 22:14:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureTimecodeGenerator.h	2026-05-23 02:15:50
@@ -12,6 +12,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+// Forward declare the struct
+typedef struct AVCaptureTimecode AVCaptureTimecode;
+
 /// Defines possible sources for generating timecode in using a timecode generator.
 typedef NS_ENUM(NSInteger, AVCaptureTimecodeSourceType) {
     /// No internal or external source is adopted. Timecodes are zero-based, sequentially generated frame counts.
@@ -71,7 +74,7 @@
 /// This structure represents a timecode, adhering to SMPTE standards, which define precise time information and associated timestamps for video or audio synchronization.
 ///
 /// This structure corresponds to the SMPTE 12M-1 Linear Timecode (LTC) format, widely used for professional video and audio synchronization.
-typedef struct {
+struct AVCaptureTimecode {
     /// Time component representing the current timecode in hours.
     uint8_t hours;
     /// Time component representing the current timecode in minutes.
@@ -86,7 +89,7 @@
     CMTime frameDuration;
     /// Source type of the timecode, indicating the emitter, carriage, or transport mechanism.
     AVCaptureTimecodeSourceType sourceType API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
-} AVCaptureTimecode API_AVAILABLE(macos(26.0), ios(26.0), macCatalyst(26.0), tvos(26.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+} API_AVAILABLE(macos(26.0), ios(26.0), macCatalyst(26.0), tvos(26.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
 
 /// Creates a sample buffer containing Timecode Media Description metadata for integration with a video track.
 ///
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h	2026-04-18 23:17:24
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h	2026-05-29 23:09:26
@@ -146,7 +146,7 @@
                     Specifies the source track to be inserted. Only AVAssetTracks of AVURLAssets and AVCompositions are supported (AVCompositions starting in macOS 10.10 and iOS 8.0).
     @param          startTime
                     Specifies the time at which the inserted track is to be presented by the composition track. You may pass kCMTimeInvalid for startTime to indicate that the timeRange should be appended to the end of the track.
-    @param          error
+    @param          outError
                     Describes failures that may be reported to the user, e.g. the asset that was selected for insertion in the composition is restricted by copy-protection.
     @result         A BOOL value indicating the success of the insertion.
     @discussion
@@ -165,7 +165,7 @@
                     Specifies the source tracks to be inserted. Only AVAssetTracks of AVURLAssets and AVCompositions are supported (AVCompositions starting in macOS 10.10 and iOS 8.0).
     @param          startTime
                     Specifies the time at which the inserted tracks are to be presented by the composition track. You may pass kCMTimeInvalid for startTime to indicate that the timeRanges should be appended to the end of the track.
-    @param          error
+    @param          outError
                     Describes failures that may be reported to the user, e.g. the asset that was selected for insertion in the composition is restricted by copy-protection.
     @result         A BOOL value indicating the success of the insertion.
     @discussion
@@ -213,7 +213,7 @@
     @abstract       Tests an array of AVCompositionTrackSegments to determine whether they conform to the timing rules noted above (see the property key @"trackSegments").
     @param          trackSegments
                     The array of AVCompositionTrackSegments to be validated.
-    @param          error
+    @param          outError
                     If validation fais, returns information about the failure.
     @result         YES if validation suceeds, otherwise NO.
     @discussion
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2026-04-18 22:22:01
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2026-05-29 23:13:45
@@ -96,7 +96,7 @@
 
 /// Boolean indicating whether advisory keys are enabled on the client.
 ///
-/// Set to true to enable advisory key loading, false to disable. false by default.
+/// Set to true to enable advisory key loading. False by default. Note that this is a one-way operation—once set to true, this property cannot be set back to false.
 ///
 /// Advisory key loading allows applications to make use of content keys provided speculatively
 /// by the key server. When enabled, FairPlay may cache these keys and return them immediately
@@ -106,9 +106,9 @@
 /// `AVContentKeyRequest` objects.
 ///
 /// When an advisory key is already cached by FairPlay, `makeStreamingContentKeyRequestData`
-/// will return nil for the SPC data, and `canBeFulfilledWithAdvisoryKey` will return true. In this case,
+/// will return nil for the key request data, and `canBeFulfilledWithAdvisoryKey` will return true. In this case,
 /// no request to the key server is necessary.
-@property (readwrite) BOOL supportsAdvisoryKeys API_UNAVAILABLE(ios, tvos) API_UNAVAILABLE(macos, watchos, visionos, macCatalyst);
+@property (readwrite) BOOL supportsAdvisoryKeys API_AVAILABLE(ios(27.0), tvos(27.0)) API_UNAVAILABLE(macos, watchos, visionos, macCatalyst);
 
 /// Tells the receiver to treat the session as having been intentionally and normally expired.
 /// 
@@ -424,14 +424,14 @@
 /// 	3. A subsequent request for the same key is made
 ///
 /// When `canBeFulfilledWithAdvisoryKey` is true and `makeStreamingContentKeyRequestData` returns nil
-/// for the SPC data, this indicates FairPlay has already cached the key. No request to the
+/// for the key request data, this indicates FairPlay has already cached the key. No request to the
 /// key server for a key response is necessary, and the application should simply return from the completion handler.
 ///
 /// This property should be checked in the completion handler of
 /// `makeStreamingContentKeyRequestData(forApp:contentIdentifier:options:completionHandler:)`
-/// whenever the SPC data is nil to distinguish advisory keys from actual errors.
+/// whenever the key request data is nil to distinguish advisory keys from actual errors.
 
-@property (readonly) BOOL canBeFulfilledWithAdvisoryKey API_UNAVAILABLE(ios, tvos) API_UNAVAILABLE(macos, watchos, visionos, macCatalyst);
+@property (readonly) BOOL canBeFulfilledWithAdvisoryKey API_AVAILABLE(ios(27.0), tvos(27.0)) API_UNAVAILABLE(macos, watchos, visionos, macCatalyst);
 
 /// Request secure token to have extended validation data. The value for the key should be previously created offline key using -[AVContentKeyRequest persistableContentKeyFromKeyVendorResponse:options:error:].
 AVF_EXPORT NSString *const AVContentKeyRequestRequiresValidationDataInSecureTokenKey API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0), visionos(1.0));
@@ -449,6 +449,28 @@
                                          options:(nullable NSDictionary<NSString *, id> *)options
                                completionHandler:(void (^ NS_SWIFT_SENDABLE)(NSData * _Nullable contentKeyRequestData, NSError * _Nullable error))handler;
 
+///   Obtains an optional content key request data for a specific combination of application and content.
+///
+///   This method generates key request data to be sent to a key server, with support for advisory key handling.
+///   When advisory keys are enabled (supportsAdvisoryKeys = YES), this method may return nil data without
+///   error if the requested key is already cached by the system, avoiding redundant server requests.
+///
+///   IMPORTANT: When supportsAdvisoryKeys is set to YES, this method MUST be used for all content key requests.
+///   The non-advisory variant is not compatible with advisory key handling and an exception will be thrown otherwise.
+///
+///	  When the completion handler is called with nil data and nil error, check the canBeFulfilledWithAdvisoryKey
+///	  property. A return value of YES indicates the key is already cached and no server communication is required.
+///
+/// - Parameter appIdentifier: An opaque identifier for the application. The contents and format are determined by the content protection system in use. An exception will be thrown if appIdentifier is nil.
+/// - Parameter contentIdentifier: An optional opaque identifier for the content. The contents and format are determined by the content protection system in use.
+/// - Parameter options: A dictionary of additional parameters required to obtain the key, or nil if none are needed. See AVContentKeyRequest Key constants.
+/// - Parameter completionHandler: A block invoked when the request completes. Called with key request data for server communication or nil data if already fulfilled by an
+/// 							   advisory key response; error, if creating the key request data failed. An exception will be thrown if completionHandler is nil.
+- (void)makeOptionalStreamingContentKeyRequestDataForApp:(NSData *)appIdentifier
+									  contentIdentifier:(nullable NSData *)contentIdentifier
+												options:(nullable NSDictionary<NSString *, id> *)options
+									  completionHandler:(void (^)(NSData * _Nullable data, NSError * _Nullable error))completionHandler
+	API_AVAILABLE(ios(27.0), tvos(27.0)) API_UNAVAILABLE(macos, watchos, visionos, macCatalyst);
 /// Informs the receiver to process the specified content key response.
 /// 
 /// After you receive an AVContentKeyRequest via -contentKeySession:didProvideContentKeyRequest: and after you invoke -[AVContentKeyRequest makeStreamingContentKeyRequestDataForApp:contentIdentifier:options:completionHandler:] on that request, you must obtain a response to the request in accordance with the protocol in use by the entity that controls the use of the media data. This is the method you use to provide the content key response to make protected content available for processing. If obtaining the content key response fails, use -processContentKeyResponseError:.
@@ -678,7 +700,7 @@
 /// - Parameter outError: If the result is NO and errorOut is non-NULL, the location referenced by errorOut receives an instance of NSError that describes the reason for failure to attach the content key.
 AVF_EXPORT BOOL AVSampleBufferAttachContentKey(CMSampleBufferRef sbuf, AVContentKey *contentKey, NSError * _Nullable * _Nullable outError)
 #if defined(__swift__)
-API_DEPRECATED("Use CMReadySampleBuffer.attach(contentKey:) instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED), tvos(14.5, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use CMReadySampleBuffer.attach(contentKey:) instead", macos(10.10, 27.0), ios(8.0, 27.0), watchos(1.0, 27.0), tvos(14.5, 27.0), visionos(1.0, 27.0))
 #else
 API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4), visionos(1.0))
 #endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h	2026-04-18 19:23:58
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h	2026-05-27 00:53:05
@@ -127,6 +127,9 @@
 	AVErrorNoSmartFramingsEnabled API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, visionos) API_UNAVAILABLE(watchos) = -11890,
 	AVErrorAutoWhiteBalanceNotLocked API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos, visionos) = -11891,
 	AVErrorFollowExternalSyncDeviceTimedOut API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos, visionos) = -11892,
+	AVErrorFollowExternalSyncFailed API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos, visionos, macCatalyst) = -11894,
+	AVErrorExternalSyncDeviceFrequencyHigherThanSpecified API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos, visionos, macCatalyst) = -11895,
+	AVErrorExternalSyncDeviceFrequencyLowerThanSpecified API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos, visionos, macCatalyst) = -11896,
 };
 
 #else
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVExternalStorageDevice.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVExternalStorageDevice.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVExternalStorageDevice.h	2026-04-18 21:06:16
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVExternalStorageDevice.h	2026-05-29 23:20:15
@@ -83,6 +83,52 @@
 @property(nullable, nonatomic, readonly) NSUUID *uuid;
 
 /*!
+ @group AVExternalStorageDeviceReasonNotRecommendedForCaptureUse string constants
+
+ @discussion
+    Constants indicating the reasons external storage device is not recommended for capturing high data rate videos based on https://support.apple.com/en-us/109041.
+ */
+typedef NSString *AVExternalStorageDeviceReasonNotRecommendedForCaptureUse NS_TYPED_ENUM NS_SWIFT_NAME(AVExternalStorageDevice.ReasonNotRecommendedForCaptureUse) API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/*!
+ @constant AVExternalStorageDeviceReasonNotRecommendedForCaptureUseEncrypted
+ @abstract
+    Indicates that the storage device is not recommended for capture as it is encrypted.
+ */
+AVF_EXPORT AVExternalStorageDeviceReasonNotRecommendedForCaptureUse AVExternalStorageDeviceReasonNotRecommendedForCaptureUseEncrypted API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/*!
+ @constant AVExternalStorageDeviceReasonNotRecommendedForCaptureUseUnsupportedFileSystem
+ @abstract
+    Indicates that the storage device is not recommended for capture as it is not a supported file system.
+ */
+AVF_EXPORT AVExternalStorageDeviceReasonNotRecommendedForCaptureUse AVExternalStorageDeviceReasonNotRecommendedForCaptureUseUnsupportedFileSystem API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/*!
+ @constant AVExternalStorageDeviceReasonNotRecommendedForCaptureUseSlowWritingSpeed
+ @abstract
+    Indicates that the storage device is not recommended for capture as it doesn't support the recommended writing speed.
+ */
+AVF_EXPORT AVExternalStorageDeviceReasonNotRecommendedForCaptureUse AVExternalStorageDeviceReasonNotRecommendedForCaptureUseSlowWritingSpeed API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/*!
+ @constant AVExternalStorageDeviceReasonNotRecommendedForCaptureUseUnknownWritingSpeed
+ @abstract
+    Indicates that the storage device is not recommended for capture as its writing speed is unknown.
+ */
+AVF_EXPORT AVExternalStorageDeviceReasonNotRecommendedForCaptureUse AVExternalStorageDeviceReasonNotRecommendedForCaptureUseUnknownWritingSpeed API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/*!
+ @property reasonsNotRecommendedForCaptureUse
+ @abstract
+    A set of reasons why the storage device is not recommended for capture.
+
+ @discussion
+    Contains one or more AVExternalStorageDeviceReasonNotRecommendedForCaptureUse values indicating the issues with the device. Returns an empty set if there are no known issues.
+ */
+@property(nonatomic, readonly) NSSet<AVExternalStorageDeviceReasonNotRecommendedForCaptureUse> *reasonsNotRecommendedForCaptureUse API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
+
+/*!
  @property notRecommendedForCaptureUse
  @abstract
     Indicates whether the external storage device is not recommended for capture use.
@@ -90,7 +136,7 @@
  @discussion
     This property is used to let the client know if the external storage device is not suitable for camera capture.
  */
-@property(nonatomic, readonly, getter=isNotRecommendedForCaptureUse) BOOL notRecommendedForCaptureUse;
+@property(nonatomic, readonly, getter=isNotRecommendedForCaptureUse) BOOL notRecommendedForCaptureUse API_DEPRECATED("Use reasonsNotRecommendedForCaptureUse instead", ios(17.0, 27.0), macos(14.0, 27.0), macCatalyst(17.0, 27.0), tvos(17.0, 27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
 
 /*!
  @method nextAvailableURLsWithPathExtensions:error:
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCapture.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCapture.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCapture.h	2026-04-18 20:12:39
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCapture.h	2026-05-29 23:16:12
@@ -11,6 +11,7 @@
 #import <AVFoundation/AVCameraCalibrationData.h>
 #import <AVFoundation/AVCaptureAudioDataOutput.h>
 #import <AVFoundation/AVCaptureAudioPreviewOutput.h>
+#import <AVFoundation/AVCaptureBroadcastVideoOutput.h>
 #import <AVFoundation/AVCaptureControl.h>
 #import <AVFoundation/AVCaptureDataOutputSynchronizer.h>
 #import <AVFoundation/AVCaptureDepthDataOutput.h>
@@ -43,3 +44,4 @@
 #import <AVFoundation/AVPortraitEffectsMatte.h>
 #import <AVFoundation/AVSemanticSegmentationMatte.h>
 #import <AVFoundation/AVCaptureSpatialAudioMetadataSampleGenerator.h>
+#import <AVFoundation/AVProVideoStorage.h>
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h	2026-04-18 19:15:30
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h	2026-05-29 23:13:43
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2019-2024 Apple Inc. All rights reserved.
+	Copyright 2019-2026 Apple Inc. All rights reserved.
 
  */
 
@@ -17,6 +17,7 @@
 #import <AVFoundation/AVAssetCache.h>
 #import <AVFoundation/AVAssetExportSession.h>
 #import <AVFoundation/AVAssetImageGenerator.h>
+#import <AVFoundation/AVAssetWritingPlanner.h>
 #import <AVFoundation/AVAssetReader.h>
 #import <AVFoundation/AVAssetReaderOutput.h>
 #import <AVFoundation/AVAssetResourceLoader.h>
@@ -61,6 +62,7 @@
 #import <AVFoundation/AVPlayerItem.h>
 #import <AVFoundation/AVPlayerItemMediaDataCollector.h>
 #import <AVFoundation/AVPlayerItemOutput.h>
+#import <AVFoundation/AVPlayerItemSampleBufferOutput.h>
 #if ((TARGET_OS_MAC && !(TARGET_OS_EMBEDDED || TARGET_OS_IPHONE)) || TARGET_OS_MACCATALYST)
 #import <AVFoundation/AVPlayerItemProtectedContentAdditions.h>
 #endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataIdentifiers.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataIdentifiers.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataIdentifiers.h	2026-04-18 19:15:34
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataIdentifiers.h	2026-05-29 23:13:48
@@ -155,7 +155,7 @@
 
 /// A value of type kCMMetadataBaseDataType_UInt8 indicating whether this movie is intended to be played back at the full frame rate (1), or at a slow motion rate (0).
 /// 
-/// Historically, some apps have played movies recorded at frame rates of 120fps or higher in slow motion by default. With the introduction of this metadata, apps that record high-frame-rate movies may add this movie-level metadata to indicate whether the movie is intended to be played at the full frame rate (1) or at a slow motion rate (0). Apps that play movies may use this metadata, when present, to guide their behavior.
+/// Historically, some apps have played movies recorded at high frame rates in slow motion by default. For example, QuickTime Player and Photos will by default play video with frame rates of 85 fps or higher in slow motion. With the introduction of this metadata, apps that record high-frame-rate movies may add this movie-level metadata to indicate whether the movie is intended to be played at the full frame rate (1) or at a slow motion rate (0). If this metadata is present, apps that play movies (e.g. QuickTime Player and Photos) may use it to guide their behavior.
 AVF_EXPORT AVMetadataIdentifier const AVMetadataIdentifierQuickTimeMetadataFullFrameRatePlaybackIntent     API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), watchos(11.0), visionos(2.0));
 
 /// A value of type `kCMMetadataBaseDataType_UInt8` indicating whether this movie is intended as a Cinematic Video (1) or not (0).
@@ -232,12 +232,12 @@
 /// A value of type kCMMetadataBaseDataType_RawData
 /// 
 /// The static presentation metadata, Apple Immersive Media Embedded (AIME), for Apple Immersive Video that originates from ImmersiveMediaSupport framework's VenueDescriptor.aimeData.
-AVF_EXPORT AVMetadataIdentifier const AVMetadataIdentifierQuickTimeMetadataAIMEData API_AVAILABLE(macos(26.0), visionos(26.0)) API_UNAVAILABLE(ios, tvos, watchos);
+AVF_EXPORT AVMetadataIdentifier const AVMetadataIdentifierQuickTimeMetadataAIMEData API_AVAILABLE(macos(26.0), visionos(26.0), ios(26.0), tvos(26.0), watchos(26.0));
 
 /// A value of type kCMMetadataBaseDataType_RawData
 /// 
 /// The presentation timed metadata for Apple Immerisve Video. Value is a JSON-encoding of ImmersiveMediaSupport framework's PresentationDescriptor object.
-AVF_EXPORT AVMetadataIdentifier const AVMetadataIdentifierQuickTimeMetadataPresentationImmersiveMedia API_AVAILABLE(macos(26.0), visionos(26.0)) API_UNAVAILABLE(ios, tvos, watchos);
+AVF_EXPORT AVMetadataIdentifier const AVMetadataIdentifierQuickTimeMetadataPresentationImmersiveMedia API_AVAILABLE(macos(26.0), visionos(26.0), ios(26.0), tvos(26.0), watchos(26.0));
 
 // iTunesMetadata
 AVF_EXPORT AVMetadataIdentifier const AVMetadataIdentifieriTunesMetadataAlbum                              API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(1.0), visionos(1.0));
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h	2026-04-18 22:44:10
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h	2026-05-29 23:16:13
@@ -11,6 +11,7 @@
 #import <AVFoundation/AVCaptureDevice.h>
 #import <Foundation/Foundation.h>
 #import <CoreMedia/CMTime.h>
+#import <CoreMedia/CMFormatDescription.h>
 #import <CoreGraphics/CGGeometry.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -27,6 +28,7 @@
 #pragma mark - AVMetadataObject
 
 @class AVMetadataObjectInternal;
+@class AVTimedMetadataGroup;
 
 /*!
  @class AVMetadataObject
@@ -111,7 +113,6 @@
 @property(readonly, getter=isFixedFocus) BOOL fixedFocus API_AVAILABLE(macos(26.0), ios(26.0), macCatalyst(26.0), tvos(26.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos);
 
 @end
-
 
 #pragma mark - AVMetadataBodyObject
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetrics.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetrics.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetrics.h	2026-04-18 22:22:01
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetrics.h	2026-05-27 01:19:12
@@ -460,7 +460,7 @@
 #pragma mark - Download Summary Event -
 
 /// Represents a summary metric event with aggregated metrics for the entire download task.
-/// 
+///
 /// Subclasses of this type that are used from Swift must fulfill the requirements of a Sendable type.
 NS_SWIFT_SENDABLE
 API_AVAILABLE(macos(26), ios(26), tvos(26), watchos(26), visionos(26))
@@ -471,7 +471,7 @@
 @property (readonly, nullable) AVMetricErrorEvent *errorEvent;
 
 /// Returns the total count of recoverable errors encountered during the download. If no errors were encountered, returns 0.
-/// 
+///
 /// Error counts may not be consistent across OS versions. Comparisons should be made within a given OS version, as error reporting is subject to change with OS updates.
 @property (readonly) NSInteger recoverableErrorCount;
 
@@ -486,6 +486,29 @@
 
 /// Returns the variants that were downloaded.
 @property (readonly) NSArray<AVAssetVariant *> *variants;
+
+@end
+
+#pragma mark - Playback Mode Switch Event -
+
+/// These constants are the possible playback modes returned by the property "mode" on AVMetricPlaybackModeSwitchEvent
+typedef NS_ENUM(NSInteger, AVMetricPlaybackMode) {
+	/// Indicates that playback is local.
+	AVMetricPlaybackModeLocal = 0,
+	/// Indicates that playback is via AirPlay Video.
+	AVMetricPlaybackModeAirPlayVideo = 1,
+};
+
+/// Represents a change in playback state, entering one of AVMetricPlaybackMode
+///
+/// Subclasses of this type that are used from Swift must fulfill the requirements of a Sendable type.
+NS_SWIFT_SENDABLE
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), watchos(27.0), visionos(27.0))
+@interface AVMetricPlaybackModeSwitchEvent : AVMetricEvent
+AV_INIT_UNAVAILABLE
+
+/// Returns the mode into which playback entered.
+@property (readonly) AVMetricPlaybackMode mode;
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovie.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovie.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovie.h	2026-04-18 21:07:59
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovie.h	2026-05-27 01:19:12
@@ -133,7 +133,7 @@
  
 	For more details about alias resolution, consult documentation of the bookmark-related interfaces of NSURL.
 */
-AVF_EXPORT NSString *const AVMovieShouldSupportAliasDataReferencesKey API_AVAILABLE(macos(10.12), ios(13.0), watchos(6.0), visionos(1.0)) API_UNAVAILABLE(tvos);
+AVF_EXPORT NSString *const AVMovieShouldSupportAliasDataReferencesKey API_AVAILABLE(macos(10.12)) API_DEPRECATED("AVMovieShouldSupportAliasDataReferencesKey is not supported on this platform", ios(13.0, 27.0), watchos(6.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos);
 
 /*!
 	@property       URL
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h	2026-04-18 19:23:59
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMovieTrack.h	2026-05-27 01:34:43
@@ -419,7 +419,7 @@
 */
 - (BOOL)appendSampleBuffer:(CMSampleBufferRef)sampleBuffer decodeTime:(nullable CMTime *)outDecodeTime presentationTime:(nullable CMTime *)outPresentationTime error:(NSError * _Nullable * _Nullable)outError
 #if defined(__swift__)
-API_DEPRECATED("Use append(_:) instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos)
+API_DEPRECATED("Use append(_:) instead", macos(10.10, 27.0), ios(8.0, 27.0), watchos(1.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(tvos)
 #else
 API_AVAILABLE(macos(10.12), ios(13.0), watchos(6.0), visionos(1.0)) API_UNAVAILABLE(tvos)
 #endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinationMedium.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinationMedium.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinationMedium.h	2026-04-18 19:15:33
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinationMedium.h	2026-05-29 23:13:46
@@ -15,7 +15,7 @@
 /// 
 /// The coordination medium passes states and messages from one playback coordinator to all other connected playback coordinators to enable coordination of rate changes and seeks. Subclasses of this type that are used from Swift must fulfill the requirements of a Sendable type.
 NS_SWIFT_SENDABLE
-API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos)
 @interface AVPlaybackCoordinationMedium : NSObject
 
 /// Initializes an AVPlaybackCoordinationMedium
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinator.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinator.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinator.h	2026-04-18 23:17:25
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlaybackCoordinator.h	2026-05-27 01:17:46
@@ -186,7 +186,7 @@
 
 @end
 
-API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos)
 @interface AVPlayerPlaybackCoordinator (AVPlaybackCoordinationMediumSupport)
 
 /// Connects the playback coordinator to the coordination medium
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h	2026-04-18 21:55:12
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h	2026-05-29 23:09:27
@@ -132,9 +132,9 @@
 AVF_EXPORT AVPlayerRateDidChangeReason const AVPlayerRateDidChangeReasonSetRateFailed API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0), visionos(1.0)) API_UNAVAILABLE(watchos);
 AVF_EXPORT AVPlayerRateDidChangeReason const AVPlayerRateDidChangeReasonAudioSessionInterrupted API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0), visionos(1.0)) API_UNAVAILABLE(watchos);
 AVF_EXPORT AVPlayerRateDidChangeReason const AVPlayerRateDidChangeReasonAppBackgrounded API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0), visionos(1.0)) API_UNAVAILABLE(watchos);
-// Indicates that the player automatically switched the playback rate from > 1.0 back to 1.0 when the playhead reached the live edge during live streaming.
+/// Indicates that the player automatically switched the playback rate from > 1.0 back to 1.0 when the playhead reached the live edge during live streaming.
 AVF_EXPORT AVPlayerRateDidChangeReason const AVPlayerRateDidChangeReasonPlayheadReachedLiveEdge API_AVAILABLE(macos(26.4), ios(26.4), tvos(26.4), watchos(26.4), visionos(26.4));
-// Indicates that the player automatically switched rate to 1.0 when the reverse playback reached start of seekable range. only for live.
+/// Indicates that the player automatically switched rate to 1.0 when the reverse playback reached start of seekable range. only for live.
 AVF_EXPORT AVPlayerRateDidChangeReason const AVPlayerRateDidChangeReasonReversePlaybackReachedStartOfSeekableRange API_AVAILABLE(macos(26.4), ios(26.4), tvos(26.4), watchos(26.4), visionos(26.4));
 
 @interface AVPlayer (AVPlayerPlaybackControl)
@@ -495,6 +495,44 @@
 @end
 
 
+@interface AVPlayer (AVPlayerAudioSessionParticipation)
+
+/// Indicates whether the player is disconnected from system audio.
+///
+/// When NO (the default), the player is connected to system audio and coordinates with the application's shared `AVAudioSession`.
+/// This implies that the player will activate the audio session when playback starts, render audio, and automatically reconfigure itself after events like route changes.
+///
+/// When YES, the player is disconnected from system audio and will not interact with the audio session. It will not activate the audio session when starting and it does not reconfigure after route changes.
+/// Specifically, this implies that such a player will not play audio until the property changes back to NO.
+///
+/// The value of this property can be changed dynamically during playback using
+/// setDisconnectedFromSystemAudio:completionHandler:.
+@property (nonatomic, readonly) BOOL disconnectedFromSystemAudio NS_SWIFT_NONISOLATED API_AVAILABLE(ios(27.0), tvos(27.0), watchos(27.0), visionos(27.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+/// Changes whether the player is disconnected from system audio.
+///
+/// This method allows you to dynamically change the player's system audio connection.
+/// The operation is asynchronous. Each call to this method will invoke its own completion handler when the operation completes.
+/// When changing from NO to YES, you should typically call this method first, then deactivate
+/// the AVAudioSession in the completion handler to allow other audio to resume.
+///
+/// ## Using the completion handler
+/// In a scenario where changing the value from NO to YES should also allow other system audio to resume, you should only deactivate the audio session once the player has disconnected from system audio.
+/// ```objective-c
+/// // Disconnect from system audio and let other audio resume
+/// [player setDisconnectedFromSystemAudio:YES completionHandler:^{
+///     [[AVAudioSession sharedInstance] setActive:NO withOptions:AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation error:nil];
+/// }];
+/// ```
+///
+/// - Parameter disconnected: YES to disconnect from system audio, NO to connect to it.
+/// - Parameter completionHandler: A block that is called when the connection state change is complete. This block is called on an arbitrary queue. The completion handler may be nil.
+- (void)setDisconnectedFromSystemAudio:(BOOL)disconnected
+                     completionHandler:(nullable void (^ NS_SWIFT_SENDABLE)(void))completionHandler NS_REFINED_FOR_SWIFT NS_SWIFT_NONISOLATED API_AVAILABLE(ios(27.0), tvos(27.0), watchos(27.0), visionos(27.0)) API_UNAVAILABLE(macos, macCatalyst);
+
+@end
+
+
 @class AVPlayerMediaSelectionCriteria;
 
 @interface AVPlayer (AVPlayerAutomaticMediaSelection)
@@ -751,7 +789,7 @@
 	AVPlayerNetworkResourcePriorityHigh = 2,
 } NS_SWIFT_NAME(AVPlayer.NetworkResourcePriority) API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
 
-API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0))
 @interface AVPlayer (AVPlayerResourceArbitrationSupport)
 
 /// Indicates the priority of this player for network bandwidth resource distribution.
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h	2026-04-18 19:15:33
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h	2026-05-29 23:13:46
@@ -629,8 +629,17 @@
 API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(1.0), visionos(1.0));
 
 /// Provides an instance of AVMediaSelection carrying current selections for each of the receiver's media selection groups.
-@property (readonly) AVMediaSelection *currentMediaSelection API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(2.0), visionos(1.0));
+@property (readonly) AVMediaSelection *currentMediaSelection NS_SWIFT_NONISOLATED API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(2.0), visionos(1.0));
 
+/// Returns the media selection options in the specified media selection group that can produce content.
+///
+/// Some media selection options depend on other options to produce content. For example, a subtitle option generated via audio transcription may require that the source audio option is currently selected. This method filters the options in the specified group to only those that can produce content given the current state of the player item's media selection.
+///
+/// - Parameter mediaSelectionGroup: A media selection group obtained from the receiver's asset.
+///
+/// - Returns: An array containing the media selection options from the group that can produce content. Options in the group that are not in this array can still be selected, but will produce no content.
+- (NSArray<AVMediaSelectionOption *> *)selectableMediaSelectionOptionsInMediaSelectionGroup:(AVMediaSelectionGroup *)mediaSelectionGroup API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), watchos(27.0), visionos(27.0));
+
 @end
 
 
@@ -704,7 +713,7 @@
 /// It is strongly recommended that the caller take appropriate measures to prevent blocking essential services such as the user interface, for example, by avoiding calling this method in the main thread.
 /// 
 /// - Returns: An autoreleased AVPlayerItemAccessLog instance.
-- (nullable AVPlayerItemAccessLog *)accessLog NS_SWIFT_NONISOLATED API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(1.0), visionos(1.0));
+- (nullable AVPlayerItemAccessLog *)accessLog NS_SWIFT_NONISOLATED API_DEPRECATED("Use fetchAccessLogWithCompletionHandler:", macos(10.7, 27.0), ios(4.3, 27.0), tvos(9.0, 27.0), watchos(1.0, 27.0), visionos(1.0, 27.0));
 
 /// Returns an object that represents a snapshot of the error log. Can be nil.
 /// 
@@ -715,7 +724,24 @@
 /// It is strongly recommended that the caller take appropriate measures to prevent blocking essential services such as the user interface, for example, by avoiding calling this method in the main thread.
 /// 
 /// - Returns: An autoreleased AVPlayerItemErrorLog instance.
-- (nullable AVPlayerItemErrorLog *)errorLog NS_SWIFT_NONISOLATED API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(1.0), visionos(1.0));
+- (nullable AVPlayerItemErrorLog *)errorLog NS_SWIFT_NONISOLATED API_DEPRECATED("Use fetchErrorLogWithCompletionHandler:", macos(10.7, 27.0), ios(4.3, 27.0), tvos(9.0, 27.0), watchos(1.0, 27.0), visionos(1.0, 27.0));
+
+/// Asynchronously retrieves the access log without blocking the calling thread.
+///
+/// An AVPlayerItemAccessLog provides methods to retrieve the network access log in a format suitable for serialization.
+/// If nil is returned then there is no logging information currently available for this AVPlayerItem.
+/// An AVPlayerItemNewAccessLogEntryNotification will be posted when new logging information becomes available. However, accessLog might already return a non-nil value even before the first notification is posted.
+///
+/// - Parameter completionHandler: A block that is called with the access log. May be called with nil if no logging information is available.
+- (void)fetchAccessLogWithCompletionHandler:(void (^)(NS_SWIFT_SENDING AVPlayerItemAccessLog * _Nullable accessLog))completionHandler NS_SWIFT_NONISOLATED NS_SWIFT_ASYNC_NAME(getter:accessLog()) API_AVAILABLE(macos(27), ios(27), tvos(27), watchos(27), visionos(27));
+
+/// Asynchronously retrieves the error log without blocking the calling thread.
+///
+/// An AVPlayerItemErrorLog provides methods to retrieve the error log in a format suitable for serialization.
+/// If nil is returned then there is no logging information currently available for this AVPlayerItem.
+///
+/// - Parameter completionHandler: A block that is called with the error log. May be called with nil if no logging information is available.
+- (void)fetchErrorLogWithCompletionHandler:(void (^)(NS_SWIFT_SENDING AVPlayerItemErrorLog * _Nullable errorLog))completionHandler NS_SWIFT_NONISOLATED NS_SWIFT_ASYNC_NAME(getter:errorLog()) API_AVAILABLE(macos(27), ios(27), tvos(27), watchos(27), visionos(27));
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemOutput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemOutput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemOutput.h	2026-04-18 19:23:59
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemOutput.h	2026-05-27 01:17:46
@@ -103,6 +103,8 @@
 
 @end
 
+@protocol AVPlayerItemOutputPullDelegate;
+
 /*!
 	@class			AVPlayerItemVideoOutput
 	@abstract		A concrete subclass of AVPlayerItemOutput that vends video images as CVPixelBuffers.
@@ -156,8 +158,6 @@
 
 		Subclasses of this type that are used from Swift must fulfill the requirements of a Sendable type.
  */
- 
-@protocol AVPlayerItemOutputPullDelegate;
 
 @class AVPlayerItemVideoOutputInternal;
 
@@ -179,7 +179,7 @@
 
 - (instancetype)initWithPixelBufferAttributes:(nullable NSDictionary<NSString *, id> * NS_SWIFT_SENDABLE)pixelBufferAttributes NS_DESIGNATED_INITIALIZER
 #if __swift__
-API_DEPRECATED("Use init(pixelBufferAttributes: CVPixelBuffer.Attributes) instead", macos(10.8, API_TO_BE_DEPRECATED), ios(6.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use init(pixelBufferAttributes: CVPixelBuffer.Attributes) instead", macos(10.8, 27.0), ios(6.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
@@ -227,13 +227,13 @@
 		The buffer reference retrieved from copyPixelBufferForItemTime:itemTimeForDisplay: may itself be NULL. A reference to a NULL pixel buffer communicates that nothing should be displayed for the supplied item time.
 	@param			itemTime
 					A CMTime that expresses a desired item time.
-	@param			itemTimeForDisplay
+	@param			outItemTimeForDisplay
 					A CMTime pointer whose value will contain the true display deadline for the copied pixel buffer. Can be NULL.
  */
 
 - (nullable CVPixelBufferRef)copyPixelBufferForItemTime:(CMTime)itemTime itemTimeForDisplay:(nullable CMTime *)outItemTimeForDisplay CF_RETURNS_RETAINED
 #if __swift__
-API_DEPRECATED("Use pixelBufferAndDisplayTime(forItemTime:) instead", macos(10.8, API_TO_BE_DEPRECATED), ios(6.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use pixelBufferAndDisplayTime(forItemTime:) instead", macos(10.8, 27.0), ios(6.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemSampleBufferOutput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemSampleBufferOutput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemSampleBufferOutput.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemSampleBufferOutput.h	2026-05-27 01:17:44
@@ -0,0 +1,126 @@
+#if !__has_include(<AVFCore/AVPlayerItemSampleBufferOutput.h>)
+/*
+    File:  AVPlayerItemSampleBufferOutput.h
+
+	Framework:  AVFoundation
+ 
+    Copyright 2021-2022, 2024, 2026 Apple Inc. All rights reserved.
+*/
+
+#import <AVFoundation/AVBase.h>
+#import <AVFoundation/AVPlayerItemOutput.h>
+#import <CoreMedia/CMSampleBuffer.h>
+
+@class AVPlayerItemSampleBufferOutput;
+
+NS_ASSUME_NONNULL_BEGIN
+
+#if !__swift__
+/// Defines common delegate methods for objects participating in sample buffer output.
+API_AVAILABLE(macos(27), ios(27), tvos(27), watchos(27), visionos(27))
+@protocol AVPlayerItemSampleBufferOutputDelegate <NSObject>
+ 
+@optional
+ 
+/// Invoked when the output becomes ready to deliver a sample buffer.
+- (void)outputMediaDataAvailable:(AVPlayerItemSampleBufferOutput *)output;
+ 
+/// Invoked when the output is commencing a new sequence.
+///
+/// This method is invoked after seeks and changes in playback direction. If you are maintaining
+/// any queued future samples previously copied, it may be appropriate to discard these upon receiving this message.
+///
+/// Note that delivery of this message may race with calls to ``-copyNextSampleBuffer``.
+- (void)outputSequenceWasRestarted:(AVPlayerItemSampleBufferOutput *)output;
+
+@end
+#endif // !__swift__
+
+/// Configuration options specified when creating an ``AVPlayerItemSampleBufferOutput``.
+///
+/// Mutating ``AVPlayerItemSampleBufferOutputConfiguration`` after using it to create an ``AVPlayerItemSampleBufferOutput`` object will not affect the ``AVPlayerItemSampleBufferOutput`` object.
+API_AVAILABLE(macos(27), ios(27), tvos(27), watchos(27), visionos(27))
+NS_SWIFT_SENDABLE
+@interface AVPlayerItemSampleBufferOutputConfiguration : NSObject
+
+@end
+
+/// Audio-specific configuration options specified when creating an ``AVPlayerItemSampleBufferOutput``.
+API_AVAILABLE(macos(27), ios(27), tvos(27), watchos(27), visionos(27))
+NS_SWIFT_SENDABLE
+@interface AVPlayerItemSampleBufferOutputAudioConfiguration : AVPlayerItemSampleBufferOutputConfiguration
+
+/// Indicates the audio format in which the client prefers to receive the output sample buffers.
+///
+/// Must be a PCM format.
+///
+/// The output `CMSampleBuffers'` `CMFormatDescription` may not exactly match this format description, but it will match the parts described in the ``AudioStreamBasicDescription``.
+///
+/// Specifying a PCM format is currently required.  In the future it may be optional.
+@property (nonatomic, nullable) __attribute__((NSObject)) CMFormatDescriptionRef requestedAudioFormat;
+
+@end
+
+/// ``AVPlayerItemSampleBufferOutput`` delivers `CMSampleBuffers` for ``AVPlayerItem`` playback.
+///
+/// Playback only happens when the ``AVPlayerItem`` is the current item of its ``AVPlayer``.
+///
+/// Create an ``AVPlayerItemSampleBufferOutput`` with a
+/// ``AVPlayerItemSampleBufferOutputAudioConfiguration`` to configure it to deliver
+/// `CMSampleBuffers` containing the decoded audio, and attach it to the ``AVPlayerItem``
+/// using ``-[AVPlayerItem addOutput:]``; the audio will be in the format specified by the
+/// configuration object's ``requestedAudioFormat``.
+///
+/// Note that ``AVPlayerItemSampleBufferOutput`` may be used to pull `CMSampleBuffers` far ahead
+/// of the current play time.  Practical use requires clients to monitor the item timebase time, and pause pulling
+/// when they have received CMSampleBuffers sufficient to prepare for near-term-future playback or processing.
+///
+/// Marker-only `CMSampleBuffers` may be among those returned; you can detect and skip these
+/// by testing whether `CMSampleBufferGetNumSamples(sampleBuffer) == 0`.
+///
+/// The output `CMSampleBuffers` will have appropriate OutputPresentationTimeStamps for playback,
+/// but beyond that, synchronizing presentation to the AVPlayerItem's timebase is entirely up to the client.
+///
+/// Currently supported for HLS `AVPlayerItems` only, and only for delivering decoded PCM audio.
+NS_SWIFT_SENDABLE
+API_AVAILABLE(macos(27), ios(27), tvos(27), watchos(27), visionos(27))
+@interface AVPlayerItemSampleBufferOutput : AVPlayerItemOutput
+
+/// Initializes an instance of ``AVPlayerItemSampleBufferOutput``.
+///
+/// - Parameter configuration:
+///		Specifies the kind and format of media data to be delivered.
+- (instancetype)initWithConfiguration:(nullable AVPlayerItemSampleBufferOutputConfiguration *)configuration;
+
+#if !__swift__
+/// Copies the next sample buffer for the output synchronously.
+///
+/// - Returns: A CMSampleBuffer object referencing the output sample buffer.
+///
+/// The client is responsible for calling ``CFRelease`` on the returned ``CMSampleBuffer`` object when finished with it.
+/// This method will return `NULL` if there are no more sample buffers currently available for the receiver.
+/// Clients may use the delegate method ``outputMediaDataAvailable:`` to be informed when the
+/// next ``CMSampleBuffer`` becomes available.
+- (nullable CMSampleBufferRef)copyNextSampleBuffer;
+
+/// Sets the receiver's delegate and a dispatch queue on which the delegate will be called.
+/// - Parameter delegate:
+/// 	An object conforming to AVPlayerItemSampleBufferOutputDelegate protocol.
+/// - Parameter delegateQueue:
+///		A dispatch queue on which all delegate methods will be called.
+- (void)setDelegate:(nullable id<AVPlayerItemSampleBufferOutputDelegate>)delegate queue:(nullable dispatch_queue_t)delegateQueue;
+
+/// The receiver's delegate.
+@property (readonly, weak) id<AVPlayerItemSampleBufferOutputDelegate> delegate;
+
+/// The dispatch queue where the delegate is messaged.
+@property (nonatomic, readonly, nullable) dispatch_queue_t delegateQueue;
+#endif // !__swift__
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <AVFCore/AVPlayerItemSampleBufferOutput.h>
+#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerLayer.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerLayer.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerLayer.h	2026-04-18 22:22:02
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerLayer.h	2026-05-29 23:09:27
@@ -110,7 +110,7 @@
  */
 - (nullable CVPixelBufferRef)copyDisplayedPixelBuffer CF_RETURNS_RETAINED 
 #if defined(__swift__)
-API_DEPRECATED_WITH_REPLACEMENT("displayedReadOnlyPixelBuffer", macos(13.0, API_TO_BE_DEPRECATED), ios(16.0, API_TO_BE_DEPRECATED), tvos(16.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED_WITH_REPLACEMENT("displayedReadOnlyPixelBuffer", macos(13.0, 27.0), ios(16.0, 27.0), tvos(16.0, 27.0), watchos(1.0, 27.0), visionos(1.0, 27.0))
 #else
 API_AVAILABLE(macos(13.0), ios(16.0), tvos(16.0), visionos(1.0)) API_UNAVAILABLE(watchos)
 #endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerOutput.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerOutput.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerOutput.h	2026-04-18 19:24:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerOutput.h	2026-05-29 23:13:48
@@ -50,10 +50,10 @@
 	@abstract	Retrieves a tagged buffer group that is appropriate for display at the specified host time.
 	@param		hostTime
 				A CMTime that expresses a desired host time.
-	@param		presentationTimeStamp
+	@param		presentationTimeStampOut
 				On return points to a CMTime whose value is the presentation time in terms of the corresponding AVPlayerItem's timebase for the copied tagged buffer group, or kCMTimeInvalid if no sample is available for the provided hostTime.
 				Note: This timestamp is in terms of the timebase of the AVPlayerItem for which this sample is associated.
- 	@param		activeConfiguration
+	@param		activeConfigurationOut
  				On return points to the active configuration associated with the copied tagged buffer group, or nil, if no sample is available for the provided hostTime.
 	@result		A tagged buffer group for the specified host time if a sample is available, and NULL otherwise.
 	@discussion The client is responsible for releasing the returned CMTaggedBufferGroup.
@@ -131,7 +131,7 @@
  					Namely, if you set pixel buffer attributes for a tag collection and then output settings for that same tag collection, your pixel buffer attributes will be overridden and vice-versa.
  	*/
 - (void)setOutputPixelBufferAttributes:(nullable NSDictionary<NSString *, id> *)pixelBufferAttributes forTagCollection:(CMTagCollectionRef)tagCollection
-		NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("setOutputSettings:forTagCollection:", macos(14.2, API_TO_BE_DEPRECATED), ios(17.2, API_TO_BE_DEPRECATED), tvos(17.2, API_TO_BE_DEPRECATED), watchos(10.2, API_TO_BE_DEPRECATED), visionos(1.1, API_TO_BE_DEPRECATED));
+		NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("setOutputSettings:forTagCollection:", macos(14.2, 27.0), ios(17.2, 27.0), tvos(17.2, 27.0), watchos(10.2, 27.0), visionos(1.1, 27.0));
 
 /*!
 	@method			setOutputSettings:forTagCollection
@@ -165,7 +165,7 @@
  	@note 			Pixel buffer attributes are translated into output settings, therefore, the rules of defaultOutputSettings apply to defaultPixelBufferAttributes as well.  If defaultPixelBufferAttributes are set after setting defaultOutputSettings, the set output settings will be overridden and vice-versa.
  */
 @property (nonatomic, readwrite, copy, nullable) NSDictionary<NSString *, id> *defaultPixelBufferAttributes
-	API_DEPRECATED_WITH_REPLACEMENT("defaultOutputSettings", macos(14.2, API_TO_BE_DEPRECATED), ios(17.2, API_TO_BE_DEPRECATED), tvos(17.2, API_TO_BE_DEPRECATED), watchos(10.2, API_TO_BE_DEPRECATED), visionos(1.1, API_TO_BE_DEPRECATED));
+	API_DEPRECATED_WITH_REPLACEMENT("defaultOutputSettings", macos(14.2, 27.0), ios(17.2, 27.0), tvos(17.2, 27.0), watchos(10.2, 27.0), visionos(1.1, 27.0));
 
 /*!
  	@property		defaultOutputSettings
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVProVideoStorage.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVProVideoStorage.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVProVideoStorage.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVProVideoStorage.h	2026-05-29 23:16:14
@@ -0,0 +1,65 @@
+#if !__has_include(<AVFCapture/AVProVideoStorage.h>)
+/*
+    File:  AVProVideoStorage.h
+
+    Framework:  AVFoundation
+ 
+    Copyright 2026 Apple Inc. All rights reserved.
+*/
+
+#import <AVFoundation/AVFCapture.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#pragma mark - AVProVideoStorage
+
+/// A class to track and manage pre-allocated storage for high data rate video capture.
+///
+/// `AVProVideoStorage` is a singleton that manages system-wide pre-allocated storage used during high data rate video capture
+/// to ensure I/O determinism and sustain high bandwidth captures (e.g. ProRes).
+API_AVAILABLE(macos(27.0), ios(27.0), macCatalyst(27.0), tvos(27.0)) API_UNAVAILABLE(visionos) API_UNAVAILABLE(watchos)
+@interface AVProVideoStorage : NSObject
+
+/// Returns the singleton instance for Pro Video Storage.
+///
+/// - Returns: An instance of the Pro Video Storage class if supported; otherwise, `nil`.
+@property(class, readonly, nullable) AVProVideoStorage *sharedStorage;
+
+/// Whether Pro Video Storage is supported in its current configuration.
+///
+/// - Returns: `YES` if the device and OS support Pro Video Storage functionality; otherwise, `NO`.
+@property(class, readonly, getter=isSupported) BOOL supported;
+
+/// Opens the Pro Video Storage UI in Settings app.
+///
+/// Presents system UI that allows the user to adjust pre-allocated storage capacity.
+- (void)openSettings;
+
+/// Initial size of Pro Video Storage in bytes.
+///
+/// The initial capacity is defined by the user via the Settings app.
+///
+/// - Returns: 0 if Pro Video Storage is not configured or -1 if there was a failure while extracting information from it.
+@property(nonatomic, readonly) NSInteger initialCapacity;
+
+/// Current size of Pro Video Storage in bytes.
+///
+/// The remaining capacity decreases as recordings are captured.
+///
+/// - Returns: 0 if Pro Video Storage is not configured or -1 if there was a failure while extracting information from it.
+@property(nonatomic, readonly) NSInteger remainingCapacity;
+
+/// Indicates whether Pro Video Storage is currently busy.
+///
+/// A value of `YES` indicates that Pro Video Storage is currently being modified (e.g., during capacity changes or file creation/deletion).
+/// While this is `YES`, if a client tries to start a video capture an exception will be raised.
+/// This property is key-value observable.
+@property(nonatomic, readonly, getter=isBusy) BOOL busy;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <AVFCapture/AVProVideoStorage.h>
+#endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h	2026-04-18 22:22:02
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h	2026-05-27 00:52:40
@@ -28,7 +28,13 @@
 	AVQueuedSampleBufferRenderingStatusUnknown = 0,
 	AVQueuedSampleBufferRenderingStatusRendering = 1,
 	AVQueuedSampleBufferRenderingStatusFailed = 2
-} API_AVAILABLE(macos(10.10), ios(8.0), tvos(10.2), watchos(1.0), visionos(1.0));
+}
+#if defined(__swift__)
+API_DEPRECATED("Use EnqueueResult from enqueue(_:) and enqueueImmediately(_:), and RenderingEvent from renderingEventsAfterFinishedEnqueuing instead", macos(10.10, 27.0), ios(8.0, 27.0), tvos(10.2, 27.0), visionos(1.0, 27.0), watchos(1.0, 27.0))
+#else
+API_AVAILABLE(macos(10.10), ios(8.0), tvos(10.2), watchos(1.0), visionos(1.0))
+#endif
+;
 
 /*
 	@protocol		AVQueuedSampleBufferRendering
@@ -63,19 +69,33 @@
 
 		The combination of either a non-NULL controlTimebase or an AVSampleBufferRenderSynchronizer with the use of kCMSampleAttachmentKey_DisplayImmediately as an attachment to the CMSampleBuffers that are enqueued for display is not recommended.
 */
-- (void)enqueueSampleBuffer:(CMSampleBufferRef)sampleBuffer;
+- (void)enqueueSampleBuffer:(CMSampleBufferRef)sampleBuffer
+#if defined(__swift__)
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's enqueue(_:) async or enqueueImmediately(_:) methods instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's enqueue(_:) async or enqueueImmediately(_:) methods instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
 	@method			flush
 	@abstract		Instructs the receiver to discard pending enqueued sample buffers.
 	@discussion
 		Additional sample buffers can be appended after -flush.
-	
+
 		Video-specific notes:
-					
+
 		It is not possible to determine which sample buffers have been decoded, so the next frame passed to enqueueSampleBuffer: should be an IDR frame (also known as a key frame or sync sample).
 */
-- (void)flush;
+- (void)flush
+#if defined(__swift__)
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's flush() method instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's flush() method instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
 	@property		readyForMoreMediaData
@@ -93,7 +113,13 @@
 	
 		This property is not key value observable.
 */
-@property (readonly, getter=isReadyForMoreMediaData) BOOL readyForMoreMediaData;
+@property (readonly, getter=isReadyForMoreMediaData) BOOL readyForMoreMediaData
+#if defined(__swift__)
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's enqueue(_:) async method on its own detached Task to suspend until it is ready for more media data instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), watchos(4.0, 27.0), visionos(1.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
 	@method			requestMediaDataWhenReadyOnQueue:usingBlock:
@@ -105,7 +131,14 @@
 
 		Each call to requestMediaDataWhenReadyOnQueue:usingBlock: should be paired with a corresponding call to stopRequestingMediaData:. Releasing the AVQueuedSampleBufferRendering object without a call to stopRequestingMediaData will result in undefined behavior.
 */
-- (void)requestMediaDataWhenReadyOnQueue:(dispatch_queue_t)queue usingBlock:(void (^ NS_SWIFT_SENDABLE)(void))block;
+- (void)requestMediaDataWhenReadyOnQueue:(dispatch_queue_t)queue usingBlock:(void (^ NS_SWIFT_SENDABLE)(void))block
+#if defined(__swift__)
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver to enqueue samples on a detached Task instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver to enqueue samples on a detached Task instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
 	@method			stopRequestingMediaData
@@ -113,14 +146,28 @@
 	@discussion
 		This method may be called from outside the block or from within the block.
 */
-- (void)stopRequestingMediaData;
+- (void)stopRequestingMediaData
+#if defined(__swift__)
+API_DEPRECATED("Cancel the receiver's Task instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Cancel the receiver's Task instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
     @property	hasSufficientMediaDataForReliablePlaybackStart
     @abstract	Indicates whether the enqueued media data meets the renderer's preroll level.
     @discussion	Clients should fetch the value of this property to learn if the renderer has had enough media data enqueued to start playback reliably. Starting playback when this property is NO may prevent smooth playback following an immediate start.
  */
-@property (nonatomic, readonly) BOOL hasSufficientMediaDataForReliablePlaybackStart API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4), visionos(1.0));
+@property (nonatomic, readonly) BOOL hasSufficientMediaDataForReliablePlaybackStart
+#if defined(__swift__)
+API_DEPRECATED("For smooth playback, attach the renderer to a render synchronizer and set the synchronizer's delaysRateChangeUntilHasSufficientMediaData property to true instead", macos(11.3, 27.0), ios(14.5, 27.0), tvos(14.5, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("For smooth playback, attach the renderer to a render synchronizer and set the synchronizer's delaysRateChangeUntilHasSufficientMediaData property to true instead", watchos(7.4, 27.0))
+#else
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4), visionos(1.0))
+#endif
+;
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVRenderedCaptionImage.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVRenderedCaptionImage.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVRenderedCaptionImage.h	2026-04-18 19:15:32
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVRenderedCaptionImage.h	2026-05-29 23:13:45
@@ -40,7 +40,7 @@
  */
 @property (nonatomic, readonly) CVPixelBufferRef pixelBuffer
 #if __swift__
-API_DEPRECATED("Use readOnlyPixelBuffer instead", macos(15.0, API_TO_BE_DEPRECATED), ios(18.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos, watchos, visionos)
+API_DEPRECATED("Use readOnlyPixelBuffer instead", macos(15.0, 27.0), ios(18.0, 27.0)) API_UNAVAILABLE(tvos, watchos, visionos)
 #endif
 ;
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h	2026-04-18 19:23:59
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h	2026-05-29 23:09:27
@@ -21,6 +21,7 @@
 	@discussion
 		An instance of AVSampleBufferAudioRenderer must be added to an AVSampleBufferRenderSynchronizer before the first sample buffer is enqueued.
 */
+NS_SWIFT_NONSENDABLE
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
 @interface AVSampleBufferAudioRenderer : NSObject <AVQueuedSampleBufferRendering>
 {
@@ -40,7 +41,14 @@
 		
 		This property is key value observable.
 */
-@property (nonatomic, readonly) AVQueuedSampleBufferRenderingStatus status;
+@property (nonatomic, readonly) AVQueuedSampleBufferRenderingStatus status
+#if defined(__swift__)
+API_DEPRECATED("Use EnqueueResult from enqueue(_:) and enqueueImmediately(_:), and RenderingEvent from renderingEventsAfterFinishedEnqueuing instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Use EnqueueResult from enqueue(_:) and enqueueImmediately(_:), and RenderingEvent from renderingEventsAfterFinishedEnqueuing instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*
 	@property		error
@@ -48,7 +56,14 @@
 	@discussion
 		The value of this property is an NSError that describes what caused the renderer to no longer be able to render sample buffers.  The value of this property is nil unless the value of status is AVQueuedSampleBufferRenderingStatusFailed.
 */
-@property (nonatomic, readonly, nullable) NSError *error;
+@property (nonatomic, readonly, nullable) NSError *error
+#if defined(__swift__)
+API_DEPRECATED("Use EnqueueResult from enqueue(_:) and enqueueImmediately(_:), and RenderingEvent from renderingEventsAfterFinishedEnqueuing instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Use EnqueueResult from enqueue(_:) and enqueueImmediately(_:), and RenderingEvent from renderingEventsAfterFinishedEnqueuing instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
 	@property		audioOutputDeviceUniqueID
@@ -124,10 +139,17 @@
 		A block that is invoked, possibly asynchronously, after the flush operation completes or fails.
 	@discussion
 		This method can be used to replace media data scheduled to be rendered in the future, without interrupting playback.  One example of this is when the data that has already been enqueued is from a sequence of two songs and the second song is swapped for a new song.  In this case, this method would be called with the time stamp of the first sample buffer from the second song.  After the completion handler is executed with a YES parameter, media data may again be enqueued with timestamps at the specified time.
- 
+
 		If NO is provided to the completion handler, the flush did not succeed and the set of enqueued sample buffers remains unchanged.  A flush can fail becuse the source time was too close to (or earlier than) the current time or because the current configuration of the receiver does not support flushing at a particular time.  In these cases, the caller can choose to flush all enqueued media data by invoking the -flush method.
  */
-- (void)flushFromSourceTime:(CMTime)time completionHandler:(void (^ NS_SWIFT_SENDABLE)(BOOL flushSucceeded))completionHandler;
+- (void)flushFromSourceTime:(CMTime)time completionHandler:(void (^ NS_SWIFT_SENDABLE)(BOOL flushSucceeded))completionHandler
+#if defined(__swift__)
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's flush(fromSourceTime:) method instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's flush(fromSourceTime:) method instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
 	@constant		AVSampleBufferAudioRendererWasFlushedAutomaticallyNotification
@@ -139,7 +161,14 @@
  
 		This notification is delivered on an arbitrary thread.  If sample buffers are being enqueued with the renderer concurrently with the receipt of this notification, it is possible that one or more sample buffers will remain enqueued in the renderer.  This is generally undesirable, because the sample buffers that remain will likely have timestamps far ahead of the timebase's current time and so won't be rendered for some time.  The best practice is to invoke the -flush method, in a manner that is serialized with enqueueing sample buffers, after receiving this notification and before resuming the enqueueing of sample buffers.
  */
-AVF_EXPORT NSNotificationName const AVSampleBufferAudioRendererWasFlushedAutomaticallyNotification API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0));
+AVF_EXPORT NSNotificationName const AVSampleBufferAudioRendererWasFlushedAutomaticallyNotification
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferAudioRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithSuggestedFlushReason instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Use the result of AVSampleBufferAudioRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithSuggestedFlushReason instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 /*!
 	@constant		AVSampleBufferAudioRendererOutputConfigurationDidChangeNotification
@@ -147,7 +176,14 @@
 	@discussion
 		The output configuration of the playback hardware might change during the playback session if other clients play content with different format. In such cases, if the media content format does not match the hardware configuration it would produce suboptimal rendering of the enqueued media data. When the framework detects such mismatch it will issue this notification, so the client can flush the renderer and re-enqueue the sample buffers from the current media playhead, which will configure the hardware based on the format of newly enqueued sample buffers.
  */
-AVF_EXPORT NSNotificationName const AVSampleBufferAudioRendererOutputConfigurationDidChangeNotification API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0), watchos(8.0), visionos(1.0));
+AVF_EXPORT NSNotificationName const AVSampleBufferAudioRendererOutputConfigurationDidChangeNotification
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferAudioRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithSuggestedFlushReason instead", macos(12.0, 27.0), ios(15.0, 27.0), tvos(15.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Use the result of AVSampleBufferAudioRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithSuggestedFlushReason instead", watchos(8.0, 27.0))
+#else
+API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0), watchos(8.0), visionos(1.0))
+#endif
+;
 
 	/*!
 		@constant		AVSampleBufferAudioRendererFlushTimeKey
@@ -155,7 +191,14 @@
 		@discussion
 			The value of this key is an NSValue wrapping a CMTime.
 	 */
-	AVF_EXPORT NSString * const AVSampleBufferAudioRendererFlushTimeKey API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0));
+	AVF_EXPORT NSString * const AVSampleBufferAudioRendererFlushTimeKey
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferAudioRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithSuggestedFlushReason instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), visionos(1.0, 27.0))
+API_DEPRECATED("Use the result of AVSampleBufferAudioRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithSuggestedFlushReason instead", watchos(4.0, 27.0))
+#else
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
+#endif
+;
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h	2026-04-18 20:48:42
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h	2026-05-29 23:09:28
@@ -36,6 +36,7 @@
 
 AVF_EXPORT NSNotificationName const AVSampleBufferDisplayLayerReadyForDisplayDidChangeNotification API_AVAILABLE(macos(14.4), ios(17.4), tvos(17.4), visionos(1.1)) API_UNAVAILABLE(watchos); // see readyForDisplay property
 
+NS_SWIFT_UI_ACTOR
 API_AVAILABLE(macos(10.8), ios(8.0), tvos(10.2), visionos(1.0)) API_UNAVAILABLE(watchos)
 @interface AVSampleBufferDisplayLayer : CALayer
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h	2026-04-18 19:23:59
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h	2026-05-27 00:53:06
@@ -19,6 +19,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /// AVSampleBufferRenderSynchronizer can synchronize multiple objects conforming to AVQueuedSampleBufferRendering to a single timebase.
+NS_SWIFT_SENDABLE
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0), visionos(1.0))
 @interface AVSampleBufferRenderSynchronizer : NSObject
 {
@@ -106,7 +107,7 @@
 /// A list of renderers added to and not removed from the synchronizer. The list also includes renderers that have been scheduled to be removed but have not yet been removed.
 /// 
 /// This property is not KVO observable.
-@property (atomic, readonly) NSArray<__kindof id <AVQueuedSampleBufferRendering>> *renderers;
+@property (atomic, readonly) NSArray<__kindof id <AVQueuedSampleBufferRendering>> *renderers AVF_DEPRECATED_FOR_SWIFT_ONLY("Accessing non-Sendable renderers concurrently risks causing data races", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), watchos(4.0, 27.0), visionos(1.0, 27.0));
 
 /// Adds a renderer to the list of renderers under the synchronizer's control.
 /// 
@@ -115,7 +116,7 @@
 /// This method can be called while rate is non-0.0.
 /// 
 /// - Parameter renderer: An object conforming to AVQueuedSampleBufferRendering to be synchronized by this synchronizer.
-- (void)addRenderer:(id <AVQueuedSampleBufferRendering>)renderer;
+- (void)addRenderer:(id <AVQueuedSampleBufferRendering>)renderer AVF_DEPRECATED_FOR_SWIFT_ONLY("Get an AVQueuedSampleBufferRenderingReceiver from an audio or video renderer with sampleBufferReceiver() and add it to the synchronizer with addReceiver(_:) instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), watchos(4.0, 27.0), visionos(1.0, 27.0));
 
 /// Removes a renderer from the list of renderers under the synchronizer's control.
 /// 
@@ -134,7 +135,7 @@
 /// - Parameter renderer: An object conforming to AVQueuedSampleBufferRendering currently synchronized by this synchronizer to no longer be synchronized by the synchronizer.
 /// - Parameter time: The time on the timebase's timeline at which the renderer should be removed.
 /// - Parameter completionHandler: Optional. A block called when the renderer is removed from the synchronizer. If provided, this block will always be called with didRemoveRenderer indicating whether the renderer was removed by this scheduled removal.
-- (void)removeRenderer:(id <AVQueuedSampleBufferRendering>)renderer atTime:(CMTime)time completionHandler:(nullable void (^ NS_SWIFT_SENDABLE)(BOOL didRemoveRenderer))completionHandler;
+- (void)removeRenderer:(id <AVQueuedSampleBufferRendering>)renderer atTime:(CMTime)time completionHandler:(nullable void (^ NS_SWIFT_SENDABLE)(BOOL didRemoveRenderer))completionHandler AVF_DEPRECATED_FOR_SWIFT_ONLY("Use removeReceiver(_:at:) instead", macos(10.13, 27.0), ios(11.0, 27.0), tvos(11.0, 27.0), watchos(4.0, 27.0), visionos(1.0, 27.0));
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferVideoRenderer.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferVideoRenderer.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferVideoRenderer.h	2026-04-18 21:08:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferVideoRenderer.h	2026-05-27 01:19:14
@@ -21,12 +21,43 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-AVF_EXPORT NSNotificationName const AVSampleBufferVideoRendererDidFailToDecodeNotification API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos); // decode failed, see NSError in notification payload
-AVF_EXPORT NSString *const AVSampleBufferVideoRendererDidFailToDecodeNotificationErrorKey API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos); // NSError
+AVF_EXPORT NSNotificationName const AVSampleBufferVideoRendererDidFailToDecodeNotification // decode failed, see NSError in notification payload
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferVideoRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithDecodeFailure instead", macos(14.0, 27.0), ios(17.0, 27.0), tvos(17.0, 27.0), visionos(1.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
+API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
+#endif
+;
 
-AVF_EXPORT NSNotificationName const AVSampleBufferVideoRendererRequiresFlushToResumeDecodingDidChangeNotification API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos); // see requiresFlushToResumeDecoding property
+AVF_EXPORT NSString *const AVSampleBufferVideoRendererDidFailToDecodeNotificationErrorKey // NSError
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferVideoRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .successWithDecodeFailure instead", macos(14.0, 27.0), ios(17.0, 27.0), tvos(17.0, 27.0), visionos(1.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
+API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
+#endif
+;
 
+AVF_EXPORT NSNotificationName const AVSampleBufferVideoRendererRequiresFlushToResumeDecodingDidChangeNotification // see requiresFlushToResumeDecoding property
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferVideoRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .requiresFlushToResumeDecoding instead", macos(14.0, 27.0), ios(17.0, 27.0), tvos(17.0, 27.0), visionos(1.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
 API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
+#endif
+;
+AVF_EXPORT NSString *const AVSampleBufferVideoRendererRequiresFlushToResumeDecodingDidChangeNotificationRequiresFlushKey // NSNumber(BOOL)
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferVideoRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .requiresFlushToResumeDecoding instead", macos(27.0, 27.0), ios(27.0, 27.0), tvos(27.0, 27.0), visionos(27.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
+API_AVAILABLE(macos(27.0), ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos)
+#endif
+;
+
+NS_SWIFT_NONSENDABLE
+API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
 @interface AVSampleBufferVideoRenderer : NSObject <AVQueuedSampleBufferRendering>
 
 /*!
@@ -35,14 +66,28 @@
 	@discussion		The value of this property is an AVQueuedSampleBufferRenderingStatus that indicates whether the receiver can be used for enqueueing and rendering sample buffers. When the value of this property is AVQueuedSampleBufferRenderingStatusFailed, clients can check the value of the error property to determine the failure. To resume rendering sample buffers using the video renderer after a failure, clients must first reset the status to AVQueuedSampleBufferRenderingStatusUnknown. This can be achieved by invoking -flush on the video renderer.
 					This property is key value observable.
 */
-@property (readonly) AVQueuedSampleBufferRenderingStatus status;
+@property (readonly) AVQueuedSampleBufferRenderingStatus status
+#if defined(__swift__)
+API_DEPRECATED("Use EnqueueResult from enqueue(_:) and enqueueImmediately(_:), and RenderingEvent from renderingEventsAfterFinishedEnqueuing instead", macos(14.0, 27.0), ios(17.0, 27.0), tvos(17.0, 27.0), visionos(1.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
+API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
+#endif
+;
 
 /*!
 	@property		error
 	@abstract		If the video renderer's status is AVQueuedSampleBufferRenderingStatusFailed, this describes the error that caused the failure.
 	@discussion		The value of this property is an NSError that describes what caused the video renderer to no longer be able to enqueue sample buffers. If the status is not AVQueuedSampleBufferRenderingStatusFailed, the value of this property is nil.
 */
-@property (readonly, nullable) NSError *error;
+@property (readonly, nullable) NSError *error
+#if defined(__swift__)
+API_DEPRECATED("Use EnqueueResult from enqueue(_:) and enqueueImmediately(_:), and RenderingEvent from renderingEventsAfterFinishedEnqueuing instead", macos(14.0, 27.0), ios(17.0, 27.0), tvos(17.0, 27.0), visionos(1.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
+API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
+#endif
+;
 
 /*!
 	@property		requiresFlushToResumeDecoding
@@ -52,7 +97,14 @@
 					Clients can track changes to this property via AVSampleBufferVideoRendererRequiresFlushToResumeDecodingDidChangeNotification.
 					This property is not key value observable.
 */
-@property (readonly) BOOL requiresFlushToResumeDecoding;
+@property (readonly) BOOL requiresFlushToResumeDecoding
+#if defined(__swift__)
+API_DEPRECATED("Use the result of AVSampleBufferVideoRenderer.Receiver enqueue(_:) and enqueueImmediately(_:) for .requiresFlushToResumeDecoding instead", macos(14.0, 27.0), ios(17.0, 27.0), tvos(17.0, 27.0), visionos(1.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
+API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
+#endif
+;
 
 /*!
 	@method			flushWithRemovalOfDisplayedImage:completionHandler:
@@ -64,7 +116,14 @@
 	@discussion		A flush resets decoder state. The next frame passed to enqueueSampleBuffer: should be an IDR frame (also known as a key frame or sync sample).
 */
 
-- (void)flushWithRemovalOfDisplayedImage:(BOOL)removeDisplayedImage completionHandler:(nullable void (^ NS_SWIFT_SENDABLE)(void))handler;
+- (void)flushWithRemovalOfDisplayedImage:(BOOL)removeDisplayedImage completionHandler:(nullable void (^ NS_SWIFT_SENDABLE)(void))handler
+#if defined(__swift__)
+API_DEPRECATED("Attach renderer to a render synchronizer with sampleBufferReceiver(adding:) and use the receiver's flush(removingDisplayedImage:) method instead", macos(14.0, 27.0), ios(17.0, 27.0), tvos(17.0, 27.0), visionos(1.0, 27.0))
+API_UNAVAILABLE(watchos)
+#else
+API_AVAILABLE(macos(14.0), ios(17.0), tvos(17.0), visionos(1.0)) API_UNAVAILABLE(watchos)
+#endif
+;
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVTimedMetadataGroup.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVTimedMetadataGroup.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVTimedMetadataGroup.h	2026-04-18 19:15:32
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVTimedMetadataGroup.h	2026-05-27 01:24:07
@@ -74,7 +74,7 @@
 */
 - (nullable instancetype)initWithSampleBuffer:(CMSampleBufferRef)sampleBuffer
 #if defined(__swift__)
-API_DEPRECATED("Use init(sampleBuffer: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>) instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED))
+API_DEPRECATED("Use init(sampleBuffer: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>) instead", macos(10.10, 27.0), ios(8.0, 27.0), tvos(9.0, 27.0), watchos(1.0, 27.0), visionos(1.0, 27.0))
 #else
 API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(1.0), visionos(1.0))
 #endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoCompositing.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoCompositing.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoCompositing.h	2026-04-18 21:55:11
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoCompositing.h	2026-05-27 01:24:07
@@ -76,7 +76,7 @@
 /// The buffer will have its kCVImageBufferCleanApertureKey and kCVImageBufferPixelAspectRatioKey attachments set to match the current composition processor properties.
 - (nullable CVPixelBufferRef)newPixelBuffer CF_RETURNS_RETAINED // caller must CFRelease
 #if __swift__
-API_DEPRECATED("Use newReadOnlyPixelBuffer() instead", macos(10.9, API_TO_BE_DEPRECATED), ios(7.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use newReadOnlyPixelBuffer() instead", macos(10.9, 27.0), ios(7.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
@@ -263,7 +263,7 @@
 /// - Parameter trackID: The track ID for the requested source frame
 - (nullable CVPixelBufferRef)sourceFrameByTrackID:(CMPersistentTrackID)trackID CF_RETURNS_NOT_RETAINED
 #if __swift__
-API_DEPRECATED("Use sourceReadOnlyPixelBuffer(byTrackID:) instead", macos(10.9, API_TO_BE_DEPRECATED), ios(7.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use sourceReadOnlyPixelBuffer(byTrackID:) instead", macos(10.9, 27.0), ios(7.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
@@ -272,7 +272,7 @@
 /// - Parameter trackID: The track ID for the requested source sample buffer
 - (nullable CMSampleBufferRef)sourceSampleBufferByTrackID:(CMPersistentTrackID)trackID CF_RETURNS_NOT_RETAINED
 #if __swift__
-API_DEPRECATED("Use sourceReadySampleBuffer(byTrackID:) instead", macos(10.9, API_TO_BE_DEPRECATED), ios(7.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use sourceReadySampleBuffer(byTrackID:) instead", macos(10.9, 27.0), ios(7.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
@@ -286,7 +286,7 @@
 /// - Parameter composedVideoFrame: The video frame to finish with. Call finishWithComposedTaggedBufferGroup: instead if outputBufferDescription is non-nil.
 - (void)finishWithComposedVideoFrame:(CVPixelBufferRef)composedVideoFrame
 #if __swift__
-API_DEPRECATED("Use finish(withComposedVideoFrame: CVReadOnlyPixelBuffer) instead", macos(10.9, API_TO_BE_DEPRECATED), ios(7.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use finish(withComposedVideoFrame: CVReadOnlyPixelBuffer) instead", macos(10.9, 27.0), ios(7.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #endif
 ;
 
@@ -325,7 +325,7 @@
 
 /// An AVAsynchronousCIImageFilteringRequest instance contains the information necessary for a filter to render an output CIImage.
 #if __swift__
-API_DEPRECATED("Use AVCIImageFilteringParameters instead", macos(10.11, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use AVCIImageFilteringParameters instead", macos(10.11, 27.0), ios(9.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
 #endif
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoComposition.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoComposition.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoComposition.h	2026-04-18 19:15:33
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoComposition.h	2026-05-29 23:09:27
@@ -247,7 +247,7 @@
 /// - Parameter completionHandler: A block that is invoked when the new video composition has finished being created. If the `videoComposition` parameter is nil, the `error` parameter describes the failure that occurred.
 + (void)videoCompositionWithAsset:(AVAsset *)asset applyingCIFiltersWithHandler:(void (^ NS_SWIFT_SENDABLE)(AVAsynchronousCIImageFilteringRequest *request))applier completionHandler:(void (^ NS_SWIFT_SENDABLE)(AVVideoComposition * _Nullable videoComposition, NSError * _Nullable error))completionHandler
 #if __swift__
-API_DEPRECATED("Use init(applyingFiltersTo:applier:)", macos(13.0, API_TO_BE_DEPRECATED), ios(16.0, API_TO_BE_DEPRECATED), tvos(16.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_DEPRECATED("Use init(applyingFiltersTo:applier:)", macos(13.0, 27.0), ios(16.0, 27.0), tvos(16.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos)
 #else
 API_AVAILABLE(macos(13.0), ios(16.0), tvos(16.0), visionos(1.0)) API_UNAVAILABLE(watchos)
 #endif
@@ -812,7 +812,7 @@
 /// as when using it to back a UIView.
 + (instancetype)videoCompositionCoreAnimationToolWithPostProcessingAsVideoLayer:(CALayer *) videoLayer inLayer:(CALayer *) animationLayer
 #if __swift__
-API_DEPRECATED("Use .init(configuration: AVVideoCompositionCoreAnimationTool.Configuration) instead", macos(10.7, API_TO_BE_DEPRECATED), ios(4.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos);
+API_DEPRECATED("Use .init(configuration: AVVideoCompositionCoreAnimationTool.Configuration) instead", macos(10.7, 27.0), ios(4.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos);
 #endif
 ;
 
@@ -827,7 +827,7 @@
 /// as when using it to back a UIView.
 + (instancetype)videoCompositionCoreAnimationToolWithPostProcessingAsVideoLayers:(NSArray<CALayer *> *) videoLayers inLayer:(CALayer *) animationLayer API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), visionos(1.0)) API_UNAVAILABLE(watchos)
 #if __swift__
-API_DEPRECATED("Use .init(configuration: AVVideoCompositionCoreAnimationTool.Configuration) instead", macos(10.9, API_TO_BE_DEPRECATED), ios(7.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), visionos(1.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos);
+API_DEPRECATED("Use .init(configuration: AVVideoCompositionCoreAnimationTool.Configuration) instead", macos(10.9, 27.0), ios(7.0, 27.0), tvos(9.0, 27.0), visionos(1.0, 27.0)) API_UNAVAILABLE(watchos);
 #endif
 ;
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoSettings.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoSettings.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoSettings.h	2026-04-18 19:23:58
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVVideoSettings.h	2026-05-27 00:53:05
@@ -132,10 +132,28 @@
 
 	If you require HDR Linear colorimetry, you can use:
 
-	 AVVideoColorPrimaries_ITU_R_2020
-	 AVVideoTransferFunction_Linear
-	 AVVideoYCbCrMatrix_ITU_R_2020
+		AVVideoColorPrimaries_ITU_R_2020
+		AVVideoTransferFunction_Linear
+		AVVideoYCbCrMatrix_ITU_R_2020
 
+	To write Apple Log, use
+
+		AVVideoColorPrimaries_ITU_R_2020
+		AVVideoLogTransferFunction_AppleLog
+		AVVideoYCbCrMatrix_ITU_R_2020
+
+		Do not set AVVideoTransferFunctionKey.
+		Source pixel buffers must have matching attachments.
+
+	To write Apple Log 2, use
+
+		AVVideoLogTransferFunction_AppleLog2
+		AVVideoYCbCrMatrix_ITU_R_2020
+
+		Do not set AVVideoColorPrimariesKey or AVVideoTransferFunctionKey.
+		Source pixel buffers must have matching attachments.
+
+
 	AVFoundation will color match if the source and destination color properties differ according to the following rules:
  
 	If you want to override the tagging of color properties in the video that you will be processing, set a value for AVVideoColorPropertiesKey:
@@ -169,6 +187,9 @@
 		AVF_EXPORT NSString *const AVVideoYCbCrMatrix_ITU_R_601_4                                            API_AVAILABLE(macos(10.7), ios(10.0), tvos(10.0), visionos(1.0)) API_UNAVAILABLE(watchos);
 		AVF_EXPORT NSString *const AVVideoYCbCrMatrix_SMPTE_240M_1995                                        API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, tvos, watchos, visionos);
 		AVF_EXPORT NSString *const AVVideoYCbCrMatrix_ITU_R_2020                                             API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), visionos(1.0)) API_UNAVAILABLE(watchos);
+	AVF_EXPORT NSString *const AVVideoLogTransferFunctionKey /* NSString */                                  API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27)) API_UNAVAILABLE(watchos);
+		AVF_EXPORT NSString *const AVVideoLogTransferFunction_AppleLog                                       API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27)) API_UNAVAILABLE(watchos);
+		AVF_EXPORT NSString *const AVVideoLogTransferFunction_AppleLog2                                      API_AVAILABLE(macos(27), ios(27), tvos(27), visionos(27)) API_UNAVAILABLE(watchos);
 
 /*!
  @constant	AVVideoAllowWideColorKey

```