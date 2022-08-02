#Intents.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/CLPlacemark+IntentsAdditions.h	2020-08-10 13:39:53.000000000 -0400
@@ -16,7 +16,7 @@
 
 + (instancetype)placemarkWithLocation:(CLLocation *)location
                                  name:(nullable NSString *)name
-                        postalAddress:(nullable CNPostalAddress *)postalAddress API_AVAILABLE(ios(10.0), watchos(3.2), macos(11.0)) API_UNAVAILABLE(tvos);
+                        postalAddress:(nullable CNPostalAddress *)postalAddress API_AVAILABLE(ios(10.0), watchos(3.2));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntent.h	2020-08-21 13:03:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntent.h	2020-08-10 13:39:42.000000000 -0400
@@ -18,8 +18,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INAddMediaIntent : INIntent
 
 - (instancetype)initWithMediaItems:(nullable NSArray<INMediaItem *> *)mediaItems
@@ -41,8 +41,8 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @protocol INAddMediaIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntentResponse.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaIntentResponse.h	2020-08-10 13:39:53.000000000 -0400
@@ -15,12 +15,12 @@
     INAddMediaIntentResponseCodeHandleInApp API_UNAVAILABLE(watchos),
     INAddMediaIntentResponseCodeFailure,
     INAddMediaIntentResponseCodeFailureRequiringAppLaunch,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INAddMediaIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaDestinationResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaDestinationResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaDestinationResolutionResult.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaDestinationResolutionResult.h	2020-08-10 13:39:44.000000000 -0400
@@ -9,13 +9,12 @@
 
 typedef NS_ENUM(NSInteger, INAddMediaMediaDestinationUnsupportedReason) {
     INAddMediaMediaDestinationUnsupportedReasonPlaylistNameNotFound = 1,
-    INAddMediaMediaDestinationUnsupportedReasonPlaylistNotEditable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INAddMediaMediaDestinationResolutionResult : INMediaDestinationResolutionResult
 
 + (instancetype)unsupportedForReason:(INAddMediaMediaDestinationUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAddMediaMediaItemResolutionResult.h	2020-08-10 13:39:52.000000000 -0400
@@ -14,19 +14,14 @@
     INAddMediaMediaItemUnsupportedReasonExplicitContentSettings,
     INAddMediaMediaItemUnsupportedReasonCellularDataSettings,
     INAddMediaMediaItemUnsupportedReasonRestrictedContent,
-    INAddMediaMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-    INAddMediaMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INAddMediaMediaItemResolutionResult : INMediaItemResolutionResult
 
-// Convenience method to return multiple success resolution results for an array of INMediaItems
-+ (NSArray<INAddMediaMediaItemResolutionResult *> *)successesWithResolvedMediaItems:(NSArray<INMediaItem *> *)resolvedMediaItems NS_SWIFT_NAME(successes(with:));
-
 + (instancetype)unsupportedForReason:(INAddMediaMediaItemUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
 
 - (instancetype)initWithMediaItemResolutionResult:(INMediaItemResolutionResult *)mediaItemResolutionResult;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirline.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirline.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirline.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirline.h	2020-08-10 13:39:51.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INAirline : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirport.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirport.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirport.h	2020-08-13 13:16:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirport.h	2020-08-10 13:39:42.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INAirport : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirportGate.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirportGate.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirportGate.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirportGate.h	2020-08-10 13:39:47.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INAirportGate : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatReservation.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatReservation.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,39 +0,0 @@
-//
-//  INBoatReservation.h
-//  Intents
-//
-//  Copyright (c) 2016-2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <Intents/INReservation.h>
-
-@class INBoatTrip;
-@class INReservation;
-@class INSeat;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0))
-API_UNAVAILABLE(tvos)
-@interface INBoatReservation : INReservation <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
-                         reservedSeat:(nullable INSeat *)reservedSeat
-                             boatTrip:(nullable INBoatTrip *)boatTrip NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSeat *reservedSeat;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INBoatTrip *boatTrip;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatTrip.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatTrip.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatTrip.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBoatTrip.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,42 +0,0 @@
-//
-//  INBoatTrip.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-@class CLPlacemark;
-@class INDateComponentsRange;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0))
-API_UNAVAILABLE(tvos)
-@interface INBoatTrip : NSObject <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithProvider:(nullable NSString *)provider
-                        boatName:(nullable NSString *)boatName
-                      boatNumber:(nullable NSString *)boatNumber
-                    tripDuration:(INDateComponentsRange *)tripDuration
-   departureBoatTerminalLocation:(CLPlacemark *)departureBoatTerminalLocation
-     arrivalBoatTerminalLocation:(CLPlacemark *)arrivalBoatTerminalLocation NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *provider;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *boatName;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *boatNumber;
-
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *tripDuration;
-
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *departureBoatTerminalLocation;
-
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *arrivalBoatTerminalLocation;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h	2020-08-21 12:59:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntent.h	2020-08-10 13:39:51.000000000 -0400
@@ -22,7 +22,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INBookRestaurantReservationIntent : INIntent <NSCopying>
 
 - (instancetype)initWithRestaurant:(INRestaurant *)restaurant
@@ -46,7 +46,7 @@
 @class INBookRestaurantReservationIntentResponse;
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @protocol INBookRestaurantReservationIntentHandling <NSObject>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBookRestaurantReservationIntentResponse.h	2020-08-10 13:39:53.000000000 -0400
@@ -23,7 +23,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INBookRestaurantReservationIntentResponse : INIntentResponse
 
 - (instancetype)initWithCode:(INBookRestaurantReservationIntentCode)code userActivity:(nullable NSUserActivity *)userActivity;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBooleanResolutionResult.h	2020-08-10 13:39:50.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INBooleanResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed with a given value. The resolvedValue need not be identical to the input value. If the app extension wants to continue with a 'nil' value, it must use +notRequired.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusReservation.h	2020-08-13 13:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusReservation.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,39 +0,0 @@
-//
-//  INBusReservation.h
-//  Intents
-//
-//  Copyright (c) 2016-2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <Intents/INReservation.h>
-
-@class INBusTrip;
-@class INReservation;
-@class INSeat;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0))
-API_UNAVAILABLE(tvos)
-@interface INBusReservation : INReservation <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
-                         reservedSeat:(nullable INSeat *)reservedSeat
-                              busTrip:(nullable INBusTrip *)busTrip NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSeat *reservedSeat;
-
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) INBusTrip *busTrip;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusTrip.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusTrip.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusTrip.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INBusTrip.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,48 +0,0 @@
-//
-//  INBusTrip.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-@class CLPlacemark;
-@class INDateComponentsRange;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0))
-API_UNAVAILABLE(tvos)
-@interface INBusTrip : NSObject <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithProvider:(nullable NSString *)provider
-                         busName:(nullable NSString *)busName
-                       busNumber:(nullable NSString *)busNumber
-                    tripDuration:(INDateComponentsRange *)tripDuration
-        departureBusStopLocation:(CLPlacemark *)departureBusStopLocation
-               departurePlatform:(nullable NSString *)departurePlatform
-          arrivalBusStopLocation:(CLPlacemark *)arrivalBusStopLocation
-                 arrivalPlatform:(nullable NSString *)arrivalPlatform NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *provider;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *busName;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *busNumber;
-
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *tripDuration;
-
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *departureBusStopLocation;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *departurePlatform;
-
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *arrivalBusStopLocation;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *arrivalPlatform;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,35 +0,0 @@
-//
-//  INCallRecordFilter.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-#import <Intents/INCallCapability.h>
-#import <Intents/INCallRecordTypeOptions.h>
-
-@class INPerson;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INCallRecordFilter : NSObject <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithParticipants:(nullable NSArray<INPerson *> *)participants
-                           callTypes:(INCallRecordTypeOptions)callTypes
-                      callCapability:(INCallCapability)callCapability NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *participants;
-
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordTypeOptions callTypes;
-
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h	2020-08-13 13:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,30 +0,0 @@
-//
-//  INCallRecordResolutionResult.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Intents/INIntentResolutionResult.h>
-
-@class INCallRecord;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(11.0), watchos(4.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INCallRecordResolutionResult : INIntentResolutionResult
-
-// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCallRecord. The resolvedCallRecord can be different than the original INCallRecord. This allows app extensions to apply business logic constraints.
-// Use +notRequired to continue with a 'nil' value.
-+ (instancetype)successWithResolvedCallRecord:(INCallRecord *)resolvedCallRecord NS_SWIFT_NAME(success(with:));
-
-// This resolution result is to ask Siri to disambiguate between the provided INCallRecord.
-+ (instancetype)disambiguationWithCallRecordsToDisambiguate:(NSArray<INCallRecord *> *)callRecordsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
-
-// This resolution result is to ask Siri to confirm if this is the callRecord with which the user wants to continue.
-+ (instancetype)confirmationRequiredWithCallRecordToConfirm:(nullable INCallRecord *)callRecordToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntent.h	2020-08-10 13:39:40.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos, tvos)
+API_UNAVAILABLE(watchos, macos)
 @interface INCancelRideIntent : INIntent
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -28,7 +28,7 @@
  */
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos, tvos)
+API_UNAVAILABLE(watchos, macos)
 @protocol INCancelRideIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelRideIntentResponse.h	2020-08-10 13:39:45.000000000 -0400
@@ -14,12 +14,12 @@
     INCancelRideIntentResponseCodeReady,
     INCancelRideIntentResponseCodeSuccess,
     INCancelRideIntentResponseCodeFailure,
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos, tvos)
+API_UNAVAILABLE(watchos, macos)
 @interface INCancelRideIntentResponse : INIntentResponse
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCancelWorkoutIntentResponse.h	2020-08-10 13:39:47.000000000 -0400
@@ -10,7 +10,7 @@
 typedef NS_ENUM(NSInteger, INCancelWorkoutIntentResponseCode) {
     INCancelWorkoutIntentResponseCodeUnspecified = 0,
     INCancelWorkoutIntentResponseCodeReady,
-    INCancelWorkoutIntentResponseCodeContinueInApp,
+    INCancelWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INCancelWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INCancelWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INCancelWorkoutIntentResponseCodeFailure,
     INCancelWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INCancelWorkoutIntentResponseCodeFailureNoMatchingWorkout,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,65 +0,0 @@
-//
-//  INCar.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-#import <CoreGraphics/CoreGraphics.h>
-#import <Intents/INCarChargingConnectorType.h>
-
-@class INCarHeadUnit;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INCar : NSObject <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-// Instantiates an INCar object.
-- (instancetype)initWithCarIdentifier:(NSString *)carIdentifier
-                          displayName:(nullable NSString *)displayName
-                                 year:(nullable NSString *)year
-                                 make:(nullable NSString *)make
-                                model:(nullable NSString *)model
-                                color:(nullable CGColorRef)color
-                             headUnit:(nullable INCarHeadUnit *)headUnit
-          supportedChargingConnectors:(nullable NSArray<INCarChargingConnectorType> *)supportedChargingConnectors NS_DESIGNATED_INITIALIZER;
-
-// An identifier for the vehicles. Use this same value as the carIdentifier property of INGetCarPowerLevelStatusResponse. Do not use the VIN (or the equivalent code) as the identifier.
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *carIdentifier;
-
-// A user-defined display name for the vehicle that is expected to be set in the OEM app.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *displayName;
-
-// Manufacturing year of the vehicle.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *year;
-
-// Make of the vehicle. Should be set by the OEM app. This is later used by Maps to be shown to the user.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *make;
-
-// Model name of the vehicle. Should be set by the OEM app. This is later used by Maps to be shown to the user.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *model;
-
-// Color of the vehicle.
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) CGColorRef color;
-
-// A data structure containing the bluetooth identifier and the iAP 2 identifier of the head unit of the vehicle.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCarHeadUnit *headUnit;
-
-// An array containing the supported charging connectors of a vehicle
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INCarChargingConnectorType> *supportedChargingConnectors;
-
-// Use this method to set the maximum supported power for each charging connector type a vehicle supports. This function can be called multiple times for different connector types.
-- (void)setMaximumPower:(NSMeasurement<NSUnitPower *> *)power forChargingConnectorType:(INCarChargingConnectorType)chargingConnectorType NS_SWIFT_NAME(setMaximumPower(_:for:));
-
-// Use this method to read the maximum power set for each charging connector type.
-- (nullable NSMeasurement<NSUnitPower *> *)maximumPowerForChargingConnectorType:(INCarChargingConnectorType)chargingConnectorType NS_SWIFT_NAME(maximumPower(for:));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarChargingConnectorType.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,21 +0,0 @@
-//
-//  INCarChargingConnectorType.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <Intents/IntentsDefines.h>
-
-typedef NSString *INCarChargingConnectorType NS_TYPED_ENUM NS_SWIFT_NAME(INCar.ChargingConnectorType);
-
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeNone API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeJ1772 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS1 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCCS2 API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeCHAdeMO NS_SWIFT_NAME(INCarChargingConnectorType.chaDeMo) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeGBTAC NS_SWIFT_NAME(INCarChargingConnectorType.gbtAC) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeGBTDC NS_SWIFT_NAME(INCarChargingConnectorType.gbtDC) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeTesla API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-INTENTS_EXTERN INCarChargingConnectorType const INCarChargingConnectorTypeMennekes API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCarHeadUnit.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,30 +0,0 @@
-//
-//  INCarHeadUnit.h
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
-@interface INCarHeadUnit : NSObject <NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-// Instantiates an INHeadUnit object with the provided bluetooth identifier and iAP2 identifier.
-- (instancetype)initWithBluetoothIdentifier:(nullable NSString *)bluetoothIdentifier
-                             iAP2Identifier:(nullable NSString *)iAP2Identifier NS_DESIGNATED_INITIALIZER;
-
-// The bluetooth identifier for the head unit.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *bluetoothIdentifier;
-
-// The iAP2 identifier for the head unit.
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *iAP2Identifier;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INColor.h	1969-12-31 19:00:00.000000000 -0500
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
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INConditionalOperator.h	2020-08-10 13:39:41.000000000 -0400
@@ -14,6 +14,6 @@
     INConditionalOperatorAll = 0,
     INConditionalOperatorAny,
     INConditionalOperatorNone,
-} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 #endif // INConditionalOperator_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INCurrencyAmountResolutionResult.h	2020-08-10 13:39:41.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macos, tvos)
 @interface INCurrencyAmountResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCurrencyAmount. The resolvedCurrencyAmount can be different than the original INCurrencyAmount. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRange.h	2020-08-10 13:39:43.000000000 -0400
@@ -12,7 +12,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx, tvos)
 @interface INDateComponentsRange : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -22,16 +23,16 @@
 
 - (instancetype)initWithStartDateComponents:(nullable NSDateComponents *)startDateComponents
                           endDateComponents:(nullable NSDateComponents *)endDateComponents
-                             recurrenceRule:(nullable INRecurrenceRule *)recurrenceRule NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0));
+                             recurrenceRule:(nullable INRecurrenceRule *)recurrenceRule NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *startDateComponents;
 
 @property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *endDateComponents;
 
-@property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) INRecurrenceRule *recurrenceRule API_AVAILABLE(ios(11.0), watchos(4.0));
+@property (copy, readonly, nullable, NS_NONATOMIC_IOSONLY) INRecurrenceRule *recurrenceRule API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
-- (instancetype)initWithEKRecurrenceRule:(EKRecurrenceRule *)recurrenceRule API_AVAILABLE(ios(11.0), watchos(4.0));
-- (nullable EKRecurrenceRule *)EKRecurrenceRule API_AVAILABLE(ios(11.0), watchos(4.0));
+- (instancetype)initWithEKRecurrenceRule:(EKRecurrenceRule *)recurrenceRule API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
+- (nullable EKRecurrenceRule *)EKRecurrenceRule API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsRangeResolutionResult.h	2020-08-10 13:39:48.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INDateComponentsRangeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INDateComponentsRange. The resolvedDateComponentsRange can be different than the original INDateComponentsRange. This allows app extensions to pick a suitable range.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDateComponentsResolutionResult.h	2020-08-10 13:39:52.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INDateComponentsResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given NSDateComponents. The resolvedDateComponents can be different than the original NSDateComponents. This allows app extensions to apply business logic constraints. For example, the extension could round the interval to the nearest day.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDayOfWeekOptions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDayOfWeekOptions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDayOfWeekOptions.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDayOfWeekOptions.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,24 +0,0 @@
-//
-//  INDayOfWeekOptions.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#ifndef INDayOfWeekOptions_h
-#define INDayOfWeekOptions_h
-
-#import <Foundation/Foundation.h>
-#import <Intents/IntentsDefines.h>
-
-typedef NS_OPTIONS(NSUInteger, INDayOfWeekOptions) {
-    INDayOfWeekOptionMonday = (1UL << 0),
-    INDayOfWeekOptionTuesday = (1UL << 1),
-    INDayOfWeekOptionWednesday = (1UL << 2),
-    INDayOfWeekOptionThursday = (1UL << 3),
-    INDayOfWeekOptionFriday = (1UL << 4),
-    INDayOfWeekOptionSaturday = (1UL << 5),
-    INDayOfWeekOptionSunday = (1UL << 6),
-} API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-
-#endif // INDayOfWeekOptions_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDefaultCardTemplate.h	2020-08-10 13:39:48.000000000 -0400
@@ -13,7 +13,7 @@
  @abstract A template for customizing the display of relevant shortcuts.
  @seealso INRelevantShortcut
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx)
 @interface INDefaultCardTemplate : NSObject <NSCopying, NSSecureCoding>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	2020-08-21 13:05:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDomainHandling.h	2020-08-10 13:39:40.000000000 -0400
