#ExposureNotification.framework
## Alex

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-05-02 22:40:03.000000000 -0400
+++ /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-06-04 08:27:28.000000000 -0400
@@ -31,7 +31,7 @@
 #endif
 
 /// Indicates the platforms this API is available. Used for non-exportable items, such as typedefs.
-#define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.5 ) ) API_UNAVAILABLE( macos, tvos, watchos )
+#define EN_API_AVAILABLE			API_AVAILABLE( ios( 13.5 ) ) API_UNAVAILABLE(macos, tvos, watchos)
 
 /// Indicates the platforms this API is available and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT		EN_API_AVAILABLE __attribute__( ( visibility( "default" ) ) )
@@ -79,6 +79,11 @@
 	may report higher attenuation (i.e. weaker received signal) even though the individuals are very close together.
 */
 typedef uint8_t		ENAttenuation;
+enum
+{
+	ENAttenuationMin = 0,
+	ENAttenuationMax = 0xFF,
+};
 
 //===========================================================================================================================
 /*!	@brief	Indicates the status of authorization for the app.
@@ -116,16 +121,41 @@
 /*!	@brief	Represents a risk level, ranging from 0-7.
 */
 typedef uint8_t		ENRiskLevel;
+enum
+{
+	ENRiskLevelMin = 0,
+	ENRiskLevelMax = 7,
+};
 
 //===========================================================================================================================
-/*!	@brief	The value, ranging from 1 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameters.
+/*!	@brief	The value, ranging from 0 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameters.
 */
 typedef uint8_t		ENRiskLevelValue;
+enum
+{
+	ENRiskLevelValueMin = 0,
+	ENRiskLevelValueMax = 8,
+};
 
 //===========================================================================================================================
-/*!	@brief	Represents estimated risk calculated by a scoring algorithm. Range is 1-8. 8 is the highest risk.
+/*!	@brief	Represents estimated risk calculated by a scoring algorithm. Range is 0-255. 255 is the highest risk.
 */
 typedef uint8_t		ENRiskScore;
+enum
+{
+	ENRiskScoreMin = 0,
+	ENRiskScoreMax = 255,
+};
+
+//===========================================================================================================================
+/*!	@brief	Constants for risk weights.
+*/
+enum
+{
+	ENRiskWeightDefault	= 1,
+	ENRiskWeightMin		= 0,
+	ENRiskWeightMax		= 100,
+};
 
 //===========================================================================================================================
 // MARK: -
@@ -151,7 +181,7 @@
 	-	Attenuation (measured by API) - Minimum bluetooth signal strength attenuation (Tx Power - RSSI).
 	
 	Risk Level Value:
-	The value, ranging from 1 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameter.  
+	The value, ranging from 0 to 8, that the app assigns to each Risk Level in each of the Risk Level Parameter.  
 	
 	Risk Level:
 	The eight “buckets” assigned to each Risk Level Parameter.
@@ -161,16 +191,14 @@
 	
 	These parameters are used to calculate a risk for each exposure incident using the following forumula:
 	
-	Sum = 
-		( attenuationLevelValue * attenuationWeight ) + 
-		( daysSinceLastExposureLevelValue * daysSinceLastExposureWeight ) + 
-		( durationLevelValue * durationWeight ) + 
+	TotalRiskScore = 
+		( attenuationLevelValue * attenuationWeight ) *
+		( daysSinceLastExposureLevelValue * daysSinceLastExposureWeight ) *
+		( durationLevelValue * durationWeight ) *
 		( transmissionRiskLevelValue * transmissionRiskWeight )
-	TotalRiskScore = Sum / ( attenuationWeight + daysSinceLastExposureWeight + durationWeight + transmissionRiskWeight )
 	
-	Level values are in the range 1-8.
+	Level values are in the range 0-8.
 	Weights must be in the range 0-100.
-	TotalRiskScore will be in the range 1-8.
 */
 EN_API_AVAILABLE_EXPORT
 @interface ENExposureConfiguration : NSObject
@@ -178,9 +206,15 @@
 /// Metadata associated with the configuration.
 @property (readwrite, copy, nullable, nonatomic) NSDictionary *		metadata;
 
