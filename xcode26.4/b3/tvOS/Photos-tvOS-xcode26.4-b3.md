#Photos.framework
https://github.com/dotnet/macios/pull/24981

``` diff
diff -ruN /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJob.h /Applications/Xcode_26.4.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJob.h
--- /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJob.h	2026-02-16 01:16:01
+++ /Applications/Xcode_26.4.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJob.h	2026-03-01 01:53:06
@@ -37,8 +37,33 @@
 /// The destination to send the job's resource.
 @property (strong, readonly) NSURLRequest *destination;
 
+/// The HTTP response headers received from the server upon completion of the upload.
+///
+/// This property is populated when the job reaches a terminal state (`PHAssetResourceUploadJobStateSucceeded`
+/// or `PHAssetResourceUploadJobStateFailed`). It contains the HTTP response headers returned by the
+/// destination server.
+///
+/// Header field names are normalized to lowercase for consistent lookup.
+///
+/// - Returns: A dictionary of response header fields, or `nil` if the job has not completed or no HTTP response was received.
+@property (copy, readonly, nullable) NSDictionary<NSString *, NSString *> *responseHeaderFields API_AVAILABLE(ios(26.4));
+
 /// The state of this upload job.
 @property (readonly) PHAssetResourceUploadJobState state;
+
+/// The type of this upload job.
+@property (readonly) PHAssetResourceUploadJobType type;
+
+/// The error that caused the job to fail.
+///
+/// This property is populated when the job reaches the `PHAssetResourceUploadJobStateFailed` state.
+/// It provides detailed information about why the upload failed, including network errors,
+/// server errors, or client-side errors.
+///
+/// - Note: The error provided is sanitized and may not be the actual error returned from URLResponse.
+///
+/// - Returns: An error object describing the failure, or `nil` if the job has not failed.
+@property (readonly, nullable) NSError *error API_AVAILABLE(ios(26.4));
 
 /// Returns all asset resource upload jobs applicable for a given action.
 ///
diff -ruN /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJobChangeRequest.h /Applications/Xcode_26.4.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJobChangeRequest.h
--- /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJobChangeRequest.h	2026-02-16 01:16:01
+++ /Applications/Xcode_26.4.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHAssetResourceUploadJobChangeRequest.h	2026-03-02 16:54:38
@@ -27,8 +27,46 @@
 /// - Parameter:
 ///     - destination: the destination <doc://com.apple.documentation/foundation/nsurlrequest> to which this asset resource will be sent.
 ///     - resource: the asset resource to be uploaded.
-+ (void)createJobWithDestination:(NSURLRequest *)destination resource:(PHAssetResource *)resource NS_SWIFT_NAME(createJob(destination:resource:));
++ (void)createJobWithDestination:(NSURLRequest *)destination resource:(PHAssetResource *)resource NS_SWIFT_NAME(createJob(destination:resource:)) API_DEPRECATED_WITH_REPLACEMENT("creationRequestForJobWithDestination:resource:", ios(26.1, 26.4));
 
+/// Creates an asset resource upload job and returns the change request.
+///
+/// This method creates an upload job and returns a change request that can be used to access the placeholder
+/// for the created job. Use the placeholder to obtain the local identifier before the change block completes.
+///
+/// If the number of jobs exceeds ``PHAssetResourceUploadJob/jobLimit`` the photo library ``performChanges`` request will fail with a ``PHPhotosErrorLimitExceeded`` error.
+/// To generate jobs after this limit is triggered, you must acknowledge succeeded/failed jobs, and wait for the registered/pending ones to finish uploading, which will make those jobs also succeeded/failed.
+///
+/// - Parameter:
+///     - destination: the destination <doc://com.apple.documentation/foundation/nsurlrequest> to which this asset resource will be sent.
+///     - resource: the asset resource to be uploaded.
+/// - Returns: A change request for the created job.
++ (instancetype)creationRequestForJobWithDestination:(NSURLRequest *)destination resource:(PHAssetResource *)resource NS_SWIFT_NAME(creationRequestForJob(destination:resource:)) API_AVAILABLE(ios(26.4));
+
+/// Creates a download-only job request for the specified asset resource.
+///
+/// This method registers a job that requests an asset resource be downloaded from iCloud to the device
+/// without uploading it to a remote server. The download operation is performed asynchronously by the
+/// system over time. This is useful when you need to ensure a resource is available locally for processing.
+///
+/// The job will transition through the same states as upload jobs (`PHAssetResourceUploadJobStateRegistered`,
+/// `PHAssetResourceUploadJobStatePending`, and eventually `PHAssetResourceUploadJobStateSucceeded` or
+/// `PHAssetResourceUploadJobStateFailed`), but will only perform a download operation.
+///
+/// Use `fetchJobsWithAction:options:` to check the job's state. When the job reaches
+/// `PHAssetResourceUploadJobStateSucceeded`, the download has completed successfully.
+///
+/// - Note: The system may subsequently purge the downloaded resource due to system conditions.
+///
+/// - Parameter resource: The asset resource to download.
+/// - Returns: A change request for the created job.
++ (instancetype)creationRequestForDownloadJobWithResource:(PHAssetResource *)resource NS_SWIFT_NAME(creationRequestForDownloadJob(resource:)) API_AVAILABLE(ios(26.4));
+
+/// A placeholder for the asset resource upload job created by this request.
+///
+/// The placeholder can be used to obtain the local identifier of the job that will be created when the change block completes.
+@property (nonatomic, strong, readonly, nullable) PHObjectPlaceholder *placeholderForCreatedAssetResourceUploadJob;
+
 /// Creates a request for modifying the specified upload job.
 ///
 /// - Parameter job: a job to be modified.
@@ -39,6 +77,17 @@
 
 /// Retries a job that is failed, unacknowledged, and has not been retried before. Successful retries also free up space for ``PHAssetResourceUploadJob/jobLimit``.
 - (void)retryWithDestination:(nullable NSURLRequest *)destination NS_SWIFT_NAME(retry(destination:));
+
+/// Cancels an upload job that is registered or pending.
+///
+/// Use this method to cancel an upload job that has not yet completed. This is useful when
+/// a resource is uploaded through another path (e.g., the main app) and the background
+/// upload job is no longer needed, avoiding wasteful duplicate uploads.
+///
+/// Only jobs in the `PHAssetResourceUploadJobStateRegistered` or `PHAssetResourceUploadJobStatePending`
+/// states can be cancelled. Cancelled jobs transition to the `PHAssetResourceUploadJobStateCancelled` state
+/// and are automatically acknowledged.
+- (void)cancel API_AVAILABLE(ios(26.4));
 
 @end
 
diff -ruN /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode_26.4.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2026-02-16 01:16:01
+++ /Applications/Xcode_26.4.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2026-03-01 03:53:38
@@ -199,8 +199,16 @@
     PHAssetResourceUploadJobStatePending = 2,       /// A request has been made to send the asset resource to the destination, but has not yet been fulfilled.
     PHAssetResourceUploadJobStateFailed = 3,        /// The job has failed to send over.
     PHAssetResourceUploadJobStateSucceeded = 4,     /// The job has sent over successfully.
+    PHAssetResourceUploadJobStateCancelled API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(macos, macCatalyst, tvos, visionos, watchos) = 5,  /// The job has been cancelled.
 
 } NS_SWIFT_NAME(PHAssetResourceUploadJob.State) API_AVAILABLE(ios(26.1)) API_UNAVAILABLE(macos, macCatalyst, tvos, visionos);
+
+
+/// The types of an upload job
+typedef NS_ENUM(int16_t, PHAssetResourceUploadJobType) {
+    PHAssetResourceUploadJobTypeUpload = 0,         /// An upload job type (will download the resource from iCloud if required. then upload)
+    PHAssetResourceUploadJobTypeDownloadOnly = 1,   /// A download job type (will download the resource from iCloud if required)
+} NS_SWIFT_NAME(PHAssetResourceUploadJob.Type) API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(macos, macCatalyst, tvos, visionos);
 
 /// An action to perform on an upload job.
 ///

```