@@ -7,75 +7,73 @@
 
 #import <Intents/INIntents.h>
 
-#if !TARGET_OS_TV
 #if !TARGET_OS_WATCH
 API_DEPRECATED("Please conform to INStartAudioCallIntentHandling, INStartVideoCallIntentHandling and INSearchCallHistoryIntentHandling instead", ios(11.0, 13.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macos)
 @protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INStartVideoCallIntentHandling, INSearchCallHistoryIntentHandling>
 @end
 #else
 API_DEPRECATED("Please conform to INStartAudioCallIntentHandling and INSearchCallHistoryIntentHandling instead", ios(10.0, 13.0), watchos(3.2, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macos)
 @protocol INCallsDomainHandling <INStartAudioCallIntentHandling, INSearchCallHistoryIntentHandling>
 @end
-#endif // !TARGET_OS_WATCH
+#endif
 
 API_DEPRECATED("Please conform to INActivateCarSignalIntentHandling, INSetCarLockStatusIntentHandling, INGetCarLockStatusIntentHandling and INGetCarPowerLevelStatusIntentHandling instead", ios(10.3, 13.0), watchos(3.2, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INCarCommandsDomainHandling <INActivateCarSignalIntentHandling, INSetCarLockStatusIntentHandling, INGetCarLockStatusIntentHandling, INGetCarPowerLevelStatusIntentHandling>
 @end
 
 API_DEPRECATED("Please conform to INSetAudioSourceInCarIntentHandling, INSetClimateSettingsInCarIntentHandling, INSetDefrosterSettingsInCarIntentHandling, INSetSeatSettingsInCarIntentHandling, INSetProfileInCarIntentHandling and INSaveProfileInCarIntentHandling instead", ios(10.0, 13.0))
-API_UNAVAILABLE(macos, watchos)
+API_UNAVAILABLE(macosx, watchos)
 @protocol INCarPlayDomainHandling <INSetAudioSourceInCarIntentHandling, INSetClimateSettingsInCarIntentHandling, INSetDefrosterSettingsInCarIntentHandling, INSetSeatSettingsInCarIntentHandling, INSetProfileInCarIntentHandling, INSaveProfileInCarIntentHandling>
 @end
 
 API_DEPRECATED("Please conform to INStartWorkoutIntentHandling, INPauseWorkoutIntentHandling, INEndWorkoutIntentHandling, INCancelWorkoutIntentHandling and INResumeWorkoutIntentHandling instead", ios(10.0, 13.0), watchos(3.2, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INWorkoutsDomainHandling <INStartWorkoutIntentHandling, INPauseWorkoutIntentHandling, INEndWorkoutIntentHandling, INCancelWorkoutIntentHandling, INResumeWorkoutIntentHandling>
 @end
 
 API_DEPRECATED("Please conform to INSetRadioStationIntentHandling instead", ios(10.0, 13.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @protocol INRadioDomainHandling <INSetRadioStationIntentHandling>
 @end
 
 #if !TARGET_OS_WATCH
-API_DEPRECATED("Please conform to INSendMessageIntentHandling, INSearchForMessagesIntentHandling and INSetMessageAttributeIntentHandling instead", ios(10.0, 13.0)) API_UNAVAILABLE(macos)
+API_DEPRECATED("Please conform to INSendMessageIntentHandling, INSearchForMessagesIntentHandling and INSetMessageAttributeIntentHandling instead", ios(10.0, 13.0)) API_UNAVAILABLE(macosx)
 @protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling, INSetMessageAttributeIntentHandling>
 @end
 #else
-API_DEPRECATED("Please conform to INSendMessageIntentHandling and INSearchForMessagesIntentHandling instead", ios(10.0, 13.0), watchos(3.2, 6.0)) API_UNAVAILABLE(macos)
+API_DEPRECATED("Please conform to INSendMessageIntentHandling and INSearchForMessagesIntentHandling instead", ios(10.0, 13.0), watchos(3.2, 6.0)) API_UNAVAILABLE(macosx)
 @protocol INMessagesDomainHandling <INSendMessageIntentHandling, INSearchForMessagesIntentHandling>
 @end
-#endif // !TARGET_OS_WATCH
+#endif
 
 #if (TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000) || TARGET_OS_OSX
 
 API_DEPRECATED("Please conform to INSendPaymentIntentHandling, INRequestPaymentIntentHandling, INPayBillIntentHandling, INSearchForBillsIntentHandling, INSearchForAccountsIntentHandling and INTransferMoneyIntentHandling instead", ios(11.0, 13.0), watchos(4.0, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INPaymentsDomainHandling <INSendPaymentIntentHandling, INRequestPaymentIntentHandling, INPayBillIntentHandling, INSearchForBillsIntentHandling, INSearchForAccountsIntentHandling, INTransferMoneyIntentHandling>
 @end
 
 #elif TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 100300
 
 API_DEPRECATED("Please conform to INSendPaymentIntentHandling, INRequestPaymentIntentHandling, INPayBillIntentHandling and INSearchForBillsIntentHandling instead", ios(10.3, 13.0), watchos(3.2, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INPaymentsDomainHandling <INSendPaymentIntentHandling, INRequestPaymentIntentHandling, INPayBillIntentHandling, INSearchForBillsIntentHandling>
 @end
 
 #else
 
 API_DEPRECATED("Please conform to INSendPaymentIntentHandling and INRequestPaymentIntentHandling instead", ios(10.0, 13.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INPaymentsDomainHandling <INSendPaymentIntentHandling, INRequestPaymentIntentHandling>
 @end
 
-#endif // (TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000) || TARGET_OS_OSX
+#endif
 
 API_DEPRECATED("Please conform to INSearchForPhotosIntentHandling and INStartPhotoPlaybackIntentHandling instead", ios(10.0, 13.0), watchos(3.2, 6.0))
-API_UNAVAILABLE(macos)
-API_UNAVAILABLE(tvos)
+API_UNAVAILABLE(macosx)
 @protocol INPhotosDomainHandling <INSearchForPhotosIntentHandling, INStartPhotoPlaybackIntentHandling>
 @end
 
@@ -83,33 +81,32 @@
 #if (TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000) || TARGET_OS_OSX
 
 API_DEPRECATED("Please conform to INListRideOptionsIntentHandling, INRequestRideIntentHandling, INGetRideStatusIntentHandling, INCancelRideIntentHandling and INSendRideFeedbackIntentHandling instead", ios(11.0, 13.0), watchos(4.0, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INRidesharingDomainHandling <INListRideOptionsIntentHandling, INRequestRideIntentHandling, INGetRideStatusIntentHandling, INCancelRideIntentHandling, INSendRideFeedbackIntentHandling>
 @end
 
 #else
 
 API_DEPRECATED("Please conform to INListRideOptionsIntentHandling, INRequestRideIntentHandling and INGetRideStatusIntentHandling instead", ios(10.0, 13.0), watchos(3.2, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INRidesharingDomainHandling <INListRideOptionsIntentHandling, INRequestRideIntentHandling, INGetRideStatusIntentHandling>
 @end
 
-#endif // (TARGET_OS_IPHONE && __IPHONE_OS_VERSION_MIN_REQUIRED >= 110000) || TARGET_OS_OSX
+#endif
 #else
 API_DEPRECATED("Please conform to INListRideOptionsIntentHandling, INRequestRideIntentHandling and INGetRideStatusIntentHandling instead", ios(10.0, 13.0), watchos(3.2, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INRidesharingDomainHandling <INListRideOptionsIntentHandling, INRequestRideIntentHandling, INGetRideStatusIntentHandling>
 @end
-#endif // !TARGET_OS_WATCH
+#endif
 
 API_DEPRECATED("Please conform to INCreateNoteIntentHandling, INAppendToNoteIntentHandling, INAddTasksIntentHandling, INCreateTaskListIntentHandling, INSetTaskAttributeIntentHandling and INSearchForNotebookItemsIntentHandling instead", ios(11.0, 13.0), watchos(4.0, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INNotebookDomainHandling <INCreateNoteIntentHandling, INAppendToNoteIntentHandling, INAddTasksIntentHandling, INCreateTaskListIntentHandling, INSetTaskAttributeIntentHandling, INSearchForNotebookItemsIntentHandling>
 @end
 
 API_DEPRECATED("Please conform to INGetVisualCodeIntentHandling instead", ios(11.0, 13.0), watchos(4.0, 6.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INVisualCodeDomainHandling <INGetVisualCodeIntentHandling>
 @end
 
-#endif // !TARGET_OS_TV
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INDoubleResolutionResult.h	2020-08-10 13:39:42.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INDoubleResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given number. The resolvedValue can be different than the original number. This allows app extensions to apply business logic constraints. For example, the extension could precisely control rounding the value.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEndWorkoutIntentResponse.h	2020-08-10 13:39:41.000000000 -0400
@@ -10,7 +10,7 @@
 typedef NS_ENUM(NSInteger, INEndWorkoutIntentResponseCode) {
     INEndWorkoutIntentResponseCodeUnspecified = 0,
     INEndWorkoutIntentResponseCodeReady,
-    INEndWorkoutIntentResponseCodeContinueInApp,
+    INEndWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INEndWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INEndWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INEndWorkoutIntentResponseCodeFailure,
     INEndWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INEndWorkoutIntentResponseCodeFailureNoMatchingWorkout,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnergyResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnergyResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnergyResolutionResult.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnergyResolutionResult.h	2020-08-10 13:39:46.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INEnergyResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given energy. The resolvedEnergy can be different than the original energy. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnumResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnumResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnumResolutionResult.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INEnumResolutionResult.h	2020-08-10 13:39:51.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INEnumResolutionResult : INIntentResolutionResult
 
 + (instancetype)successWithResolvedValue:(NSInteger)resolvedValue NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INExtension.h	2020-08-10 13:39:43.000000000 -0400
@@ -10,7 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INExtension : NSObject <INIntentHandlerProviding>
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h	2020-08-10 13:39:46.000000000 -0400
@@ -13,9 +13,9 @@
  An object that describes a piece of data and its associated name and uniform type identifier.
  This data can either be stored in a file on disk, or in memory.
  */
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
-@interface INFile : NSObject <NSSecureCoding>
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx, tvos)
+@interface INFile : NSObject
 
 + (INFile *)fileWithData:(NSData *)data filename:(NSString *)filename typeIdentifier:(nullable NSString *)typeIdentifier;
 + (INFile *)fileWithFileURL:(NSURL *)fileURL filename:(nullable NSString *)filename typeIdentifier:(nullable NSString *)typeIdentifier;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFileResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFileResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFileResolutionResult.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFileResolutionResult.h	2020-08-10 13:39:53.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INFileResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INFile. The resolvedFile can be different than the original INFile. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlight.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlight.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlight.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlight.h	2020-08-10 13:39:47.000000000 -0400
@@ -13,8 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INFlight : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlightReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlightReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlightReservation.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlightReservation.h	2020-08-10 13:39:50.000000000 -0400
@@ -14,8 +14,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INFlightReservation : INReservation <NSCopying, NSSecureCoding>
 
 - (instancetype)initWithItemReference:(INSpeakableString *)itemReference
@@ -24,18 +24,8 @@
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
                          reservedSeat:(nullable INSeat *)reservedSeat
-                               flight:(INFlight *)flight NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0));
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-                         reservedSeat:(nullable INSeat *)reservedSeat
-                               flight:(INFlight *)flight;
+                               flight:(INFlight *)flight NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSeat *reservedSeat;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h	2020-08-21 13:03:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntent.h	2020-08-10 13:39:40.000000000 -0400
@@ -16,7 +16,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetAvailableRestaurantReservationBookingDefaultsIntent : INIntent
 
 - (instancetype)initWithRestaurant:(nullable INRestaurant *)restaurant API_AVAILABLE(ios(11.0));
@@ -28,7 +28,7 @@
 @class INGetAvailableRestaurantReservationBookingDefaultsIntentResponse;
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @protocol INGetAvailableRestaurantReservationBookingDefaultsIntentHandling <NSObject>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h	2020-08-13 13:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingDefaultsIntentResponse.h	2020-08-10 13:39:52.000000000 -0400
@@ -20,7 +20,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetAvailableRestaurantReservationBookingDefaultsIntentResponse : INIntentResponse
 
 @property (readonly, NS_NONATOMIC_IOSONLY) NSUInteger defaultPartySize; // default party size for an available bookings request
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h	2020-08-21 12:58:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntent.h	2020-08-10 13:39:44.000000000 -0400
@@ -18,7 +18,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetAvailableRestaurantReservationBookingsIntent : INIntent <NSCopying>
 
 - (instancetype)initWithRestaurant:(INRestaurant *)restaurant
@@ -43,7 +43,7 @@
 @class INGetAvailableRestaurantReservationBookingsIntentResponse;
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @protocol INGetAvailableRestaurantReservationBookingsIntentHandling <NSObject>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetAvailableRestaurantReservationBookingsIntentResponse.h	2020-08-10 13:39:44.000000000 -0400
@@ -22,7 +22,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetAvailableRestaurantReservationBookingsIntentResponse : INIntentResponse
 
 - (instancetype)initWithAvailableBookings:(NSArray<INRestaurantReservationBooking *> *)availableBookings code:(INGetAvailableRestaurantReservationBookingsIntentCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h	2020-08-21 12:56:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntent.h	2020-08-10 13:39:44.000000000 -0400
@@ -25,8 +25,6 @@
 
 @class INGetCarPowerLevelStatusIntentResponse;
 
-@protocol INGetCarPowerLevelStatusIntentResponseObserver;
-
 /*!
  @abstract Protocol to declare support for handling an INGetCarPowerLevelStatusIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
@@ -53,11 +51,6 @@
 
 @optional
 
-- (void)startSendingUpdatesForGetCarPowerLevelStatus:(INGetCarPowerLevelStatusIntent *)intent
-                                          toObserver:(id<INGetCarPowerLevelStatusIntentResponseObserver>)observer NS_SWIFT_NAME(startSendingUpdates(for:to:)) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
-
-- (void)stopSendingUpdatesForGetCarPowerLevelStatus:(INGetCarPowerLevelStatusIntent *)intent NS_SWIFT_NAME(stopSendingUpdates(for:)) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, macos, tvos);
-
 /*!
  @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
  @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
@@ -86,12 +79,4 @@
 
 @end
 
-API_AVAILABLE(ios(14.0))
-API_UNAVAILABLE(watchos, macos, tvos)
-@protocol INGetCarPowerLevelStatusIntentResponseObserver <NSObject>
-
-- (void)getCarPowerLevelStatusResponseDidUpdate:(INGetCarPowerLevelStatusIntentResponse *)response NS_SWIFT_NAME(didUpdate(getCarPowerLevelStatus:));
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h	2020-08-21 13:20:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetCarPowerLevelStatusIntentResponse.h	2020-08-10 13:39:42.000000000 -0400
@@ -7,8 +7,6 @@
 
 #import <Intents/INIntentResponse.h>
 
-#import <Intents/INCarChargingConnectorType.h>
-
 typedef NS_ENUM(NSInteger, INGetCarPowerLevelStatusIntentResponseCode) {
     INGetCarPowerLevelStatusIntentResponseCodeUnspecified = 0,
     INGetCarPowerLevelStatusIntentResponseCodeReady,
@@ -33,56 +31,16 @@
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INGetCarPowerLevelStatusIntentResponseCode code;
 
-// An identifier for the vehicles. Use this same value as the carIdentifier property of INCar. Do not use the VIN (or the equivalent code) as the identifier.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *carIdentifier API_AVAILABLE(ios(14.0), watchos(7.0));
-
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *fuelPercentRemaining NS_REFINED_FOR_SWIFT;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *chargePercentRemaining NS_REFINED_FOR_SWIFT;
 
-// The distance that the car can travel on the remaining resources.
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *distanceRemaining;
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *charging NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(12.0), watchos(5.0));
 
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *minutesToFull NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(12.0), watchos(5.0));
 
-// The maximum distance a vehicle can travel with full resources. As the vehicle drives, this value can change over time as a result of driving characteristics.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maximumDistance API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// The maximum distance an electric vehicle can travel with the remaining charge.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *distanceRemainingElectric API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// The maximum distance an electric vehicle can travel on a full charge. This value can change overtime (and over several instances of the state of charge) as the vehicle drives.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maximumDistanceElectric API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// The maximum distance a vehicle can travel with the remaining fuel.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *distanceRemainingFuel API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// The maximum distance a vehicle can travel with full resources. As the vehicle drives, this value can change over time as a result of driving characteristics.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitLength *> *maximumDistanceFuel API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// A dictionary mapping NSStrings to serializable objects (NSString, NSNumber, NSArray, NSDictionary, or NSNull) that contains the OEM provided parameters for the consumption model used to calculate the vehicle’s energy consumption as the user drives. The keys of this dictionary describe the parameters that fit into the consumption model of the electric vehicle. The values of this dictionary represent the parameter values. model_id is a mandatory key in this dictionary.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDictionary<NSString *, id> *consumptionFormulaArguments API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// A dictionary mapping NSStrings to serializable objects (NSString, NSNumber, NSArray, NSDictionary, or NSNull) that contains OEM provided parameters for the charging model that is used to calculate the duration of charging at a station. The keys of this dictionary describe the parameters that fit into the Charging model of the electric vehicle. The values of this dictionary represent the parameter values. model_id is a mandatory key in this dictionary.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDictionary<NSString *, id> *chargingFormulaArguments API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// A time stamp for an instance of the state of charge. This time stamp should ideally indicate when the actual state of charge was captured from the vehicle.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSDateComponents *dateOfLastStateUpdate API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// The current connector being used to deliver charge to the vehicle’s battery. If isCharging is set, this property should contain the active connector that is currently being used to charge the vehicle.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) INCarChargingConnectorType activeConnector API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// The maximum rated capacity of the vehicle’s battery. maximumBatteryCapacity should be set such that maximumBatteryCapacity >= currentBatteryCapacity >= minimumBatteryCapacity.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *maximumBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// The current capacity of the battery. currentBatteryCapacity should be set such that maximumBatteryCapacity >= currentBatteryCapacity >= minimumBatteryCapacity.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *currentBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
-
-// Minimum battery capacity. Used to display to the user as the minimum (not to be confused with the absolute 0 Wh). This represents the value that is displayed to the driver as 0% battery. minimumBatteryCapacity should be set such that maximumBatteryCapacity >= currentBatteryCapacity >= minimumBatteryCapacity.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSMeasurement<NSUnitEnergy *> *minimumBatteryCapacity API_AVAILABLE(ios(14.0), watchos(7.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntent.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntent.h	2020-08-10 13:39:44.000000000 -0400
@@ -13,8 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INGetReservationDetailsIntent : INIntent
 
 - (instancetype)initWithReservationContainerReference:(nullable INSpeakableString *)reservationContainerReference
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntentResponse.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetReservationDetailsIntentResponse.h	2020-08-10 13:39:42.000000000 -0400
@@ -16,12 +16,12 @@
     INGetReservationDetailsIntentResponseCodeSuccess,
     INGetReservationDetailsIntentResponseCodeFailure,
     INGetReservationDetailsIntentResponseCodeFailureRequiringAppLaunch,
-} API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0)) API_UNAVAILABLE(tvos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INGetReservationDetailsIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntent.h	2020-08-10 13:39:44.000000000 -0400
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetRestaurantGuestIntent : INIntent
 
 @end
@@ -21,7 +21,7 @@
 @class INGetRestaurantGuestIntentResponse;
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @protocol INGetRestaurantGuestIntentHandling <NSObject>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRestaurantGuestIntentResponse.h	2020-08-10 13:39:49.000000000 -0400
@@ -20,7 +20,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetRestaurantGuestIntentResponse : INIntentResponse
 
 - (instancetype)initWithCode:(INGetRestaurantGuestIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2020-08-13 13:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetRideStatusIntent.h	2020-08-10 13:39:53.000000000 -0400
@@ -69,7 +69,7 @@
 @end
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx)
 @protocol INGetRideStatusIntentResponseObserver <NSObject>
 
 - (void)getRideStatusResponseDidUpdate:(INGetRideStatusIntentResponse *)response NS_SWIFT_NAME(didUpdate(getRideStatus:));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntent.h	2020-08-10 13:39:44.000000000 -0400
@@ -16,7 +16,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetUserCurrentRestaurantReservationBookingsIntent : INIntent <NSCopying>
 
 - (instancetype)initWithRestaurant:(nullable INRestaurant *)restaurant
@@ -35,7 +35,7 @@
 @class INGetUserCurrentRestaurantReservationBookingsIntentResponse;
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @protocol INGetUserCurrentRestaurantReservationBookingsIntentHandling <NSObject>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INGetUserCurrentRestaurantReservationBookingsIntentResponse.h	2020-08-10 13:39:50.000000000 -0400
@@ -21,7 +21,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INGetUserCurrentRestaurantReservationBookingsIntentResponse : INIntentResponse
 
 - (instancetype)initWithUserCurrentBookings:(NSArray<INRestaurantReservationUserBooking *> *)userCurrentBookings code:(INGetUserCurrentRestaurantReservationBookingsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2020-08-10 13:39:51.000000000 -0400
@@ -11,14 +11,13 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INImage : NSObject <NSCopying, NSSecureCoding>
 
 + (instancetype)imageNamed:(NSString *)name;
-+ (instancetype)systemImageNamed:(NSString *)systemImageName API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
 + (instancetype)imageWithImageData:(NSData *)imageData;
 + (nullable instancetype)imageWithURL:(NSURL *)URL;
-+ (nullable instancetype)imageWithURL:(NSURL *)URL width:(double)width height:(double)height API_AVAILABLE(ios(11.0), watchos(4.0));
++ (nullable instancetype)imageWithURL:(NSURL *)URL width:(double)width height:(double)height API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INImageNoteContent.h	2020-08-10 13:39:49.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx)
 @interface INImageNoteContent : INNoteContent <NSSecureCoding, NSCopying>
 
 - (instancetype)initWithImage:(INImage *)image;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntegerResolutionResult.h	2020-08-10 13:39:50.000000000 -0400
@@ -9,7 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @interface INIntegerResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given integer. The resolvedValue can be different than the original integer. This allows app extensions to apply business logic constraints. For example, the extension could constrain the value to some maximum.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2020-08-10 13:39:45.000000000 -0400
@@ -6,7 +6,6 @@
 //
 
 #import <Foundation/Foundation.h>
-#import <Intents/INShortcutAvailabilityOptions.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -14,7 +13,7 @@
 @class INParameter;
 @class INParameterImage;
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INIntent : NSObject <NSCopying, NSSecureCoding>
 
 // Returns the identifier of the receiver.
@@ -22,17 +21,14 @@
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
 
 // A human-understandable string representation of the intent's user-facing behavior
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *intentDescription API_AVAILABLE(ios(11.0), watchos(4.0));
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *intentDescription API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
 
 // A human-understandable string that can be shown to the user as an suggestion of the phrase they might want to use when adding intent as a shortcut to Siri.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *suggestedInvocationPhrase API_AVAILABLE(ios(12.0), watchos(5.0));
-
-// Defines additional contexts in which this intent is relevant to be suggested to the user. Applies to intents donated using INInteraction or set as suggested using INVoiceShortcutCenter.
-@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INShortcutAvailabilityOptions shortcutAvailability API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *suggestedInvocationPhrase API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
 
 // Set an image associated with a parameter on the receiver. This image will be used in display of the receiver throughout the system.
-- (void)setImage:(INImage * _Nullable)image forParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0)) NS_REFINED_FOR_SWIFT;
-- (INImage * _Nullable)imageForParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0)) NS_REFINED_FOR_SWIFT;
+- (void)setImage:(INImage * _Nullable)image forParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx) NS_REFINED_FOR_SWIFT;
+- (INImage * _Nullable)imageForParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx) NS_REFINED_FOR_SWIFT;
 
 // The image most relevant for display to the receiver, accounting for both parameter-associated images and other images defined in the receiver.
 - (INImage * _Nullable)keyImage;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2020-08-10 13:39:49.000000000 -0400
@@ -9,14 +9,9 @@
 
 #import <Intents/IntentsDefines.h>
 
-INTENTS_EXTERN NSString * const INIntentErrorDomain API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0));
+INTENTS_EXTERN NSString * const INIntentErrorDomain API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 typedef NS_ENUM(NSInteger, INIntentErrorCode) {
-    // Handling
-    INIntentErrorHandlingApplicationExitedUnexpectedly = 1312,
-    INIntentErrorHandlingApplicationRequestTimeout = 1314,
-    INIntentErrorHandlingNotSupportedOnPlatform = 1316,
-    
     // Interactions
     INIntentErrorInteractionOperationNotSupported = 1900,
     INIntentErrorDonatingInteraction = 1901,
@@ -67,4 +62,4 @@
     // Decoding
     INIntentErrorDecodingGeneric = 9000,
     
-} API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0));
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentHandlerProviding.h	2020-08-10 13:39:43.000000000 -0400
@@ -11,7 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx)
 @protocol INIntentHandlerProviding <NSObject>
 
 // Override this function to provide classes other than the extension's principal class to handle a given intent
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h	2020-08-21 13:03:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentIdentifiers.h	2020-08-10 13:39:41.000000000 -0400
@@ -10,79 +10,76 @@
 #import <Intents/IntentsDefines.h>
 
 // Identifier for INStartAudioCallIntent class.
-INTENTS_EXTERN NSString *const INStartAudioCallIntentIdentifier API_DEPRECATED("INStartAudioCallIntentIdentifier is deprecated. Please adopt INStartCallIntentIdentifier instead", ios(10.0, 13.0), watchos(3.2, 6.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INStartAudioCallIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INStartVideoCallIntent class.
-INTENTS_EXTERN NSString *const INStartVideoCallIntentIdentifier API_DEPRECATED("INStartVideoCallIntentIdentifier is deprecated. Please adopt INStartCallIntentIdentifier instead", ios(10.0, 13.0), watchos(3.2, 6.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INStartVideoCallIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx) API_UNAVAILABLE(watchos);
 
 // Identifier for INSearchCallHistoryIntent class.
-INTENTS_EXTERN NSString *const INSearchCallHistoryIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
-
-// Identifier for INStartCallIntent class.
-INTENTS_EXTERN NSString *const INStartCallIntentIdentifier API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INSearchCallHistoryIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INSetAudioSourceInCarIntent class.
-INTENTS_EXTERN NSString *const INSetAudioSourceInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INSetAudioSourceInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
 
 // Identifier for INSetClimateSettingsInCarIntent class.
-INTENTS_EXTERN NSString *const INSetClimateSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INSetClimateSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
 
 // Identifier for INSetDefrosterSettingsInCarIntent class.
-INTENTS_EXTERN NSString *const INSetDefrosterSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INSetDefrosterSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
 
 // Identifier for INSetSeatSettingsInCarIntent class.
-INTENTS_EXTERN NSString *const INSetSeatSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INSetSeatSettingsInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
 
 // Identifier for INSetProfileInCarIntent class.
-INTENTS_EXTERN NSString *const INSetProfileInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INSetProfileInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
 
 // Identifier for INSaveProfileInCarIntent class.
-INTENTS_EXTERN NSString *const INSaveProfileInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INSaveProfileInCarIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
 
 // Identifier for INStartWorkoutIntent class.
-INTENTS_EXTERN NSString *const INStartWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INStartWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INPauseWorkoutIntent class.
-INTENTS_EXTERN NSString *const INPauseWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INPauseWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INEndWorkoutIntent class.
-INTENTS_EXTERN NSString *const INEndWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INEndWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INCancelWorkoutIntent class.
-INTENTS_EXTERN NSString *const INCancelWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INCancelWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INResumeWorkoutIntent class.
-INTENTS_EXTERN NSString *const INResumeWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INResumeWorkoutIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INSetRadioStationIntent class.
-INTENTS_EXTERN NSString *const INSetRadioStationIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos, tvos);
+INTENTS_EXTERN NSString *const INSetRadioStationIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos);
 
 // Identifier for INSendMessageIntent class.
-INTENTS_EXTERN NSString *const INSendMessageIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INSendMessageIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INSearchForMessagesIntent class.
-INTENTS_EXTERN NSString *const INSearchForMessagesIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INSearchForMessagesIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INSetMessageAttributeIntent class.
-INTENTS_EXTERN NSString *const INSetMessageAttributeIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, watchos);
+INTENTS_EXTERN NSString *const INSetMessageAttributeIntentIdentifier API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx) API_UNAVAILABLE(watchos);
 
 // Identifier for INSendPaymentIntent class.
-INTENTS_EXTERN NSString *const INSendPaymentIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INSendPaymentIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INRequestPaymentIntent class.
-INTENTS_EXTERN NSString *const INRequestPaymentIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INRequestPaymentIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INSearchForPhotosIntent class.
-INTENTS_EXTERN NSString *const INSearchForPhotosIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INSearchForPhotosIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INStartPhotoPlaybackIntent class.
-INTENTS_EXTERN NSString *const INStartPhotoPlaybackIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INStartPhotoPlaybackIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INListRideOptionsIntent class.
-INTENTS_EXTERN NSString *const INListRideOptionsIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INListRideOptionsIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INRequestRideIntent class.
-INTENTS_EXTERN NSString *const INRequestRideIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INRequestRideIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // Identifier for INGetRideStatusIntent class.
-INTENTS_EXTERN NSString *const INGetRideStatusIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN NSString *const INGetRideStatusIntentIdentifier API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult+Custom.h	2020-08-10 13:39:44.000000000 -0400
@@ -11,8 +11,8 @@
 
 @interface INIntentResolutionResult (Custom)
 
-+ (instancetype)unsupportedWithReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0), tvos(14.0));
-+ (instancetype)confirmationRequiredWithItemToConfirm:(id)itemToConfirm forReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0), tvos(14.0));
++ (instancetype)unsupportedWithReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), watchos(6.0));
++ (instancetype)confirmationRequiredWithItemToConfirm:(id)itemToConfirm forReason:(NSInteger)reason NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), watchos(6.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h	2020-08-10 13:39:48.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INIntentResolutionResult : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponse.h	2020-08-10 13:39:50.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INIntentResponse : NSObject <NSCopying, NSSecureCoding>
 
 // This user activity will be used to launch the containing application when host application finds appropriate or when users request so.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2020-08-13 09:33:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResponses.h	2020-06-06 00:22:58.000000000 -0400
@@ -13,7 +13,6 @@
 #import <Intents/INActivateCarSignalIntentResponse.h>
 #import <Intents/INGetCarLockStatusIntentResponse.h>
 #import <Intents/INGetCarPowerLevelStatusIntentResponse.h>
-#import <Intents/INListCarsIntentResponse.h>
 #import <Intents/INSaveProfileInCarIntentResponse.h>
 #import <Intents/INSetAudioSourceInCarIntentResponse.h>
 #import <Intents/INSetCarLockStatusIntentResponse.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2020-08-13 09:33:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntents.h	2020-06-06 00:22:57.000000000 -0400
@@ -13,7 +13,6 @@
 #import <Intents/INActivateCarSignalIntent.h>
 #import <Intents/INGetCarLockStatusIntent.h>
 #import <Intents/INGetCarPowerLevelStatusIntent.h>
-#import <Intents/INListCarsIntent.h>
 #import <Intents/INSaveProfileInCarIntent.h>
 #import <Intents/INSetAudioSourceInCarIntent.h>
 #import <Intents/INSetCarLockStatusIntent.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INInteraction.h	2020-08-10 13:39:41.000000000 -0400
@@ -17,14 +17,14 @@
     INIntentHandlingStatusSuccess,
     INIntentHandlingStatusFailure,
     INIntentHandlingStatusDeferredToApplication,
-    INIntentHandlingStatusUserConfirmationRequired API_AVAILABLE(ios(12.0), watchos(5.0)),
-} API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0));
+    INIntentHandlingStatusUserConfirmationRequired API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx),
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 typedef NS_ENUM(NSInteger, INInteractionDirection) {
     INInteractionDirectionUnspecified = 0,
     INInteractionDirectionOutgoing,
     INInteractionDirectionIncoming,
-} API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0));
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -34,7 +34,7 @@
  The system may also launch the app with an NSUserActivity containing an INInteraction such that the app can perform the action if it chooses.
 */
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INInteraction : NSObject <NSSecureCoding, NSCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLengthResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLengthResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLengthResolutionResult.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLengthResolutionResult.h	2020-08-10 13:39:44.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INLengthResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given length. The resolvedLength can be different than the original length. This allows app extensions to apply business logic constraints to the length. For example, constraining it to a maximum or minimum value.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntent.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntent.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,64 +0,0 @@
-//
-//  INListCarsIntent.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Intents/INIntent.h>
-#import <Intents/INIntentResolutionResult.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INListCarsIntent : INIntent
-
-- (instancetype)init NS_DESIGNATED_INITIALIZER;
-
-@end
-
-@class INListCarsIntentResponse;
-
-/*!
- @abstract Protocol to declare support for handling an INListCarsIntent. By implementing this protocol, a class can provide logic for resolving, confirming and handling the intent.
- @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
- */
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@protocol INListCarsIntentHandling <NSObject>
-
-@required
-
-/*!
- @abstract Handling method - Execute the task represented by the INListCarsIntent that's passed in
- @discussion Called to actually execute the intent. The app must return a response for this intent.
-
- @param  intent The input intent
- @param  completion The response handling block takes a INListCarsIntentResponse containing the details of the result of having executed the intent
-
- @see  INListCarsIntentResponse
- */
-
-- (void)handleListCars:(INListCarsIntent *)intent
-            completion:(void (^)(INListCarsIntentResponse *response))completion NS_SWIFT_NAME(handle(intent:completion:));
-
-@optional
-
-/*!
- @abstract Confirmation method - Validate that this intent is ready for the next step (i.e. handling)
- @discussion Called prior to asking the app to handle the intent. The app should return a response object that contains additional information about the intent, which may be relevant for the system to show the user prior to handling. If unimplemented, the system will assume the intent is valid following resolution, and will assume there is no additional information relevant to this intent.
-
- @param  intent The input intent
- @param  completion The response block contains an INListCarsIntentResponse containing additional details about the intent that may be relevant for the system to show the user prior to handling.
-
- @see INListCarsIntentResponse
- */
-
-- (void)confirmListCars:(INListCarsIntent *)intent
-             completion:(void (^)(INListCarsIntentResponse *response))completion NS_SWIFT_NAME(confirm(intent:completion:));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h	2020-08-13 13:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INListCarsIntentResponse.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,41 +0,0 @@
-//
-//  INListCarsIntentResponse.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Intents/INIntentResponse.h>
-
-@class INCar;
-
-typedef NS_ENUM(NSInteger, INListCarsIntentResponseCode) {
-    INListCarsIntentResponseCodeUnspecified = 0,
-    INListCarsIntentResponseCodeReady,
-    INListCarsIntentResponseCodeInProgress,
-    INListCarsIntentResponseCodeSuccess,
-    INListCarsIntentResponseCodeFailure,
-    INListCarsIntentResponseCodeFailureRequiringAppLaunch,
-} API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INListCarsIntentResponse : INIntentResponse
-
-- (id)init NS_UNAVAILABLE;
-
-// The app extension has the option of capturing its private state as an NSUserActivity and returning it as the 'currentActivity'.
-// If the the app is launched, an NSUserActivity will be passed in with the private state.  The NSUserActivity may also be used to query the app's UI extension (if provided) for a view controller representing the current intent handling state.
-// In the case of app launch, the NSUserActivity will have its activityType set to the name of the intent. This intent object will also be available in the NSUserActivity.interaction property.
-- (instancetype)initWithCode:(INListCarsIntentResponseCode)code userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
-
-@property (readonly, NS_NONATOMIC_IOSONLY) INListCarsIntentResponseCode code;
-
-// An array of INCar objects representing a user’s electric vehicles. These vehicles should potentially respond to an INGetCarPowerLevelStatusIntent request so that the user can navigate with one of these vehicles in Maps.
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INCar *> *cars;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLodgingReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLodgingReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLodgingReservation.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INLodgingReservation.h	2020-08-10 13:39:45.000000000 -0400
@@ -15,8 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INLodgingReservation : INReservation <NSCopying, NSSecureCoding>
 
 - (instancetype)initWithItemReference:(INSpeakableString *)itemReference
@@ -25,23 +25,10 @@
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
               lodgingBusinessLocation:(CLPlacemark *)lodgingBusinessLocation
                   reservationDuration:(INDateComponentsRange *)reservationDuration
                        numberOfAdults:(nullable NSNumber *)numberOfAdults
-                     numberOfChildren:(nullable NSNumber *)numberOfChildren NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0), watchos(7.0));
-
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-              lodgingBusinessLocation:(CLPlacemark *)lodgingBusinessLocation
-                  reservationDuration:(INDateComponentsRange *)reservationDuration
-                       numberOfAdults:(nullable NSNumber *)numberOfAdults
-                     numberOfChildren:(nullable NSNumber *)numberOfChildren NS_REFINED_FOR_SWIFT;
+                     numberOfChildren:(nullable NSNumber *)numberOfChildren NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *lodgingBusinessLocation;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMassResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMassResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMassResolutionResult.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMassResolutionResult.h	2020-08-10 13:39:46.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INMassResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given mass. The resolvedMass can be different than the original mass. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityType.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityType.h	2020-08-10 13:39:48.000000000 -0400
@@ -15,6 +15,6 @@
     INMediaAffinityTypeUnknown = 0,
     INMediaAffinityTypeLike,
     INMediaAffinityTypeDislike,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INMediaAffinityType_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityTypeResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityTypeResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityTypeResolutionResult.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaAffinityTypeResolutionResult.h	2020-08-10 13:39:46.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INMediaAffinityTypeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMediaAffinityType. The resolvedValue can be different than the original INMediaAffinityType. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestination.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestination.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestination.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestination.h	2020-08-10 13:39:41.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INMediaDestination : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationResolutionResult.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationResolutionResult.h	2020-08-10 13:39:49.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INMediaDestinationResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMediaDestination. The resolvedMediaDestination can be different than the original INMediaDestination. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationType.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaDestinationType.h	2020-08-10 13:39:50.000000000 -0400
@@ -15,6 +15,6 @@
     INMediaDestinationTypeUnknown = 0,
     INMediaDestinationTypeLibrary,
     INMediaDestinationTypePlaylist,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INMediaDestinationType_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItem.h	2020-08-10 13:39:48.000000000 -0400
@@ -13,8 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macosx, tvos)
 @interface INMediaItem : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemResolutionResult.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemResolutionResult.h	2020-08-10 13:39:45.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INMediaItemResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INMediaItem. The resolvedMediaItem can be different than the original INMediaItem. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaItemType.h	2020-08-10 13:39:41.000000000 -0400
@@ -33,6 +33,6 @@
     INMediaItemTypeMusic API_AVAILABLE(ios(13.0), watchos(6.0)),
     INMediaItemTypeAlgorithmicRadioStation API_AVAILABLE(ios(13.4), watchos(6.2)),
     INMediaItemTypeNews API_AVAILABLE(ios(13.4.1), watchos(6.2.1)),
-} API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INMediaItemType_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h	2020-08-10 13:39:46.000000000 -0400
@@ -14,6 +14,6 @@
 typedef NS_ENUM(NSInteger, INMediaReference) {
     INMediaReferenceUnknown = 0,
     INMediaReferenceCurrentlyPlaying,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INMediaReference_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch.h	2020-08-10 13:39:47.000000000 -0400
@@ -15,8 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INMediaSearch : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch_Deprecated.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch_Deprecated.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch_Deprecated.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch_Deprecated.h	2020-08-10 13:39:42.000000000 -0400
@@ -2,7 +2,7 @@
 //  INMediaSearch_Deprecated.h
 //  Intents
 //
-//  Copyright (c) 2019-2020 Apple Inc. All rights reserved.
+//  Copyright © 2019 Apple. All rights reserved.
 //
 
 #import <Intents/INMediaSearch.h>
@@ -11,6 +11,18 @@
 
 @interface INMediaSearch (Deprecated)
 
+- (instancetype)initWithMediaType:(INMediaItemType)mediaType
+                        sortOrder:(INMediaSortOrder)sortOrder
+                        mediaName:(nullable NSString *)mediaName
+                       artistName:(nullable NSString *)artistName
+                        albumName:(nullable NSString *)albumName
+                       genreNames:(nullable NSArray<NSString *> *)genreNames
+                        moodNames:(nullable NSArray<NSString *> *)moodNames
+                    activityNames:(nullable NSArray<NSString *> *)activityNames
+                      releaseDate:(nullable INDateComponentsRange *)releaseDate
+                        reference:(INMediaReference)reference
+                  mediaIdentifier:(nullable NSString *)mediaIdentifier NS_REFINED_FOR_SWIFT API_DEPRECATED("Use the designated initializer instead", ios(13.0, 13.0), watchos(6.0, 6.0));
+
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *activityNames API_DEPRECATED("Use `moodNames` property instead.", ios(13.0, 13.0), watchos(6.0, 6.0));
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSortOrder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSortOrder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSortOrder.h	2020-08-13 13:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSortOrder.h	2020-08-10 13:39:53.000000000 -0400
@@ -21,6 +21,6 @@
     INMediaSortOrderUnpopular,
     INMediaSortOrderTrending,
     INMediaSortOrderRecommended,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INMediaSortOrder_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h	2020-08-10 13:39:50.000000000 -0400
@@ -16,9 +16,9 @@
     INMediaUserContextSubscriptionStatusNotSubscribed,
     /// The user is registered with a subscription (free, trial, or paid)
     INMediaUserContextSubscriptionStatusSubscribed
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos) NS_SWIFT_NAME(INMediaUserContext.SubscriptionStatus);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(tvos, macosx) NS_SWIFT_NAME(INMediaUserContext.SubscriptionStatus);
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(tvos, macosx)
 @interface INMediaUserContext : INUserContext
 
 - (instancetype)init;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2020-08-21 13:03:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2020-08-10 13:39:44.000000000 -0400
@@ -39,7 +39,7 @@
     INMessageTypeActivitySnippet API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx),
     INMessageTypeFile API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx),
     INMessageTypeLink API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx),
-} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx, tvos);
+} API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
 
 API_AVAILABLE(ios(10.0), watchos(3.2))
 API_UNAVAILABLE(macosx, tvos)
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INNoteContent.h	2020-08-10 13:39:46.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0), watchos(4.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx, tvos)
 @interface INNoteContent : NSObject <NSSecureCoding, NSCopying>
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObject.h	2020-08-10 13:39:40.000000000 -0400
@@ -9,12 +9,11 @@
 
 #import <Intents/INSpeakable.h>
 #import <Intents/INSpeakableString.h>
-#import <Intents/INImage.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0), macos(11.0), watchos(5.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macosx, tvos)
 @interface INObject : NSObject <INSpeakable, NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -26,28 +25,13 @@
 - (instancetype)initWithIdentifier:(nullable NSString *)identifier
                      displayString:(NSString *)displayString;
 
-- (instancetype)initWithIdentifier:(nullable NSString *)identifier
-                     displayString:(NSString *)displayString
-                    subtitleString:(nullable NSString *)subtitleString
-                      displayImage:(nullable INImage *)displayImage NS_SWIFT_NAME(init(identifier:display:subtitle:image:)) API_AVAILABLE(ios(14.0), watchos(7.0));
-
-- (instancetype)initWithIdentifier:(nullable NSString *)identifier
-                     displayString:(NSString *)displayString
-                 pronunciationHint:(nullable NSString *)pronunciationHint
-                    subtitleString:(nullable NSString *)subtitleString
-                      displayImage:(nullable INImage *)displayImage NS_SWIFT_NAME(init(identifier:display:pronunciationHint:subtitle:image:)) API_AVAILABLE(ios(14.0), watchos(7.0));
-
 @property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *displayString;
 
 @property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *pronunciationHint;
 
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *subtitleString API_AVAILABLE(ios(14.0), watchos(7.0));
-
-@property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) INImage *displayImage API_AVAILABLE(ios(14.0), watchos(7.0));
-
-@property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) NSArray<INSpeakableString *> *alternativeSpeakableMatches API_AVAILABLE(ios(13.0), watchos(6.0));
+@property (readwrite, strong, nullable, NS_NONATOMIC_IOSONLY) NSArray<INSpeakableString *> *alternativeSpeakableMatches API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectCollection.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectCollection.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectCollection.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectCollection.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,26 +0,0 @@
-//
-//  INObjectCollection.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Intents/INObjectSection.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0))
-API_UNAVAILABLE(tvos)
-@interface INObjectCollection<ObjectType> : NSObject <NSCopying, NSSecureCoding>
-
-@property (nonatomic, copy, readonly) NSArray<INObjectSection<ObjectType> *> *sections;
-@property (nonatomic, copy, readonly) NSArray<ObjectType> *allItems;
-@property (nonatomic) BOOL usesIndexedCollation;
-
-- (instancetype)initWithSections:(NSArray<INObjectSection<ObjectType> *> *)sections NS_DESIGNATED_INITIALIZER;
-- (instancetype)initWithItems:(NSArray<ObjectType> *)items;
-- (instancetype)init NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectResolutionResult.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectResolutionResult.h	2020-08-10 13:39:47.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INObjectResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INObject. The resolvedObject can be different than the original INObject. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectSection.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectSection.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectSection.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INObjectSection.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,24 +0,0 @@
-//
-//  INObjectSection.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0))
-API_UNAVAILABLE(tvos)
-@interface INObjectSection<ObjectType> : NSObject <NSCopying, NSSecureCoding>
-
-@property (nonatomic, copy, readonly, nullable) NSString *title;
-@property (nonatomic, copy, readonly) NSArray<ObjectType> *items;
-
-- (instancetype)initWithTitle:(nullable NSString *)title items:(NSArray<ObjectType> *)items NS_DESIGNATED_INITIALIZER;
-- (instancetype)init NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageType.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageType.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,20 +0,0 @@
-//
-//  INOutgoingMessageType.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#ifndef INOutgoingMessageType_h
-#define INOutgoingMessageType_h
-
-#import <Foundation/Foundation.h>
-#import <Intents/IntentsDefines.h>
-
-typedef NS_ENUM(NSInteger, INOutgoingMessageType) {
-    INOutgoingMessageTypeUnknown = 0,
-    INOutgoingMessageTypeOutgoingMessageText,
-    INOutgoingMessageTypeOutgoingMessageAudio,
-} API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-
-#endif // INOutgoingMessageType_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageTypeResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageTypeResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageTypeResolutionResult.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INOutgoingMessageTypeResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,27 +0,0 @@
-//
-//  INOutgoingMessageTypeResolutionResult.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Intents/INIntentResolutionResult.h>
-
-#import <Intents/INOutgoingMessageType.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INOutgoingMessageTypeResolutionResult : INIntentResolutionResult
-
-// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INOutgoingMessageType. The resolvedValue can be different than the original INOutgoingMessageType. This allows app extensions to apply business logic constraints.
-// Use +notRequired to continue with a 'nil' value.
-+ (instancetype)successWithResolvedOutgoingMessageType:(INOutgoingMessageType)resolvedOutgoingMessageType NS_SWIFT_NAME(success(with:));
-
-// This resolution result is to ask Siri to confirm if this is the value with which the user wants to continue.
-+ (instancetype)confirmationRequiredWithOutgoingMessageTypeToConfirm:(INOutgoingMessageType)outgoingMessageTypeToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INParameter.h	2020-08-10 13:39:50.000000000 -0400
@@ -13,11 +13,11 @@
 
 @interface INInteraction ()
 
-- (nullable id)parameterValueForParameter:(INParameter *)parameter API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+- (nullable id)parameterValueForParameter:(INParameter *)parameter API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx, watchos);
 
 @end
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx, watchos)
 @interface INParameter : NSObject <NSSecureCoding, NSCopying>
 
 + (instancetype)parameterForClass:(Class)aClass keyPath:(NSString *)keyPath;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPauseWorkoutIntentResponse.h	2020-08-10 13:39:41.000000000 -0400
@@ -10,7 +10,7 @@
 typedef NS_ENUM(NSInteger, INPauseWorkoutIntentResponseCode) {
     INPauseWorkoutIntentResponseCodeUnspecified = 0,
     INPauseWorkoutIntentResponseCodeReady,
-    INPauseWorkoutIntentResponseCodeContinueInApp,
+    INPauseWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INPauseWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INPauseWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INPauseWorkoutIntentResponseCodeFailure,
     INPauseWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INPauseWorkoutIntentResponseCodeFailureNoMatchingWorkout,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethod.h	2020-08-10 13:39:47.000000000 -0400
@@ -13,8 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macos, tvos)
 @interface INPaymentMethod : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodResolutionResult.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodResolutionResult.h	2020-08-10 13:39:50.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INPaymentMethodResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INPaymentMethod. The resolvedPaymentMethod can be different than the original INPaymentMethod. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPaymentMethodType.h	2020-08-10 13:39:46.000000000 -0400
@@ -21,6 +21,6 @@
     INPaymentMethodTypePrepaid,
     INPaymentMethodTypeStore,
     INPaymentMethodTypeApplePay,
-} API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INPaymentMethodType_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson+SiriAdditions.h	2020-08-10 13:39:48.000000000 -0400
@@ -14,10 +14,10 @@
 @interface INPerson (SiriAdditions) <INSpeakable>
 
 // This property is filled in with what Siri thinks are close matches to what the user said
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *siriMatches API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *siriMatches API_AVAILABLE(ios(10.3), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // This property is set to YES when the user says things like "Search for messages from me", etc.
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) BOOL isMe API_AVAILABLE(ios(11.0), watchos(4.0), macos(10.13)) API_UNAVAILABLE(tvos);
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) BOOL isMe API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2020-08-10 13:39:49.000000000 -0400
@@ -14,8 +14,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx, tvos)
 @interface INPerson : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -33,15 +33,7 @@
                                image:(nullable INImage *)image
                    contactIdentifier:(nullable NSString *)contactIdentifier
                     customIdentifier:(nullable NSString *)customIdentifier
-                        relationship:(nullable INPersonRelationship)relationship API_AVAILABLE(ios(14.0), watchos(7.0));
-
-- (instancetype)initWithPersonHandle:(INPersonHandle *)personHandle
-                      nameComponents:(nullable NSPersonNameComponents *)nameComponents
-                         displayName:(nullable NSString *)displayName
-                               image:(nullable INImage *)image
-                   contactIdentifier:(nullable NSString *)contactIdentifier
-                    customIdentifier:(nullable NSString *)customIdentifier
-                                isMe:(BOOL)isMe NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(12.0), watchos(5.0));
+                                isMe:(BOOL)isMe NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
 
 // The identity of the person in the application
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPersonHandle *personHandle;
@@ -63,15 +55,15 @@
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *customIdentifier;
 
 // This person's relationship to the user
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPersonRelationship relationship API_AVAILABLE(ios(10.2));
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPersonRelationship relationship API_AVAILABLE(ios(10.2)) API_UNAVAILABLE(macosx);
 
 @end
 
 typedef NS_ENUM(NSInteger, INPersonSuggestionType) {
-    INPersonSuggestionTypeNone API_AVAILABLE(ios(12.0), watchos(5.0)),
+    INPersonSuggestionTypeNone API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx) = 0,
     INPersonSuggestionTypeSocialProfile,
     INPersonSuggestionTypeInstantMessageAddress
-} API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
+};
 
 @interface INPerson (INInteraction)
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h	2020-08-10 13:39:42.000000000 -0400
@@ -13,20 +13,20 @@
     INPersonHandleTypeUnknown = 0,
     INPersonHandleTypeEmailAddress,
     INPersonHandleTypePhoneNumber,
-} API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx, tvos)
 @interface INPersonHandle : NSObject <NSCopying, NSSecureCoding>
 
 @property (readonly, nullable, copy, NS_NONATOMIC_IOSONLY) NSString *value;
 @property (readonly, NS_NONATOMIC_IOSONLY) INPersonHandleType type;
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INPersonHandleLabel label API_AVAILABLE(ios(10.2));
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INPersonHandleLabel label API_AVAILABLE(ios(10.2)) API_UNAVAILABLE(macosx);
 
 - (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithValue:(nullable NSString *)value type:(INPersonHandleType)type label:(nullable INPersonHandleLabel)label NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(10.2));