-/// Minimum risk score. Excludes exposure incidents with scores lower than this. Defaults to no minimum.
+/// Minimum risk score. Excludes exposure incidents with scores lower than this. Capped to ENRiskScore range.
 @property (readwrite, assign, nonatomic) ENRiskScore				minimumRiskScore;
 
+/// Minimum risk score. Excludes exposure incidents with scores lower than this. Full range and not capped to ENRiskScore.
+@property (readwrite, assign, nonatomic) double						minimumRiskScoreFullRange;
+
+/// Thresholds for calculating attenuationDurations. Array index 0 is X. Array index 1 is Y. Defaults to [50, 70].
+@property (readonly, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurationThresholds;
+
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@brief	Level values for attenuation buckets. Must contain a value for each bucket as defined below:
 	
@@ -258,11 +292,13 @@
 @interface ENExposureInfo : NSObject
 
 /// Array of durations in seconds at certain radio signal attenuations.
-/// Array index 0: Sum of durations for this exposure when attenuation was <= 50.
-/// Array index 1: Sum of durations for this exposure when attenuation was > 50.
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
+/// Array index 0: Sum of durations for this exposure when attenuation was A <= X.
+/// Array index 1: Sum of durations for this exposure when attenuation was X > A <= Y.
+/// Array index 2: Sum of durations for this exposure when attenuation was A > Y.
+/// X and Y come from the attenuationDurationThresholds on the configuration object.
+@property (readonly, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
 
-/// Attenuation value of the peer device when exposure occurred.
+/// Duration-weighted average of the attenuations associated with this exposure.
 @property (readonly, assign, nonatomic) ENAttenuation				attenuationValue;
 
 /// Date when the exposure occurred. This may have reduced precision, such as within 1 day of the actual time.
@@ -274,9 +310,12 @@
 /// Metadata associated with the exposure.
 @property (readonly, copy, nullable, nonatomic) NSDictionary *		metadata;
 
-/// Indicates the total risk calculated for this exposure incident.
+/// Indicates the total risk calculated for this exposure incident. Capped to ENRiskScore range.
 @property (readonly, assign, nonatomic) ENRiskScore					totalRiskScore;
 
+/// Indicates the total risk calculated for this exposure incident. Full range and not capped to ENRiskScore.
+@property (readonly, assign, nonatomic) double						totalRiskScoreFullRange;
+
 /// Indicates the transmission risk associated with the diagnosis key.
 @property (readonly, assign, nonatomic) ENRiskLevel					transmissionRiskLevel;
 
@@ -289,10 +328,11 @@
 @interface ENExposureDetectionSummary : NSObject
 
 /// Array of durations in seconds at certain radio signal attenuations.
-/// Array index 0: Sum of durations for all exposures when attenuation was <= 50.
-/// Array index 1: Sum of durations for all exposures when attenuation was > 50.
+/// Array index 0: Sum of durations for all exposures when attenuation was A <= X.
+/// Array index 1: Sum of durations for all exposures when attenuation was X > A <= Y.
+/// Array index 2: Sum of durations for all exposures when attenuation was A > Y.
 /// These durations are aggregated across all exposures and capped at 30 minutes.
-@property (readwrite, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
+@property (readonly, copy, nonatomic) NSArray <NSNumber *> *		attenuationDurations;
 
 /// Number of days since the most recent exposure. 0 = today, 1 = yesterday, etc. Only valid if matchedKeyCount > 0.
 @property (readonly, assign, nonatomic) NSInteger					daysSinceLastExposure;
@@ -303,9 +343,15 @@
 /// Highest risk score of all exposure incidents.
 @property (readonly, assign, nonatomic) ENRiskScore					maximumRiskScore;
 
+/// Highest risk score of all exposure incidents.
+@property (readonly, assign, nonatomic) double						maximumRiskScoreFullRange;
+
 /// Metadata associated with the summary.
 @property (readonly, copy, nullable, nonatomic) NSDictionary *		metadata;
 
+/// Sum of risk scores for all exposures. Summed using the full range risk scores before capping to ENRiskScore.
+@property (readonly, assign, nonatomic) double						riskScoreSumFullRange;
+
 @end
 
 //===========================================================================================================================

```