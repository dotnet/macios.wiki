#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-06-18 10:47:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-07-01 15:09:52.000000000 -0400
@@ -17,6 +17,9 @@
 extern "C" {
 #endif
 
+@class ENExposureSummaryItem;
+@class ENScanInstance;
+
 //===========================================================================================================================
 // MARK: -
 // MARK: == Configuration ==
@@ -30,12 +33,18 @@
 	#endif
 #endif
 
-/// Indicates the platforms this API is available. Used for non-exportable items, such as typedefs.
+/// Indicates the platforms this API is available for version 1 of the API. Used for non-exportable items, such as typedefs.
 #define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
-/// Indicates the platforms this API is available and exports the symbol via the framework.
+/// Indicates the platforms this API is available for version 2 of the API. Used for non-exportable items, such as typedefs.
+#define EN_API_AVAILABLE_V2			API_UNAVAILABLE(ios) API_UNAVAILABLE(macos, tvos, watchos)
+
+/// Indicates the platforms this API is available for version 1 of the API and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )
 
+/// Indicates the platforms this API is available for version 2 of the API and exports the symbol via the framework.
+#define EN_API_AVAILABLE_EXPORT_V2	EN_API_AVAILABLE_V2 __attribute__( ( visibility( "default" ) ) )
+
 //===========================================================================================================================
 // MARK: -
 // MARK: == Errors ==
@@ -62,6 +71,7 @@
 	ENErrorCodeRateLimited			= 13, /// API called too frequently. See API for acceptable frequency.
 	ENErrorCodeRestricted			= 14, /// Exposure Notification is disabled due to system policies.
 	ENErrorCodeBadFormat			= 15, /// File or data format problem.
+	ENErrorCodeDataInaccessible		= 16, /// The device must be unlocked before data is accessible.
 };
 
 /// Type for returning NSError's from functions. Avoids long and repetitious method signatures.
@@ -106,6 +116,72 @@
 };
 
 //===========================================================================================================================
+/*!	@brief	Confidence in calibration data.
+*/
+EN_API_AVAILABLE_V2
+typedef NS_ENUM( uint8_t, ENCalibrationConfidence )
+{
+	/// No calibration data.
+	ENCalibrationConfidenceLowest	= 0,
+	
+	/// Using average calibration over phones of this manufacturer or Android beacons from EN API version < 1.5.
+	ENCalibrationConfidenceLow		= 1,
+	
+	/// Using single-antenna orientation for a similar phone model or iPhone beacons from EN API version < 1.5.
+	ENCalibrationConfidenceMedium	= 2,
+	
+	/// Determined using significant calibration data for this model.
+	ENCalibrationConfidenceHigh		= 3,
+};
+
+//===========================================================================================================================
+/*!	@brief	How positive diagnosis was reported.
+*/
+EN_API_AVAILABLE_V2
+typedef NS_ENUM( uint32_t, ENDiagnosisReportType )
+{
+	/// Diagnosis type unknown or not available.
+	ENDiagnosisReportTypeUnknown					= 0,
+	
+	/// Confirmed test.
+	ENDiagnosisReportTypeConfirmedTest				= 1,
+	
+	/// Confirmed clinical diagnosis.
+	ENDiagnosisReportTypeConfirmedClinicalDiagnosis	= 2,
+	
+	/// User reported positive diagnosis without health authority involvement.
+	ENDiagnosisReportTypeSelfReported				= 3,
+	
+	/// Person determined to be positive based on exposure to another person confirmed to be positive.
+	ENDiagnosisReportTypeRecursive					= 4,
+	
+	/// Negative test. This is mainly to negate a previously positive report that may have been in error.
+	ENDiagnosisReportTypeRevoked					= 5,
+};
+
+//===========================================================================================================================
+/*!	@brief	Flags affecting exposure calculations.
+*/
+EN_API_AVAILABLE_V2
+typedef NS_OPTIONS( uint32_t, ENExposureFlags )
+{
+	ENExposureFlagsNone			= 0,			/// No flags.
+	ENExposureFlagsCache		= ( 1U << 0 ),	/// Enable detection from a cache of previously downloaded keys.
+	ENExposureFlagsScoringV2	= ( 1U << 1 ),	/// Enable version 2 scoring algorithm.
+};
+
+//===========================================================================================================================
+/*!	@brief	How infectious based on days since onset of symptoms.
+*/
+EN_API_AVAILABLE_V2
+typedef NS_ENUM( uint32_t, ENInfectiousness )
+{
+	ENInfectiousnessNone		= 0, /// Never returned through the API, but used for configuration.
+	ENInfectiousnessStandard	= 1,
+	ENInfectiousnessHigh		= 2,
+};
+
+//===========================================================================================================================
 /*!	@brief	ENIntervalNumber (ENIN)
 	
 	A number for each 10 minute window that is shared between all devices participating in the protocol.
@@ -152,9 +228,11 @@
 */
 enum
 {
-	ENRiskWeightDefault	= 1,
-	ENRiskWeightMin		= 0,
-	ENRiskWeightMax		= 100,
+	ENRiskWeightDefault		= 1,
+	ENRiskWeightDefaultV2	= 100,
+	ENRiskWeightMin			= 0,
+	ENRiskWeightMax			= 100,
+	ENRiskWeightMaxV2		= 200,
 };
 
 //===========================================================================================================================
