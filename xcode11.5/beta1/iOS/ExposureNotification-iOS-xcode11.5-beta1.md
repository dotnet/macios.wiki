#ExposureNotification.framework
## Alex

``` diff
diff -ruN /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-04-25 13:51:45.000000000 -0400
@@ -0,0 +1,164 @@
+/*
+	Copyright (C) 2020 Apple Inc. All Rights Reserved.
+*/
+
+#pragma once
+
+#ifndef EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES
+#error "Please #import <ExposureNotification/ExposureNotification.h> instead of this file directly."
+#endif
+
+#import <dispatch/dispatch.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+//===========================================================================================================================
+// MARK: -
+// MARK: == Configuration ==
+
+/// General API support available. Allows compile-time conditionalization of code.
+#ifndef EN_FEATURE_GENERAL
+	#if TARGET_OS_IOS
+		#define EN_FEATURE_GENERAL		1
+	#else
+		#define EN_FEATURE_GENERAL		0
+	#endif
+#endif
+
+/// Indicates the platforms this API is available. Used for non-exportable items, such as typedefs.
+#define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.4 ) ) API_UNAVAILABLE( macos, tvos, watchos )
+
+/// Indicates the platforms this API is available and exports the symbol via the framework.
+#define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )
+
+//===========================================================================================================================
+// MARK: -
+// MARK: == Errors ==
+
+/// NSError domain for Exposure Notification errors.
+EN_API_AVAILABLE_EXPORT
+extern NSErrorDomain const		ENErrorDomain;
+
+/// Error codes used with ENErrorDomain.
+typedef NS_ERROR_ENUM( ENErrorDomain, ENErrorCode )
+{
+	ENErrorCodeUnknown				= 1,  /// Underlying failure with an unknown cause.
+	ENErrorCodeBadParameter			= 2,  /// Missing or incorrect parameter.
+	ENErrorCodeNotEntitled			= 3,  /// Calling process doesn't have the correct entitlement.
+	ENErrorCodeNotAuthorized		= 4,  /// User denied this process access to Exposure Notification functionality.
+	ENErrorCodeUnsupported			= 5,  /// Operation is not supported.
+	ENErrorCodeInvalidated			= 6,  /// Invalidate was called before the operation completed normally.
+	ENErrorCodeBluetoothOff			= 7,  /// Bluetooth was turned off the by user.
+	ENErrorCodeInsufficientStorage	= 8,  /// Insufficient storage space to enable Exposure Notification.
+	ENErrorCodeNotEnabled			= 9,  /// Exposure Notification has not been enabled.
+	ENErrorCodeAPIMisuse			= 10, /// The API was used incorrectly.
+	ENErrorCodeInternal				= 11, /// Internal error. This indicates a bug in this framework.
+	ENErrorCodeInsufficientMemory	= 12, /// Not enough memory to perform an operation.
+	ENErrorCodeRateLimited			= 13, /// API called too frequently. See API for acceptable frequency.
+};
+
+/// Type for returning NSError's from functions. Avoids long and repetitious method signatures.
+typedef NSError * _Nullable __autoreleasing * _Nullable		ENErrorOutType;
+
+//===========================================================================================================================
+// MARK: -
+// MARK: == Misc ==
+
+//===========================================================================================================================
+/*!	@brief	Attenuation of a radio signal. This is the Advertised Transmit Power - Measured RSSI.
+
+	Note: The attenuation value may be misleading because more attenuation doesn’t necessarily mean the device is farther 
+	away. For example, two people could be very close and facing each other with their phones in their back pockets. This 
+	may report higher attenuation (i.e. weaker received signal) even though the individuals are very close together.
+*/
+typedef uint8_t		ENAttenuation;
+
+//===========================================================================================================================
+/*!	@brief	Indicates the status of authorization for the app.
+*/
+typedef NS_ENUM( NSInteger, ENAuthorizationStatus )
+{
+	/// Authorization status has not yet been determined.
+	ENAuthorizationStatusUnknown		= 0,
+	
+	/// This app is not authorized to use Exposure Notification. The user cannot change this app's authorization status.
+	/// This status may be due to active restrictions, such as parental controls being in place.
+	ENAuthorizationStatusRestricted		= 1,
+	
+	/// The user denied authorization for this app.
+	ENAuthorizationStatusNotAuthorized	= 2,
+	
+	/// The user has authorized this app to use Exposure Notification.
+	ENAuthorizationStatusAuthorized		= 3,
+};
+
+//===========================================================================================================================
+/*!	@brief	ENIntervalNumber (ENIN)
+	
+	A number for each 10 minute window that is shared between all devices participating in the protocol.
+	These time windows are based Unix Time (epoch 1970-01-01 00:00:00). It's calculated as:
+	
+	ENIN = <Seconds since 1970-01-01 00:00:00> / ( 60 * 10 )
+	
+	It's encoded as an unsigned 32-bit (uint32_t), little endian value.
+*/
+typedef uint32_t	ENIntervalNumber;
+
+//===========================================================================================================================
+/*!	@brief	Represents an estimated risk level.
+*/
+typedef NS_ENUM( uint8_t, ENRiskLevel )
+{
+	ENRiskLevelInvalid		= 0,   /// Invalid level. Used when it isn't available.
+	ENRiskLevelLowest		= 1,   /// Lowest risk.
+	ENRiskLevelLow			= 10,  /// Low risk.
+	ENRiskLevelLowMedium	= 25,  /// Risk between low and medium.
+	ENRiskLevelMedium		= 50,  /// Medium risk.
+	ENRiskLevelMediumHigh	= 65,  /// Risk between medium and high.
+	ENRiskLevelHigh			= 80,  /// High risk.
+	ENRiskLevelVeryHigh		= 90,  /// Very high risk.
+	ENRiskLevelHighest		= 100, /// Highest risk.
+};
+
+//===========================================================================================================================
+/*!	@brief	Represents estimated risk calculated by a scoring algorithm. Range is 0-100. 100 is the highest risk.
+*/
+typedef uint8_t		ENRiskScore;
+
+//===========================================================================================================================
+// MARK: -
+// MARK: == Handlers ==
+
+/// Invoked when an operation completes. Error is nil for success or non-nil if an error occurred.
+typedef void ( ^ENErrorHandler )( NSError * _Nullable error );
+
+// MARK: -
+// MARK: == Classes ==
+
+//===========================================================================================================================
+/*!	@brief	Key used to generate rolling proximity identifiers.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENTemporaryExposureKey : NSObject
+
+/// Key material used to generate Rolling Proximity Identifiers.
+@property (readwrite, copy, nonatomic) NSData *					keyData;
+
+/// Interval number when the key's EKRollingPeriod started.
+@property (readwrite, assign, nonatomic) ENIntervalNumber		rollingStartNumber;
+
+/// Risk of transmission associated with the person this key came from.
+@property (readwrite, assign, nonatomic) ENRiskLevel			transmissionRiskLevel;
+
+@end
+
+#ifdef __cplusplus
+}
+#endif
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h
--- /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENExposureDetection.h	2020-04-25 13:48:53.000000000 -0400
@@ -0,0 +1,236 @@
+/*
+	Copyright (C) 2020 Apple Inc. All Rights Reserved.
+*/
+
+#pragma once
+
+#ifndef EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES
+#error "Please #import <ExposureNotification/ExposureNotification.h> instead of this file directly."
+#endif
+
+#import <ExposureNotification/ENCommon.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ENExposureConfiguration;
+@class ENExposureDetectionSummary;
+@class ENExposureInfo;
+
+/// Invoked when exposure detection finishes.
+typedef void
+	( ^ENExposureDetectionFinishCompletion )(
+		ENExposureDetectionSummary * _Nullable	summary,
+		NSError * _Nullable						error );
+
+/// Invoked when an exposure info request completes.
+typedef void
+	( ^ENGetExposureInfoCompletion )(
+		NSArray <ENExposureInfo *> * _Nullable	exposures, 
+		BOOL									done, 
+		NSError * _Nullable						error );
+
+//===========================================================================================================================
+/*!	@brief	Performs exposure detection based on previously collected proximity data and keys provided to this API.
+
+	Scoring functionality is being evaluated and may allow an app to specify transmission/exposure risk in the future.
+	
+	How to use this class:
+	
+	1.  Create an instance of ENExposureDetectionSession.
+	2.  Optionally set the dispatch queue if you want the completion to be invoked on something other than the main queue.
+	3.  Call activateWithCompletion. This will asynchronously prepare the session for use.
+	4.  Wait for activateWithCompletion's completion to be invoked with a nil error.
+	5.  Call addDiagnosisKeys with up to <maximumKeyCount> keys.
+	6.  Wait for addDiagnosisKeys's completion handler to be invoked with a nil error.
+	7.  Repeat steps 5-6 until all keys have been provided to the system or an error occurs.
+	8.  Call finishedDiagnosisKeysWithCompletion.
+	9.  Wait for finishedDiagnosisKeysWithCompletion's completion to be invoked with a nil error.
+	
+	If the user is interested in receiving more detailed info about the matches:
+	
+	10. Call getExposureInfoWithMaximumCount. Use a reasonable max count, such as 100.
+	11. Wait for getExposureInfoWithMaximumCount's completion to be invoked with a nil error.
+	12. If the completion's done parameter is no, repeat steps 11-12 until done is YES or an error occurs.
+	
+	When the app is done with the session:
+	
+	13. Call invalidate.
+	
+	Note: This API is rate-limited to prevent abuse.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENExposureDetectionSession : NSObject
+
+/// Reports the current authorization status of the app. This never prompts the user.
+/// This can be used by the app to preflight authorization to determine if the user may be prompted.
+@property (class, readonly, assign, nonatomic) ENAuthorizationStatus		authorizationStatus;
+
+/// Configuration to use for assigning scores, weighing risks, etc.
+@property (readwrite, strong, nonatomic) ENExposureConfiguration *			configuration;
+
+/// Dispatch queue to invoke handlers on. Defaults to the main queue.
+#if defined( OS_OBJECT_USE_OBJC ) && OS_OBJECT_USE_OBJC
+@property (readwrite, strong, nonatomic) dispatch_queue_t					dispatchQueue;
+#endif
+
+/// Invoked exactly once when invalidation completes. This property is cleared before it's invoked to break retain cycles.
+@property (readwrite, copy, nullable, nonatomic) dispatch_block_t			invalidationHandler;
+
+/// Maximum number of keys allowed to outstanding (i.e. passed to addDiagnosisKeys, but not completed yet).
+/// This is updated after each add key completes, before the completion handler is invoked.
+/// The caller should use this to throttle its key downloads to avoid excessive buffering of keys.
+@property (readonly, assign, nonatomic) NSUInteger							maximumKeyCount;
+
+/// Activates the object to prepare it for use. Properties may not be usable until the completion handler reports success.
+- (void) activateWithCompletionHandler:(ENErrorHandler) completionHandler;
+
+/// Stops any outstanding operations and invalidates this object.
+- (void) invalidate;
+
+/// Asynchronously adds the specified keys to the session to allow them to be checked for exposure.
+/// Each call to this method must not include more keys than specified by the current value of <maximumKeyCount>.
+- (void) addDiagnosisKeys:(NSArray <ENTemporaryExposureKey *> *) keys completionHandler:(ENErrorHandler) completionHandler;
+
+/// Indicates all of the available keys have been provided.
+/// Any remaining detection will be performed and the completion handler will be invoked with a summary.
+- (void) finishedDiagnosisKeysWithCompletionHandler:(ENExposureDetectionFinishCompletion) completionHandler;
+
+/// Gets info about each exposure. This can only be called after detection has finished.
+/// The max count indicates the max number of exposures the caller is prepared to get in a single call.
+/// This should be used by the caller to avoid excessive buffering by requesting results in reasonable chunks.
+/// The done parameter to the handler indicates if there are more exposures available to get.
+/// The handler may provide fewer exposures than requested, even if there are more available, due to memory, etc.
+- (void) getExposureInfoWithMaximumCount:(NSUInteger) maximumCount completionHandler:(ENGetExposureInfoCompletion) completionHandler;
+
+@end
+
+//===========================================================================================================================
+/*!	@brief	Summary of exposure detection.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENExposureDetectionSummary : NSObject
+
+/// Number of days since the most recent exposure. 0 = today, 1 = yesterday, etc. Only valid if matchedKeyCount > 0.
+@property (readonly, assign, nonatomic) NSInteger		daysSinceLastExposure;
+
+/// Number of diagnosis keys that matched.
+@property (readonly, assign, nonatomic) uint64_t		matchedKeyCount;
+
+/// Highest risk score of all exposure incidents.
+@property (readonly, assign, nonatomic) ENRiskScore		maximumRiskScore;
+
+@end
+
+//===========================================================================================================================
+/*!	@brief	Configuration parameters for exposure detection.
+
+	These parameters are used to calculate a risk for each exposure incident using the following forumula:
+	
+	TotalScoreSum = ( attenuationScore * A ) + ( daysScore * B ) + ( durationScore * C ) + ( transmissionRiskScore * D )
+	TotalRiskScore = TotalScoreSum / ( A + B + C + D )
+	
+	Scores are in the range 1-8.
+	Weights must be in the range 0-100.
+	TotalRiskScore will be in the range 1-8.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENExposureConfiguration : NSObject
+
+/// Minimum risk score. Excludes exposure incidents with scores lower than this. Defaults to no minimum.
+@property (readwrite, assign, nonatomic) ENRiskScore				minimumRiskScore;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Scores for attenuation buckets. Must contain 8 scores, one for each bucket as defined below:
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
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationScores;
+
+/// Weight to apply to the attenuation score. Must be in the range 0-100.
+@property (readwrite, assign, nonatomic) double						attenuationWeight;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Scores for days since last exposure buckets. Must contain 8 scores, one for each bucket as defined below:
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
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		daysSinceLastExposureScores;
+
+/// Weight to apply to the days since last exposure score. Must be in the range 0-100.
+@property (readwrite, assign, nonatomic) double						daysSinceLastExposureWeight;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Scores for duration buckets. Must contain 8 scores, one for each bucket as defined below:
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
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		durationScores;
+
+/// Weight to apply to the duration score. Must be in the range 0-100.
+@property (readwrite, assign, nonatomic) double						durationWeight;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@brief	Scores for transmission risk buckets. Must contain 8 scores, one for each bucket as defined below:
+
+	transmissionRiskScores[0] for ENRiskLevelLowest.
+	transmissionRiskScores[1] for ENRiskLevelLow.
+	transmissionRiskScores[2] for ENRiskLevelLowMedium.
+	transmissionRiskScores[3] for ENRiskLevelMedium.
+	transmissionRiskScores[4] for ENRiskLevelMediumHigh.
+	transmissionRiskScores[5] for ENRiskLevelHigh.
+	transmissionRiskScores[6] for ENRiskLevelVeryHigh.
+	transmissionRiskScores[7] for ENRiskLevelHighest.
+*/
+@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		transmissionRiskScores;
+
+/// Weight to apply to the transmission risk score. Must be in the range 0-100.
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
+/// Attenuation value of the peer device when exposure occurred.
+@property (readonly, assign, nonatomic) ENAttenuation		attenuationValue;
+
+/// Date when the exposure occurred. This may have reduced precision, such as within 1 day of the actual time.
+@property (readonly, copy, nonatomic) NSDate *				date;
+
+/// Length of exposure in 5 minute increments with a 30 minute maximum.
+@property (readonly, assign, nonatomic) NSTimeInterval		duration;
+
+/// Indicates the total risk calculated for this exposure incident. Note this may be negative.
+@property (readonly, assign, nonatomic) ENRiskScore			totalRiskScore;
+
+/// Indicates the transmission risk associated with the diagnosis key.
+@property (readonly, assign, nonatomic) ENRiskLevel			transmissionRiskLevel;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h
--- /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-04-25 13:48:53.000000000 -0400
@@ -0,0 +1,140 @@
+/*
+	Copyright (C) 2020 Apple Inc. All Rights Reserved.
+*/
+
+#pragma once
+
+#ifndef EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES
+#error "Please #import <ExposureNotification/ExposureNotification.h> instead of this file directly."
+#endif
+
+#import <ExposureNotification/ENCommon.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// Invoked when getDiagnosisKeysWithCompletionHandler completes.
+/// If it completes successfully, keys will contain the Diagnosis Keys for this device and error will be nil.
+/// If it fails, keys will be nil and error indicates the reason it failed.
+EN_API_AVAILABLE
+typedef void ( ^ENGetDiagnosisKeysHandler )( NSArray <ENTemporaryExposureKey *> * _Nullable keys, NSError * _Nullable error );
+
+//===========================================================================================================================
+/*!	@brief	Overall status of Exposure Notification on the system.
+*/
+typedef NS_ENUM( NSInteger, ENStatus )
+{
+	/// Status of Exposure Notification is unknown. This is the status before ENManager has activated successfully.
+	ENStatusUnknown			= 0,
+	
+	/// Exposure Notification is active on the system.
+	ENStatusActive			= 1,
+	
+	/// Exposure Notification is disabled. setExposureNotificationEnabled:completionHandler can be used to enable it.
+	ENStatusDisabled		= 2,
+	
+	/// Bluetooth has been turned off on the system. Bluetooth is required for Exposure Notification.
+	/// Note: this may not match the state of Bluetooth as reported by CoreBluetooth.
+	/// Exposure Notification is a system service and can use Bluetooth in situations when apps cannot.
+	/// So for the purposes of Exposure Notification, it's better to use this API instead of CoreBluetooth.
+	ENStatusBluetoothOff	= 3,
+	
+	/// Exposure Notification is not active due to system restrictions, such as parental controls.
+	/// When in this state, the app cannot enable Exposure Notification.
+	ENStatusRestricted		= 4,
+};
+
+//===========================================================================================================================
+/*!	@brief	Manages Exposure Notification functionality.
+*/
+EN_API_AVAILABLE_EXPORT
+@interface ENManager : NSObject
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@defgroup	General
+	
+	Before an instance of this class can be used, activateWithCompletionHandler must be called. If that completes 
+	successfully, the remaining properties and methods on the class can be used. Note activating this object doesn't
+	enable Exposure Notification. It only allows this object to be used. Once activated, Exposure Notification can be 
+	enabled with setExposureNotificationEnabled:completionHandler, if needed.
+	
+	If the app no longer needs an instance of this class, invalidate must be called. This stops any outstanding operations
+	and causes the invalidation handler to be invoked.
+	
+	Note: invalidation is asynchronous so it's possible for handlers to be invoked after calling invalidate. 
+	The invalidation handler will be invoked when invalidation has finished. No handlers will be invoked after that.
+	The invalidation handler will be invoked exactly once even if invalidate is called multiple times.
+	Once invalidate is called, the object cannot be reused. A new object must be created for subsequent use.
+	
+	All strong references are cleared when invalidation completes to break potential retain cycles.
+	You don't need to use weak references within your handlers to avoid retain cycles when using this class.
+*/
+
+/// Dispatch queue to invoke handlers on. Defaults to the main queue.
+#if defined( OS_OBJECT_USE_OBJC ) && OS_OBJECT_USE_OBJC
+@property (readwrite, strong, nonatomic) dispatch_queue_t dispatchQueue;
+#endif
+
+/// Overall status of Exposure Notification. KVO may be used to monitor for changes.
+@property (readonly, assign, nonatomic) ENStatus exposureNotificationStatus;
+
+/// Invoked exactly once when invalidation completes. This property is cleared before it's invoked to break retain cycles.
+@property (readwrite, copy, nullable, nonatomic) dispatch_block_t invalidationHandler;
+
+/// Activates the object to prepare it for use. Properties may not be usable until the completion handler reports success.
+- (void) activateWithCompletionHandler:(ENErrorHandler) completionHandler;
+
+/// Stops any outstanding operations and invalidates this object. Once this is called, the object can no longer be used.
+/// To start using ENManager again, a new instance of the class must be created and activated.
+- (void) invalidate;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@defgroup	Authorization
+	
+	Before Exposure Notification can be enabled by this app, the user must consent and give permission to the app.
+	When the app first starts using Exposure Notification functionality, such as enabling it, the user will be prompted
+	by the system to ask for permission. If the user grants permission, the API can be used normally. If the user denies
+	the app, Exposure Notification APIs will return ENErrorCodeNotAuthorized.
+*/
+
+/// Reports the current authorization status of the app. This never prompts the user.
+/// This can be used by the app to preflight authorization to determine if the user may be prompted.
+@property (class, readonly, assign, nonatomic) ENAuthorizationStatus authorizationStatus;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@defgroup	Settings
+	
+	This allows the app to determine and change settings related to Exposure Notification.
+*/
+
+/// Indicates if Exposure Notification is enabled on the system. KVO may be used to monitor for changes.
+/// This will be NO until activateWithCompletionHandler has completed successfully.
+/// Note that even if it's enabled, it may be inactive for other reasons, such as Bluetooth being turned off.
+/// The exposureNotificationStatus property can be monitored for the overall status of Exposure Notification.
+@property (readonly, assign, nonatomic) BOOL exposureNotificationEnabled;
+
+/// Enables or disables Exposure Notification.
+/// If not previously authorized, this shows a user dialog for consent to enable Exposure Notification.
+/// Note: Disabling stops Bluetooth advertising and scanning related to Exposure Notification, but the 
+/// Diagnosis Keys and data will remain.
+- (void) setExposureNotificationEnabled:(BOOL) enabled completionHandler:(ENErrorHandler) completionHandler;
+
+//---------------------------------------------------------------------------------------------------------------------------
+/*!	@defgroup	Diagnosis Keys and Data
+	
+	If a user has a positive diagnosis, they have the option to upload their keys to allow other users to determine if 
+	they may have been exposed. This should only be used after proper verification is performed and after the user has 
+	agreed to share this information.
+*/
+
+/// Requests the temporary exposure keys used by this device to share with a server.
+/// Each use of this API will present the user with system UI to authorize it.
+- (void) getDiagnosisKeysWithCompletionHandler:(ENGetDiagnosisKeysHandler) completionHandler;
+
+/// Resets diagnosis keys and all data related to Exposure Notification.
+/// Each use of this API will present the user with system UI to authorize it.
+- (void) resetAllDataWithCompletionHandler:(ENErrorHandler) completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h
--- /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ExposureNotification.h	2020-04-25 13:51:45.000000000 -0400
@@ -0,0 +1,15 @@
+/*
+	Copyright (C) 2020 Apple Inc. All Rights Reserved.
+*/
+
+#pragma once
+
+#ifndef EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES
+#define EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES
+#endif
+
+#import <ExposureNotification/ENCommon.h>
+#import <ExposureNotification/ENExposureDetection.h>
+#import <ExposureNotification/ENManager.h>
+
+#undef EXPOSURE_NOTIFICATION_INDIRECT_INCLUDES

```