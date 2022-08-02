#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/9426

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	2020-07-31 13:11:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	2020-08-13 13:11:02.000000000 -0400
@@ -16,7 +16,7 @@
 
 + (instancetype)placemarkWithLocation:(CLLocation *)location
                                  name:(nullable NSString *)name
-                        postalAddress:(nullable CNPostalAddress *)postalAddress API_AVAILABLE(ios(10.0), watchos(3.2));
+                        postalAddress:(nullable CNPostalAddress *)postalAddress API_AVAILABLE(ios(10.0), watchos(3.2), macos(11.0)) API_UNAVAILABLE(tvos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	2020-07-31 13:11:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	2020-08-13 13:10:48.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INCancelRideIntent : INIntent
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -28,7 +28,7 @@
  */
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @protocol INCancelRideIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2020-07-31 13:11:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2020-08-13 13:10:53.000000000 -0400
@@ -14,12 +14,12 @@
     INCancelRideIntentResponseCodeReady,
     INCancelRideIntentResponseCodeSuccess,
     INCancelRideIntentResponseCodeFailure,
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INCancelRideIntentResponse : INIntentResponse
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	2020-07-31 13:11:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	2020-08-13 13:10:56.000000000 -0400
@@ -7,10 +7,10 @@
 
 #import <Foundation/Foundation.h>
 
-#import <Intents/INChargingConnectorTypeOptions.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <Intents/INCarChargingConnectorType.h>
 
-@class INColor;
-@class INHeadUnit;
+@class INCarHeadUnit;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -20,34 +20,45 @@
 
 - (instancetype)init NS_UNAVAILABLE;
 
+// Instantiates an INCar object.
 - (instancetype)initWithCarIdentifier:(NSString *)carIdentifier
                           displayName:(nullable NSString *)displayName
-                                 year:(nullable NSNumber *)year
+                                 year:(nullable NSString *)year
                                  make:(nullable NSString *)make
                                 model:(nullable NSString *)model
-                                color:(nullable INColor *)color
-                             headUnit:(nullable INHeadUnit *)headUnit
-          supportedChargingConnectors:(INChargingConnectorTypeOptions)supportedChargingConnectors NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+                                color:(nullable CGColorRef)color
+                             headUnit:(nullable INCarHeadUnit *)headUnit
+          supportedChargingConnectors:(nullable NSArray<INCarChargingConnectorType> *)supportedChargingConnectors NS_DESIGNATED_INITIALIZER;
 
+// An identifier for the vehicles. Use this same value as the carIdentifier property of INGetCarPowerLevelStatusResponse. Do not use the VIN (or the equivalent code) as the identifier.
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *carIdentifier;
 
+// A user-defined display name for the vehicle that is expected to be set in the OEM app.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *displayName;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *year NS_REFINED_FOR_SWIFT;
+// Manufacturing year of the vehicle.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *year;
 
+// Make of the vehicle. Should be set by the OEM app. This is later used by Maps to be shown to the user.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *make;
 
+// Model name of the vehicle. Should be set by the OEM app. This is later used by Maps to be shown to the user.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *model;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INColor *color;
+// Color of the vehicle.
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) CGColorRef color;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INHeadUnit *headUnit;
+// A data structure containing the bluetooth identifier and the iAP 2 identifier of the head unit of the vehicle.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCarHeadUnit *headUnit;
 
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INChargingConnectorTypeOptions supportedChargingConnectors;
+// An array containing the supported charging connectors of a vehicle
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INCarChargingConnectorType> *supportedChargingConnectors;
 
-- (void)setMaximumPower:(NSMeasurement<NSUnitPower *> *)power forChargingConnectorType:(INChargingConnectorTypeOptions)chargingConnectorType;
+// Use this method to set the maximum supported power for each charging connector type a vehicle supports. This function can be called multiple times for different connector types.
+- (void)setMaximumPower:(NSMeasurement<NSUnitPower *> *)power forChargingConnectorType:(INCarChargingConnectorType)chargingConnectorType NS_SWIFT_NAME(setMaximumPower(_:for:));
 