+- (instancetype)initWithValue:(nullable NSString *)value type:(INPersonHandleType)type label:(nullable INPersonHandleLabel)label NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(10.2)) API_UNAVAILABLE(macosx);
 - (instancetype)initWithValue:(nullable NSString *)value type:(INPersonHandleType)type;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandleLabel.h	2020-08-10 13:39:47.000000000 -0400
@@ -10,13 +10,12 @@
 
 typedef NSString *INPersonHandleLabel NS_TYPED_EXTENSIBLE_ENUM;
 
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHome NS_SWIFT_NAME(INPersonHandleLabel.home) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWork NS_SWIFT_NAME(INPersonHandleLabel.work) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabeliPhone NS_SWIFT_NAME(INPersonHandleLabel.iPhone) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMobile NS_SWIFT_NAME(INPersonHandleLabel.mobile) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMain NS_SWIFT_NAME(INPersonHandleLabel.main) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHomeFax NS_SWIFT_NAME(INPersonHandleLabel.homeFax) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWorkFax NS_SWIFT_NAME(INPersonHandleLabel.workFax) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelPager NS_SWIFT_NAME(INPersonHandleLabel.pager) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelOther NS_SWIFT_NAME(INPersonHandleLabel.other) API_AVAILABLE(ios(10.2), macos(11.0), watchos(3.2)) API_UNAVAILABLE(tvos);
-INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelSchool NS_SWIFT_NAME(INPersonHandleLabel.school) API_AVAILABLE(ios(14.0), macos(11.0), watchos(7.0)) API_UNAVAILABLE(tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHome NS_SWIFT_NAME(INPersonHandleLabel.home) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWork NS_SWIFT_NAME(INPersonHandleLabel.work) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabeliPhone NS_SWIFT_NAME(INPersonHandleLabel.iPhone) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMobile NS_SWIFT_NAME(INPersonHandleLabel.mobile) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelMain NS_SWIFT_NAME(INPersonHandleLabel.main) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelHomeFax NS_SWIFT_NAME(INPersonHandleLabel.homeFax) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelWorkFax NS_SWIFT_NAME(INPersonHandleLabel.workFax) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelPager NS_SWIFT_NAME(INPersonHandleLabel.pager) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
+INTENTS_EXTERN INPersonHandleLabel const INPersonHandleLabelOther NS_SWIFT_NAME(INPersonHandleLabel.other) API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macos, tvos);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonResolutionResult.h	2020-08-10 13:39:46.000000000 -0400
@@ -11,8 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INPersonResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INPerson. The resolvedPerson can be different than the original INPerson. This allows app extensions to add and correct attributes of the INPerson. For example, an extension may add a nickname from the app.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h	2020-08-10 13:39:41.000000000 -0400
@@ -12,23 +12,23 @@
 @interface INPerson (Deprecated)
 
 // The identity of the person in the application (e.g. email address, phone number, user handle, etc.)
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *handle API_DEPRECATED("Use personHandle instead", ios(10.0, 10.0), macos(10.12, 10.12)) API_UNAVAILABLE(watchos, tvos);
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *handle  API_DEPRECATED("Use personHandle instead", ios(10.0, 10.0), macosx(10.12, 10.12));
 
 //  This is the preferred convenience initializer if the app knows the name components of the person (e.g. given name, family name, etc).
 - (instancetype)initWithHandle:(NSString *)handle
                 nameComponents:(NSPersonNameComponents *)nameComponents
