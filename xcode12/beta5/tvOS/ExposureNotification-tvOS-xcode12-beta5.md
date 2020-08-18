#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-07-30 18:55:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-08-13 07:37:11.000000000 -0400
@@ -56,26 +56,28 @@
 /// Error codes used with ENErrorDomain.
 typedef NS_ERROR_ENUM( ENErrorDomain, ENErrorCode )
 {
-	ENErrorCodeUnknown				= 1,  /// Underlying failure with an unknown cause.
-	ENErrorCodeBadParameter			= 2,  /// Missing or incorrect parameter.
-	ENErrorCodeNotEntitled			= 3,  /// Calling process doesn't have the correct entitlement.
-	ENErrorCodeNotAuthorized		= 4,  /// User denied this process access to Exposure Notification functionality.
-	ENErrorCodeUnsupported			= 5,  /// Operation is not supported.
-	ENErrorCodeInvalidated			= 6,  /// Invalidate was called before the operation completed normally.
-	ENErrorCodeBluetoothOff			= 7,  /// Bluetooth was turned off the by user.
-	ENErrorCodeInsufficientStorage	= 8,  /// Insufficient storage space to enable Exposure Notification.
-	ENErrorCodeNotEnabled			= 9,  /// Exposure Notification has not been enabled.
-	ENErrorCodeAPIMisuse			= 10, /// The API was used incorrectly.
-	ENErrorCodeInternal				= 11, /// Internal error. This indicates a bug in this framework.
-	ENErrorCodeInsufficientMemory	= 12, /// Not enough memory to perform an operation.
-	ENErrorCodeRateLimited			= 13, /// API called too frequently. See API for acceptable frequency.
-	ENErrorCodeRestricted			= 14, /// Exposure Notification is disabled due to system policies.
-	ENErrorCodeBadFormat			= 15, /// File or data format problem.
-	ENErrorCodeDataInaccessible		= 16, /// The device must be unlocked before data is accessible.
-};
+	ENErrorCodeUnknown					= 1,  /// Underlying failure with an unknown cause.
+	ENErrorCodeBadParameter				= 2,  /// Missing or incorrect parameter.
+	ENErrorCodeNotEntitled				= 3,  /// Calling process doesn't have the correct entitlement.
+	ENErrorCodeNotAuthorized			= 4,  /// User denied this process access to Exposure Notification functionality.
+	ENErrorCodeUnsupported				= 5,  /// Operation is not supported.
+	ENErrorCodeInvalidated				= 6,  /// Invalidate was called before the operation completed normally.
+	ENErrorCodeBluetoothOff				= 7,  /// Bluetooth was turned off the by user.
+	ENErrorCodeInsufficientStorage		= 8,  /// Insufficient storage space to enable Exposure Notification.
+	ENErrorCodeNotEnabled				= 9,  /// Exposure Notification has not been enabled.
+	ENErrorCodeAPIMisuse				= 10, /// The API was used incorrectly.
+	ENErrorCodeInternal					= 11, /// Internal error. This indicates a bug in this framework.
+	ENErrorCodeInsufficientMemory		= 12, /// Not enough memory to perform an operation.
+	ENErrorCodeRateLimited				= 13, /// API called too frequently. See API for acceptable frequency.
+	ENErrorCodeRestricted				= 14, /// Exposure Notification is disabled due to system policies.
+	ENErrorCodeBadFormat				= 15, /// File or data format problem.
+	ENErrorCodeDataInaccessible			= 16, /// The device must be unlocked before data is accessible.
+	ENErrorCodeTravelStatusNotAvailable	= 17, /// Travel status is not available
+	
+}	EN_API_AVAILABLE;
 
 /// Type for returning NSError's from functions. Avoids long and repetitious method signatures.
-typedef NSError * _Nullable __autoreleasing * _Nullable		ENErrorOutType;
+typedef NSError * _Nullable __autoreleasing * _Nullable		ENErrorOutType EN_API_AVAILABLE;
 
 //===========================================================================================================================
 // MARK: -
@@ -88,11 +90,11 @@
 	away. For example, two people could be very close and facing each other with their phones in their back pockets. This 
 	may report higher attenuation (i.e. weaker received signal) even though the individuals are very close together.
 */
-typedef uint8_t		ENAttenuation;
+typedef uint8_t		ENAttenuation EN_API_AVAILABLE;
 enum
 {
-	ENAttenuationMin = 0,
-	ENAttenuationMax = 0xFF,
+	ENAttenuationMin EN_API_AVAILABLE = 0,
+	ENAttenuationMax EN_API_AVAILABLE = 0xFF,
 };
 
 //===========================================================================================================================
@@ -113,7 +115,8 @@
 	
 	/// The user has authorized this app to use Exposure Notification.
 	ENAuthorizationStatusAuthorized		= 3,
-};
+	
+}	EN_API_AVAILABLE;
 
 //===========================================================================================================================
 /*!	@brief	Confidence in calibration data.
@@ -187,36 +190,36 @@
 	
 	It's encoded as an unsigned 32-bit (uint32_t), little endian value.
 */
-typedef uint32_t	ENIntervalNumber;
+typedef uint32_t	ENIntervalNumber EN_API_AVAILABLE;
 
 //===========================================================================================================================
 /*!	@brief	Represents a risk level, ranging from 0-7.
 */
-typedef uint8_t		ENRiskLevel;
+typedef uint8_t		ENRiskLevel EN_API_AVAILABLE;
 enum
 {
-	ENRiskLevelMin = 0,
-	ENRiskLevelMax = 7,
+	ENRiskLevelMin EN_API_AVAILABLE = 0,
+	ENRiskLevelMax EN_API_AVAILABLE = 7,
 };
 
 //===========================================================================================================================
 /*!	@brief	The value, ranging from 0 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameters.
 */
