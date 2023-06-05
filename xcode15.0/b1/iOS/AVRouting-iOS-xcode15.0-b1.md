#AVRouting.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomDeviceRoute.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomDeviceRoute.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomDeviceRoute.h	2023-03-09 23:53:55
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomDeviceRoute.h	2023-05-31 23:54:45
@@ -19,20 +19,33 @@
                 Usually, either the network endpoint or the Bluetooth identifier will be nil, depending on what type of device it is.
                 In certain scenarios both can be non-nil, in which case the client can decide which one to use.
  */
+
+/// An object that represents a custom device route.
+///
+/// Use the value of a route’s ``AVCustomDeviceRoute/networkEndpoint`` or
+/// ``AVCustomDeviceRoute/bluetoothIdentifier`` property to establish a
+/// connection to a device. Typically, only one of the properties provides a
+/// valid value, depending on the type of device. In certain cases, both
+/// properties might provide valid values, in which case your app determines which
+/// one to use.
 API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos)
-@interface AVCustomDeviceRoute : NSObject
+NS_SWIFT_SENDABLE @interface AVCustomDeviceRoute : NSObject
 
 /*!
 	@property 	networkEndpoint
 	@abstract	An `nw_endpoint_t` to which clients can establish a connection.
 	@discussion Use Network.opaque() to convert an `nw_endpoint_t` to an NWEndpoint in Swift.
  */
+
+/// A local or remote endpoint to connect to.
 @property (nonatomic, nullable, readonly) nw_endpoint_t networkEndpoint API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 /*!
 	@property 	bluetoothIdentifier
 	@abstract	A bluetooth identifier which clients can use to establish a connection to a bluetooth device.
  */
+
+/// An identifier to use to establish a connection to a Bluetooth device.
 @property (nonatomic, nullable, readonly) NSUUID *bluetoothIdentifier API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 @end
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingActionItem.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingActionItem.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingActionItem.h	2023-03-09 23:53:55
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingActionItem.h	2023-05-31 23:54:45
@@ -19,14 +19,28 @@
     @discussion An item can be any action the app wants to provide as menu items besides the discovered routes.
     Tapping on the custom items dismisses the picker and invokes a callback to the app telling it which item was tapped. (See -[AVCustomRoutingController customRoutingController:didSelectItem:])
  */
+
+/// An object that represents a custom action item to display in a device route
+/// picker.
+///
+/// Use this class to specify supplemental action items to display in the list
+/// of discovered routes. Tapping a custom item dismisses the picker and calls
+/// the
+/// ``AVCustomRoutingControllerDelegate/customRoutingController:didSelectItem:``
+/// method of ``AVCustomRoutingControllerDelegate``.
 API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos)
-@interface AVCustomRoutingActionItem : NSObject
+NS_SWIFT_NONSENDABLE @interface AVCustomRoutingActionItem : NSObject
 
 /*!
     @property   type
     @abstract   A UTType with an identifier which matches a UTType in the info.plist.
     @discussion Provide a UTTypeSymbolName and description in the info.plist.
  */
+
+/// A type with an identifier that matches a value in the app’s configuration.
+///
+/// Provide a `UTType` symbol name and description in your app’s `Info.plist`
+/// file.
 @property (nonatomic, copy) UTType *type API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 /*!
@@ -34,6 +48,10 @@
     @abstract   A title which overrides the title of the UTType.
     @discussion Use this to dynamically override the title of the custom item.
  */
+
+/// A string to use to override the title of the item’s type.
+///
+/// Use this value to dynamically override the title of the custom item.
 @property (nonatomic, copy, nullable) NSString *overrideTitle API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 @end
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingController.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingController.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingController.h	2023-03-09 23:53:55
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingController.h	2023-05-19 19:37:00
@@ -23,6 +23,8 @@
 	@constant	AVCustomRoutingControllerAuthorizedRoutesDidChangeNotification
 	@abstract	Posted when the value of authorizedRoutes changes.
  */
