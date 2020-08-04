#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-07-16 19:34:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-07-30 18:55:27.000000000 -0400
@@ -37,7 +37,7 @@
 #define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
 /// Indicates the platforms this API is available for version 2 of the API. Used for non-exportable items, such as typedefs.
-#define EN_API_AVAILABLE_V2			API_AVAILABLE( ios( 13.6 ) ) API_UNAVAILABLE(macos, tvos, watchos)
+#define EN_API_AVAILABLE_V2			API_AVAILABLE( ios( 14.0 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
 /// Indicates the platforms this API is available for version 1 of the API and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )
@@ -135,6 +135,12 @@
 }	EN_API_AVAILABLE_V2;
 
 //===========================================================================================================================
+/*!	@brief	The value used when days since onset of symptoms is unspecified.
+*/
+EN_API_AVAILABLE_V2
+static const NSInteger ENDaysSinceOnsetOfSymptomsUnknown = NSIntegerMax;
+
+//===========================================================================================================================
 /*!	@brief	How positive diagnosis was reported.
 */
 typedef NS_ENUM( uint32_t, ENDiagnosisReportType )
@@ -151,7 +157,8 @@
 	/// User reported positive diagnosis without health authority involvement.
 	ENDiagnosisReportTypeSelfReported				= 3,
 	
-	/// Person determined to be positive based on exposure to another person confirmed to be positive.
+	/// Person determined to be positive based on exposure to another person confirmed to be positive. This report type
+	/// is reserved for future use and keys with this report type are not matched by iOS.
 	ENDiagnosisReportTypeRecursive					= 4,
 	
 	/// Negative test. This is mainly to negate a previous self report or clinical diagnosis that may have been in error.
@@ -250,28 +257,30 @@
 EN_API_AVAILABLE_EXPORT
 @interface ENExposureConfiguration : NSObject
 
-/// Weights to apply to durations at each proximity level based on attenuation. Range is 0-200%.
+/// Weights to apply to durations at each proximity level based on attenuation. Range is 0-250%.
 @property (readwrite, assign, nonatomic) double immediateDurationWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double nearDurationWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double mediumDurationWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double otherDurationWeight EN_API_AVAILABLE_V2;
 
-/// Maps daysSinceOnsetOfSymptoms to infectiousness.
-/// Key is a daysSinceOnsetOfSymptoms: -14 to 14. Value is an ENInfectiousness.
-/// Defaults to ENInfectiousnessStandard for days not specified.
-@property (readwrite, copy, nonatomic) NSDictionary <NSNumber *, NSNumber *> *infectiousnessForDaysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;
+/// Maps daysSinceOnsetOfSymptoms to infectiousness. Must be configured if using V2 scoring.
+/// Key is a daysSinceOnsetOfSymptoms: -14 to 14 and ENDaysSinceOnsetOfSymptomsUnknown. Value is an ENInfectiousness.
+/// Defaults to ENInfectiousnessNone for days not specified.
+/// If a value is set to ENInfectiousnessNone, diagnosis keys for it should be ignored.
+@property (readwrite, copy, nonatomic, nullable) NSDictionary <NSNumber *, NSNumber *> *infectiousnessForDaysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;
 
-/// Weights to apply for infectiousness. Range is 0-200%.
+/// Weights to apply for infectiousness. Range is 0-250%.
 @property (readwrite, assign, nonatomic) double infectiousnessStandardWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double infectiousnessHighWeight EN_API_AVAILABLE_V2;
 
-/// Weights to apply for each report type. Range is 0-200%.
+/// Weights to apply for each report type. Range is 0-250%.
 @property (readwrite, assign, nonatomic) double reportTypeConfirmedTestWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double reportTypeConfirmedClinicalDiagnosisWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double reportTypeSelfReportedWeight EN_API_AVAILABLE_V2;
 @property (readwrite, assign, nonatomic) double reportTypeRecursiveWeight EN_API_AVAILABLE_V2;
 
-/// Report type to map none/unknown to.
+/// Maps scenarios when Report Type is not present into one of the available report types.
+/// If this is set to ENDiagnosisReportTypeUnknown, the key will be ignored if it does not contain a report type.
 @property (readwrite, assign, nonatomic) ENDiagnosisReportType reportTypeNoneMap EN_API_AVAILABLE_V2;
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -381,7 +390,7 @@
 /// Date when the exposure occurred. This may have reduced precision, such as within 1 day of the actual time.
 @property (readonly, copy, nonatomic) NSDate *						date;
 
-/// Number of days since the onset of symptoms.
+/// Number of days since the onset of symptoms. Defaults to ENDaysSinceOnsetOfSymptomsUnknown.
 @property (readonly, assign, nonatomic) NSInteger					daysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;
 
 /// How positive diagnosis was reported.
@@ -472,12 +481,6 @@
 EN_API_AVAILABLE_EXPORT
 @interface ENTemporaryExposureKey : NSObject
 
-/// Number of days since the onset of symptoms.
-@property (readwrite, assign, nonatomic) NSInteger				daysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;
-
-/// How positive diagnosis was reported.
-@property (readwrite, assign, nonatomic) ENDiagnosisReportType	diagnosisReportType EN_API_AVAILABLE_V2;
-
 /// Key material used to generate Rolling Proximity Identifiers.
 @property (readwrite, copy, nonatomic) NSData *					keyData;
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-07-16 19:36:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-07-30 18:53:56.000000000 -0400
@@ -197,14 +197,17 @@
 */
 
 /// Detects exposures using the specified configuration to control the scoring algorithm.
-/// This uses the diagnosis keys downloaded by the system.
+/// This uses the diagnosis keys already known to the system.
+/// Only available to apps with ENAPIVersion 2 or higher.
 - (NSProgress *)
 	detectExposuresWithConfiguration:	(ENExposureConfiguration *) configuration
 	completionHandler:					(ENDetectExposuresHandler)	completionHandler
+EN_API_AVAILABLE_V2
 NS_SWIFT_NAME(detectExposures(configuration:completionHandler:));
 
 /// Detects exposures using the specified configuration to control the scoring algorithm and URLs to specify the 
 /// files containing diagnosis keys the app has downloaded. The diagnosis key files must be signed appropriately.
+/// When the app's ENAPIVersion is 2 or higher, keys already known to the system are included in the analysis.
 - (NSProgress *)
 	detectExposuresWithConfiguration:	(ENExposureConfiguration *) configuration
 	diagnosisKeyURLs:					(NSArray <NSURL *> *)		diagnosisKeyURLs
@@ -238,15 +241,6 @@
 	agreed to share this information.
 */
 
-/// Authorizes a one-time, future release of diagnosis keys without a user prompt at the time of release.
-/// This allows the user to authorize ahead of time in case they are unable to approve at the time of positive diagnosis.
-- (void) preAuthorizeDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler;
-
-/// Requests diagnosis keys after previously using preAuthorizeDiagnosisKeys successfully.
-/// This will display a notification to the user for the user to allow or deny the request.
-/// If the user doesn't allow or deny the request within 24 hours, the keys will be returned.
-/// Keys are returned by invoking diagnosisKeysAvailable, which must be set before calling this.
-- (void) requestPreAuthorizedDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler;
 @property (readwrite, copy, nullable, nonatomic) ENDiagnosisKeysAvailableHandler diagnosisKeysAvailableHandler;
 
 /// Requests the temporary exposure keys used by this device to share with a server.

```