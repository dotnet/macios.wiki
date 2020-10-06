#Intents.framework
## Alex
``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	2020-08-21 13:03:42.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	2020-09-13 14:47:18.000000000 -0400
@@ -28,7 +28,7 @@
                                 model:(nullable NSString *)model
                                 color:(nullable CGColorRef)color
                              headUnit:(nullable INCarHeadUnit *)headUnit
-          supportedChargingConnectors:(nullable NSArray<INCarChargingConnectorType> *)supportedChargingConnectors NS_DESIGNATED_INITIALIZER;
+          supportedChargingConnectors:(NSArray<INCarChargingConnectorType> *)supportedChargingConnectors NS_DESIGNATED_INITIALIZER;
 
 // An identifier for the vehicles. Use this same value as the carIdentifier property of INGetCarPowerLevelStatusResponse. Do not use the VIN (or the equivalent code) as the identifier.
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *carIdentifier;
@@ -52,7 +52,7 @@
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCarHeadUnit *headUnit;
 
 // An array containing the supported charging connectors of a vehicle
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INCarChargingConnectorType> *supportedChargingConnectors;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSArray<INCarChargingConnectorType> *supportedChargingConnectors;
 
 // Use this method to set the maximum supported power for each charging connector type a vehicle supports. This function can be called multiple times for different connector types.
 - (void)setMaximumPower:(NSMeasurement<NSUnitPower *> *)power forChargingConnectorType:(INCarChargingConnectorType)chargingConnectorType NS_SWIFT_NAME(setMaximumPower(_:for:));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h	2020-08-21 13:03:46.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h	2020-09-13 14:47:22.000000000 -0400
@@ -10,10 +10,9 @@
 
 typedef NSString *INCarChargingConnectorType NS_TYPED_ENUM NS_SWIFT_NAME(INCar.ChargingConnectorType);
 
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeNone API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeJ1772 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS1 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS2 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeJ1772 NS_SWIFT_NAME(INCarChargingConnectorType.j1772) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS1 NS_SWIFT_NAME(INCarChargingConnectorType.ccs1) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS2 NS_SWIFT_NAME(INCarChargingConnectorType.ccs2) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCHAdeMO NS_SWIFT_NAME(INCarChargingConnectorType.chaDeMo) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeGBTAC NS_SWIFT_NAME(INCarChargingConnectorType.gbtAC) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeGBTDC NS_SWIFT_NAME(INCarChargingConnectorType.gbtDC) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h	2020-08-21 13:03:39.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,30 +0,0 @@
-//
-//  INColor.h
-//  Intents
-//
-//  Copyright (c) 2016-2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INColor : NSObject <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithRed:(double)red
-                      green:(double)green
-                       blue:(double)blue NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) double red;
-
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) double green;
-
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) double blue;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2020-09-13 14:52:33.000000000 -0400
@@ -52,7 +52,6 @@
 #import <Intents/INRecurrenceRule.h>
 #import <Intents/INSpeakableString.h>
 #import <Intents/INFile.h>
-#import <Intents/INColor.h>
 
 // Common Resolution Results
 #import <Intents/INBooleanResolutionResult.h>

```