@@ -170,118 +248,130 @@
 //===========================================================================================================================
 /*!	@brief	Configuration parameters for exposure detection.
 
-	Risk Parameters
-	
-	The four parameters used to calculate the Total Risk Score:
-	
-	-	Transmission - purely app defined, flexibility to tag a specific positive key. Could be tagged based on symptoms, 
-		level of diagnosis verification or other determination from the app/health authority.
-	-	Duration (measured by API) - Cumulative duration of the exposure Days (measured by API).
-	-	Days since the exposure incident.
-	-	Attenuation (measured by API) - Minimum bluetooth signal strength attenuation (Tx Power - RSSI).
-	
-	Risk Level Value:
-	The value, ranging from 0 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameter.  
-	
-	Risk Level:
-	The eight “buckets” assigned to each Risk Level Parameter.
-	
-	Risk Score:
-	The resulting score from the risk calculation (an integer).  The maximum score per person over a 24 hour period.
-	
-	These parameters are used to calculate a risk for each exposure incident using the following forumula:
-	
-	TotalRiskScore = 
-		( attenuationLevelValue * attenuationWeight ) *
-		( daysSinceLastExposureLevelValue * daysSinceLastExposureWeight ) *
-		( durationLevelValue * durationWeight ) *
-		( transmissionRiskLevelValue * transmissionRiskWeight )
+	Configuration parameters are used to calculate an exposure duration for each exposure using the following formula.
 	
-	Level values are in the range 0-8.
-	Weights must be in the range 0-100.
+	exposureDuration = 
+		( ( immediateDuration * immediateDurationWeight ) + 
+		  ( nearDuration      * nearDurationWeight ) + 
+		  ( mediumDuration    * mediumDurationWeight ) + 
+		  ( otherDuration     * otherDurationWeight ) )
+		* infectiousnessWeight )
+		* reportTypeWeight )
 */
 EN_API_AVAILABLE_EXPORT
 @interface ENExposureConfiguration : NSObject
 
-/// Metadata associated with the configuration.
-@property (readwrite, copy, nullable, nonatomic) NSDictionary *		metadata;
+/// Flags to control how detection is performed.
+@property (readwrite, assign, nonatomic) ENExposureFlags flags EN_API_AVAILABLE_V2;
 