-- (nullable NSMeasurement<NSUnitPower *> *)maximumPowerForChargingConnectorType:(INChargingConnectorTypeOptions)chargingConnectorType;
+// Use this method to read the maximum power set for each charging connector type.
+- (nullable NSMeasurement<NSUnitPower *> *)maximumPowerForChargingConnectorType:(INCarChargingConnectorType)chargingConnectorType NS_SWIFT_NAME(maximumPower(for:));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h	2020-08-13 13:10:59.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  INCarChargingConnectorType.h
+//  Intents
+//
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Intents/IntentsDefines.h>
+
+typedef NSString *INCarChargingConnectorType NS_TYPED_ENUM NS_SWIFT_NAME(INCar.ChargingConnectorType);
+
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeNone API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeJ1772 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS1 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS2 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCHAdeMO NS_SWIFT_NAME(INCarChargingConnectorType.chaDeMo) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeGBTAC NS_SWIFT_NAME(INCarChargingConnectorType.gbtAC) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeGBTDC NS_SWIFT_NAME(INCarChargingConnectorType.gbtDC) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeTesla API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeMennekes API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h	2020-08-13 13:10:58.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  INCarHeadUnit.h
+//  Intents
+//
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+API_UNAVAILABLE(macos, tvos)
+@interface INCarHeadUnit : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+// Instantiates an INHeadUnit object with the provided bluetooth identifier and iAP2 identifier.
+- (instancetype)initWithBluetoothIdentifier:(nullable NSString *)bluetoothIdentifier
+                             iAP2Identifier:(nullable NSString *)iAP2Identifier NS_DESIGNATED_INITIALIZER;
+
+// The bluetooth identifier for the head unit.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *bluetoothIdentifier;
+
+// The iAP2 identifier for the head unit.
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *iAP2Identifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INChargingConnectorTypeOptions.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INChargingConnectorTypeOptions.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INChargingConnectorTypeOptions.h	2020-07-31 13:11:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INChargingConnectorTypeOptions.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,26 +0,0 @@
-//
-//  INChargingConnectorTypeOptions.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#ifndef INChargingConnectorTypeOptions_h
-#define INChargingConnectorTypeOptions_h
-
-#import <Foundation/Foundation.h>
-#import <Intents/IntentsDefines.h>
-
-typedef NS_OPTIONS(NSUInteger, INChargingConnectorTypeOptions) {
-    INChargingConnectorTypeOptionNone = (1UL << 0),
-    INChargingConnectorTypeOptionJ1772 = (1UL << 1),
-    INChargingConnectorTypeOptionCCS1 = (1UL << 2),
-    INChargingConnectorTypeOptionCCS2 = (1UL << 3),
-    INChargingConnectorTypeOptionCHAdeMO = (1UL << 4),
-    INChargingConnectorTypeOptionGBTAC = (1UL << 5),
-    INChargingConnectorTypeOptionGBTDC = (1UL << 6),
-    INChargingConnectorTypeOptionTesla = (1UL << 7),
-    INChargingConnectorTypeOptionMennekes = (1UL << 8),
-} API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-
-#endif // INChargingConnectorTypeOptions_h
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h	2020-07-30 18:54:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h	2020-08-13 13:08:48.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Intents/INIntentResponse.h>
 
-#import <Intents/INChargingConnectorTypeOptions.h>
+#import <Intents/INCarChargingConnectorType.h>
 
 typedef NS_ENUM(NSInteger, INGetCarPowerLevelStatusIntentResponseCode) {
     INGetCarPowerLevelStatusIntentResponseCodeUnspecified = 0,
@@ -33,7 +33,7 @@
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INGetCarPowerLevelStatusIntentResponseCode code;
 
-// The unique string used to identify the car. This should be the same as INCar’s carIdentifier property.
+// An identifier for the vehicles. Use this same value as the carIdentifier property of INCar. Do not use the VIN (or the equivalent code) as the identifier.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *carIdentifier API_AVAILABLE(ios(14.0), watchos(7.0));
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *fuelPercentRemaining NS_REFINED_FOR_SWIFT;
@@ -47,41 +47,41 @@
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *minutesToFull NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(12.0), watchos(5.0));
 
