#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-07-01 15:09:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-07-16 19:34:29.000000000 -0400
@@ -37,7 +37,7 @@
 #define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
 /// Indicates the platforms this API is available for version 2 of the API. Used for non-exportable items, such as typedefs.
-#define EN_API_AVAILABLE_V2			API_UNAVAILABLE(ios) API_UNAVAILABLE(macos, tvos, watchos)
+#define EN_API_AVAILABLE_V2			API_AVAILABLE( ios( 13.6 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
 /// Indicates the platforms this API is available for version 1 of the API and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )
@@ -118,7 +118,6 @@
 //===========================================================================================================================
 /*!	@brief	Confidence in calibration data.
 */
-EN_API_AVAILABLE_V2
 typedef NS_ENUM( uint8_t, ENCalibrationConfidence )
 {
 	/// No calibration data.
@@ -132,12 +131,12 @@
 	
 	/// Determined using significant calibration data for this model.
 	ENCalibrationConfidenceHigh		= 3,
-};
+	
+}	EN_API_AVAILABLE_V2;
 
 //===========================================================================================================================
 /*!	@brief	How positive diagnosis was reported.
 */
-EN_API_AVAILABLE_V2
 typedef NS_ENUM( uint32_t, ENDiagnosisReportType )
 {
 	/// Diagnosis type unknown or not available.
@@ -155,31 +154,21 @@
 	/// Person determined to be positive based on exposure to another person confirmed to be positive.
 	ENDiagnosisReportTypeRecursive					= 4,
 	
-	/// Negative test. This is mainly to negate a previously positive report that may have been in error.
+	/// Negative test. This is mainly to negate a previous self report or clinical diagnosis that may have been in error.
 	ENDiagnosisReportTypeRevoked					= 5,
-};
-
-//===========================================================================================================================
-/*!	@brief	Flags affecting exposure calculations.
-*/
-EN_API_AVAILABLE_V2
-typedef NS_OPTIONS( uint32_t, ENExposureFlags )
-{
-	ENExposureFlagsNone			= 0,			/// No flags.
-	ENExposureFlagsCache		= ( 1U << 0 ),	/// Enable detection from a cache of previously downloaded keys.
-	ENExposureFlagsScoringV2	= ( 1U << 1 ),	/// Enable version 2 scoring algorithm.
-};
+	
+}	EN_API_AVAILABLE_V2;
 
 //===========================================================================================================================
 /*!	@brief	How infectious based on days since onset of symptoms.
 */
-EN_API_AVAILABLE_V2
 typedef NS_ENUM( uint32_t, ENInfectiousness )
 {
 	ENInfectiousnessNone		= 0, /// Never returned through the API, but used for configuration.
 	ENInfectiousnessStandard	= 1,
 	ENInfectiousnessHigh		= 2,
-};
+	
+}	EN_API_AVAILABLE_V2;
 
 //===========================================================================================================================
 /*!	@brief	ENIntervalNumber (ENIN)
@@ -232,7 +221,7 @@
 	ENRiskWeightDefaultV2	= 100,
 	ENRiskWeightMin			= 0,
 	ENRiskWeightMax			= 100,
-	ENRiskWeightMaxV2		= 200,
+	ENRiskWeightMaxV2		= 250,
 };
 
 //===========================================================================================================================
@@ -261,9 +250,6 @@
 EN_API_AVAILABLE_EXPORT
 @interface ENExposureConfiguration : NSObject
 
-/// Flags to control how detection is performed.
-@property (readwrite, assign, nonatomic) ENExposureFlags flags EN_API_AVAILABLE_V2;
-
 /// Weights to apply to durations at each proximity level based on attenuation. Range is 0-200%.
 @property (readwrite, assign, nonatomic) double immediateDurationWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double nearDurationWeight EN_API_AVAILABLE_V2;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-07-01 15:08:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-07-16 19:36:01.000000000 -0400
@@ -20,7 +20,6 @@
 //===========================================================================================================================
 /*!	@brief	Activities that occurred while the app wasn't running.
 */
-EN_API_AVAILABLE_V2
 typedef NS_OPTIONS( uint32_t, ENActivityFlags )
 {
 	/// The system detected an exposure. The app should call detectExposures to get an exposure summary.
@@ -28,7 +27,8 @@
 	
 	/// Exposure Notification status changed, such as Bluetooth being turned off.
 	ENActivityFlagsStatusChanged	= ( 1U << 1 ),
-};
+	
+}	EN_API_AVAILABLE_V2;
 
 //===========================================================================================================================
 /*!	@brief	Overall status of Exposure Notification on the system.
@@ -73,6 +73,10 @@
 EN_API_AVAILABLE
 typedef void ( ^ENGetDiagnosisKeysHandler )( NSArray <ENTemporaryExposureKey *> * _Nullable keys, NSError * _Nullable error );
 
+/// Invoked after requestPreAuthorizedDiagnosisKeys if the user allows it or if 24 hours passes without an allow or deny.
+EN_API_AVAILABLE_V2
+typedef void ( ^ENDiagnosisKeysAvailableHandler )( NSArray <ENTemporaryExposureKey *> *keys );
+
 /// Invoked when detecting exposures completes. It provides a summary of exposures.
 /// If it completes successfully, summary will contain a summary of exposures and error will be nil.
 /// If it fails, summary will be nil and error indicates the reason it failed.
@@ -86,7 +90,7 @@
 typedef void ( ^ENGetExposureInfoHandler )( NSArray <ENExposureInfo *> * _Nullable exposures, NSError * _Nullable error );
 
 /// Invoked when getExposureWindows completes. It provides info about each exposure window.
-/// If it completes successfully, exposureWIndows will non-nil and error will be nil.
+/// If it completes successfully, exposureWindows will non-nil and error will be nil.
 /// If it fails, exposureWindows will be nil and error indicates the reason it failed.
 EN_API_AVAILABLE_V2
 typedef void ( ^ENGetExposureWindowsHandler )( NSArray <ENExposureWindow *> * _Nullable exposureWindows, NSError * _Nullable error );
@@ -214,6 +218,7 @@
 	getExposureInfoFromSummary:	(ENExposureDetectionSummary *)	summary
 	userExplanation:			(NSString *)					userExplanation
 	completionHandler:			(ENGetExposureInfoHandler)		completionHandler
+API_DEPRECATED( "Use getExposureWindowsFromSummary, if needed.", ios( 13.5, 13.6 ) )
 NS_SWIFT_NAME(getExposureInfo(summary:userExplanation:completionHandler:));
 
 /// Gets info about each exposure window from the summary provided when exposure detection completes.
@@ -235,8 +240,14 @@
 
 /// Authorizes a one-time, future release of diagnosis keys without a user prompt at the time of release.
 /// This allows the user to authorize ahead of time in case they are unable to approve at the time of positive diagnosis.
-- (void) preAuthorizeDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler
-EN_API_AVAILABLE_V2;
+- (void) preAuthorizeDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler;
+
+/// Requests diagnosis keys after previously using preAuthorizeDiagnosisKeys successfully.
+/// This will display a notification to the user for the user to allow or deny the request.
+/// If the user doesn't allow or deny the request within 24 hours, the keys will be returned.
+/// Keys are returned by invoking diagnosisKeysAvailable, which must be set before calling this.
+- (void) requestPreAuthorizedDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler;
+@property (readwrite, copy, nullable, nonatomic) ENDiagnosisKeysAvailableHandler diagnosisKeysAvailableHandler;
 
 /// Requests the temporary exposure keys used by this device to share with a server.
 /// Each use of this API will present the user with system UI to authorize it.

```