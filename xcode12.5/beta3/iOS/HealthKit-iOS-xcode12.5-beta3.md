# HealthKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h	2021-02-15 03:56:46.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h	2021-02-25 08:28:42.000000000 -0500
@@ -21,16 +21,7 @@
 HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierMedicationRecord API_AVAILABLE(ios(12.0), watchos(5.0));
 HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierProcedureRecord API_AVAILABLE(ios(12.0), watchos(5.0));
 HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierVitalSignRecord API_AVAILABLE(ios(12.0), watchos(5.0));
-#if HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
-HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierDeviceRecord API_AVAILABLE(ios(14.0), watchos(7.0));
-#endif // HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
-#if HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
-HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierCarePlanRecord API_AVAILABLE(ios(14.0), watchos(7.0));
-#endif // HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
 HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierCoverageRecord API_AVAILABLE(ios(14.0), watchos(7.0));
-#if HK_ENABLE_CHR_LIFESTYLE
-HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierSocialHistoryRecord API_AVAILABLE(ios(14.0), watchos(7.0));
-#endif // HK_ENABLE_CHR_LIFESTYLE
 
 @interface HKObjectType (ClinicalType)
 + (nullable HKClinicalType *)clinicalTypeForIdentifier:(HKClinicalTypeIdentifier)identifier API_AVAILABLE(ios(12.0), watchos(5.0));
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h	2021-02-15 03:56:47.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h	2021-02-25 08:28:43.000000000 -0500
@@ -15,15 +15,8 @@
 typedef NSString * HKFHIRResourceType NS_TYPED_ENUM API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos);
 
 HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeAllergyIntolerance API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos);
-#if HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
-HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeCarePlan API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos);
-#endif //HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
 HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeCondition API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos);
 HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeCoverage API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos);
-#if HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
-HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeDevice API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos);
-HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeGoal API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos);
-#endif //HK_ENABLE_CHR_ADDITIONAL_DSTU2_TYPES
 HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeImmunization API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos);
 HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeMedicationDispense API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos);
 HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeMedicationOrder API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos);

```