+
+/// A notification the system posts when the list of authorized routes changes.
 AVROUTING_EXTERN NSNotificationName const AVCustomRoutingControllerAuthorizedRoutesDidChangeNotification NS_SWIFT_NAME(AVCustomRoutingController.authorizedRoutesDidChange) API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 /*!
@@ -30,6 +32,12 @@
 	@abstract	When a user selects / deselects a 3rd party device in the route picker, this class delegates the activation / deactivation of that device to the client of this class via AVCustomRoutingEvents.
 	@discussion	This class also informs the client which routes have been previously authorized, allowing them to reconnect if appropriate.
  */
+
+/// An object that manages the connection from a device to a destination.
+///
+/// A routing controller also informs its ``AVCustomRoutingController/delegate``
+/// object about which routes the user previously authorized, so it can
+/// reconnect, if appropriate.
 API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos)
 @interface AVCustomRoutingController : NSObject
 
@@ -37,6 +45,8 @@
 	@property 	delegate
 	@abstract	The receiver's delegate.
  */
+
+/// A delegate object for a routing controller.
 @property (nonatomic, weak, nullable) id<AVCustomRoutingControllerDelegate> delegate API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 /*!
@@ -44,11 +54,18 @@
 	@abstract	The list of authorized routes. Once a route has been activated, it remains authorized for a certain amount of time even if the connection to the route temporarily goes down.
 				The app may reactivate any one of these routes if they deem it appropriate, but must inform the system by calling -setActive:forRoute:.
  */
+
+/// A list of authorized routes.
+///
+/// After a user activates a route, it remains authorized for a certain amount
+/// of time even if the connection to the route is temporarily unavailable. Your
+/// app may reactivate any one of these routes when appropriate, but it needs to
+/// inform the system by calling
+/// ``AVCustomRoutingController/setActive:forRoute:``.
 @property (nonatomic, readonly) NSArray<AVCustomDeviceRoute *> *authorizedRoutes API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
-/*!
-    @property   knownRouteIPs
-    @abstract   An array of route IPs known to be on the local network.
+/**
+ An array of route addresses known to be on the local network.
  */
 @property (nonatomic, strong) NSArray<AVCustomRoutingPartialIP *> *knownRouteIPs API_AVAILABLE(ios(16.1)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
@@ -56,6 +73,8 @@
     @property   customActionItems
     @abstract   An array of custom action items to be added in the picker.
  */
+
+/// An array of custom action items to add to a route picker.
 @property (nonatomic, strong) NSArray<AVCustomRoutingActionItem *> *customActionItems API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 /*!
@@ -64,6 +83,14 @@
 				The route for which to invalidate authorization.
 	@abstract	Calling this method revokes the app's authorization to connect to a route. The route will only become authorized again if the user selects it via the route picker.
  */
+
+/// Revokes an app’s authorization to connect to a route.
+///
+/// The route only becomes authorized again if the user selects it using the
+/// route picker.
+///
+/// - Parameters:
+///   - route: The route to invalidate authorization for.
 - (void)invalidateAuthorizationForRoute:(AVCustomDeviceRoute *)route;
 
 /*!
@@ -74,6 +101,18 @@
                 The route to set as active or inactive.
     @abstract   Set this to NO if the connection to the route temporarily drops, and set it to YES once the connection is reestablished.
  */
+
+/// Sets the active state of a route.
+///
+/// Set the value to <doc://com.apple.documentation/documentation/objectivec/no>
+/// if the connection to the route becomes unavailable, and set it to
+/// <doc://com.apple.documentation/documentation/objectivec/yes> after you
+/// reestablish the connection.
+///
+/// - Parameters:
+///   - active: A Boolean value that indicates whether the route is active.
+///
+///   - route: A route to change the active state for.
 - (void)setActive:(BOOL)active forRoute:(AVCustomDeviceRoute *)route;
 
 /*!
@@ -82,8 +121,17 @@
                 The route for which to check active status.
     @abstract   Returns whether or not the given route is active.
  */
-- (BOOL)isRouteActive:(AVCustomDeviceRoute *)route;
 
+/// Returns a Boolean value that indicates whether a route is active.
+///
+/// - Parameters:
+///   - route: A route for determining its active state.
+///
+/// - Returns: <doc://com.apple.documentation/documentation/objectivec/yes> if
+/// the route is in an active state; otherwise,
+/// <doc://com.apple.documentation/documentation/objectivec/no>.
+- (BOOL )isRouteActive:(AVCustomDeviceRoute *)route;
+
 @end
 
 
@@ -92,8 +140,10 @@
 	@abstract	A protocol for delegates of AVCustomRoutingController.
  */
 API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos)