-// The distance that the car can travel with full resources.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maxDistance API_AVAILABLE(ios(14.0), watchos(7.0));
+// The maximum distance a vehicle can travel with full resources. As the vehicle drives, this value can change over time as a result of driving characteristics.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maximumDistance API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// The distance that the car can travel on the remaining charge.
+// The maximum distance an electric vehicle can travel with the remaining charge.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *distanceRemainingElectric API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// The distance that the car can travel with full charge.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maxDistanceElectric API_AVAILABLE(ios(14.0), watchos(7.0));
+// The maximum distance an electric vehicle can travel on a full charge. This value can change overtime (and over several instances of the state of charge) as the vehicle drives.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maximumDistanceElectric API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// The distance that the car can travel on the remaining gasoline.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *distanceRemainingGasoline API_AVAILABLE(ios(14.0), watchos(7.0));
+// The maximum distance a vehicle can travel with the remaining fuel.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *distanceRemainingFuel API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// The distance that the car can travel with full tank of gasoline.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maxDistanceGasoline API_AVAILABLE(ios(14.0), watchos(7.0));
+// The maximum distance a vehicle can travel with full resources. As the vehicle drives, this value can change over time as a result of driving characteristics.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maximumDistanceFuel API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// The list of arguments used to calculate the car’s consumption.
+// A dictionary mapping NSStrings to serializable objects (NSString, NSNumber, NSArray, NSDictionary, or NSNull) that contains the OEM provided parameters for the consumption model used to calculate the vehicle’s energy consumption as the user drives. The keys of this dictionary describe the parameters that fit into the consumption model of the electric vehicle. The values of this dictionary represent the parameter values. model_id is a mandatory key in this dictionary.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDictionary<NSString *, id> *consumptionFormulaArguments API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// The list of arguments used to calculate the time it will take to charge the car.
+// A dictionary mapping NSStrings to serializable objects (NSString, NSNumber, NSArray, NSDictionary, or NSNull) that contains OEM provided parameters for the charging model that is used to calculate the duration of charging at a station. The keys of this dictionary describe the parameters that fit into the Charging model of the electric vehicle. The values of this dictionary represent the parameter values. model_id is a mandatory key in this dictionary.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDictionary<NSString *, id> *chargingFormulaArguments API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// The date of when the update to the car's power level happened.
+// A time stamp for an instance of the state of charge. This time stamp should ideally indicate when the actual state of charge was captured from the vehicle.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *dateOfLastStateUpdate API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// If isCharging is set, this property should contain the active connector that is currently being used to charge the car.
-@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INChargingConnectorTypeOptions activeConnector API_AVAILABLE(ios(14.0), watchos(7.0));
+// The current connector being used to deliver charge to the vehicle’s battery. If isCharging is set, this property should contain the active connector that is currently being used to charge the vehicle.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCarChargingConnectorType activeConnector API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// Maximum battery capacity.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *maxBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
+// The maximum rated capacity of the vehicle’s battery. maximumBatteryCapacity should be set such that maximumBatteryCapacity >= currentBatteryCapacity >= minimumBatteryCapacity.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *maximumBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// Current battery capacity.
+// The current capacity of the battery. currentBatteryCapacity should be set such that maximumBatteryCapacity >= currentBatteryCapacity >= minimumBatteryCapacity.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *currentBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
 
-// Minimum battery capacity. Used to display to the user as the minimum (not to be confused with the absolute 0 Wh)
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *minBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
+// Minimum battery capacity. Used to display to the user as the minimum (not to be confused with the absolute 0 Wh). This represents the value that is displayed to the driver as 0% battery. minimumBatteryCapacity should be set such that maximumBatteryCapacity >= currentBatteryCapacity >= minimumBatteryCapacity.
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *minimumBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2020-07-31 13:11:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2020-08-13 13:11:02.000000000 -0400
@@ -69,7 +69,7 @@
 @end
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macosx)
+API_UNAVAILABLE(macos, tvos)
 @protocol INGetRideStatusIntentResponseObserver <NSObject>
 
 - (void)getRideStatusResponseDidUpdate:(INGetRideStatusIntentResponse *)response NS_SWIFT_NAME(didUpdate(getRideStatus:));
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INHeadUnit.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INHeadUnit.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INHeadUnit.h	2020-07-31 13:11:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INHeadUnit.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,27 +0,0 @@
-//
-//  INHeadUnit.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INHeadUnit : NSObject <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithBluetoothIdentifier:(nullable NSString *)bluetoothIdentifier
-                             iap2Identifier:(nullable NSString *)iap2Identifier NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *bluetoothIdentifier;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *iap2Identifier;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h	2020-07-31 13:11:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h	2020-08-13 13:10:52.000000000 -0400
@@ -11,8 +11,8 @@
 
 @interface INIntentResolutionResult (Custom)
 