-/// Minimum risk score. Excludes exposure incidents with scores lower than this. Capped to ENRiskScore range.
-@property (readwrite, assign, nonatomic) ENRiskScore				minimumRiskScore;
+/// Weights to apply to durations at each proximity level based on attenuation. Range is 0-200%.
+@property (readwrite, assign, nonatomic) double immediateDurationWeight EN_API_AVAILABLE_V2;
+@property (readwrite, assign, nonatomic) double nearDurationWeight EN_API_AVAILABLE_V2;
+@property (readwrite, assign, nonatomic) double mediumDurationWeight EN_API_AVAILABLE_V2;
+@property (readwrite, assign, nonatomic) double otherDurationWeight EN_API_AVAILABLE_V2;
+
+/// Maps daysSinceOnsetOfSymptoms to infectiousness.
+/// Key is a daysSinceOnsetOfSymptoms: -14 to 14. Value is an ENInfectiousness.
+/// Defaults to ENInfectiousnessStandard for days not specified.
+@property (readwrite, copy, nonatomic) NSDictionary <NSNumber *, NSNumber *> *infectiousnessForDaysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;
+
+/// Weights to apply for infectiousness. Range is 0-200%.
+@property (readwrite, assign, nonatomic) double infectiousnessStandardWeight EN_API_AVAILABLE_V2;
+@property (readwrite, assign, nonatomic) double infectiousnessHighWeight EN_API_AVAILABLE_V2;
+
+/// Weights to apply for each report type. Range is 0-200%.
+@property (readwrite, assign, nonatomic) double reportTypeConfirmedTestWeight EN_API_AVAILABLE_V2;
+@property (readwrite, assign, nonatomic) double reportTypeConfirmedClinicalDiagnosisWeight EN_API_AVAILABLE_V2;
+@property (readwrite, assign, nonatomic) double reportTypeSelfReportedWeight EN_API_AVAILABLE_V2;
+@property (readwrite, assign, nonatomic) double reportTypeRecursiveWeight EN_API_AVAILABLE_V2;
+
+/// Report type to map none/unknown to.
+@property (readwrite, assign, nonatomic) ENDiagnosisReportType reportTypeNoneMap EN_API_AVAILABLE_V2;
+
+//---------------------------------------------------------------------------------------------------------------------------
+
+/// Thresholds for calculating attenuationDurations. Defaults to [50, 70, 90].
+///
+/// Index		|0	|1	|2		
+/// Variable	|X	|Y	|Z
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurationThresholds;
+
+/// Exclude exposures with daysSinceLastExposure > this value. Defaults to 0 (don't filter).
+@property (readwrite, assign, nonatomic) NSInteger					daysSinceLastExposureThreshold EN_API_AVAILABLE_V2;
 
 /// Minimum risk score. Excludes exposure incidents with scores lower than this. Full range and not capped to ENRiskScore.
 @property (readwrite, assign, nonatomic) double						minimumRiskScoreFullRange;
 