-@protocol AVCustomRoutingControllerDelegate <NSObject>
 
+/// A protocol for delegates of a custom routing controller.
+NS_SWIFT_SENDABLE @protocol AVCustomRoutingControllerDelegate <NSObject>
+
 /*!
 	@method		customRoutingController:handleEvent:completionHandler:
 	@param		controller
@@ -104,6 +154,20 @@
 				The completion handler the delegate needs to call after the event has been processed. Pass YES to the completion handler if the activation, reactivation or deactivation of the route was successful, and NO otherwise.
 	@abstract	The delegate needs to implement this method in order to both establish and tear down connection to a device when a user requests it through the picker.
  */
+
+/// Connects to, or disconnects from, a device when a user requests it in the
+/// picker.
+///
+/// - Parameters:
+///   - controller: A custom routing controller.
+///
+///   - event: The routing event to handle.
+///
+///   - completionHandler: A completion handler to call after processing the
+/// event. Pass <doc://com.apple.documentation/documentation/objectivec/yes> to
+/// the completion handler if the activation, reactivation, or deactivation of
+/// the route succeeds, and
+/// <doc://com.apple.documentation/documentation/objectivec/no>, otherwise.
 - (void)customRoutingController:(AVCustomRoutingController *)controller handleEvent:(AVCustomRoutingEvent *)event completionHandler:(void (^)(BOOL success))completionHandler;
 
 
@@ -117,12 +181,28 @@
 				The route event that timed out.
 	@abstract	The delegate can implement this method in order know when a route event timed out. This gives them a chance to clean up any connection attempts that are currently in flight.
  */
+
+/// Tells the delegate when a routing event times out.
+///
+/// Adopt this method to clean up any in-progress connection attempts.
+///
+/// - Parameters:
+///   - controller: A custom routing controller.
+///
+///   - event: An event that times out.
 - (void)customRoutingController:(AVCustomRoutingController *)controller eventDidTimeOut:(AVCustomRoutingEvent *)event;
 
 /*!
     @method     customRoutingController:didSelectItem:
     @abstract   Informs the delegate that the user selected a custom item in the route picker.
  */
+
+/// Tells the delegate when a user selects a custom item in the route picker.
+///
+/// - Parameters:
+///   - controller: A custom routing controller.
+///
+///   - customActionItem: The selected action item.
 - (void)customRoutingController:(AVCustomRoutingController *)controller didSelectItem:(AVCustomRoutingActionItem *)customActionItem;
 
 @end
@@ -133,35 +213,42 @@
     @abstract   Represents a full or partial IP address. To be used in conjunction with AVCustomRoutingController.knownRouteIPs
  */
 API_AVAILABLE(ios(16.1)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos)
-@interface AVCustomRoutingPartialIP : NSObject
+/// Represents a full or partial IP address.
+///
+/// Use this class in conjunction with ``knownRouteIPs``.
+NS_SWIFT_SENDABLE @interface AVCustomRoutingPartialIP : NSObject
 