-+ (instancetype)unsupportedWithReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0));
-+ (instancetype)confirmationRequiredWithItemToConfirm:(id)itemToConfirm forReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0));
++ (instancetype)unsupportedWithReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0), tvos(14.0));
++ (instancetype)confirmationRequiredWithItemToConfirm:(id)itemToConfirm forReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0), tvos(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h	2020-07-31 13:11:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h	2020-08-13 13:11:02.000000000 -0400
@@ -33,6 +33,7 @@
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INListCarsIntentResponseCode code;
 
+// An array of INCar objects representing a user’s electric vehicles. These vehicles should potentially respond to an INGetCarPowerLevelStatusIntent request so that the user can navigate with one of these vehicles in Maps.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INCar *> *cars;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	2020-07-31 13:11:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	2020-08-13 13:10:52.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INSendRideFeedbackIntent : INIntent
 
 - (id)init NS_UNAVAILABLE;
@@ -31,7 +31,7 @@
  */
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @protocol INSendRideFeedbackIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	2020-07-31 13:11:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	2020-08-13 13:10:55.000000000 -0400
@@ -12,12 +12,12 @@
     INSendRideFeedbackIntentResponseCodeReady,
     INSendRideFeedbackIntentResponseCodeSuccess,
     INSendRideFeedbackIntentResponseCodeFailure,
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos)
+API_UNAVAILABLE(watchos, macos, tvos)
 @interface INSendRideFeedbackIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-07-31 13:11:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-08-13 13:10:59.000000000 -0400
@@ -17,9 +17,8 @@
     INShortcutAvailabilityOptionSleepMusic = (1UL << 2),
     INShortcutAvailabilityOptionSleepPodcasts = (1UL << 3),
     INShortcutAvailabilityOptionSleepReading = (1UL << 4),
-    INShortcutAvailabilityOptionSleepPrepareForTomorrow API_DEPRECATED("Use INShortcutAvailabilityOptionSleepWrapUpYourDay instead", ios(14.0, 14.0), watchos(7.0, 7.0)) = (1UL << 5),
+    INShortcutAvailabilityOptionSleepWrapUpYourDay = (1UL << 5),
     INShortcutAvailabilityOptionSleepYogaAndStretching = (1UL << 6),
-    INShortcutAvailabilityOptionSleepWrapUpYourDay = (1UL << 7),
 } API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INShortcutAvailabilityOptions_h
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2020-07-30 17:28:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2020-08-13 03:24:29.000000000 -0400
@@ -1,5 +1,7 @@
 ---
 Classes:
+- Name: INCarHeadUnit
+  SwiftName: INCar.HeadUnit
 - Name: INMediaDestination
   SwiftBridge: INMediaDestination
   SwiftName: INMediaDestinationReference
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2020-07-31 13:06:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2020-08-13 07:33:00.000000000 -0400
@@ -42,13 +42,14 @@
 #import <Intents/INCarAirCirculationModeResolutionResult.h>
 #import <Intents/INCarAudioSource.h>
 #import <Intents/INCarAudioSourceResolutionResult.h>
+#import <Intents/INCarChargingConnectorType.h>
 #import <Intents/INCarDefroster.h>
 #import <Intents/INCarDefrosterResolutionResult.h>
+#import <Intents/INCarHeadUnit.h>
 #import <Intents/INCarSeat.h>
 #import <Intents/INCarSeatResolutionResult.h>
 #import <Intents/INCarSignalOptions.h>
 #import <Intents/INCarSignalOptionsResolutionResult.h>
-#import <Intents/INChargingConnectorTypeOptions.h>
 #import <Intents/INCurrencyAmountResolutionResult.h>
 #import <Intents/INDateSearchType.h>
 #import <Intents/INDateSearchTypeResolutionResult.h>
@@ -57,7 +58,6 @@
 #import <Intents/INDeleteTasksTaskResolutionResult.h>
 #import <Intents/INFileResolutionResult.h>
 #import <Intents/INFlight.h>
-#import <Intents/INHeadUnit.h>
 #import <Intents/INLocationSearchType.h>
 #import <Intents/INLocationSearchTypeResolutionResult.h>
 #import <Intents/INMediaAffinityType.h>

```