-/// Thresholds for calculating attenuationDurations. Array index 0 is X. Array index 1 is Y. Defaults to [50, 70].
-@property (readonly, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurationThresholds;
-
 //---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Level values for attenuation buckets. Must contain a value for each bucket as defined below:
-	
-	attenuationScores[0] when Attenuation > 73.
-	attenuationScores[1] when 73 >= Attenuation > 63.
-	attenuationScores[2] when 63 >= Attenuation > 51.
-	attenuationScores[3] when 51 >= Attenuation > 33.
-	attenuationScores[4] when 33 >= Attenuation > 27.
-	attenuationScores[5] when 27 >= Attenuation > 15.
-	attenuationScores[6] when 15 >= Attenuation > 10.
-	attenuationScores[7] when 10 >= Attenuation.
-*/
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationLevelValues;
+// Soon to be deprecated parameters. Use the parameters above instead.
 
-/// Weight to apply to the attenuation level value. Must be in the range 0-100.
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationLevelValues;
 @property (readwrite, assign, nonatomic) double						attenuationWeight;
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		daysSinceLastExposureLevelValues;
+@property (readwrite, assign, nonatomic) double						daysSinceLastExposureWeight;
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		durationLevelValues;
+@property (readwrite, assign, nonatomic) double						durationWeight;
+@property (readwrite, copy, nullable, nonatomic) NSDictionary *		metadata;
+@property (readwrite, assign, nonatomic) ENRiskScore				minimumRiskScore;
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		transmissionRiskLevelValues;
+@property (readwrite, assign, nonatomic) double						transmissionRiskWeight;
 
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Level values for days since last exposure buckets. Must contain a value for each bucket as defined below:
+@end
 
-	daysSinceLastExposureScores[0] when Days >= 14.
-	daysSinceLastExposureScores[1] else Days >= 12
-	daysSinceLastExposureScores[2] else Days >= 10
-	daysSinceLastExposureScores[3] else Days >= 8
-	daysSinceLastExposureScores[4] else Days >= 6
-	daysSinceLastExposureScores[5] else Days >= 4
-	daysSinceLastExposureScores[6] else Days >= 2
-	daysSinceLastExposureScores[7] else Days >= 0
+//===========================================================================================================================
+/*!	@brief	Summary of exposure info for a single day.
 */
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		daysSinceLastExposureLevelValues;
+EN_API_AVAILABLE_EXPORT_V2
+@interface ENExposureDaySummary : NSObject
 
-/// Weight to apply to the days since last exposure level value. Must be in the range 0-100.
-@property (readwrite, assign, nonatomic) double						daysSinceLastExposureWeight;
+/// Day the exposure occurred.
+@property (readonly, copy, nonatomic) NSDate *date;
 
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Level values for duration buckets. Must contain a value for each bucket as defined below:
+/// Summary of all exposures on this day of a specific diagnosis report type.
+@property (readonly, strong, nullable, nonatomic) ENExposureSummaryItem *confirmedTestSummary;
+@property (readonly, strong, nullable, nonatomic) ENExposureSummaryItem *confirmedClinicalDiagnosisSummary;
+@property (readonly, strong, nullable, nonatomic) ENExposureSummaryItem *recursiveSummary;
+@property (readonly, strong, nullable, nonatomic) ENExposureSummaryItem *selfReportedSummary;
+
+/// Summary of all exposures on this day.
+@property (readonly, strong, nonatomic) ENExposureSummaryItem *daySummary;
+
+@end
 
-	durationScores[0] when Duration == 0
-	durationScores[1] else Duration <= 5
-	durationScores[2] else Duration <= 10
-	durationScores[3] else Duration <= 15
-	durationScores[4] else Duration <= 20
-	durationScores[5] else Duration <= 25
-	durationScores[6] else Duration <= 30
-	durationScores[7] else Duration  > 30
+//===========================================================================================================================
+/*!	@brief	Summary of exposure detection.
 */
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		durationLevelValues;
+EN_API_AVAILABLE_EXPORT
+@interface ENExposureDetectionSummary : NSObject
 
-/// Weight to apply to the duration level value. Must be in the range 0-100.
-@property (readwrite, assign, nonatomic) double						durationWeight;
+/// Array of durations in seconds at certain radio signal attenuations.
+/// Array index 0: Sum of durations for all exposures when attenuation <= X
+/// Array index 1: Sum of durations for all exposures when attenuation <= Y
+/// Array index 2: Sum of durations for all exposures when attenuation <= Z
+/// Array index 3: Sum of durations for all exposures when attenuation >  Z
+/// X, Y, Z come from the attenuationDurationThresholds on the configuration object.
+@property (readonly, copy, nonatomic) NSArray <NSNumber *> *					attenuationDurations;
 
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Level values for transmission risk buckets. Must contain a value for each bucket as defined below:
+/// Number of days since the most recent exposure. 0 = today, 1 = yesterday, etc. Only valid if matchedKeyCount > 0.
+@property (readonly, assign, nonatomic) NSInteger								daysSinceLastExposure;
 
-	transmissionRiskScores[0] for risk level 0.
-	transmissionRiskScores[1] for risk level 1.
-	transmissionRiskScores[2] for risk level 2.
-	transmissionRiskScores[3] for risk level 3.
-	transmissionRiskScores[4] for risk level 4.
-	transmissionRiskScores[5] for risk level 5.
-	transmissionRiskScores[6] for risk level 6.
-	transmissionRiskScores[7] for risk level 7.
-*/
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		transmissionRiskLevelValues;
+/// Number of diagnosis keys that matched.
+@property (readonly, assign, nonatomic) uint64_t								matchedKeyCount;
 
-/// Weight to apply to the transmission risk level value. Must be in the range 0-100.
-@property (readwrite, assign, nonatomic) double						transmissionRiskWeight;
+/// Highest risk score of all exposure incidents.
+@property (readonly, assign, nonatomic) ENRiskScore								maximumRiskScore;
+
+/// Highest risk score of all exposure incidents.
+@property (readonly, assign, nonatomic) double									maximumRiskScoreFullRange;
+
+/// Metadata associated with the summary.
+@property (readonly, copy, nullable, nonatomic) NSDictionary *					metadata;
+
+/// Sum of risk scores for all exposures. Summed using the full range risk scores before capping to ENRiskScore.
+@property (readonly, assign, nonatomic) double									riskScoreSumFullRange;
+
+/// Summary of each day containing an exposure.
+@property (readonly, copy, nonatomic) NSArray <ENExposureDaySummary *> *		daySummaries EN_API_AVAILABLE_V2;
 
 @end
 
@@ -292,10 +382,11 @@
 @interface ENExposureInfo : NSObject
 
 /// Array of durations in seconds at certain radio signal attenuations.
-/// Array index 0: Sum of durations for this exposure when attenuation was A <= X.
-/// Array index 1: Sum of durations for this exposure when attenuation was X > A <= Y.
-/// Array index 2: Sum of durations for this exposure when attenuation was A > Y.
-/// X and Y come from the attenuationDurationThresholds on the configuration object.
+/// Array index 0: Sum of durations for this exposure when attenuation <= X
+/// Array index 1: Sum of durations for this exposure when attenuation <= Y
+/// Array index 2: Sum of durations for this exposure when attenuation <= Z
+/// Array index 3: Sum of durations for this exposure when attenuation >  Z
+/// X, Y, Z come from the attenuationDurationThresholds on the configuration object.
 @property (readonly, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
 
 /// Duration-weighted average of the attenuations associated with this exposure.
@@ -304,6 +395,12 @@
 /// Date when the exposure occurred. This may have reduced precision, such as within 1 day of the actual time.
 @property (readonly, copy, nonatomic) NSDate *						date;
 
+/// Number of days since the onset of symptoms.
+@property (readonly, assign, nonatomic) NSInteger					daysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;
+
+/// How positive diagnosis was reported.
+@property (readonly, assign, nonatomic) ENDiagnosisReportType		diagnosisReportType EN_API_AVAILABLE_V2;
+
 /// Length of exposure in 5 minute increments with a 30 minute maximum.
 @property (readonly, assign, nonatomic) NSTimeInterval				duration;
 
@@ -322,35 +419,64 @@
 @end
 
 //===========================================================================================================================
-/*!	@brief	Summary of exposure detection.
+/*!	@brief	Summary for a specific time period or report type.
 */
-EN_API_AVAILABLE_EXPORT
-@interface ENExposureDetectionSummary : NSObject
+EN_API_AVAILABLE_EXPORT_V2
+@interface ENExposureSummaryItem : NSObject
 
-/// Array of durations in seconds at certain radio signal attenuations.
-/// Array index 0: Sum of durations for all exposures when attenuation was A <= X.
-/// Array index 1: Sum of durations for all exposures when attenuation was X > A <= Y.
-/// Array index 2: Sum of durations for all exposures when attenuation was A > Y.
-/// These durations are aggregated across all exposures and capped at 30 minutes.
-@property (readonly, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
+/// Highest score of all exposures for this item.
+@property (readonly, assign, nonatomic) double maximumScore;
 
-/// Number of days since the most recent exposure. 0 = today, 1 = yesterday, etc. Only valid if matchedKeyCount > 0.
-@property (readonly, assign, nonatomic) NSInteger					daysSinceLastExposure;
+/// Sum of scores for all exposure for this item.
+@property (readonly, assign, nonatomic) double scoreSum;
+
+/// Sum of exposure durations weighted by their attenuation.
+/// weightedDurationSum = 
+///		( immediateDuration * immediateDurationWeight ) +
+///		( nearDuration      * nearDurationWeight ) +
+///		( mediumDuration    * mediumDurationWeight ) +
+///		( otherDuration     * otherDurationWeight ).
+@property (readonly, assign, nonatomic) NSTimeInterval weightedDurationSum;
 
-/// Number of diagnosis keys that matched.
-@property (readonly, assign, nonatomic) uint64_t					matchedKeyCount;
+@end
 
-/// Highest risk score of all exposure incidents.
-@property (readonly, assign, nonatomic) ENRiskScore					maximumRiskScore;
+//===========================================================================================================================
+/*!	@brief	A duration of up to 30 minutes during which beacons from a TEK were observed.
+*/
+EN_API_AVAILABLE_EXPORT_V2
+@interface ENExposureWindow : NSObject
 
-/// Highest risk score of all exposure incidents.
-@property (readonly, assign, nonatomic) double						maximumRiskScoreFullRange;
+/// Transmitting device's calibration confidence.
+@property (readonly, assign, nonatomic) ENCalibrationConfidence			calibrationConfidence;
 
-/// Metadata associated with the summary.
-@property (readonly, copy, nullable, nonatomic) NSDictionary *		metadata;
+/// Day the exposure occurred.
+@property (readonly, copy, nonatomic) NSDate *							date;
 
-/// Sum of risk scores for all exposures. Summed using the full range risk scores before capping to ENRiskScore.
-@property (readonly, assign, nonatomic) double						riskScoreSumFullRange;
+/// How positive diagnosis was reported for this the TEK observed for this window.
+@property (readonly, assign, nonatomic) ENDiagnosisReportType			diagnosisReportType;
+
+/// How infectious based on days since onset of symptoms.
+@property (readonly, assign, nonatomic) ENInfectiousness				infectiousness;
+
+/// Each scan instance corresponds to a scan (of a few seconds) when a beacon with a TEK causing this exposure was observed.
+@property (readonly, copy, nonatomic) NSArray <ENScanInstance *> *		scanInstances;
+
+@end
+
+//===========================================================================================================================
+/*!	@brief	Aggregation of attenuations of all of this TEK's beacons received during a scan.
+*/
+EN_API_AVAILABLE_EXPORT_V2
+@interface ENScanInstance : NSObject
+
+/// Minimum attenuation of all of this TEK's beacons received during the scan.
+@property (readonly, assign, nonatomic) ENAttenuation		minimumAttenuation;
+
+/// Aggregation of the attenuations of all of this TEK's beacons received during the scan.
+@property (readonly, assign, nonatomic) ENAttenuation		typicalAttenuation;
+
+/// Seconds elapsed since the the previous scan.
+@property (readonly, assign, nonatomic) NSInteger			secondsSinceLastScan;
 
 @end
 
@@ -360,6 +486,12 @@
 EN_API_AVAILABLE_EXPORT
 @interface ENTemporaryExposureKey : NSObject
 
+/// Number of days since the onset of symptoms.
+@property (readwrite, assign, nonatomic) NSInteger				daysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;
+
+/// How positive diagnosis was reported.
+@property (readwrite, assign, nonatomic) ENDiagnosisReportType	diagnosisReportType EN_API_AVAILABLE_V2;
+
 /// Key material used to generate Rolling Proximity Identifiers.
 @property (readwrite, copy, nonatomic) NSData *					keyData;
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-06-18 10:48:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-07-01 15:08:41.000000000 -0400
@@ -17,23 +17,18 @@
 @class ENExposureDetectionSummary;
 @class ENExposureInfo;
 
-/// Invoked when getDiagnosisKeysWithCompletionHandler completes.
-/// If it completes successfully, keys will contain the Diagnosis Keys for this device and error will be nil.
-/// If it fails, keys will be nil and error indicates the reason it failed.
-EN_API_AVAILABLE
-typedef void ( ^ENGetDiagnosisKeysHandler )( NSArray <ENTemporaryExposureKey *> * _Nullable keys, NSError * _Nullable error );
-
-/// Invoked when detecting exposures completes. It provides a summary of exposures.
-/// If it completes successfully, summary will contain a summary of exposures and error will be nil.
-/// If it fails, summary will be nil and error indicates the reason it failed.
-EN_API_AVAILABLE
-typedef void ( ^ENDetectExposuresHandler )( ENExposureDetectionSummary * _Nullable summary, NSError * _Nullable error );
-
-/// Invoked when getting exposures completes. It provides info about each exposure.
-/// If it completes successfully, exposures will contain info about each exposure and error will be nil.
-/// If it fails, exposures will be nil and error indicates the reason it failed.
-EN_API_AVAILABLE
-typedef void ( ^ENGetExposureInfoHandler )( NSArray <ENExposureInfo *> * _Nullable exposures, NSError * _Nullable error );
+//===========================================================================================================================
+/*!	@brief	Activities that occurred while the app wasn't running.
+*/
+EN_API_AVAILABLE_V2
+typedef NS_OPTIONS( uint32_t, ENActivityFlags )
+{
+	/// The system detected an exposure. The app should call detectExposures to get an exposure summary.
+	ENActivityFlagsExposureDetected	= ( 1U << 0 ),
+	
+	/// Exposure Notification status changed, such as Bluetooth being turned off.
+	ENActivityFlagsStatusChanged	= ( 1U << 1 ),
+};
 
 //===========================================================================================================================
 /*!	@brief	Overall status of Exposure Notification on the system.
@@ -58,9 +53,49 @@
 	/// Exposure Notification is not active due to system restrictions, such as parental controls.
 	/// When in this state, the app cannot enable Exposure Notification.
 	ENStatusRestricted		= 4,
+	
+	/// The user paused Exposure Notification to temporarily disable Bluetooth advertising and scanning.
+	ENStatusPaused			= 5,
+
+	/// Exposure Notification is not available due to insufficient authorization.
+	ENStatusUnauthorized	= 6,
 };
 
 //===========================================================================================================================
+
+/// Invoked after the app is launched to report activities that occurred while the app wasn't running.
+EN_API_AVAILABLE_V2
+typedef void ( ^ENActivityHandler )( ENActivityFlags activityFlags );
+
+/// Invoked when getDiagnosisKeysWithCompletionHandler completes.
+/// If it completes successfully, keys will contain the Diagnosis Keys for this device and error will be nil.
+/// If it fails, keys will be nil and error indicates the reason it failed.
+EN_API_AVAILABLE
+typedef void ( ^ENGetDiagnosisKeysHandler )( NSArray <ENTemporaryExposureKey *> * _Nullable keys, NSError * _Nullable error );
+
+/// Invoked when detecting exposures completes. It provides a summary of exposures.
+/// If it completes successfully, summary will contain a summary of exposures and error will be nil.
+/// If it fails, summary will be nil and error indicates the reason it failed.
+EN_API_AVAILABLE
+typedef void ( ^ENDetectExposuresHandler )( ENExposureDetectionSummary * _Nullable summary, NSError * _Nullable error );
+
+/// Invoked when getting exposures completes. It provides info about each exposure.
+/// If it completes successfully, exposures will contain info about each exposure and error will be nil.
+/// If it fails, exposures will be nil and error indicates the reason it failed.
+EN_API_AVAILABLE
+typedef void ( ^ENGetExposureInfoHandler )( NSArray <ENExposureInfo *> * _Nullable exposures, NSError * _Nullable error );
+
+/// Invoked when getExposureWindows completes. It provides info about each exposure window.
+/// If it completes successfully, exposureWIndows will non-nil and error will be nil.
+/// If it fails, exposureWindows will be nil and error indicates the reason it failed.
+EN_API_AVAILABLE_V2
+typedef void ( ^ENGetExposureWindowsHandler )( NSArray <ENExposureWindow *> * _Nullable exposureWindows, NSError * _Nullable error );
+
+/// Invoked when getUserTraveled completes.
+EN_API_AVAILABLE_V2
+typedef void ( ^ENGetUserTraveledHandler )( BOOL traveled, NSError * _Nullable error );
+
+//===========================================================================================================================
 /*!	@brief	Manages Exposure Notification functionality.
 */
 EN_API_AVAILABLE_EXPORT
@@ -93,6 +128,10 @@
 @property (readwrite, strong, nonatomic) dispatch_queue_t dispatchQueue;
 #endif
 
+/// Invoked when the app is launched for an activity while it wasn't running.
+/// When the app is launched, it should create an ENManager instance, set this handler, and then activate the manager.
+@property (readwrite, copy, nullable, nonatomic) ENActivityHandler activityHandler EN_API_AVAILABLE_V2;
+
 /// Overall status of Exposure Notification. KVO may be used to monitor for changes.
 @property (readonly, assign, nonatomic) ENStatus exposureNotificationStatus;
 
@@ -106,6 +145,10 @@
 /// To start using ENManager again, a new instance of the class must be created and activated.
 - (void) invalidate;
 
+/// Reports if the user traveled within an exposure period (e.g. 14 days).
+- (void) getUserTraveledWithCompletionHandler:(ENGetUserTraveledHandler) completionHandler
+EN_API_AVAILABLE_V2;
+
 // MARK: == Authorization ==
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -149,6 +192,13 @@
 	This allows an app to supply positive diagnosis keys from a server and a configuration to detect exposure.
 */
 
+/// Detects exposures using the specified configuration to control the scoring algorithm.
+/// This uses the diagnosis keys downloaded by the system.
+- (NSProgress *)
+	detectExposuresWithConfiguration:	(ENExposureConfiguration *) configuration
+	completionHandler:					(ENDetectExposuresHandler)	completionHandler
+NS_SWIFT_NAME(detectExposures(configuration:completionHandler:));
+
 /// Detects exposures using the specified configuration to control the scoring algorithm and URLs to specify the 
 /// files containing diagnosis keys the app has downloaded. The diagnosis key files must be signed appropriately.
 - (NSProgress *)
@@ -166,6 +216,13 @@
 	completionHandler:			(ENGetExposureInfoHandler)		completionHandler
 NS_SWIFT_NAME(getExposureInfo(summary:userExplanation:completionHandler:));
 
+/// Gets info about each exposure window from the summary provided when exposure detection completes.
+- (NSProgress *)
+	getExposureWindowsFromSummary:	(ENExposureDetectionSummary *)	summary
+	completionHandler:				(ENGetExposureWindowsHandler)	completionHandler
+EN_API_AVAILABLE_V2
+NS_SWIFT_NAME(getExposureWindows(summary:completionHandler:));
+
 // MARK: == Diagnosis Keys and Data ==
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -176,6 +233,11 @@
 	agreed to share this information.
 */
 
+/// Authorizes a one-time, future release of diagnosis keys without a user prompt at the time of release.
+/// This allows the user to authorize ahead of time in case they are unable to approve at the time of positive diagnosis.
+- (void) preAuthorizeDiagnosisKeysWithCompletionHandler:(ENErrorHandler) completionHandler
+EN_API_AVAILABLE_V2;
+
 /// Requests the temporary exposure keys used by this device to share with a server.
 /// Each use of this API will present the user with system UI to authorize it.
 - (void) getDiagnosisKeysWithCompletionHandler:(ENGetDiagnosisKeysHandler) completionHandler;

```