-             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macos(10.12, 10.12)) API_UNAVAILABLE(watchos, tvos);
+             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
 
 // Use this convenience initializer if the person's name is unknown
 - (instancetype)initWithHandle:(NSString *)handle
                    displayName:(nullable NSString *)displayName
-             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macos(10.12, 10.12)) API_UNAVAILABLE(watchos, tvos);
+             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
 
 - (instancetype)initWithHandle:(NSString *)handle
                 nameComponents:(nullable NSPersonNameComponents *)nameComponents
                    displayName:(nullable NSString *)displayName
                          image:(nullable INImage *)image
-             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macos(10.12, 10.12)) API_UNAVAILABLE(watchos, tvos);
+             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
 
 
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlacemarkResolutionResult.h	2020-08-10 13:39:52.000000000 -0400
@@ -11,8 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INPlacemarkResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given CLPlacemark. The resolvedPlacemark can be different than the original CLPlacemark. This allows app extensions to dynamically fill-in details about the CLPlacemark, as appropriate. To make a new CLPlacemark, see <Intents/CLPlacemark+IntentsAdditions.h>. 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h	2020-08-21 13:21:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntent.h	2020-08-10 13:39:47.000000000 -0400
@@ -22,8 +22,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INPlayMediaIntent : INIntent
 
 - (instancetype)initWithMediaItems:(nullable NSArray<INMediaItem *> *)mediaItems