-typedef uint8_t		ENRiskLevelValue;
+typedef uint8_t		ENRiskLevelValue EN_API_AVAILABLE;
 enum
 {
-	ENRiskLevelValueMin = 0,
-	ENRiskLevelValueMax = 8,
+	ENRiskLevelValueMin EN_API_AVAILABLE = 0,
+	ENRiskLevelValueMax EN_API_AVAILABLE = 8,
 };
 
 //===========================================================================================================================
 /*!	@brief	Represents estimated risk calculated by a scoring algorithm. Range is 0-255. 255 is the highest risk.
 */
-typedef uint8_t		ENRiskScore;
+typedef uint8_t		ENRiskScore EN_API_AVAILABLE;
 enum
 {
-	ENRiskScoreMin = 0,
-	ENRiskScoreMax = 255,
+	ENRiskScoreMin EN_API_AVAILABLE = 0,
+	ENRiskScoreMax EN_API_AVAILABLE = 255,
 };
 
 //===========================================================================================================================
@@ -224,11 +227,11 @@
 */
 enum
 {
-	ENRiskWeightDefault		= 1,
-	ENRiskWeightDefaultV2	= 100,
-	ENRiskWeightMin			= 0,
-	ENRiskWeightMax			= 100,
-	ENRiskWeightMaxV2		= 250,
+	ENRiskWeightDefault		EN_API_AVAILABLE	= 1,
+	ENRiskWeightDefaultV2	EN_API_AVAILABLE_V2	= 100,
+	ENRiskWeightMin			EN_API_AVAILABLE	= 0,
+	ENRiskWeightMax			EN_API_AVAILABLE	= 100,
+	ENRiskWeightMaxV2		EN_API_AVAILABLE_V2	= 250,
 };
 
 //===========================================================================================================================
@@ -236,6 +239,7 @@
 // MARK: == Handlers ==
 
 /// Invoked when an operation completes. Error is nil for success or non-nil if an error occurred.
+EN_API_AVAILABLE
 typedef void ( ^ENErrorHandler )( NSError * _Nullable error );
 
 // MARK: -
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-07-30 18:53:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENManager.h	2020-08-13 13:11:36.000000000 -0400
@@ -18,19 +18,6 @@
 @class ENExposureInfo;
 
 //===========================================================================================================================
-/*!	@brief	Activities that occurred while the app wasn't running.
-*/
-typedef NS_OPTIONS( uint32_t, ENActivityFlags )
-{
-	/// The system detected an exposure. The app should call detectExposures to get an exposure summary.
-	ENActivityFlagsExposureDetected	= ( 1U << 0 ),
-	
-	/// Exposure Notification status changed, such as Bluetooth being turned off.
-	ENActivityFlagsStatusChanged	= ( 1U << 1 ),
-	
-}	EN_API_AVAILABLE_V2;
-
-//===========================================================================================================================
 /*!	@brief	Overall status of Exposure Notification on the system.
 */
 typedef NS_ENUM( NSInteger, ENStatus )
@@ -59,24 +46,17 @@
 
 	/// Exposure Notification is not available due to insufficient authorization.
 	ENStatusUnauthorized	= 6,
-};
+	
+}	EN_API_AVAILABLE;
 
 //===========================================================================================================================
 
-/// Invoked after the app is launched to report activities that occurred while the app wasn't running.
-EN_API_AVAILABLE_V2
-typedef void ( ^ENActivityHandler )( ENActivityFlags activityFlags );
-
 /// Invoked when getDiagnosisKeysWithCompletionHandler completes.
 /// If it completes successfully, keys will contain the Diagnosis Keys for this device and error will be nil.
 /// If it fails, keys will be nil and error indicates the reason it failed.
 EN_API_AVAILABLE
 typedef void ( ^ENGetDiagnosisKeysHandler )( NSArray <ENTemporaryExposureKey *> * _Nullable keys, NSError * _Nullable error );
 
-/// Invoked after requestPreAuthorizedDiagnosisKeys if the user allows it or if 24 hours passes without an allow or deny.
-EN_API_AVAILABLE_V2
-typedef void ( ^ENDiagnosisKeysAvailableHandler )( NSArray <ENTemporaryExposureKey *> *keys );
-
 /// Invoked when detecting exposures completes. It provides a summary of exposures.
 /// If it completes successfully, summary will contain a summary of exposures and error will be nil.
 /// If it fails, summary will be nil and error indicates the reason it failed.
@@ -132,10 +112,6 @@
 @property (readwrite, strong, nonatomic) dispatch_queue_t dispatchQueue;
 #endif
 
-/// Invoked when the app is launched for an activity while it wasn't running.
-/// When the app is launched, it should create an ENManager instance, set this handler, and then activate the manager.
-@property (readwrite, copy, nullable, nonatomic) ENActivityHandler activityHandler EN_API_AVAILABLE_V2;
-
 /// Overall status of Exposure Notification. KVO may be used to monitor for changes.
 @property (readonly, assign, nonatomic) ENStatus exposureNotificationStatus;
 
@@ -241,8 +217,6 @@
 	agreed to share this information.
 */
 
-@property (readwrite, copy, nullable, nonatomic) ENDiagnosisKeysAvailableHandler diagnosisKeysAvailableHandler;
-
 /// Requests the temporary exposure keys used by this device to share with a server.
 /// Each use of this API will present the user with system UI to authorize it.
 - (void) getDiagnosisKeysWithCompletionHandler:(ENGetDiagnosisKeysHandler) completionHandler;

```