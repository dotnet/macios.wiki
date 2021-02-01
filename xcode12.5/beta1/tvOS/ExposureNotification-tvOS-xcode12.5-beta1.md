#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-11-30 01:06:40.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2021-01-28 15:09:48.000000000 -0500
@@ -39,6 +39,9 @@
 /// Indicates the platforms this API is available for version 2 of the API. Used for non-exportable items, such as typedefs.
 #define EN_API_AVAILABLE_V2			API_AVAILABLE( ios( 12.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
+/// Indicates the platforms this API is available for version 3 of the API. Used for non-exportable items, such as typedefs.
+#define EN_API_AVAILABLE_V3			API_AVAILABLE( ios( 14.4 ) ) API_UNAVAILABLE(macos, tvos, watchos)
+
 /// Indicates the platforms this API is available for version 1 of the API and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-11-30 01:05:02.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2021-01-28 15:33:50.000000000 -0500
@@ -50,6 +50,29 @@
 }	EN_API_AVAILABLE;
 
 //===========================================================================================================================
+/*!	@brief	Activities that occurred while the app might not be running.
+*/
+typedef NS_OPTIONS( uint32_t, ENActivityFlags )
+{
+	/// Reserved field
+	ENActivityFlagsReserved1							     = ( 1U << 0 ),
+	
+	/// Reserved field
+	ENActivityFlagsReserved2							     = ( 1U << 1 ),
+	
+	/// The app launched in the background to perform periodic operations on iOS 12.5.
+	ENActivityFlagsPeriodicRun      						 = ( 1U << 2 ),
+	
+	/// The app launched in the foreground to display information about the pre-authorized key release
+	ENActivityFlagsPreAuthorizedKeyReleaseNotificationTapped = ( 1U << 3 )
+	
+}	EN_API_AVAILABLE_V2;
+
+//===========================================================================================================================
+
+/// Invoked after the app is launched to report activities that occurred while the app might not be running.
+EN_API_AVAILABLE_V2
+typedef void ( ^ENActivityHandler )( ENActivityFlags activityFlags );
 
 /// Invoked when getDiagnosisKeysWithCompletionHandler completes.
 /// If it completes successfully, keys will contain the Diagnosis Keys for this device and error will be nil.
@@ -63,6 +86,10 @@
 EN_API_AVAILABLE
 typedef void ( ^ENDetectExposuresHandler )( ENExposureDetectionSummary * _Nullable summary, NSError * _Nullable error );
 
+// Invoked after requestPreAuthorizedDiagnosisKeys if the user pre-authorized
+EN_API_AVAILABLE_V3
+typedef void ( ^ENDiagnosisKeysAvailableHandler )( NSArray <ENTemporaryExposureKey *> *keys );
+
 /// Invoked when getting exposures completes. It provides info about each exposure.
 /// If it completes successfully, exposures will contain info about each exposure and error will be nil.
 /// If it fails, exposures will be nil and error indicates the reason it failed.
@@ -107,6 +134,10 @@
 	You don't need to use weak references within your handlers to avoid retain cycles when using this class.
 */
 
+/// Invoked when the app is launched for an activity while it might not be running.
+/// When the app is launched, it should create an ENManager instance, set this handler, and then activate the manager.
+@property (readwrite, copy, nullable, nonatomic) ENActivityHandler activityHandler EN_API_AVAILABLE_V2;
+
 /// Dispatch queue to invoke handlers on. Defaults to the main queue.
 #if defined( OS_OBJECT_USE_OBJC ) && OS_OBJECT_USE_OBJC
 @property (readwrite, strong, nonatomic) dispatch_queue_t dispatchQueue;
@@ -227,6 +258,22 @@
 /// It's only intended to allow developers to test without needing to wait 24 hours for a key to be released.
 - (void) getTestDiagnosisKeysWithCompletionHandler:(ENGetDiagnosisKeysHandler) completionHandler;
 
+/// Invoked after requestPreAuthorizedDiagnosisKeys if user authorization is still valid.
+@property (readwrite, copy, nullable, nonatomic) ENDiagnosisKeysAvailableHandler diagnosisKeysAvailableHandler
+EN_API_AVAILABLE_V3;
+
+/// Authorizes a one-time, future release of diagnosis keys without a user prompt at the time of release.
+/// This allows the user to authorize ahead of time in case they are unable to approve at the time of positive diagnosis.
+/// WARNING: Application should be in foreground to request the authorization
+- (void) preAuthorizeDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler
+EN_API_AVAILABLE_V3;
+
+/// Requests diagnosis keys after previously using preAuthorizeDiagnosisKeys successfully.
+/// This will display a notification to the user for the user to know the keys will be returned.
+/// Keys are returned by invoking diagnosisKeysAvailable, which must be set before calling this.
+- (void) requestPreAuthorizedDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler
+EN_API_AVAILABLE_V3;
+
 @end
 
 NS_ASSUME_NONNULL_END

```