@@ -62,8 +62,8 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macos, tvos)
 @protocol INPlayMediaIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h	2020-08-10 13:39:41.000000000 -0400
@@ -19,12 +19,12 @@
     INPlayMediaIntentResponseCodeFailureUnknownMediaType,
     INPlayMediaIntentResponseCodeFailureNoUnplayedContent,
     INPlayMediaIntentResponseCodeFailureRestrictedContent,
-} API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INPlayMediaIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaMediaItemResolutionResult.h	2020-08-10 13:39:43.000000000 -0400
@@ -14,19 +14,14 @@
     INPlayMediaMediaItemUnsupportedReasonExplicitContentSettings,
     INPlayMediaMediaItemUnsupportedReasonCellularDataSettings,
     INPlayMediaMediaItemUnsupportedReasonRestrictedContent,
-    INPlayMediaMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-    INPlayMediaMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INPlayMediaMediaItemResolutionResult : INMediaItemResolutionResult
 
-// Convenience method to return multiple success resolution results for an array of INMediaItems
-+ (NSArray<INPlayMediaMediaItemResolutionResult *> *)successesWithResolvedMediaItems:(NSArray<INMediaItem *> *)resolvedMediaItems NS_SWIFT_NAME(successes(with:));
-
 + (instancetype)unsupportedForReason:(INPlayMediaMediaItemUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
 
 - (instancetype)initWithMediaItemResolutionResult:(INMediaItemResolutionResult *)mediaItemResolutionResult;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaPlaybackSpeedResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaPlaybackSpeedResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaPlaybackSpeedResolutionResult.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaPlaybackSpeedResolutionResult.h	2020-08-10 13:39:49.000000000 -0400
@@ -10,12 +10,12 @@
 typedef NS_ENUM(NSInteger, INPlayMediaPlaybackSpeedUnsupportedReason) {
     INPlayMediaPlaybackSpeedUnsupportedReasonBelowMinimum = 1,
     INPlayMediaPlaybackSpeedUnsupportedReasonAboveMaximum,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INPlayMediaPlaybackSpeedResolutionResult : INDoubleResolutionResult
 
 + (instancetype)unsupportedForReason:(INPlayMediaPlaybackSpeedUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocation.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocation.h	2020-08-10 13:39:44.000000000 -0400
@@ -16,6 +16,6 @@
     INPlaybackQueueLocationNow,
     INPlaybackQueueLocationNext,
     INPlaybackQueueLocationLater,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INPlaybackQueueLocation_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocationResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocationResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocationResolutionResult.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackQueueLocationResolutionResult.h	2020-08-10 13:39:49.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INPlaybackQueueLocationResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INPlaybackQueueLocation. The resolvedValue can be different than the original INPlaybackQueueLocation. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h	2020-08-13 13:16:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatMode.h	2020-08-10 13:39:43.000000000 -0400
@@ -16,6 +16,6 @@
     INPlaybackRepeatModeNone,
     INPlaybackRepeatModeAll,
     INPlaybackRepeatModeOne,
-} API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INPlaybackRepeatMode_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatModeResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatModeResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatModeResolutionResult.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlaybackRepeatModeResolutionResult.h	2020-08-10 13:39:41.000000000 -0400
@@ -11,8 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0), watchos(5.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.0), watchos(5.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INPlaybackRepeatModeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INPlaybackRepeatMode. The resolvedValue can be different than the original INPlaybackRepeatMode. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPreferences.h	2020-08-10 13:39:41.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2), tvos(14.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INPreferences : NSObject
 
 + (INSiriAuthorizationStatus)siriAuthorizationStatus API_AVAILABLE(watchos(6.0));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h	2020-08-13 13:16:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRecurrenceRule.h	2020-08-10 13:39:43.000000000 -0400
@@ -8,20 +8,16 @@
 #import <Foundation/Foundation.h>
 
 #import <Intents/INRecurrenceFrequency.h>
-#import <Intents/INDayOfWeekOptions.h>
 
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE(ios(11.0), watchos(4.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx, tvos)
 @interface INRecurrenceRule : NSObject <NSCopying, NSSecureCoding>
 
-- (instancetype)init NS_UNAVAILABLE;
 - (instancetype)initWithInterval:(NSUInteger)interval frequency:(INRecurrenceFrequency)frequency;
-- (instancetype)initWithInterval:(NSUInteger)interval frequency:(INRecurrenceFrequency)frequency weeklyRecurrenceDays:(INDayOfWeekOptions)weeklyRecurrenceDays NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 
 @property (nonatomic, readonly) NSUInteger interval;
 @property (nonatomic, readonly) INRecurrenceFrequency frequency;
-@property (nonatomic, readonly) INDayOfWeekOptions weeklyRecurrenceDays API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h	2020-08-21 12:58:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevanceProvider.h	2020-08-10 13:39:46.000000000 -0400
@@ -56,28 +56,28 @@
     /*!
      @abstract A situation that occurs when the user is commuting, for example driving into work.
      */
-    INDailyRoutineSituationCommute API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos),
+    INDailyRoutineSituationCommute API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx),
     
     /*!
      @abstract A situation that occurs when the user connects headphones.
      */
-    INDailyRoutineSituationHeadphonesConnected API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos),
+    INDailyRoutineSituationHeadphonesConnected API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx),
     
     /*!
      @abstract A situation that occurs when the user is currently in a workout.
      */
-    INDailyRoutineSituationActiveWorkout API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos),
+    INDailyRoutineSituationActiveWorkout API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx),
     
     /*!
      @abstract A situation that occurs when the user is expected to perform more physical activity during the day.
      */
-    INDailyRoutineSituationPhysicalActivityIncomplete API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos),
-} NS_SWIFT_NAME(INDailyRoutineRelevanceProvider.Situation) API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
+    INDailyRoutineSituationPhysicalActivityIncomplete API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx),
+} NS_SWIFT_NAME(INDailyRoutineRelevanceProvider.Situation) API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
 
 /*!
  @abstract A relevance provider represents a piece of relevance information that can be used by Siri when predicting relevant shortcuts.
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx)
 @interface INRelevanceProvider : NSObject <NSCopying, NSSecureCoding>
 
 /*!
@@ -90,7 +90,7 @@
 /*!
  @abstract A relevance provider to indicate relevance at a date or date interval.
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx)
 @interface INDateRelevanceProvider : INRelevanceProvider
 
 /*!
@@ -115,7 +115,7 @@
  @abstract A relevance provider to indicate relevance at a specific location.
  @note Your app needs Always or When in Use location authorization to use this relevance provider.
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx)
 @interface INLocationRelevanceProvider : INRelevanceProvider
 
 /*!
@@ -135,7 +135,7 @@
  @abstract A relevance provider that specifies relevance during a specific situation.
  @seealso INDailyRoutineSituation
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx)
 @interface INDailyRoutineRelevanceProvider : INRelevanceProvider
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcut.h	2020-08-10 13:39:52.000000000 -0400
@@ -28,13 +28,13 @@
      @abstract The relevant shortcut represents information that the user may want to glance at.
      */
     INRelevantShortcutRoleInformation,
-} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macosx);
 
 /*!
  @abstract Lets you provide relevant shortcut to Siri, for display on the Siri Watch Face.
  @discussion Including relevance information allows Siri to make suggestions for shortcuts that the user might be interested in but has not previously performed.
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macosx)
 @interface INRelevantShortcut : NSObject <NSSecureCoding, NSCopying>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h	2020-08-13 13:16:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRelevantShortcutStore.h	2020-08-10 13:39:42.000000000 -0400
@@ -15,7 +15,7 @@
  @abstract Where relevant shortcuts are provided to Siri.
  @seealso INRelevantShortcut
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macosx)
 @interface INRelevantShortcutStore : NSObject
 
 @property (class, readonly, strong) INRelevantShortcutStore *defaultStore;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCar.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCar.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCar.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCar.h	2020-08-10 13:39:41.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INRentalCar : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCarReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCarReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCarReservation.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCarReservation.h	2020-08-10 13:39:45.000000000 -0400
@@ -16,8 +16,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx, tvos)
 @interface INRentalCarReservation : INReservation <NSCopying, NSSecureCoding>
 
 - (instancetype)initWithItemReference:(INSpeakableString *)itemReference
@@ -26,22 +26,10 @@
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
                             rentalCar:(INRentalCar *)rentalCar
                        rentalDuration:(INDateComponentsRange *)rentalDuration
                        pickupLocation:(nullable CLPlacemark *)pickupLocation
-                      dropOffLocation:(nullable CLPlacemark *)dropOffLocation NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0));
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-                            rentalCar:(INRentalCar *)rentalCar
-                       rentalDuration:(INDateComponentsRange *)rentalDuration
-                       pickupLocation:(nullable CLPlacemark *)pickupLocation
-                      dropOffLocation:(nullable CLPlacemark *)dropOffLocation;
+                      dropOffLocation:(nullable CLPlacemark *)dropOffLocation NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) INRentalCar *rentalCar;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservation.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservation.h	2020-08-10 13:39:46.000000000 -0400
@@ -14,8 +14,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INReservation : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -26,8 +26,6 @@
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INReservationStatus reservationStatus;
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *reservationHolderName;
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INReservationAction *> *actions;
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSURL *url API_DEPRECATED("Use URL instead", ios(14.0, 14.0), macos(10.16, 11.0), watchos(7.0, 7.0));
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSURL *URL API_AVAILABLE(ios(14.0), watchos(7.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationAction.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationAction.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationAction.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationAction.h	2020-08-10 13:39:44.000000000 -0400
@@ -13,8 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INReservationAction : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationActionType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationActionType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationActionType.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationActionType.h	2020-08-10 13:39:48.000000000 -0400
@@ -14,6 +14,6 @@
 typedef NS_ENUM(NSInteger, INReservationActionType) {
     INReservationActionTypeUnknown = 0,
     INReservationActionTypeCheckIn,
-} API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0)) API_UNAVAILABLE(tvos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INReservationActionType_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationStatus.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationStatus.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationStatus.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationStatus.h	2020-08-10 13:39:41.000000000 -0400
@@ -17,6 +17,6 @@
     INReservationStatusPending,
     INReservationStatusHold,
     INReservationStatusConfirmed,
-} API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0)) API_UNAVAILABLE(tvos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INReservationStatus_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurant.h	2020-08-10 13:39:53.000000000 -0400
@@ -14,7 +14,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INRestaurant : NSObject <NSSecureCoding, NSCopying>
 
 - (instancetype)initWithLocation:(CLLocation *)location name:(NSString *)name vendorIdentifier:(NSString *)vendorIdentifier restaurantIdentifier:(NSString *)restaurantIdentifier NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuest.h	2020-08-10 13:39:48.000000000 -0400
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INRestaurantGuest : INPerson
 
 - (instancetype)initWithNameComponents:(nullable NSPersonNameComponents *)nameComponents phoneNumber:(nullable NSString *)phoneNumber emailAddress:(nullable NSString *)emailAddress NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h	2020-08-13 13:16:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestDisplayPreferences.h	2020-08-10 13:39:43.000000000 -0400
@@ -11,7 +11,7 @@
 #import <Foundation/Foundation.h>
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INRestaurantGuestDisplayPreferences : NSObject <NSSecureCoding, NSCopying>
 
 @property (NS_NONATOMIC_IOSONLY) BOOL nameFieldFirstNameOptional; // indicates whether first name field is marked optional, defaults to NO
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantGuestResolutionResult.h	2020-08-10 13:39:45.000000000 -0400
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(watchos, macosx)
 @interface INRestaurantGuestResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to proceed, with a given restaurant guest. The resolvedRestaurantGuest can be different than the original restaurant guest. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h	2020-08-13 13:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantOffer.h	2020-08-10 13:39:51.000000000 -0400
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INRestaurantOffer : NSObject <NSSecureCoding, NSCopying>
 
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *offerTitleText;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservation.h	2020-08-13 13:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservation.h	2020-08-10 13:39:51.000000000 -0400
@@ -15,8 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx, tvos)
 @interface INRestaurantReservation : INReservation <NSCopying, NSSecureCoding>
 
 - (instancetype)initWithItemReference:(INSpeakableString *)itemReference
@@ -25,20 +25,9 @@
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
                   reservationDuration:(INDateComponentsRange *)reservationDuration
                             partySize:(nullable NSNumber *)partySize
-                   restaurantLocation:(CLPlacemark *)restaurantLocation NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0), watchos(7.0));
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-                  reservationDuration:(INDateComponentsRange *)reservationDuration
-                            partySize:(nullable NSNumber *)partySize
-                   restaurantLocation:(CLPlacemark *)restaurantLocation NS_REFINED_FOR_SWIFT;
+                   restaurantLocation:(CLPlacemark *)restaurantLocation NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *reservationDuration;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationBooking.h	2020-08-10 13:39:43.000000000 -0400
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 // represents a booking at a restaurant during a given time for a given party size
 @interface INRestaurantReservationBooking : NSObject <NSSecureCoding, NSCopying>
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservationUserBooking.h	2020-08-10 13:39:51.000000000 -0400
@@ -19,10 +19,9 @@
     INRestaurantReservationUserBookingStatusDenied
 };
 
-NS_ASSUME_NONNULL_BEGIN
-
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
+NS_ASSUME_NONNULL_BEGIN
 @interface INRestaurantReservationUserBooking : INRestaurantReservationBooking <NSCopying>
 
 - (instancetype)initWithRestaurant:(INRestaurant *)restaurant bookingDate:(NSDate *)bookingDate partySize:(NSUInteger)partySize bookingIdentifier:(NSString *)bookingIdentifier guest:(INRestaurantGuest *)guest status:(INRestaurantReservationUserBookingStatus)status dateStatusModified:(NSDate *)dateStatusModified;
@@ -35,5 +34,4 @@
 @property (copy, NS_NONATOMIC_IOSONLY) NSDate *dateStatusModified; // date indicating when the status was updated to its current value
 
 @end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	2020-08-13 13:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantResolutionResult.h	2020-08-10 13:39:53.000000000 -0400
@@ -15,7 +15,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(watchos, macosx)
 @interface INRestaurantResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to proceed, with a given restaurant. The resolvedRestaurant can be different than the original restaurant. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INResumeWorkoutIntentResponse.h	2020-08-10 13:39:50.000000000 -0400
@@ -10,7 +10,7 @@
 typedef NS_ENUM(NSInteger, INResumeWorkoutIntentResponseCode) {
     INResumeWorkoutIntentResponseCodeUnspecified = 0,
     INResumeWorkoutIntentResponseCodeReady,
-    INResumeWorkoutIntentResponseCodeContinueInApp,
+    INResumeWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INResumeWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INResumeWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INResumeWorkoutIntentResponseCodeFailure,
     INResumeWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INResumeWorkoutIntentResponseCodeFailureNoMatchingWorkout,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h	2020-08-13 13:16:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INRideDriver.h	2020-08-10 13:39:43.000000000 -0400
@@ -23,7 +23,7 @@
                      nameComponents:(nullable NSPersonNameComponents *)nameComponents
                         displayName:(nullable NSString *)displayName
                               image:(nullable INImage *)image
-                             rating:(nullable NSString *)rating NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(10.2), watchos(3.2));
+                             rating:(nullable NSString *)rating NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(10.2), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 @end
  
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntent.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntent.h	2020-08-10 13:39:50.000000000 -0400
@@ -15,8 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INSearchForMediaIntent : INIntent
 
 - (instancetype)initWithMediaItems:(nullable NSArray<INMediaItem *> *)mediaItems
@@ -35,8 +35,8 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @protocol INSearchForMediaIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntentResponse.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaIntentResponse.h	2020-08-10 13:39:51.000000000 -0400
@@ -17,12 +17,12 @@
     INSearchForMediaIntentResponseCodeSuccess,
     INSearchForMediaIntentResponseCodeFailure,
     INSearchForMediaIntentResponseCodeFailureRequiringAppLaunch,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INSearchForMediaIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h	2020-08-13 13:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForMediaMediaItemResolutionResult.h	2020-08-10 13:39:51.000000000 -0400
@@ -14,19 +14,14 @@
     INSearchForMediaMediaItemUnsupportedReasonExplicitContentSettings,
     INSearchForMediaMediaItemUnsupportedReasonCellularDataSettings,
     INSearchForMediaMediaItemUnsupportedReasonRestrictedContent,
-    INSearchForMediaMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-    INSearchForMediaMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INSearchForMediaMediaItemResolutionResult : INMediaItemResolutionResult
 
-// Convenience method to return multiple success resolution results for an array of INMediaItems
-+ (NSArray<INSearchForMediaMediaItemResolutionResult *> *)successesWithResolvedMediaItems:(NSArray<INMediaItem *> *)resolvedMediaItems NS_SWIFT_NAME(successes(with:));
-
 + (instancetype)unsupportedForReason:(INSearchForMediaMediaItemUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
 
 - (instancetype)initWithMediaItemResolutionResult:(INMediaItemResolutionResult *)mediaItemResolutionResult;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSeat.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSeat.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSeat.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSeat.h	2020-08-10 13:39:45.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INSeat : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageAttachment.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageAttachment.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageAttachment.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageAttachment.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,24 +0,0 @@
-//
-//  INSendMessageAttachment.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-@class INFile;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INSendMessageAttachment : NSObject
-
-+ (INSendMessageAttachment *)attachmentWithAudioMessageFile:(INFile *)audioMessageFile;
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INFile *audioMessageFile;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2020-08-21 12:59:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent.h	2020-08-10 13:39:51.000000000 -0400
@@ -8,12 +8,8 @@
 #import <Intents/INIntent.h>
 #import <Intents/INIntentResolutionResult.h>
 
-#import <Intents/INOutgoingMessageType.h>
-
-@class INOutgoingMessageTypeResolutionResult;
 @class INPerson;
 @class INPersonResolutionResult;
-@class INSendMessageAttachment;
 @class INSendMessageRecipientResolutionResult;
 @class INSpeakableString;
 @class INSpeakableStringResolutionResult;
@@ -26,19 +22,15 @@
 @interface INSendMessageIntent : INIntent
 
 - (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
-               outgoingMessageType:(INOutgoingMessageType)outgoingMessageType
                            content:(nullable NSString *)content
                 speakableGroupName:(nullable INSpeakableString *)speakableGroupName
             conversationIdentifier:(nullable NSString *)conversationIdentifier
                        serviceName:(nullable NSString *)serviceName
-                            sender:(nullable INPerson *)sender
-                       attachments:(nullable NSArray<INSendMessageAttachment *> *)attachments NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0), macosx(11.0));
+                            sender:(nullable INPerson *)sender NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0), macosx(10.13));
 
 // Contacts to whom the message should be sent.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *recipients;
 
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INOutgoingMessageType outgoingMessageType API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
-
 // Body text of the message.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *content;
 
@@ -52,8 +44,6 @@
 // The person, or account, sending the message.
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *sender;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INSendMessageAttachment *> *attachments API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
-
 @end
 
 @class INSendMessageIntentResponse;
@@ -116,9 +106,6 @@
 - (void)resolveGroupNameForSendMessage:(INSendMessageIntent *)intent
                     withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveGroupName(for:with:)) API_DEPRECATED("resolveGroupNameForSendMessage:withCompletion: is deprecated. Use resolveSpeakableGroupNameForSendMessage:withCompletion: instead", ios(10.0, 11.0), watchos(3.2, 4.0)) API_UNAVAILABLE(macos);
 
-- (void)resolveOutgoingMessageTypeForSendMessage:(INSendMessageIntent *)intent
-                    withCompletion:(void (^)(INOutgoingMessageTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveOutgoingMessageType(for:with:)) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
-
 - (void)resolveContentForSendMessage:(INSendMessageIntent *)intent
                     withCompletion:(void (^)(INStringResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveContent(for:with:));
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendMessageIntent_Deprecated.h	2020-08-10 13:39:41.000000000 -0400
@@ -17,21 +17,6 @@
                        serviceName:(nullable NSString *)serviceName
                             sender:(nullable INPerson *)sender API_DEPRECATED("Use the designated initializer instead", ios(10.0, 11.0), watchos(3.2, 4.0));
 
-- (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
-                           content:(nullable NSString *)content
-                speakableGroupName:(nullable INSpeakableString *)speakableGroupName
-            conversationIdentifier:(nullable NSString *)conversationIdentifier
-                       serviceName:(nullable NSString *)serviceName
-                            sender:(nullable INPerson *)sender API_DEPRECATED("Use the designated initializer with outgoingMessageType instead", ios(11.0, 14.0), watchos(4.0, 7.0), macosx(10.13, 11.0));
-
-- (instancetype)initWithRecipients:(nullable NSArray<INPerson *> *)recipients
-               outgoingMessageType:(INOutgoingMessageType)outgoingMessageType
-                           content:(nullable NSString *)content
-                speakableGroupName:(nullable INSpeakableString *)speakableGroupName
-            conversationIdentifier:(nullable NSString *)conversationIdentifier
-                       serviceName:(nullable NSString *)serviceName
-                            sender:(nullable INPerson *)sender API_DEPRECATED("Use the designated initializer with attachments instead instead", ios(14.0, 14.0), watchos(7.0, 7.0), macosx(10.16, 11.0));
-
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *groupName API_DEPRECATED("Use speakableGroupNames instead", ios(10.0, 11.0), watchos(3.2, 4.0));
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	2020-08-13 13:16:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntent.h	2020-08-10 13:39:44.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos, tvos)
+API_UNAVAILABLE(watchos, macos)
 @interface INSendRideFeedbackIntent : INIntent
 
 - (id)init NS_UNAVAILABLE;
@@ -31,7 +31,7 @@
  */
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos, tvos)
+API_UNAVAILABLE(watchos, macos)
 @protocol INSendRideFeedbackIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSendRideFeedbackIntentResponse.h	2020-08-10 13:39:46.000000000 -0400
@@ -12,12 +12,12 @@
     INSendRideFeedbackIntentResponseCodeReady,
     INSendRideFeedbackIntentResponseCodeSuccess,
     INSendRideFeedbackIntentResponseCodeFailure,
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos, tvos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, macos);
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0))
-API_UNAVAILABLE(watchos, macos, tvos)
+API_UNAVAILABLE(watchos, macos)
 @interface INSendRideFeedbackIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcut.h	2020-08-10 13:39:53.000000000 -0400
@@ -12,7 +12,7 @@
 /*!
  @abstract A shortcut is an action that can be suggested by the system or added to Siri.
  */
-API_AVAILABLE(ios(12.0), macos(11.0), watchos(5.0)) API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos)
 @interface INShortcut : NSObject <NSSecureCoding, NSCopying>
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	2020-08-13 13:16:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INShortcutAvailabilityOptions.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,24 +0,0 @@
-//
-//  INShortcutAvailabilityOptions.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#ifndef INShortcutAvailabilityOptions_h
-#define INShortcutAvailabilityOptions_h
-
-#import <Foundation/Foundation.h>
-#import <Intents/IntentsDefines.h>
-
-typedef NS_OPTIONS(NSUInteger, INShortcutAvailabilityOptions) {
-    INShortcutAvailabilityOptionSleepMindfulness = (1UL << 0),
-    INShortcutAvailabilityOptionSleepJournaling = (1UL << 1),
-    INShortcutAvailabilityOptionSleepMusic = (1UL << 2),
-    INShortcutAvailabilityOptionSleepPodcasts = (1UL << 3),
-    INShortcutAvailabilityOptionSleepReading = (1UL << 4),
-    INShortcutAvailabilityOptionSleepWrapUpYourDay = (1UL << 5),
-    INShortcutAvailabilityOptionSleepYogaAndStretching = (1UL << 6),
-} API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-
-#endif // INShortcutAvailabilityOptions_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h	2020-08-13 13:16:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSiriAuthorizationStatus.h	2020-08-10 13:39:53.000000000 -0400
@@ -32,6 +32,6 @@
     
     // User has authorized this application to use Siri services.
     INSiriAuthorizationStatusAuthorized
-} API_AVAILABLE(ios(10.0), watchos(3.2), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 #endif /* INSiriAuthorizationStatus_h */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	2020-08-10 13:39:46.000000000 -0400
@@ -7,7 +7,8 @@
 
 #import <Foundation/Foundation.h>
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2), tvos(14.0))
+API_AVAILABLE(ios(10.0), watchos(3.2))
+API_UNAVAILABLE(macosx, tvos)
 @protocol INSpeakable <NSObject>
 
 @property (readonly, strong, nonnull, NS_NONATOMIC_IOSONLY) NSString *spokenPhrase;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2020-08-13 13:16:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableString.h	2020-08-10 13:39:49.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INSpeakableString : NSObject <INSpeakable, NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -22,9 +22,9 @@
 
 - (instancetype)initWithIdentifier:(NSString *)identifier
                       spokenPhrase:(NSString *)spokenPhrase
-                 pronunciationHint:(nullable NSString *)pronunciationHint API_DEPRECATED("Please use -initWithVocabularyIdentifier:spokenPhrase:pronunciationHint:", ios(10.0, 11.0), watchos(3.2, 4.0)) API_UNAVAILABLE(macos, tvos);
+                 pronunciationHint:(nullable NSString *)pronunciationHint API_DEPRECATED("Please use -initWithVocabularyIdentifier:spokenPhrase:pronunciationHint:", ios(10.0, 11.0), watchos(3.2, 4.0));
 
-- (instancetype)initWithSpokenPhrase:(NSString *)spokenPhrase API_AVAILABLE(ios(10.2));
+- (instancetype)initWithSpokenPhrase:(NSString *)spokenPhrase API_AVAILABLE(ios(10.2)) API_UNAVAILABLE(macosx);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h	2020-08-13 13:16:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakableStringResolutionResult.h	2020-08-10 13:39:47.000000000 -0400
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INSpeakableStringResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given INSpeakableString. The resolvedString can be different than the original INSpeakableString. This allows app extensions to add a pronunciationHint, or otherwise tweak the string.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeedResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeedResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeedResolutionResult.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeedResolutionResult.h	2020-08-10 13:39:52.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INSpeedResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given speed. The resolvedSpeed can be different than the original speed. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,26 +0,0 @@
-//
-//  INStartCallCallRecordToCallBackResolutionResult.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Intents/INCallRecordResolutionResult.h>
-
-typedef NS_ENUM(NSInteger, INStartCallCallRecordToCallBackUnsupportedReason) {
-    INStartCallCallRecordToCallBackUnsupportedReasonNoMatchingCall = 1,
-} API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(14.0), watchos(7.0))
-API_UNAVAILABLE(macos, tvos)
-@interface INStartCallCallRecordToCallBackResolutionResult : INCallRecordResolutionResult
-
-+ (instancetype)unsupportedForReason:(INStartCallCallRecordToCallBackUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
-
-- (instancetype)initWithCallRecordResolutionResult:(INCallRecordResolutionResult *)callRecordResolutionResult;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h	2020-08-10 13:39:41.000000000 -0400
@@ -13,7 +13,7 @@
     INStartCallContactUnsupportedReasonNoHandleForLabel,
     INStartCallContactUnsupportedReasonInvalidHandle,
     INStartCallContactUnsupportedReasonUnsupportedMmiUssd,
-    INStartCallContactUnsupportedReasonNoCallHistoryForRedial API_DEPRECATED("", ios(13.0, 14.0), watchos(6.0, 7.0)) API_UNAVAILABLE(macos),
+    INStartCallContactUnsupportedReasonNoCallHistoryForRedial,
     INStartCallContactUnsupportedReasonNoUsableHandleForRedial,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h	2020-08-21 13:03:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h	2020-08-10 13:39:44.000000000 -0400
@@ -15,9 +15,6 @@
 
 @class INCallCapabilityResolutionResult;
 @class INCallDestinationTypeResolutionResult;
-@class INCallRecord;
-@class INCallRecordFilter;
-@class INCallRecordResolutionResult;
 @class INPerson;
 @class INPersonResolutionResult;
 @class INStartCallCallCapabilityResolutionResult;
@@ -29,16 +26,11 @@
 API_UNAVAILABLE(macos, tvos)
 @interface INStartCallIntent : INIntent
 
-- (instancetype)initWithCallRecordFilter:(nullable INCallRecordFilter *)callRecordFilter
-                    callRecordToCallBack:(nullable INCallRecord *)callRecordToCallBack
-                              audioRoute:(INCallAudioRoute)audioRoute
-                         destinationType:(INCallDestinationType)destinationType
-                                contacts:(nullable NSArray<INPerson *> *)contacts
-                          callCapability:(INCallCapability)callCapability NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0), macosx(11.0));
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCallRecordFilter *callRecordFilter API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
-
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCallRecord *callRecordToCallBack API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
+- (instancetype)initWithAudioRoute:(INCallAudioRoute)audioRoute
+                   destinationType:(INCallDestinationType)destinationType
+                          contacts:(nullable NSArray<INPerson *> *)contacts
+            recordTypeForRedialing:(INCallRecordType)recordTypeForRedialing
+                    callCapability:(INCallCapability)callCapability NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallAudioRoute audioRoute;
 
@@ -46,6 +38,8 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *contacts;
 
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType recordTypeForRedialing;
+
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
 
 @end
@@ -101,9 +95,6 @@
  @see INIntentResolutionResult
  */
 
