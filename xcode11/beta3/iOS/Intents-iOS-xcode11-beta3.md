#Intents.framework

``` diff
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INAirportGate.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirportGate.h
--- /tmp/92554-22398/Intents.framework/Headers/INAirportGate.h	2019-07-02 15:15:44.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INAirportGate.h	2019-06-28 09:40:14.000000000 -0400
@@ -17,11 +17,11 @@
 
 - (instancetype)init NS_UNAVAILABLE;
 
-- (instancetype)initWithAirport:(nullable INAirport *)airport
+- (instancetype)initWithAirport:(INAirport *)airport
                        terminal:(nullable NSString *)terminal
                            gate:(nullable NSString *)gate NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INAirport *airport;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INAirport *airport;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *terminal;
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INFlight.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlight.h
--- /tmp/92554-22398/Intents.framework/Headers/INFlight.h	2019-07-02 15:15:41.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlight.h	2019-06-28 09:40:14.000000000 -0400
@@ -19,24 +19,24 @@
 
 - (instancetype)init NS_UNAVAILABLE;
 
-- (instancetype)initWithAirline:(nullable INAirline *)airline
-                   flightNumber:(nullable NSString *)flightNumber
+- (instancetype)initWithAirline:(INAirline *)airline
+                   flightNumber:(NSString *)flightNumber
                    boardingTime:(nullable INDateComponentsRange *)boardingTime
-                 flightDuration:(nullable INDateComponentsRange *)flightDuration
-           departureAirportGate:(nullable INAirportGate *)departureAirportGate
-             arrivalAirportGate:(nullable INAirportGate *)arrivalAirportGate NS_DESIGNATED_INITIALIZER;
+                 flightDuration:(INDateComponentsRange *)flightDuration
+           departureAirportGate:(INAirportGate *)departureAirportGate
+             arrivalAirportGate:(INAirportGate *)arrivalAirportGate NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INAirline *airline;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INAirline *airline;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *flightNumber;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *flightNumber;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *boardingTime;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *flightDuration;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *flightDuration;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INAirportGate *departureAirportGate;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INAirportGate *departureAirportGate;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INAirportGate *arrivalAirportGate;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INAirportGate *arrivalAirportGate;
 
 @end
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INFlightReservation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlightReservation.h
--- /tmp/92554-22398/Intents.framework/Headers/INFlightReservation.h	2019-07-02 15:15:46.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFlightReservation.h	2019-06-28 09:40:17.000000000 -0400
@@ -18,20 +18,18 @@
 API_UNAVAILABLE(macosx)
 @interface INFlightReservation : INReservation <NSCopying, NSSecureCoding>
 
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(nullable INSpeakableString *)itemReference
+- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
                     reservationNumber:(nullable NSString *)reservationNumber
                           bookingTime:(nullable NSDate *)bookingTime
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
                          reservedSeat:(nullable INSeat *)reservedSeat
-                               flight:(nullable INFlight *)flight NS_DESIGNATED_INITIALIZER;
+                               flight:(INFlight *)flight NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSeat *reservedSeat;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INFlight *flight;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INFlight *flight;
 
 @end
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INLodgingReservation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLodgingReservation.h
--- /tmp/92554-22398/Intents.framework/Headers/INLodgingReservation.h	2019-07-02 15:15:39.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INLodgingReservation.h	2019-06-28 09:40:11.000000000 -0400
@@ -19,22 +19,20 @@
 API_UNAVAILABLE(macosx)
 @interface INLodgingReservation : INReservation <NSCopying, NSSecureCoding>
 
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(nullable INSpeakableString *)itemReference
+- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
                     reservationNumber:(nullable NSString *)reservationNumber
                           bookingTime:(nullable NSDate *)bookingTime
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-              lodgingBusinessLocation:(nullable CLPlacemark *)lodgingBusinessLocation
-                  reservationDuration:(nullable INDateComponentsRange *)reservationDuration
+              lodgingBusinessLocation:(CLPlacemark *)lodgingBusinessLocation
+                  reservationDuration:(INDateComponentsRange *)reservationDuration
                        numberOfAdults:(nullable NSNumber *)numberOfAdults
                      numberOfChildren:(nullable NSNumber *)numberOfChildren NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *lodgingBusinessLocation;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *lodgingBusinessLocation;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *reservationDuration;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *reservationDuration;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *numberOfAdults NS_REFINED_FOR_SWIFT;
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INRentalCar.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCar.h
--- /tmp/92554-22398/Intents.framework/Headers/INRentalCar.h	2019-07-02 15:15:41.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCar.h	2019-06-28 09:40:08.000000000 -0400
@@ -15,13 +15,13 @@
 
 - (instancetype)init NS_UNAVAILABLE;
 
-- (instancetype)initWithRentalCompanyName:(nullable NSString *)rentalCompanyName
+- (instancetype)initWithRentalCompanyName:(NSString *)rentalCompanyName
                                      type:(nullable NSString *)type
                                      make:(nullable NSString *)make
                                     model:(nullable NSString *)model
                      rentalCarDescription:(nullable NSString *)rentalCarDescription NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *rentalCompanyName;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *rentalCompanyName;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *type;
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INRentalCarReservation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCarReservation.h
--- /tmp/92554-22398/Intents.framework/Headers/INRentalCarReservation.h	2019-07-02 15:15:43.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRentalCarReservation.h	2019-06-28 09:40:11.000000000 -0400
@@ -20,22 +20,20 @@
 API_UNAVAILABLE(macosx)
 @interface INRentalCarReservation : INReservation <NSCopying, NSSecureCoding>
 
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(nullable INSpeakableString *)itemReference
+- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
                     reservationNumber:(nullable NSString *)reservationNumber
                           bookingTime:(nullable NSDate *)bookingTime
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-                            rentalCar:(nullable INRentalCar *)rentalCar
-                       rentalDuration:(nullable INDateComponentsRange *)rentalDuration
+                            rentalCar:(INRentalCar *)rentalCar
+                       rentalDuration:(INDateComponentsRange *)rentalDuration
                        pickupLocation:(nullable CLPlacemark *)pickupLocation
                       dropOffLocation:(nullable CLPlacemark *)dropOffLocation NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INRentalCar *rentalCar;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INRentalCar *rentalCar;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *rentalDuration;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *rentalDuration;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *pickupLocation;
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INReservation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservation.h
--- /tmp/92554-22398/Intents.framework/Headers/INReservation.h	2019-07-02 15:15:43.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservation.h	2019-06-28 09:40:13.000000000 -0400
@@ -17,8 +17,10 @@
 API_AVAILABLE(ios(13.0), watchos(6.0))
 API_UNAVAILABLE(macosx)
 @interface INReservation : NSObject <NSCopying, NSSecureCoding>
+
 - (instancetype)init NS_UNAVAILABLE;
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *itemReference;
+
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INSpeakableString *itemReference;
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *reservationNumber;
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *bookingTime;
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INReservationStatus reservationStatus;
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INReservationAction.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationAction.h
--- /tmp/92554-22398/Intents.framework/Headers/INReservationAction.h	2019-07-02 15:15:48.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INReservationAction.h	2019-06-28 09:40:11.000000000 -0400
@@ -20,14 +20,14 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 - (instancetype)initWithType:(INReservationActionType)type
-               validDuration:(nullable INDateComponentsRange *)validDuration
-                userActivity:(nullable NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
+               validDuration:(INDateComponentsRange *)validDuration
+                userActivity:(NSUserActivity *)userActivity NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INReservationActionType type;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *validDuration;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *validDuration;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivity;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSUserActivity *userActivity;
 
 @end
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INRestaurantReservation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservation.h
--- /tmp/92554-22398/Intents.framework/Headers/INRestaurantReservation.h	2019-07-02 15:15:44.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INRestaurantReservation.h	2019-06-28 09:40:19.000000000 -0400
@@ -19,23 +19,21 @@
 API_UNAVAILABLE(macosx)
 @interface INRestaurantReservation : INReservation <NSCopying, NSSecureCoding>
 
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(nullable INSpeakableString *)itemReference
+- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
                     reservationNumber:(nullable NSString *)reservationNumber
                           bookingTime:(nullable NSDate *)bookingTime
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
-                  reservationDuration:(nullable INDateComponentsRange *)reservationDuration
+                  reservationDuration:(INDateComponentsRange *)reservationDuration
                             partySize:(nullable NSNumber *)partySize
-                   restaurantLocation:(nullable CLPlacemark *)restaurantLocation NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+                   restaurantLocation:(CLPlacemark *)restaurantLocation NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *reservationDuration;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *reservationDuration;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *partySize NS_REFINED_FOR_SWIFT;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *restaurantLocation;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *restaurantLocation;
 
 @end
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INStartCallIntent.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h
--- /tmp/92554-22398/Intents.framework/Headers/INStartCallIntent.h	2019-07-02 15:15:38.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h	2019-06-28 09:38:24.000000000 -0400
@@ -11,6 +11,7 @@
 #import <Intents/INCallAudioRoute.h>
 #import <Intents/INCallCapability.h>
 #import <Intents/INCallDestinationType.h>
+#import <Intents/INCallRecordType.h>
 
 @class INCallCapabilityResolutionResult;
 @class INCallDestinationTypeResolutionResult;
@@ -28,6 +29,7 @@
 - (instancetype)initWithAudioRoute:(INCallAudioRoute)audioRoute
                    destinationType:(INCallDestinationType)destinationType
                           contacts:(nullable NSArray<INPerson *> *)contacts
+            recordTypeForRedialing:(INCallRecordType)recordTypeForRedialing
                     callCapability:(INCallCapability)callCapability NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallAudioRoute audioRoute;
@@ -36,6 +38,8 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *contacts;
 
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType recordTypeForRedialing;
+
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
 
 @end
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INTicketedEvent.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEvent.h
--- /tmp/92554-22398/Intents.framework/Headers/INTicketedEvent.h	2019-07-02 15:15:38.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEvent.h	2019-06-28 09:40:19.000000000 -0400
@@ -21,15 +21,15 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 - (instancetype)initWithCategory:(INTicketedEventCategory)category
-                            name:(nullable NSString *)name
-                   eventDuration:(nullable INDateComponentsRange *)eventDuration
+                            name:(NSString *)name
+                   eventDuration:(INDateComponentsRange *)eventDuration
                         location:(nullable CLPlacemark *)location NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INTicketedEventCategory category;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *name;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *name;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *eventDuration;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *eventDuration;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *location;
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INTicketedEventReservation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventReservation.h
--- /tmp/92554-22398/Intents.framework/Headers/INTicketedEventReservation.h	2019-07-02 15:15:48.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTicketedEventReservation.h	2019-06-28 09:40:13.000000000 -0400
@@ -19,18 +19,16 @@
 API_UNAVAILABLE(macosx)
 @interface INTicketedEventReservation : INReservation <NSCopying, NSSecureCoding>
 
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(nullable INSpeakableString *)itemReference
+- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
                     reservationNumber:(nullable NSString *)reservationNumber
                           bookingTime:(nullable NSDate *)bookingTime
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions
                          reservedSeat:(nullable INSeat *)reservedSeat
-                                event:(nullable INTicketedEvent *)event NS_DESIGNATED_INITIALIZER;
+                                event:(INTicketedEvent *)event NS_DESIGNATED_INITIALIZER;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTicketedEvent *event;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INTicketedEvent *event;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSeat *reservedSeat;
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INTrainReservation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainReservation.h
--- /tmp/92554-22398/Intents.framework/Headers/INTrainReservation.h	2019-07-02 15:15:48.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainReservation.h	2019-06-28 09:40:19.000000000 -0400
@@ -18,20 +18,18 @@
 API_UNAVAILABLE(macosx)
 @interface INTrainReservation : INReservation <NSCopying, NSSecureCoding>
 
-- (instancetype)init NS_UNAVAILABLE;
-
-- (instancetype)initWithItemReference:(nullable INSpeakableString *)itemReference
+- (instancetype)initWithItemReference:(INSpeakableString *)itemReference
                     reservationNumber:(nullable NSString *)reservationNumber
                           bookingTime:(nullable NSDate *)bookingTime
                     reservationStatus:(INReservationStatus)reservationStatus
                 reservationHolderName:(nullable NSString *)reservationHolderName
                               actions:(nullable NSArray<INReservationAction *> *)actions 
                          reservedSeat:(nullable INSeat *)reservedSeat
-                            trainTrip:(nullable INTrainTrip *)trainTrip NS_DESIGNATED_INITIALIZER;
+                            trainTrip:(INTrainTrip *)trainTrip NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSeat *reservedSeat;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INTrainTrip *trainTrip;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INTrainTrip *trainTrip;
 
 @end
 
diff -ruN /tmp/92554-22398/Intents.framework/Headers/INTrainTrip.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainTrip.h
--- /tmp/92554-22398/Intents.framework/Headers/INTrainTrip.h	2019-07-02 15:15:40.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INTrainTrip.h	2019-06-28 09:40:20.000000000 -0400
@@ -21,10 +21,10 @@
 - (instancetype)initWithProvider:(nullable NSString *)provider
                        trainName:(nullable NSString *)trainName
                      trainNumber:(nullable NSString *)trainNumber
-                    tripDuration:(nullable INDateComponentsRange *)tripDuration
-        departureStationLocation:(nullable CLPlacemark *)departureStationLocation
+                    tripDuration:(INDateComponentsRange *)tripDuration
+        departureStationLocation:(CLPlacemark *)departureStationLocation
                departurePlatform:(nullable NSString *)departurePlatform
-          arrivalStationLocation:(nullable CLPlacemark *)arrivalStationLocation
+          arrivalStationLocation:(CLPlacemark *)arrivalStationLocation
                  arrivalPlatform:(nullable NSString *)arrivalPlatform NS_DESIGNATED_INITIALIZER;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *provider;
@@ -33,13 +33,13 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *trainNumber;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *tripDuration;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) INDateComponentsRange *tripDuration;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *departureStationLocation;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *departureStationLocation;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *departurePlatform;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) CLPlacemark *arrivalStationLocation;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) CLPlacemark *arrivalStationLocation;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *arrivalPlatform;
 

```