-/*!
-    @property   address
-    @abstract   Bytes of the IP address. A full or partial IP address for a device known to be on the network.
-    @discussion To create full known IP, the app would do the following:
-                    var anIPAddressInBytes:[Byte] = [192, 168, 10, 5]
-                    var address = Data(bytes: anAddressInBytes, length: anAddressInBytes.count)
-                    var aMaskInBytes:[Byte] = [255, 255, 255, 255]
-                    var mask = Data(bytes: aMaskInBytes, length: aMaskInBytes.count)
-                    var partialIP = AVCustomRoutingPartialIP(address: address, mask: mask)
- */
+/// A full or partial IP address for a device known to be on the network.
+///
+/// Use the following code to create a full known IP address.
+///
+/// ```var anIPAddressInBytes:[Byte] = [192, 168, 10, 5]
+///var address = Data(bytes: anAddressInBytes, length: anAddressInBytes.count)
+///var aMaskInBytes:[Byte] = [255, 255, 255, 255]
+///var mask = Data(bytes: aMaskInBytes, length: aMaskInBytes.count)
+///var partialIP = AVCustomRoutingPartialIP(address: address, mask: mask)
+///```
+
 @property (readonly, copy, nonatomic) NSData *address API_AVAILABLE(ios(16.1)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
-/*!
-    @property   mask
-    @abstract   A mask representing how many octets of the ip address to respect.
-    @discussion An app can use this mask to only pass e.g. the last two bytes of the IP address. So instead of passing the full IP address, the app can pass just the last two bytes by masking the first two.
-                    var anIPAddressInBytes:[Byte] = [0, 0, 10, 5]
-                    var address = Data(bytes: anAddressInBytes, length: anAddressInBytes.count)
-                    var aMaskInBytes:[Byte] = [0, 0, 255, 255]
-                    var mask = Data(bytes: aMaskInBytes, length: aMaskInBytes.count)
-                    var partialIP =AVCustomRoutingPartialIP(address: address, mask: mask)
- */
+/** A mask representing how many octets of the IP  address to respect.
+ 
+ Use this mask to pass the last two bytes of the IP address instead of passing all four bytes.
+ 
+ ```var anIPAddressInBytes:[Byte] = [0, 0, 10, 5]
+ var address = Data(bytes: anAddressInBytes, length: anAddressInBytes.count)
+ var aMaskInBytes:[Byte] = [0, 0, 255, 255]
+ var mask = Data(bytes: aMaskInBytes, length: aMaskInBytes.count)
+ var partialIP =AVCustomRoutingPartialIP(address: address, mask: mask)
+ ```
+*/
 @property (readonly, copy, nonatomic) NSData *mask API_AVAILABLE(ios(16.1)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
-/*!
-    @method     initWithAddress:mask:
-    @abstract   Initializes an IP fragment.
+/**
+ Creates an IP fragment.
+  - Parameters:
+    - address: The IP address.
+    - mask: The address mask.
  */
 - (instancetype)initWithAddress:(NSData *)address mask:(NSData *)mask API_AVAILABLE(ios(16.1)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingEvent.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingEvent.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingEvent.h	2023-03-09 23:53:55
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVRouting.framework/Headers/AVCustomRoutingEvent.h	2023-05-31 23:54:45
@@ -13,17 +13,17 @@
 
 @class AVCustomDeviceRoute;
 
-/*!
-	@constant	AVCustomRoutingEventReasonActivate
-				Represents an activation event, e.g. a user selected a route in the picker.
-	@constant	AVCustomRoutingEventReasonDeactivate
-				Represents a deactivation event, e.g. a user deselected a route in the picker.
-	@constant	AVCustomRoutingEventReasonReactivate
-				Represents a reactivation event, e.g. a route that is already authorized is selected by the user.
- */
+/// Values that indicate the reason for a routing event.
 typedef NS_ENUM(NSInteger, AVCustomRoutingEventReason) {
+
+
+/// A value that indicates that a user selects a route in the picker.
 	AVCustomRoutingEventReasonActivate = 0,
+
+/// A value that indicates that a user deselects a route in the picker.
 	AVCustomRoutingEventReasonDeactivate,
+
+/// A value that indicates to reactivate a route a user authorized previously.
 	AVCustomRoutingEventReasonReactivate,
 };
 
@@ -32,19 +32,29 @@
 	@abstract	This class represents an event that occurs on a route.
 	@discussion	Depending on the reason for the event, clients are expected to establish or tear down the connection to the given route.
  */
+
+/// An object that represents an event that occurs on a route.
+///
+/// Depending on the route’s reason, apps establish or tear down a connection to
+/// a specified route.
 API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos)
-@interface AVCustomRoutingEvent : NSObject
+NS_SWIFT_SENDABLE @interface AVCustomRoutingEvent : NSObject
 
 /*!
 	@property 	reason
 	@abstract	The reason for the event.
  */
+
+/// A reason for an event, such as a user request to activate or deactivate a
+/// route.
 @property (nonatomic, readonly) AVCustomRoutingEventReason reason API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 /*!
 	@property 	route
 	@abstract	The route associated with the event.
  */
+
+/// A route for the event.
 @property (nonatomic, readonly) AVCustomDeviceRoute *route API_AVAILABLE(ios(16.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
 
 @end

```