-- (void)resolveCallRecordToCallBackForStartCall:(INStartCallIntent *)intent
-                    withCompletion:(void (^)(INCallRecordResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallRecordToCallBack(for:with:)) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
-
 - (void)resolveDestinationTypeForStartCall:(INStartCallIntent *)intent
                     withCompletion:(void (^)(INCallDestinationTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDestinationType(for:with:));
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h	2020-08-13 13:16:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,24 +0,0 @@
-//
-//  INStartCallIntent_Deprecated.h
-//  Intents
-//
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
-//
-
-#import <Intents/INStartCallIntent.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@interface INStartCallIntent (Deprecated)
-
-- (instancetype)initWithAudioRoute:(INCallAudioRoute)audioRoute
-                   destinationType:(INCallDestinationType)destinationType
-                          contacts:(nullable NSArray<INPerson *> *)contacts
-            recordTypeForRedialing:(INCallRecordType)recordTypeForRedialing
-                    callCapability:(INCallCapability)callCapability API_DEPRECATED_WITH_REPLACEMENT("-initWithCallRecordFilter:callRecordToCallBack:audioRoute:destinationType:contacts:callCapability:", ios(13.0, 14.0), watchos(6.0, 7.0)) API_UNAVAILABLE(macos);
-
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType recordTypeForRedialing API_DEPRECATED("", ios(13.0, 14.0), watchos(6.0, 7.0)) API_UNAVAILABLE(macos);
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h	2020-08-13 13:16:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartWorkoutIntentResponse.h	2020-08-10 13:39:41.000000000 -0400
@@ -10,7 +10,7 @@
 typedef NS_ENUM(NSInteger, INStartWorkoutIntentResponseCode) {
     INStartWorkoutIntentResponseCodeUnspecified = 0,
     INStartWorkoutIntentResponseCodeReady,
-    INStartWorkoutIntentResponseCodeContinueInApp,
+    INStartWorkoutIntentResponseCodeContinueInApp API_AVAILABLE(watchos(3.2)) API_DEPRECATED("INStartWorkoutIntentResponseCodeContinueInApp is deprecated on iOS. Please use INStartWorkoutIntentResponseCodeHandleInApp instead", ios(10.0, 11.0)),
     INStartWorkoutIntentResponseCodeFailure,
     INStartWorkoutIntentResponseCodeFailureRequiringAppLaunch,
     INStartWorkoutIntentResponseCodeFailureOngoingWorkout,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INStringResolutionResult.h	2020-08-10 13:39:52.000000000 -0400
@@ -9,8 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INStringResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given string. The resolvedString can be different than the original string. This allows app extensions to apply business logic constraints to the string.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTemperatureResolutionResult.h	2020-08-10 13:39:45.000000000 -0400
@@ -9,8 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(10.0), macos(11.0), watchos(3.2))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx)
 @interface INTemperatureResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given temperature. The resolvedTemperature can be different than the original temperature. This allows app extensions to apply business logic constraints to the temperature. For example, constraining it to a maximum or minimum value.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTermsAndConditions.h	2020-08-10 13:39:52.000000000 -0400
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.0))
-API_UNAVAILABLE(macos, watchos, tvos)
+API_UNAVAILABLE(macosx, watchos)
 @interface INTermsAndConditions : NSObject <NSSecureCoding, NSCopying>
 
 - (instancetype)initWithLocalizedTermsAndConditionsText:(NSString *)localizedTermsAndConditionsText privacyPolicyURL:(nullable NSURL*)privacyPolicyURL termsAndConditionsURL:(nullable NSURL *)termsAndConditionsURL NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h	2020-08-13 13:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTextNoteContent.h	2020-08-10 13:39:51.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(11.0), watchos(4.0))
-API_UNAVAILABLE(macos, tvos)
+API_UNAVAILABLE(macosx, tvos)
 @interface INTextNoteContent : INNoteContent <NSSecureCoding, NSCopying>
 
 - (instancetype)initWithText:(NSString *)text;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEvent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEvent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEvent.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEvent.h	2020-08-10 13:39:52.000000000 -0400
@@ -14,8 +14,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INTicketedEvent : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventCategory.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventCategory.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventCategory.h	2020-08-13 13:16:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventCategory.h	2020-08-10 13:39:52.000000000 -0400
@@ -14,6 +14,6 @@
 typedef NS_ENUM(NSInteger, INTicketedEventCategory) {
     INTicketedEventCategoryUnknown = 0,
     INTicketedEventCategoryMovie,
-} API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0)) API_UNAVAILABLE(tvos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 #endif // INTicketedEventCategory_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventReservation.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventReservation.h	2020-08-10 13:39:46.000000000 -0400
@@ -15,8 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx, tvos)
 @interface INTicketedEventReservation : INReservation <NSCopying, NSSecureCoding>
 
 - (instancetype)initWithItemReference:(INSpeakableString *)itemReference
@@ -25,18 +25,8 @@
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
                          reservedSeat:(nullable INSeat *)reservedSeat
-                                event:(INTicketedEvent *)event NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0));
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-                         reservedSeat:(nullable INSeat *)reservedSeat
-                                event:(INTicketedEvent *)event;
+                                event:(INTicketedEvent *)event NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) INTicketedEvent *event;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTimeIntervalResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTimeIntervalResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTimeIntervalResolutionResult.h	2020-08-13 13:16:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTimeIntervalResolutionResult.h	2020-08-10 13:39:45.000000000 -0400
@@ -9,8 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx)
 @interface INTimeIntervalResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed with a given value. The resolvedValue need not be identical to the input value. If the app extension wants to continue with a 'nil' value, it must use +notRequired.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainReservation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainReservation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainReservation.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainReservation.h	2020-08-10 13:39:52.000000000 -0400
@@ -14,8 +14,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INTrainReservation : INReservation <NSCopying, NSSecureCoding>
 
 - (instancetype)initWithItemReference:(INSpeakableString *)itemReference
@@ -23,19 +23,9 @@
                           bookingTime:(nullable NSDate *)bookingTime
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
-                              actions:(nullable NSArray<INReservationAction *> *)actions
-                                  URL:(nullable NSURL *)URL
-                         reservedSeat:(nullable INSeat *)reservedSeat
-                            trainTrip:(INTrainTrip *)trainTrip NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0));
-
-- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
-                    reservationNumber:(nullable NSString *)reservationNumber
-                          bookingTime:(nullable NSDate *)bookingTime
-                    reservationStatus:(INReservationStatus)reservationStatus
-                reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions 
                          reservedSeat:(nullable INSeat *)reservedSeat
-                            trainTrip:(INTrainTrip *)trainTrip;
+                            trainTrip:(INTrainTrip *)trainTrip NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSeat *reservedSeat;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainTrip.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainTrip.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainTrip.h	2020-08-13 13:16:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainTrip.h	2020-08-10 13:39:53.000000000 -0400
@@ -12,8 +12,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INTrainTrip : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INURLResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INURLResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INURLResolutionResult.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INURLResolutionResult.h	2020-08-10 13:39:50.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INURLResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given url. The resolvedURL can be different than the original url. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpcomingMediaManager.h	2020-08-10 13:39:46.000000000 -0400
@@ -13,9 +13,9 @@
 typedef NS_ENUM(NSInteger, INUpcomingMediaPredictionMode) {
     INUpcomingMediaPredictionModeDefault = 0,
     INUpcomingMediaPredictionModeOnlyPredictSuggestedIntents = 1,
-} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
+} API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos, macosx);
 
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos, macosx)
 @interface INUpcomingMediaManager : NSObject
 
 @property (class, readonly, NS_NONATOMIC_IOSONLY) INUpcomingMediaManager *sharedManager;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntent.h	2020-08-21 12:58:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntent.h	2020-08-10 13:39:47.000000000 -0400
@@ -18,8 +18,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INUpdateMediaAffinityIntent : INIntent
 
 - (instancetype)initWithMediaItems:(nullable NSArray<INMediaItem *> *)mediaItems
@@ -41,8 +41,8 @@
  @discussion The minimum requirement for an implementing class is that it should be able to handle the intent. The resolution and confirmation methods are optional. The handling method is always called last, after resolving and confirming the intent.
  */
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @protocol INUpdateMediaAffinityIntentHandling <NSObject>
 
 @required
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntentResponse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntentResponse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntentResponse.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityIntentResponse.h	2020-08-10 13:39:45.000000000 -0400
@@ -14,12 +14,12 @@
     INUpdateMediaAffinityIntentResponseCodeSuccess,
     INUpdateMediaAffinityIntentResponseCodeFailure,
     INUpdateMediaAffinityIntentResponseCodeFailureRequiringAppLaunch,
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INUpdateMediaAffinityIntentResponse : INIntentResponse
 
 - (id)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h	2020-08-13 13:16:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUpdateMediaAffinityMediaItemResolutionResult.h	2020-08-10 13:39:47.000000000 -0400
@@ -14,19 +14,14 @@
     INUpdateMediaAffinityMediaItemUnsupportedReasonExplicitContentSettings,
     INUpdateMediaAffinityMediaItemUnsupportedReasonCellularDataSettings,
     INUpdateMediaAffinityMediaItemUnsupportedReasonRestrictedContent,
-    INUpdateMediaAffinityMediaItemUnsupportedReasonServiceUnavailable API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-    INUpdateMediaAffinityMediaItemUnsupportedReasonRegionRestriction API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos),
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0))
-API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macos, tvos)
 @interface INUpdateMediaAffinityMediaItemResolutionResult : INMediaItemResolutionResult
 
-// Convenience method to return multiple success resolution results for an array of INMediaItems
-+ (NSArray<INUpdateMediaAffinityMediaItemResolutionResult *> *)successesWithResolvedMediaItems:(NSArray<INMediaItem *> *)resolvedMediaItems NS_SWIFT_NAME(successes(with:));
-
 + (instancetype)unsupportedForReason:(INUpdateMediaAffinityMediaItemUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
 
 - (instancetype)initWithMediaItemResolutionResult:(INMediaItemResolutionResult *)mediaItemResolutionResult;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h	2020-08-13 13:16:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h	2020-08-10 13:39:42.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(tvos, macosx)
 @interface INUserContext : NSObject<NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2020-08-21 12:56:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVocabulary.h	2020-08-10 13:39:45.000000000 -0400
@@ -61,9 +61,9 @@
     
     /// The name of a Podcast or Radio show title as a person will say it, for example "Fresh Air".
     INVocabularyStringTypeMediaShowTitle API_AVAILABLE(ios(13.0), watchos(6.0))
-} API_AVAILABLE(ios(10.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(6.0)) API_UNAVAILABLE(tvos, macosx);
 
-API_AVAILABLE(ios(10.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(10.0), watchos(6.0)) API_UNAVAILABLE(tvos, macosx)
 @interface INVocabulary : NSObject
 
 + (instancetype)sharedVocabulary;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVoiceShortcutCenter.h	2020-08-10 13:39:50.000000000 -0400
@@ -17,7 +17,7 @@
  @abstract Lets you access shortcuts that have been added to Siri
  @seealso INVoiceShortcut
  */
-API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macosx)
 @interface INVoiceShortcutCenter : NSObject
 
 @property (class, strong, readonly) INVoiceShortcutCenter *sharedCenter;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVolumeResolutionResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVolumeResolutionResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVolumeResolutionResult.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INVolumeResolutionResult.h	2020-08-10 13:39:49.000000000 -0400
@@ -9,8 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(11.0), watchos(6.0))
-API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(13.0), watchos(6.0))
+API_UNAVAILABLE(macosx)
 @interface INVolumeResolutionResult : INIntentResolutionResult
 
 // This resolution result is for when the app extension wants to tell Siri to proceed, with a given volume. The resolvedVolume can be different than the original volume. This allows app extensions to apply business logic constraints.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2020-08-21 02:40:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2020-06-06 00:20:40.000000000 -0400
@@ -1,7 +1,5 @@
 ---
 Classes:
-- Name: INCarHeadUnit
-  SwiftName: INCar.HeadUnit
 - Name: INMediaDestination
   SwiftBridge: INMediaDestination
   SwiftName: INMediaDestinationReference
@@ -128,20 +126,6 @@
     - Selector: 'resolveWorkoutNameForCancelWorkout:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveWorkoutName(forCancelWorkout:with:)'
-  - Name: INChangeAlarmStatusIntentHandling
-    Methods:
-    - Selector: 'confirmChangeAlarmStatus:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(changeAlarmStatus:completion:)'
-    - Selector: 'handleChangeAlarmStatus:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(changeAlarmStatus:completion:)'
-    - Selector: 'resolveAlarmsForChangeAlarmStatus:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAlarms(forChangeAlarmStatus:with:)'
-    - Selector: 'resolveOperationForChangeAlarmStatus:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveOperation(forChangeAlarmStatus:with:)'
   - Name: INCompressFileIntentHandling
     Methods:
     - Selector: 'confirmCompressFile:completion:'
@@ -216,23 +200,6 @@
     - Selector: 'resolveSourceTypeForCopyFile:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveSourceType(forCopyFile:with:)'
-  - Name: INCreateAlarmIntentHandling
-    Methods:
-    - Selector: 'confirmCreateAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(createAlarm:completion:)'
-    - Selector: 'handleCreateAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(createAlarm:completion:)'
-    - Selector: 'resolveAlarmRepeatScheduleOptionsForCreateAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAlarmRepeatScheduleOptions(forCreateAlarm:with:)'
-    - Selector: 'resolveLabelForCreateAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveLabel(forCreateAlarm:with:)'
-    - Selector: 'resolveTimeForCreateAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTime(forCreateAlarm:with:)'
   - Name: INCreateFileIntentHandling
     Methods:
     - Selector: 'confirmCreateFile:completion:'
@@ -304,17 +271,6 @@
     - Selector: 'resolveTypeForCreateTimer:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveType(forCreateTimer:with:)'
-  - Name: INDeleteAlarmIntentHandling
-    Methods:
-    - Selector: 'confirmDeleteAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(deleteAlarm:completion:)'
-    - Selector: 'handleDeleteAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(deleteAlarm:completion:)'
-    - Selector: 'resolveAlarmsForDeleteAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAlarms(forDeleteAlarm:with:)'
   - Name: INDeleteFilePermanentlyIntentHandling
     Methods:
     - Selector: 'confirmDeleteFilePermanently:completion:'
@@ -334,14 +290,6 @@
     - Selector: 'resolveSampleUuidsForDeleteHealthSample:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveSampleUuids(forDeleteHealthSample:with:)'
-  - Name: INDeleteParkingLocationIntentHandling
-    Methods:
-    - Selector: 'confirmDeleteParkingLocation:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(deleteParkingLocation:completion:)'
-    - Selector: 'handleDeleteParkingLocation:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(deleteParkingLocation:completion:)'
   - Name: INDeleteTasksIntentHandling
     Methods:
     - Selector: 'confirmDeleteTasks:completion:'
@@ -448,20 +396,6 @@
     - Selector: 'stopSendingUpdatesForGetRideStatus:'
       MethodKind: Instance
       SwiftName: 'stopSendingUpdates(forGetRideStatus:)'
-  - Name: INGetSettingIntentHandling
-    Methods:
-    - Selector: 'confirmGetSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(getSetting:completion:)'
-    - Selector: 'handleGetSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(getSetting:completion:)'
-    - Selector: 'resolveConfirmationValueForGetSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveConfirmationValue(forGetSetting:with:)'
-    - Selector: 'resolveSettingMetadataForGetSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveSettingMetadata(forGetSetting:with:)'
   - Name: INGetVisualCodeIntentHandling
     Methods:
     - Selector: 'confirmGetVisualCode:completion:'
@@ -489,14 +423,6 @@
     - Selector: 'handleIdentifyIncomingCaller:completion:'
       MethodKind: Instance
       SwiftName: 'handle(identifyIncomingCaller:completion:)'
-  - Name: INListCarsIntentHandling
-    Methods:
-    - Selector: 'confirmListCars:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(listCars:completion:)'
-    - Selector: 'handleListCars:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(listCars:completion:)'
   - Name: INListRideOptionsIntentHandling
     Methods:
     - Selector: 'confirmListRideOptions:completion:'
@@ -577,20 +503,6 @@
     - Selector: 'resolveScopeForOpenFile:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveScope(forOpenFile:with:)'
-  - Name: INOpenSettingIntentHandling
-    Methods:
-    - Selector: 'confirmOpenSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(openSetting:completion:)'
-    - Selector: 'handleOpenSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(openSetting:completion:)'
-    - Selector: 'resolveSearchQueryForOpenSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveSearchQuery(forOpenSetting:with:)'
-    - Selector: 'resolveSettingMetadataForOpenSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveSettingMetadata(forOpenSetting:with:)'
   - Name: INPauseTimerIntentHandling
     Methods:
     - Selector: 'confirmPauseTimer:completion:'
@@ -873,20 +785,6 @@
     - Selector: 'resolveValuesForSaveHealthSample:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveValues(forSaveHealthSample:with:)'
-  - Name: INSaveParkingLocationIntentHandling
-    Methods:
-    - Selector: 'confirmSaveParkingLocation:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(saveParkingLocation:completion:)'
-    - Selector: 'handleSaveParkingLocation:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(saveParkingLocation:completion:)'
-    - Selector: 'resolveParkingLocationForSaveParkingLocation:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveParkingLocation(forSaveParkingLocation:with:)'
-    - Selector: 'resolveParkingNoteForSaveParkingLocation:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveParkingNote(forSaveParkingLocation:with:)'
   - Name: INSaveProfileInCarIntentHandling
     Methods:
     - Selector: 'confirmSaveProfileInCar:completion:'
