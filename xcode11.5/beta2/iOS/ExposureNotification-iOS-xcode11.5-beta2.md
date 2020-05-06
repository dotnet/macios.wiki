#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-04-25 13:51:45.000000000 -0400
+++ /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-05-02 23:59:08.000000000 -0400
@@ -31,7 +31,7 @@
 #endif
 
 /// Indicates the platforms this API is available. Used for non-exportable items, such as typedefs.
-#define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.4 ) ) API_UNAVAILABLE( macos, tvos, watchos )
+#define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.5 ) ) API_UNAVAILABLE( macos, tvos, watchos )
 
 /// Indicates the platforms this API is available and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )
@@ -60,6 +60,8 @@
 	ENErrorCodeInternal				= 11, /// Internal error. This indicates a bug in this framework.
 	ENErrorCodeInsufficientMemory	= 12, /// Not enough memory to perform an operation.
 	ENErrorCodeRateLimited			= 13, /// API called too frequently. See API for acceptable frequency.
+	ENErrorCodeRestricted			= 14, /// Exposure Notification is disabled due to system policies.
+	ENErrorCodeBadFormat			= 15, /// File or data format problem.
 };
 
 /// Type for returning NSError's from functions. Avoids long and repetitious method signatures.
@@ -84,6 +86,7 @@
 typedef NS_ENUM( NSInteger, ENAuthorizationStatus )
 {
 	/// Authorization status has not yet been determined.
+	/// This status means the user has not been prompted yet. Using the API in this state may prompt the user.
 	ENAuthorizationStatusUnknown		= 0,
 	
 	/// This app is not authorized to use Exposure Notification. The user cannot change this app's authorization status.
@@ -110,23 +113,17 @@
 typedef uint32_t	ENIntervalNumber;
 
 //===========================================================================================================================
-/*!	@brief	Represents an estimated risk level.
+/*!	@brief	Represents a risk level, ranging from 0-7.
 */
-typedef NS_ENUM( uint8_t, ENRiskLevel )
-{
-	ENRiskLevelInvalid		= 0,   /// Invalid level. Used when it isn't available.
-	ENRiskLevelLowest		= 1,   /// Lowest risk.
-	ENRiskLevelLow			= 10,  /// Low risk.
-	ENRiskLevelLowMedium	= 25,  /// Risk between low and medium.
-	ENRiskLevelMedium		= 50,  /// Medium risk.
-	ENRiskLevelMediumHigh	= 65,  /// Risk between medium and high.
-	ENRiskLevelHigh			= 80,  /// High risk.
-	ENRiskLevelVeryHigh		= 90,  /// Very high risk.
-	ENRiskLevelHighest		= 100, /// Highest risk.
-};
+typedef uint8_t		ENRiskLevel;
+
+//===========================================================================================================================
+/*!	@brief	The value, ranging from 1 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameters.
+*/
+typedef uint8_t		ENRiskLevelValue;
 
 //===========================================================================================================================
-/*!	@brief	Represents estimated risk calculated by a scoring algorithm. Range is 0-100. 100 is the highest risk.
+/*!	@brief	Represents estimated risk calculated by a scoring algorithm. Range is 1-8. 8 is the highest risk.
 */
 typedef uint8_t		ENRiskScore;
 
@@ -141,6 +138,177 @@
 // MARK: == Classes ==
 
 //===========================================================================================================================
+/*!	@brief	Configuration parameters for exposure detection.
+
+	Risk Parameters
+	
+	The four parameters used to calculate the Total Risk Score:
+	
+	-	Transmission - purely app defined, flexibility to tag a specific positive key. Could be tagged based on symptoms, 
+		level of diagnosis verification or other determination from the app/health authority.
+	-	Duration (measured by API) - Cumulative duration of the exposure Days (measured by API).
+	-	Days since the exposure incident.
+	-	Attenuation (measured by API) - Minimum bluetooth signal strength attenuation (Tx Power - RSSI).
+	
+	Risk Level Value:
+	The value, ranging from 1 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameter.  
+	
+	Risk Level:
+	The eight “buckets” assigned to each Risk Level Parameter.
+	
+	Risk Score:
+	The resulting score from the risk calculation (an integer).  The maximum score per person over a 24 hour period.
+	
+	These parameters are used to calculate a risk for each exposure incident using the following forumula:
+	
+	Sum = 
+		( attenuationLevelValue * attenuationWeight ) + 
+		( daysSinceLastExposureLevelValue * daysSinceLastExposureWeight ) + 
+		( durationLevelValue * durationWeight ) + 
+		( transmissionRiskLevelValue * transmissionRiskWeight )
+	TotalRiskScore = Sum / ( attenuationWeight + daysSinceLastExposureWeight + durationWeight + transmissionRiskWeight )
+	
+	Level values are in the range 1-8.
+	Weights must be in the range 0-100.
+	TotalRiskScore will be in the range 1-8.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENExposureConfiguration : NSObject
+
+/// Metadata associated with the configuration.
+@property (readwrite, copy, nullable, nonatomic) NSDictionary *		metadata;
+
+/// Minimum risk score. Excludes exposure incidents with scores lower than this. Defaults to no minimum.
+@property (readwrite, assign, nonatomic) ENRiskScore				minimumRiskScore;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Level values for attenuation buckets. Must contain a value for each bucket as defined below:
+	
+	attenuationScores[0] when Attenuation > 73.
+	attenuationScores[1] when 73 >= Attenuation > 63.
+	attenuationScores[2] when 63 >= Attenuation > 51.
+	attenuationScores[3] when 51 >= Attenuation > 33.
+	attenuationScores[4] when 33 >= Attenuation > 27.
+	attenuationScores[5] when 27 >= Attenuation > 15.
+	attenuationScores[6] when 15 >= Attenuation > 10.
+	attenuationScores[7] when 10 >= Attenuation.
+*/
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationLevelValues;
+
+/// Weight to apply to the attenuation level value. Must be in the range 0-100.
+@property (readwrite, assign, nonatomic) double						attenuationWeight;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Level values for days since last exposure buckets. Must contain a value for each bucket as defined below:
+
+	daysSinceLastExposureScores[0] when Days >= 14.
+	daysSinceLastExposureScores[1] else Days >= 12
+	daysSinceLastExposureScores[2] else Days >= 10
+	daysSinceLastExposureScores[3] else Days >= 8
+	daysSinceLastExposureScores[4] else Days >= 6
+	daysSinceLastExposureScores[5] else Days >= 4
+	daysSinceLastExposureScores[6] else Days >= 2
+	daysSinceLastExposureScores[7] else Days >= 0
+*/
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		daysSinceLastExposureLevelValues;
+
+/// Weight to apply to the days since last exposure level value. Must be in the range 0-100.
+@property (readwrite, assign, nonatomic) double						daysSinceLastExposureWeight;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Level values for duration buckets. Must contain a value for each bucket as defined below:
+
+	durationScores[0] when Duration == 0
+	durationScores[1] else Duration <= 5
+	durationScores[2] else Duration <= 10
+	durationScores[3] else Duration <= 15
+	durationScores[4] else Duration <= 20
+	durationScores[5] else Duration <= 25
+	durationScores[6] else Duration <= 30
+	durationScores[7] else Duration  > 30
+*/
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		durationLevelValues;
+
+/// Weight to apply to the duration level value. Must be in the range 0-100.
+@property (readwrite, assign, nonatomic) double						durationWeight;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Level values for transmission risk buckets. Must contain a value for each bucket as defined below:
+
+	transmissionRiskScores[0] for risk level 0.
+	transmissionRiskScores[1] for risk level 1.
+	transmissionRiskScores[2] for risk level 2.
+	transmissionRiskScores[3] for risk level 3.
+	transmissionRiskScores[4] for risk level 4.
+	transmissionRiskScores[5] for risk level 5.
+	transmissionRiskScores[6] for risk level 6.
+	transmissionRiskScores[7] for risk level 7.
+*/
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		transmissionRiskLevelValues;
+
+/// Weight to apply to the transmission risk level value. Must be in the range 0-100.
+@property (readwrite, assign, nonatomic) double						transmissionRiskWeight;
+
+@end
+
+//===========================================================================================================================
+/*!	@brief	Info about an exposure.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENExposureInfo : NSObject
+
+/// Array of durations in seconds at certain radio signal attenuations.
+/// Array index 0: Sum of durations for this exposure when attenuation was <= 50.
+/// Array index 1: Sum of durations for this exposure when attenuation was > 50.
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
+
+/// Attenuation value of the peer device when exposure occurred.
+@property (readonly, assign, nonatomic) ENAttenuation				attenuationValue;
+
+/// Date when the exposure occurred. This may have reduced precision, such as within 1 day of the actual time.
+@property (readonly, copy, nonatomic) NSDate *						date;
+
+/// Length of exposure in 5 minute increments with a 30 minute maximum.
+@property (readonly, assign, nonatomic) NSTimeInterval				duration;
+
+/// Metadata associated with the exposure.
+@property (readonly, copy, nullable, nonatomic) NSDictionary *		metadata;
+
+/// Indicates the total risk calculated for this exposure incident.
+@property (readonly, assign, nonatomic) ENRiskScore					totalRiskScore;
+
+/// Indicates the transmission risk associated with the diagnosis key.
+@property (readonly, assign, nonatomic) ENRiskLevel					transmissionRiskLevel;
+
+@end
+
+//===========================================================================================================================
+/*!	@brief	Summary of exposure detection.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENExposureDetectionSummary : NSObject
+
+/// Array of durations in seconds at certain radio signal attenuations.
+/// Array index 0: Sum of durations for all exposures when attenuation was <= 50.
+/// Array index 1: Sum of durations for all exposures when attenuation was > 50.
+/// These durations are aggregated across all exposures and capped at 30 minutes.
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
+
+/// Number of days since the most recent exposure. 0 = today, 1 = yesterday, etc. Only valid if matchedKeyCount > 0.
+@property (readonly, assign, nonatomic) NSInteger					daysSinceLastExposure;
+
+/// Number of diagnosis keys that matched.
+@property (readonly, assign, nonatomic) uint64_t					matchedKeyCount;
+
+/// Highest risk score of all exposure incidents.
+@property (readonly, assign, nonatomic) ENRiskScore					maximumRiskScore;
+
+/// Metadata associated with the summary.
+@property (readonly, copy, nullable, nonatomic) NSDictionary *		metadata;
+
+@end
+
+//===========================================================================================================================
 /*!	@brief	Key used to generate rolling proximity identifiers.
 */
 EN_API_AVAILABLE_EXPORT
@@ -149,6 +317,9 @@
 /// Key material used to generate Rolling Proximity Identifiers.
 @property (readwrite, copy, nonatomic) NSData *					keyData;
 
+/// Duration this key is valid. It's the number of 10-minute windows between key rolling.
+@property (readwrite, assign, nonatomic) ENIntervalNumber		rollingPeriod;
+
 /// Interval number when the key's EKRollingPeriod started.
 @property (readwrite, assign, nonatomic) ENIntervalNumber		rollingStartNumber;
 
diff -ruN /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h
--- /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h	2020-04-25 13:48:53.000000000 -0400
+++ /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,236 +0,0 @@
-/*
-	Copyright (C) 2020 Apple Inc. All Rights Reserved.
-*/
-
-#pragma once
-
-#ifndef EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES
-#error "Please #import <ExposureNotification/ExposureNotification.h> instead of this file directly."
-#endif
-
-#import <ExposureNotification/ENCommon.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class ENExposureConfiguration;
-@class ENExposureDetectionSummary;
-@class ENExposureInfo;
-
-/// Invoked when exposure detection finishes.
-typedef void
-	( ^ENExposureDetectionFinishCompletion )(
-		ENExposureDetectionSummary * _Nullable	summary,
-		NSError * _Nullable						error );
-
-/// Invoked when an exposure info request completes.
-typedef void
-	( ^ENGetExposureInfoCompletion )(
-		NSArray <ENExposureInfo *> * _Nullable	exposures, 
-		BOOL									done, 
-		NSError * _Nullable						error );
-
-//===========================================================================================================================
-/*!	@brief	Performs exposure detection based on previously collected proximity data and keys provided to this API.
-
-	Scoring functionality is being evaluated and may allow an app to specify transmission/exposure risk in the future.
-	
-	How to use this class:
-	
-	1.  Create an instance of ENExposureDetectionSession.
-	2.  Optionally set the dispatch queue if you want the completion to be invoked on something other than the main queue.
-	3.  Call activateWithCompletion. This will asynchronously prepare the session for use.
-	4.  Wait for activateWithCompletion's completion to be invoked with a nil error.
-	5.  Call addDiagnosisKeys with up to <maximumKeyCount> keys.
-	6.  Wait for addDiagnosisKeys's completion handler to be invoked with a nil error.
-	7.  Repeat steps 5-6 until all keys have been provided to the system or an error occurs.
-	8.  Call finishedDiagnosisKeysWithCompletion.
-	9.  Wait for finishedDiagnosisKeysWithCompletion's completion to be invoked with a nil error.
-	
-	If the user is interested in receiving more detailed info about the matches:
-	
-	10. Call getExposureInfoWithMaximumCount. Use a reasonable max count, such as 100.
-	11. Wait for getExposureInfoWithMaximumCount's completion to be invoked with a nil error.
-	12. If the completion's done parameter is no, repeat steps 11-12 until done is YES or an error occurs.
-	
-	When the app is done with the session:
-	
-	13. Call invalidate.
-	
-	Note: This API is rate-limited to prevent abuse.
-*/
-EN_API_AVAILABLE_EXPORT
-@interface ENExposureDetectionSession : NSObject
-
-/// Reports the current authorization status of the app. This never prompts the user.
-/// This can be used by the app to preflight authorization to determine if the user may be prompted.
-@property (class, readonly, assign, nonatomic) ENAuthorizationStatus		authorizationStatus;
-
-/// Configuration to use for assigning scores, weighing risks, etc.
-@property (readwrite, strong, nonatomic) ENExposureConfiguration *			configuration;
-
-/// Dispatch queue to invoke handlers on. Defaults to the main queue.
-#if defined( OS_OBJECT_USE_OBJC ) && OS_OBJECT_USE_OBJC
-@property (readwrite, strong, nonatomic) dispatch_queue_t					dispatchQueue;
-#endif
-
-/// Invoked exactly once when invalidation completes. This property is cleared before it's invoked to break retain cycles.
-@property (readwrite, copy, nullable, nonatomic) dispatch_block_t			invalidationHandler;
-
-/// Maximum number of keys allowed to outstanding (i.e. passed to addDiagnosisKeys, but not completed yet).
-/// This is updated after each add key completes, before the completion handler is invoked.
-/// The caller should use this to throttle its key downloads to avoid excessive buffering of keys.
-@property (readonly, assign, nonatomic) NSUInteger							maximumKeyCount;
-
-/// Activates the object to prepare it for use. Properties may not be usable until the completion handler reports success.
-- (void) activateWithCompletionHandler:(ENErrorHandler) completionHandler;
-
-/// Stops any outstanding operations and invalidates this object.
-- (void) invalidate;
-
-/// Asynchronously adds the specified keys to the session to allow them to be checked for exposure.
-/// Each call to this method must not include more keys than specified by the current value of <maximumKeyCount>.
-- (void) addDiagnosisKeys:(NSArray <ENTemporaryExposureKey *> *) keys completionHandler:(ENErrorHandler) completionHandler;
-
-/// Indicates all of the available keys have been provided.
-/// Any remaining detection will be performed and the completion handler will be invoked with a summary.
-- (void) finishedDiagnosisKeysWithCompletionHandler:(ENExposureDetectionFinishCompletion) completionHandler;
-
-/// Gets info about each exposure. This can only be called after detection has finished.
-/// The max count indicates the max number of exposures the caller is prepared to get in a single call.
-/// This should be used by the caller to avoid excessive buffering by requesting results in reasonable chunks.
-/// The done parameter to the handler indicates if there are more exposures available to get.
-/// The handler may provide fewer exposures than requested, even if there are more available, due to memory, etc.
-- (void) getExposureInfoWithMaximumCount:(NSUInteger) maximumCount completionHandler:(ENGetExposureInfoCompletion) completionHandler;
-
-@end
-
-//===========================================================================================================================
-/*!	@brief	Summary of exposure detection.
-*/
-EN_API_AVAILABLE_EXPORT
-@interface ENExposureDetectionSummary : NSObject
-
-/// Number of days since the most recent exposure. 0 = today, 1 = yesterday, etc. Only valid if matchedKeyCount > 0.
-@property (readonly, assign, nonatomic) NSInteger		daysSinceLastExposure;
-
-/// Number of diagnosis keys that matched.
-@property (readonly, assign, nonatomic) uint64_t		matchedKeyCount;
-
-/// Highest risk score of all exposure incidents.
-@property (readonly, assign, nonatomic) ENRiskScore		maximumRiskScore;
-
-@end
-
-//===========================================================================================================================
-/*!	@brief	Configuration parameters for exposure detection.
-
-	These parameters are used to calculate a risk for each exposure incident using the following forumula:
-	
-	TotalScoreSum = ( attenuationScore * A ) + ( daysScore * B ) + ( durationScore * C ) + ( transmissionRiskScore * D )
-	TotalRiskScore = TotalScoreSum / ( A + B + C + D )
-	
-	Scores are in the range 1-8.
-	Weights must be in the range 0-100.
-	TotalRiskScore will be in the range 1-8.
-*/
-EN_API_AVAILABLE_EXPORT
-@interface ENExposureConfiguration : NSObject
-
-/// Minimum risk score. Excludes exposure incidents with scores lower than this. Defaults to no minimum.
-@property (readwrite, assign, nonatomic) ENRiskScore				minimumRiskScore;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Scores for attenuation buckets. Must contain 8 scores, one for each bucket as defined below:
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
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationScores;
-
-/// Weight to apply to the attenuation score. Must be in the range 0-100.
-@property (readwrite, assign, nonatomic) double						attenuationWeight;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Scores for days since last exposure buckets. Must contain 8 scores, one for each bucket as defined below:
-
-	daysSinceLastExposureScores[0] when Days >= 14.
-	daysSinceLastExposureScores[1] else Days >= 12
-	daysSinceLastExposureScores[2] else Days >= 10
-	daysSinceLastExposureScores[3] else Days >= 8
-	daysSinceLastExposureScores[4] else Days >= 6
-	daysSinceLastExposureScores[5] else Days >= 4
-	daysSinceLastExposureScores[6] else Days >= 2
-	daysSinceLastExposureScores[7] else Days >= 0
-*/
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		daysSinceLastExposureScores;
-
-/// Weight to apply to the days since last exposure score. Must be in the range 0-100.
-@property (readwrite, assign, nonatomic) double						daysSinceLastExposureWeight;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Scores for duration buckets. Must contain 8 scores, one for each bucket as defined below:
-
-	durationScores[0] when Duration == 0
-	durationScores[1] else Duration <= 5
-	durationScores[2] else Duration <= 10
-	durationScores[3] else Duration <= 15
-	durationScores[4] else Duration <= 20
-	durationScores[5] else Duration <= 25
-	durationScores[6] else Duration <= 30
-	durationScores[7] else Duration  > 30
-*/
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		durationScores;
-
-/// Weight to apply to the duration score. Must be in the range 0-100.
-@property (readwrite, assign, nonatomic) double						durationWeight;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@brief	Scores for transmission risk buckets. Must contain 8 scores, one for each bucket as defined below:
-
-	transmissionRiskScores[0] for ENRiskLevelLowest.
-	transmissionRiskScores[1] for ENRiskLevelLow.
-	transmissionRiskScores[2] for ENRiskLevelLowMedium.
-	transmissionRiskScores[3] for ENRiskLevelMedium.
-	transmissionRiskScores[4] for ENRiskLevelMediumHigh.
-	transmissionRiskScores[5] for ENRiskLevelHigh.
-	transmissionRiskScores[6] for ENRiskLevelVeryHigh.
-	transmissionRiskScores[7] for ENRiskLevelHighest.
-*/
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		transmissionRiskScores;
-
-/// Weight to apply to the transmission risk score. Must be in the range 0-100.
-@property (readwrite, assign, nonatomic) double						transmissionRiskWeight;
-
-@end
-
-//===========================================================================================================================
-/*!	@brief	Info about an exposure.
-*/
-EN_API_AVAILABLE_EXPORT
-@interface ENExposureInfo : NSObject
-
-/// Attenuation value of the peer device when exposure occurred.
-@property (readonly, assign, nonatomic) ENAttenuation		attenuationValue;
-
-/// Date when the exposure occurred. This may have reduced precision, such as within 1 day of the actual time.
-@property (readonly, copy, nonatomic) NSDate *				date;
-
-/// Length of exposure in 5 minute increments with a 30 minute maximum.
-@property (readonly, assign, nonatomic) NSTimeInterval		duration;
-
-/// Indicates the total risk calculated for this exposure incident. Note this may be negative.
-@property (readonly, assign, nonatomic) ENRiskScore			totalRiskScore;
-
-/// Indicates the transmission risk associated with the diagnosis key.
-@property (readonly, assign, nonatomic) ENRiskLevel			transmissionRiskLevel;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h
--- /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-04-25 13:48:53.000000000 -0400
+++ /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-05-02 23:59:08.000000000 -0400
@@ -13,12 +13,28 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class ENExposureConfiguration;
+@class ENExposureDetectionSummary;
+@class ENExposureInfo;
+
 /// Invoked when getDiagnosisKeysWithCompletionHandler completes.
 /// If it completes successfully, keys will contain the Diagnosis Keys for this device and error will be nil.
 /// If it fails, keys will be nil and error indicates the reason it failed.
 EN_API_AVAILABLE
 typedef void ( ^ENGetDiagnosisKeysHandler )( NSArray <ENTemporaryExposureKey *> * _Nullable keys, NSError * _Nullable error );
 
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
 //===========================================================================================================================
 /*!	@brief	Overall status of Exposure Notification on the system.
 */
@@ -50,6 +66,8 @@
 EN_API_AVAILABLE_EXPORT
 @interface ENManager : NSObject
 
+// MARK: == General ==
+
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@defgroup	General
 	
@@ -88,19 +106,23 @@
 /// To start using ENManager again, a new instance of the class must be created and activated.
 - (void) invalidate;
 
+// MARK: == Authorization ==
+
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@defgroup	Authorization
 	
-	Before Exposure Notification can be enabled by this app, the user must consent and give permission to the app.
+	Before Exposure Notification can be enabled by the app, the user must consent and give permission to the app.
 	When the app first starts using Exposure Notification functionality, such as enabling it, the user will be prompted
 	by the system to ask for permission. If the user grants permission, the API can be used normally. If the user denies
 	the app, Exposure Notification APIs will return ENErrorCodeNotAuthorized.
 */
 
-/// Reports the current authorization status of the app. This never prompts the user.
-/// This can be used by the app to preflight authorization to determine if the user may be prompted.
+/// Reports the current authorization status of the app.
+/// Apps can use this property to preflight authorization in order to determine if the user will be prompted.
 @property (class, readonly, assign, nonatomic) ENAuthorizationStatus authorizationStatus;
 
+// MARK: == Settings ==
+
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@defgroup	Settings
 	
@@ -119,6 +141,33 @@
 /// Diagnosis Keys and data will remain.
 - (void) setExposureNotificationEnabled:(BOOL) enabled completionHandler:(ENErrorHandler) completionHandler;
 
+// MARK: == Exposure Detection ==
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@defgroup	Exposure Detection
+	
+	This allows an app to supply positive diagnosis keys from a server and a configuration to detect exposure.
+*/
+
+/// Detects exposures using the specified configuration to control the scoring algorithm and URLs to specify the 
+/// files containing diagnosis keys the app has downloaded. The diagnosis key files must be signed appropriately.
+- (NSProgress *)
+	detectExposuresWithConfiguration:	(ENExposureConfiguration *) configuration
+	diagnosisKeyURLs:					(NSArray <NSURL *> *)		diagnosisKeyURLs
+	completionHandler:					(ENDetectExposuresHandler)	completionHandler
+NS_SWIFT_NAME(detectExposures(configuration:diagnosisKeyURLs:completionHandler:));
+
+/// Gets info about each exposure from the summary provided when exposure detection completes.
+/// Using this API will inform the user that their exposure details have been revealed to the app.
+/// The user explanation string will be displayed as part of the UI to inform the user of using this API.
+- (NSProgress *)
+	getExposureInfoFromSummary:	(ENExposureDetectionSummary *)	summary
+	userExplanation:			(NSString *)					userExplanation
+	completionHandler:			(ENGetExposureInfoHandler)		completionHandler
+NS_SWIFT_NAME(getExposureInfo(summary:userExplanation:completionHandler:));
+
+// MARK: == Diagnosis Keys and Data ==
+
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@defgroup	Diagnosis Keys and Data
 	
@@ -131,9 +180,11 @@
 /// Each use of this API will present the user with system UI to authorize it.
 - (void) getDiagnosisKeysWithCompletionHandler:(ENGetDiagnosisKeysHandler) completionHandler;
 
-/// Resets diagnosis keys and all data related to Exposure Notification.
+/// Requests the temporary exposure keys, including the current key, used by this device for testing.
 /// Each use of this API will present the user with system UI to authorize it.
-- (void) resetAllDataWithCompletionHandler:(ENErrorHandler) completionHandler;
+/// WARNING: This API is only for use by developers. It requires a special entitlement that is not allowed in the app store.
+/// It's only intended to allow developers to test without needing to wait 24 hours for a key to be released.
+- (void) getTestDiagnosisKeysWithCompletionHandler:(ENGetDiagnosisKeysHandler) completionHandler;
 
 @end
 
diff -ruN /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h
--- /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h	2020-04-25 13:51:45.000000000 -0400
+++ /Applications/Xcode115-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h	2020-05-02 23:59:08.000000000 -0400
@@ -9,7 +9,6 @@
 #endif
 
 #import <ExposureNotification/ENCommon.h>
-#import <ExposureNotification/ENExposureDetection.h>
 #import <ExposureNotification/ENManager.h>
 
 #undef EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES

```