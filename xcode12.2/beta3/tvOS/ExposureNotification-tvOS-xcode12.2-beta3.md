#ExposureNotification.framework

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h /Applications/Xcode_12.2.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h
--- /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-09-24 04:14:15.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExposureNotification.framework/Headers/ENCommon.h	2020-10-08 11:55:31.000000000 -0400
@@ -45,6 +45,10 @@
 /// Indicates the platforms this API is available for version 2 of the API and exports the symbol via the framework.
 #define EN_API_AVAILABLE_EXPORT_V2	EN_API_AVAILABLE_V2 __attribute__( ( visibility( "default" ) ) )
 
+/// Converts value to string
+#define ENStringify( X )            # X
+#define ENStringifyExpansion( X )   ENStringify( X )
+
 //===========================================================================================================================
 // MARK: -
 // MARK: == Errors ==
@@ -140,7 +144,7 @@
 //===========================================================================================================================
 /*!	@brief	The value used when days since onset of symptoms is unspecified.
 */
-EN_API_AVAILABLE_V2
+API_DEPRECATED( "Server must provide keys with days_since_onset_of_symptoms set.", ios( 14.0, 14.2 ) )
 static const NSInteger ENDaysSinceOnsetOfSymptomsUnknown = NSIntegerMax;
 
 //===========================================================================================================================
@@ -268,7 +272,7 @@
 @property (readwrite, assign, nonatomic) double otherDurationWeight EN_API_AVAILABLE_V2;
 
 /// Maps daysSinceOnsetOfSymptoms to infectiousness. Must be configured if using V2 scoring.
-/// Key is a daysSinceOnsetOfSymptoms: -14 to 14 and ENDaysSinceOnsetOfSymptomsUnknown. Value is an ENInfectiousness.
+/// Key is a daysSinceOnsetOfSymptoms: -14 to 14. Value is an ENInfectiousness.
 /// Defaults to ENInfectiousnessNone for days not specified.
 /// If a value is set to ENInfectiousnessNone, diagnosis keys for it should be ignored.
 @property (readwrite, copy, nonatomic, nullable) NSDictionary <NSNumber *, NSNumber *> *infectiousnessForDaysSinceOnsetOfSymptoms EN_API_AVAILABLE_V2;

```