@@ -909,17 +807,6 @@
     - Selector: 'handleScanVisualCode:completion:'
       MethodKind: Instance
       SwiftName: 'handle(scanVisualCode:completion:)'
-  - Name: INSearchAlarmIntentHandling
-    Methods:
-    - Selector: 'confirmSearchAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(searchAlarm:completion:)'
-    - Selector: 'handleSearchAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(searchAlarm:completion:)'
-    - Selector: 'resolveAlarmsForSearchAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAlarms(forSearchAlarm:with:)'
   - Name: INSearchCallHistoryIntentHandling
     Methods:
     - Selector: 'confirmSearchCallHistory:completion:'
@@ -986,17 +873,6 @@
     - Selector: 'resolveStatusForSearchForBills:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveStatus(forSearchForBills:with:)'
-  - Name: INSearchForContactIntentHandling
-    Methods:
-    - Selector: 'confirmSearchForContact:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(searchForContact:completion:)'
-    - Selector: 'handleSearchForContact:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(searchForContact:completion:)'
-    - Selector: 'resolveContactIdentifiersForSearchForContact:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveContactIdentifiers(forSearchForContact:with:)'
   - Name: INSearchForFilesIntentHandling
     Methods:
     - Selector: 'confirmSearchForFiles:completion:'
@@ -1023,14 +899,6 @@
     - Selector: 'resolveScopeForSearchForFiles:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveScope(forSearchForFiles:with:)'
-  - Name: INSearchForMeCardIntentHandling
-    Methods:
-    - Selector: 'confirmSearchForMeCard:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(searchForMeCard:completion:)'
-    - Selector: 'handleSearchForMeCard:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(searchForMeCard:completion:)'
   - Name: INSearchForMediaIntentHandling
     Methods:
     - Selector: 'confirmSearchForMedia:completion:'
@@ -1163,9 +1031,6 @@
     - Selector: 'resolveGroupNameForSendMessage:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveGroupName(forSendMessage:with:)'
-    - Selector: 'resolveOutgoingMessageTypeForSendMessage:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveOutgoingMessageType(forSendMessage:with:)'
     - Selector: 'resolveRecipientsForSendMessage:completion:'
       MethodKind: Instance
       SwiftName: 'resolveRecipients(forSendMessage:with:)'
@@ -1212,23 +1077,6 @@
     - Selector: 'resolveRelativeAudioSourceReferenceForSetAudioSourceInCar:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveRelativeAudioSourceReference(forSetAudioSourceInCar:with:)'
-  - Name: INSetBinarySettingIntentHandling
-    Methods:
-    - Selector: 'confirmSetBinarySetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(setBinarySetting:completion:)'
-    - Selector: 'handleSetBinarySetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(setBinarySetting:completion:)'
-    - Selector: 'resolveBinaryValueForSetBinarySetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveBinaryValue(forSetBinarySetting:with:)'
-    - Selector: 'resolveSettingMetadataForSetBinarySetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveSettingMetadata(forSetBinarySetting:with:)'
-    - Selector: 'resolveTemporalEventTriggerForSetBinarySetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTemporalEventTrigger(forSetBinarySetting:with:)'
   - Name: INSetCarLockStatusIntentHandling
     Methods:
     - Selector: 'confirmSetCarLockStatus:completion:'
@@ -1304,23 +1152,6 @@
     - Selector: 'resolveEnableForSetDefrosterSettingsInCar:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveEnable(forSetDefrosterSettingsInCar:with:)'
-  - Name: INSetLabeledSettingIntentHandling
-    Methods:
-    - Selector: 'confirmSetLabeledSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(setLabeledSetting:completion:)'
-    - Selector: 'handleSetLabeledSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(setLabeledSetting:completion:)'
-    - Selector: 'resolveLabeledValueForSetLabeledSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveLabeledValue(forSetLabeledSetting:with:)'
-    - Selector: 'resolveSettingMetadataForSetLabeledSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveSettingMetadata(forSetLabeledSetting:with:)'
-    - Selector: 'resolveTemporalEventTriggerForSetLabeledSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTemporalEventTrigger(forSetLabeledSetting:with:)'
   - Name: INSetMessageAttributeIntentHandling
     Methods:
     - Selector: 'confirmSetMessageAttribute:completion:'
@@ -1332,40 +1163,6 @@
     - Selector: 'resolveAttributeForSetMessageAttribute:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveAttribute(forSetMessageAttribute:with:)'
-  - Name: INSetNicknameIntentHandling
-    Methods:
-    - Selector: 'confirmSetNickname:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(setNickname:completion:)'
-    - Selector: 'handleSetNickname:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(setNickname:completion:)'
-    - Selector: 'resolveTargetNicknameForSetNickname:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTargetNickname(forSetNickname:with:)'
-  - Name: INSetNumericSettingIntentHandling
-    Methods:
-    - Selector: 'confirmSetNumericSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(setNumericSetting:completion:)'
-    - Selector: 'handleSetNumericSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(setNumericSetting:completion:)'
-    - Selector: 'resolveActionForSetNumericSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAction(forSetNumericSetting:with:)'
-    - Selector: 'resolveBoundedValueForSetNumericSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveBoundedValue(forSetNumericSetting:with:)'
-    - Selector: 'resolveNumericValueForSetNumericSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveNumericValue(forSetNumericSetting:with:)'
-    - Selector: 'resolveSettingMetadataForSetNumericSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveSettingMetadata(forSetNumericSetting:with:)'
-    - Selector: 'resolveTemporalEventTriggerForSetNumericSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTemporalEventTrigger(forSetNumericSetting:with:)'
   - Name: INSetProfileInCarIntentHandling
     Methods:
     - Selector: 'confirmSetProfileInCar:completion:'
@@ -1406,20 +1203,6 @@
     - Selector: 'resolveStationNameForSetRadioStation:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveStationName(forSetRadioStation:with:)'
-  - Name: INSetRelationshipIntentHandling
-    Methods:
-    - Selector: 'confirmSetRelationship:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(setRelationship:completion:)'
-    - Selector: 'handleSetRelationship:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(setRelationship:completion:)'
-    - Selector: 'resolveContactIdentifiersForSetRelationship:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveContactIdentifiers(forSetRelationship:with:)'
-    - Selector: 'resolveTargetRelationshipForSetRelationship:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTargetRelationship(forSetRelationship:with:)'
   - Name: INSetSeatSettingsInCarIntentHandling
     Methods:
     - Selector: 'confirmSetSeatSettingsInCar:completion:'
@@ -1478,26 +1261,6 @@
     - Selector: 'resolveTemporalEventTriggerForSetTaskAttribute:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTemporalEventTrigger(forSetTaskAttribute:with:)'
-  - Name: INSetTemporalSettingIntentHandling
-    Methods:
-    - Selector: 'confirmSetTemporalSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(setTemporalSetting:completion:)'
-    - Selector: 'handleSetTemporalSetting:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(setTemporalSetting:completion:)'
-    - Selector: 'resolveActionForSetTemporalSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAction(forSetTemporalSetting:with:)'
-    - Selector: 'resolveSettingMetadataForSetTemporalSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveSettingMetadata(forSetTemporalSetting:with:)'
-    - Selector: 'resolveTemporalEventTriggerForSetTemporalSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTemporalEventTrigger(forSetTemporalSetting:with:)'
-    - Selector: 'resolveTimeValueForSetTemporalSetting:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveTimeValue(forSetTemporalSetting:with:)'
   - Name: INSetTimerAttributeIntentHandling
     Methods:
     - Selector: 'confirmSetTimerAttribute:completion:'
@@ -1557,17 +1320,6 @@
     - Selector: 'resolveTimeForShowHome:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveTime(forShowHome:with:)'
-  - Name: INSnoozeAlarmIntentHandling
-    Methods:
-    - Selector: 'confirmSnoozeAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(snoozeAlarm:completion:)'
-    - Selector: 'handleSnoozeAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(snoozeAlarm:completion:)'
-    - Selector: 'resolveAlarmsForSnoozeAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAlarms(forSnoozeAlarm:with:)'
   - Name: INSnoozeTasksIntentHandling
     Methods:
     - Selector: 'confirmSnoozeTasks:completion:'
@@ -1611,9 +1363,6 @@
     - Selector: 'resolveCallCapabilityForStartCall:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveCallCapability(forStartCall:with:)'
-    - Selector: 'resolveCallRecordToCallBackForStartCall:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveCallRecordToCallBack(forStartCall:with:)'
     - Selector: 'resolveContactsForStartCall:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveContacts(forStartCall:with:)'
@@ -1722,26 +1471,6 @@
     - Selector: 'resolveEntityTypeForUncompressFile:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveEntityType(forUncompressFile:with:)'
-  - Name: INUpdateAlarmIntentHandling
-    Methods:
-    - Selector: 'confirmUpdateAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'confirm(updateAlarm:completion:)'
-    - Selector: 'handleUpdateAlarm:completion:'
-      MethodKind: Instance
-      SwiftName: 'handle(updateAlarm:completion:)'
-    - Selector: 'resolveAlarmForUpdateAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveAlarm(forUpdateAlarm:with:)'
-    - Selector: 'resolveOperationForUpdateAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveOperation(forUpdateAlarm:with:)'
-    - Selector: 'resolveProposedLabelForUpdateAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveProposedLabel(forUpdateAlarm:with:)'
-    - Selector: 'resolveProposedTimeForUpdateAlarm:withCompletion:'
-      MethodKind: Instance
-      SwiftName: 'resolveProposedTime(forUpdateAlarm:with:)'
   - Name: INUpdateMediaAffinityIntentHandling
     Methods:
     - Selector: 'confirmUpdateMediaAffinity:completion:'
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2020-08-13 13:16:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2020-08-10 13:39:49.000000000 -0400
@@ -29,8 +29,6 @@
 #import <Intents/INInteraction.h>
 #import <Intents/INSpeakable.h>
 #import <Intents/INParameter.h>
-#import <Intents/INObjectSection.h>
-#import <Intents/INObjectCollection.h>
 
 // Intents & Intent Responses
 #import <Intents/INIntents.h>
@@ -52,7 +50,6 @@
 #import <Intents/INRecurrenceRule.h>
 #import <Intents/INSpeakableString.h>
 #import <Intents/INFile.h>
-#import <Intents/INColor.h>
 
 // Common Resolution Results
 #import <Intents/INBooleanResolutionResult.h>
@@ -79,7 +76,6 @@
 
 // Messages Domain
 #import <Intents/INMessage.h>
-#import <Intents/INSendMessageAttachment.h>
 
 // Payments Domain
 #import <Intents/INBalanceAmount.h>
@@ -98,18 +94,17 @@
 #import <Intents/INReservation.h>
 #import <Intents/INReservationAction.h>
 
-// Reservations
+// Flight Reservation
 #import <Intents/INFlightReservation.h>
+
+// Restaurant Booking
+#import <Intents/INIntentRestaurantReservation.h>
+
 #import <Intents/INLodgingReservation.h>
 #import <Intents/INRentalCarReservation.h>
 #import <Intents/INRestaurantReservation.h>
 #import <Intents/INTicketedEventReservation.h>
 #import <Intents/INTrainReservation.h>
-#import <Intents/INBusReservation.h>
-#import <Intents/INBoatReservation.h>
-
-// Restaurant Booking
-#import <Intents/INIntentRestaurantReservation.h>
 
 // User Vocabulary
 #import <Intents/INVocabulary.h>
@@ -151,7 +146,6 @@
 #import <Intents/INSaveProfileInCarIntent_Deprecated.h>
 #import <Intents/INSearchCallHistoryIntent_Deprecated.h>
 #import <Intents/INStartAudioCallIntent_Deprecated.h>
-#import <Intents/INStartCallIntent_Deprecated.h>
 #import <Intents/INSearchForMessagesIntent_Deprecated.h>
 #import <Intents/INSendMessageIntent_Deprecated.h>
 #import <Intents/INSetProfileInCarIntent_Deprecated.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2020-08-21 12:54:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2020-06-06 00:22:59.000000000 -0400
@@ -22,8 +22,6 @@
 #import <Intents/INBillPayeeResolutionResult.h>
 #import <Intents/INBillType.h>
 #import <Intents/INBillTypeResolutionResult.h>
-#import <Intents/INBoatTrip.h>
-#import <Intents/INBusTrip.h>
 #import <Intents/INCallAudioRoute.h>
 #import <Intents/INCallCapability.h>
 #import <Intents/INCallCapabilityOptions.h>
@@ -31,21 +29,16 @@
 #import <Intents/INCallDestinationType.h>
 #import <Intents/INCallDestinationTypeResolutionResult.h>
 #import <Intents/INCallRecord.h>
-#import <Intents/INCallRecordFilter.h>
-#import <Intents/INCallRecordResolutionResult.h>
 #import <Intents/INCallRecordType.h>
 #import <Intents/INCallRecordTypeOptions.h>
 #import <Intents/INCallRecordTypeOptionsResolutionResult.h>
 #import <Intents/INCallRecordTypeResolutionResult.h>
-#import <Intents/INCar.h>
 #import <Intents/INCarAirCirculationMode.h>
 #import <Intents/INCarAirCirculationModeResolutionResult.h>
 #import <Intents/INCarAudioSource.h>
 #import <Intents/INCarAudioSourceResolutionResult.h>
-#import <Intents/INCarChargingConnectorType.h>
 #import <Intents/INCarDefroster.h>
 #import <Intents/INCarDefrosterResolutionResult.h>
-#import <Intents/INCarHeadUnit.h>
 #import <Intents/INCarSeat.h>
 #import <Intents/INCarSeatResolutionResult.h>
 #import <Intents/INCarSignalOptions.h>
@@ -53,7 +46,6 @@
 #import <Intents/INCurrencyAmountResolutionResult.h>
 #import <Intents/INDateSearchType.h>
 #import <Intents/INDateSearchTypeResolutionResult.h>
-#import <Intents/INDayOfWeekOptions.h>
 #import <Intents/INDeleteTasksTaskListResolutionResult.h>
 #import <Intents/INDeleteTasksTaskResolutionResult.h>
 #import <Intents/INFileResolutionResult.h>
@@ -81,8 +73,6 @@
 #import <Intents/INNoteResolutionResult.h>
 #import <Intents/INNotebookItemType.h>
 #import <Intents/INNotebookItemTypeResolutionResult.h>
-#import <Intents/INOutgoingMessageType.h>
-#import <Intents/INOutgoingMessageTypeResolutionResult.h>
 #import <Intents/INPaymentAccount.h>
 #import <Intents/INPaymentAccountResolutionResult.h>
 #import <Intents/INPaymentAmount.h>
@@ -122,14 +112,12 @@
 #import <Intents/INSendPaymentCurrencyAmountResolutionResult.h>
 #import <Intents/INSendPaymentPayeeResolutionResult.h>
 #import <Intents/INSetTaskAttributeTemporalEventTriggerResolutionResult.h>
-#import <Intents/INShortcutAvailabilityOptions.h>
 #import <Intents/INSnoozeTasksTaskResolutionResult.h>
 #import <Intents/INSortType.h>
 #import <Intents/INSpatialEvent.h>
 #import <Intents/INSpatialEventTrigger.h>
 #import <Intents/INSpatialEventTriggerResolutionResult.h>
 #import <Intents/INStartCallCallCapabilityResolutionResult.h>
-#import <Intents/INStartCallCallRecordToCallBackResolutionResult.h>
 #import <Intents/INStartCallContactResolutionResult.h>
 #import <Intents/INTask.h>
 #import <Intents/INTaskList.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSExtensionContext+ShareExtension.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSExtensionContext+ShareExtension.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSExtensionContext+ShareExtension.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSExtensionContext+ShareExtension.h	2020-08-10 13:39:45.000000000 -0400
@@ -13,7 +13,7 @@
 
 @interface NSExtensionContext (ShareExtension)
 
-@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) INIntent *intent API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) INIntent *intent API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h	2020-08-13 13:16:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSString+Intents.h	2020-08-10 13:39:41.000000000 -0400
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0), macos(10.14), watchos(5.0), tvos(14.0))
+API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14))
 @interface NSString (Intents)
 
 // Reads the string from the Localizable.strings file in the main app's bundle
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h	2020-08-13 13:16:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/NSUserActivity+IntentsAdditions.h	2020-08-10 13:39:45.000000000 -0400
@@ -6,7 +6,6 @@
 //
 
 #import <Foundation/Foundation.h>
-#import <Intents/INIntent.h>
 
 @class INInteraction;
 
@@ -14,13 +13,10 @@
 
 @interface NSUserActivity (IntentsAdditions)
 
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INInteraction *interaction API_AVAILABLE(ios(10.0), watchos(3.2), tvos(14.0)) API_UNAVAILABLE(macos);
+@property (readonly, nullable, NS_NONATOMIC_IOSONLY) INInteraction *interaction API_AVAILABLE(ios(10.0), watchos(3.2)) API_UNAVAILABLE(macosx);
 
 // A human-understandable string that can be used to suggest a voice shortcut phrase to the user
-@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *suggestedInvocationPhrase API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
-
-// Defines additional contexts in which this user activity is relevant to be suggested to the user.
-@property (readwrite, assign, NS_NONATOMIC_IOSONLY) INShortcutAvailabilityOptions shortcutAvailability API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+@property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *suggestedInvocationPhrase API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
 
 @end
 

```