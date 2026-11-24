#CarPlay.framework

``` diff
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2026-11-23 18:18:37
@@ -10,10 +10,13 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Specifies the style used to display a @c CPBarButton.
+ Constants for the available button styles.
  */
 typedef NS_ENUM(NSInteger, CPBarButtonStyle) {
+    /// The default button style.
     CPBarButtonStyleNone,   // The button will be displayed with no additional styling.
+    
+    /// A rounded button style.
     CPBarButtonStyleRounded // The button will be displayed with a rounded background.
 } API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos);
 
@@ -26,57 +29,83 @@
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos) API_DEPRECATED_WITH_REPLACEMENT("-[CPBarButton initWithImage:handler:] or -[CPBarButton initWithTitle:handler:]", ios(12.0, 14.0));
 
 /**
- A button for placement in a navigation bar.
+ A button that appears in a navigation bar.
+
+ A `CPBarButton` object is a button you display in the navigation bar of one of your app’s templates. Create buttons when you
+ want to make custom actions available at all times from the template. For example, you might add a plus button to a list template
+ to support adding items to the list. Configure buttons with either an image or custom text you provide.
+
+ > Note: The back button always displays the system standard appearance, even if you provide a button with a custom image or text.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPBarButton : NSObject <NSSecureCoding>
 
+/**
+ The handler to run when someone interacts with a bar button.
+
+ Provide a handler when you create a ``CPBarButton`` object, and use the code in your handler to perform the associated action.
+ The handler takes a ``CPBarButton`` object as a parameter and returns no value.
+ */
 typedef void (^CPBarButtonHandler) (CPBarButton *);
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
 /**
- Convenience initializer that creates a bar button that renders with an image.
+ Creates a bar button that displays an image.
+
+ - Parameters:
+     - image: The image to display in the button. Provide an image that scales readily to different interface sizes.
+        For best results, initialize your image object with an SF Symbol.
+     - handler: The code to run when someone selects the button. You might use this handler to display another template,
+        change the sort order of list items, or perform other app-specific actions.
+ - Returns: An initialized button.
  */
 - (instancetype)initWithImage:(UIImage *)image
                       handler:(nullable CPBarButtonHandler)handler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Convenience initializer that creates a bar button that displays a text label.
+ Creates a bar button that displays a text string.
+
+ - Parameters:
+     - title: The text to display in the button. CarPlay sizes the button to fit the entire string, so keep the text short.
+        Buttons with too much text don't leave enough room for other content in the navigation bar.
+     - handler: The code to run when someone selects the button. You might use this handler to display another template,
+        change the sort order of list items, or perform other app-specific actions.
+ - Returns: An initialized button.
  */
 - (instancetype)initWithTitle:(NSString *)title
                       handler:(nullable CPBarButtonHandler)handler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- A Boolean value indicating whether the button is enabled.
+ A Boolean value that indicates whether the button is enabled.
 
- @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ When the value of this property is `true`, the button displays an enabled appearance and calls the attached handler in response
+ to interactions. When the value of this property is `false`, the button displays a disabled appearance and doesn’t call the
+ attached handler. The default value of this property is `true`.
  */
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled;
 
 /**
- The style used to display this button.
- 
- Defaults to @c CPBarButtonStyleNone.
+ The style to apply to the button.
+
+ The default value of this property is ``CPBarButtonStyle/none``.
  */
 @property (nonatomic, assign) CPBarButtonStyle buttonStyle API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- The image displayed on the button.
+ The image to display in the button.
 
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
- 
- @note If both an image and title are specified, the title will take precedence.
- To use an image, ensure that the button's title is nil.
+ Specify the button’s image at initialization time and use this property to update it. If you initialize the button with text
+ instead of an image, this property is `nil`.
  */
 @property (nullable, nonatomic, strong) UIImage *image;
 
 /**
- The title displayed on the button.
- 
- @note If both an image and title are specified, the title will take precedence.
- To use an image, ensure that the button's title is nil.
+ The text to display in the button.
+
+ Specify the button’s text at initialization time and use this property to update it. If you initialize the button with an image
+ instead of text, this property is `nil`.
  */
 @property (nullable, nonatomic, copy) NSString *title;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h	2026-11-23 18:18:37
@@ -10,25 +10,50 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ The interface templates you use to manage buttons in the navigation bar.
+
+ This protocol adds support for displaying custom buttons in the navigation bar that appears above your app’s template-based content.
+ CarPlay implements a navigation-style interface for apps, which allows your app to make changes to the interface by pushing and
+ popping templates off the system-managed navigation stack. The navigation bar at the top of each template offers a place to add
+ custom actions relevant to the current content.
+
+ System-provided templates adopt this protocol to support the addition of buttons to the navigation bar when the template is visible.
+ You don’t adopt this protocol in your app’s custom types. When you prepare a template for display, add buttons to the properties of
+ this protocol if you have actions you want to make available.
+
+ > Note: The ``CPNowPlayingTemplate``, ``CPSearchTemplate``, ``CPTabBarTemplate``, and ``CPActionSheetTemplate``
+ types don’t support navigation bar buttons. The ``CPVoiceControlTemplate`` type supports navigation bar buttons only in iOS 26.4 and later.
+ */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @protocol CPBarButtonProviding <NSObject>
 
 /**
- An array of bar buttons to be displayed on the leading side of the navigation bar.
+ Additional buttons to display at the leading edge of the navigation bar.
 
- @note The navigation bar may display a maximum of 2 buttons in the leading space.
- Setting more than 2 buttons to this property will only display the first 2 buttons.
+ Add no more than two buttons to this property. If you specify more than two buttons, CarPlay displays the first two in the array
+ and ignores the rest. In CarPlay template implementations, the default value of this property is an empty array.
  */
 @property (nonatomic, strong) NSArray<CPBarButton *> *leadingNavigationBarButtons;
 
 /**
- An array of bar buttons to be displayed on the trailing side of the navigation bar.
+ Additional buttons to display at the trailing edge of the navigation bar.
 
- @note The navigation bar may display a maximum of 2 buttons in the trailing space.
- Setting more than 2 buttons to this property will only display the first 2 buttons.
+ Add no more than two buttons to this property. If you specify more than two buttons, CarPlay displays the first two in the array
+ and ignores the rest. In CarPlay template implementations, the default value of this property is an empty array.
  */
 @property (nonatomic, strong) NSArray<CPBarButton *> *trailingNavigationBarButtons;
 
+/**
+ A button you use to implement custom transitions.
+
+ All CarPlay templates except the root template have a back button with a standard appearance. When the value of this property is `nil`,
+ the button responds to interactions by dismissing the current template and displaying the previous template on the navigation stack.
+ In CarPlay template implementations, the default value of this property is `nil`.
+
+ To provide an app-specific action for the back button, assign a custom button to this property. CarPlay doesn’t use your custom button’s
+ appearance, but it does run your handler when interactions with the back button occur.
+ */
 @property (nonatomic, strong, nullable) CPBarButton *backButton;
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPChargingStationConnection.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPChargingStationConnection.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPChargingStationConnection.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPChargingStationConnection.h	2026-11-23 18:18:37
@@ -10,27 +10,120 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/// Constants for the connector types available at charging stations.
 typedef NS_ENUM(NSInteger, CPChargingStationConnectionConnector) {
+    /**
+     A combined charging system 1 (CCS1) connector.
+
+     This type of connector combines slow AC charging and fast DC charging into a connector and is common in North America and South Korea.
+     */
     CPChargingStationConnectionConnectorCCS1     NS_SWIFT_NAME(ccs1),
+    
+    /**
+     A combined charging system 2 (CCS2) connector.
+
+     This type of connector combines slow AC charging and fast DC charging into a single connector and is common in
+     Europe, Australia, the Asia-Pacific region, and the Middle East.
+     */
     CPChargingStationConnectionConnectorCCS2     NS_SWIFT_NAME(ccs2),
+    
+    /**
+     A J1772 connector with alternating current.
+
+     This connector supports AC charging at 120V and 240V and is common in North America and Japan.
+     */
     CPChargingStationConnectionConnectorJ1772    NS_SWIFT_NAME(j1772),
+    
+    /**
+     A CHAdeMO connector with direct current.
+
+     The “CHAarge de MOve” connector supports DC charging and is common in Japan. Some older vehicles in North America
+     and Europe also support this connector type.
+     */
     CPChargingStationConnectionConnectorCHAdeMO  NS_SWIFT_NAME(chaDeMo),
+    
+    /**
+     A Mennekes connector.
+
+     This type of connector supports AC charging. It’s standard in Europe and commonly available in Australia, New Zealand,
+     parts of Asia, South America, and Africa.
+     */
     CPChargingStationConnectionConnectorMennekes NS_SWIFT_NAME(mennekes),
+    
+    /**
+     A GB/T connector with direct current.
+
+     This connector type offers DC charging for electric vehicles in China.
+     */
     CPChargingStationConnectionConnectorGBTDC    NS_SWIFT_NAME(gbtDC),
+    
+    /**
+     A GB/T connector with alternating current.
+
+     This connector type offers AC charging for electric vehicles in China.
+     */
     CPChargingStationConnectionConnectorGBTAC    NS_SWIFT_NAME(gbtAC),
+    
+    /**
+     A NACS connector with direct current.
+
+     The North American charging standard (NACS) connector supports both AC and DC charging in a single unified plug.
+     This type of connector is commonly available in North America.
+     */
     CPChargingStationConnectionConnectorNACSDC   NS_SWIFT_NAME(nacsDC),
+    
+    /**
+     A NACS connector with alternating current.
+
+     The North American charging standard (NACS) connector supports both AC and DC charging in a single unified plug.
+     This type of connector is commonly available in North America. 
+     */
     CPChargingStationConnectionConnectorNACSAC   NS_SWIFT_NAME(nacsAC),
 } NS_SWIFT_NAME(CPChargingStationConnection.Connector);
 
+/**
+ Details about the equipment at an electric vehicle charging station.
+
+ A `CPChargingStationConnection` object stores information an electric vehicle owner needs to know about a nearby charging station.
+ This type specifies the kind of charging connector the station supports and the available voltage and power levels. Navigation apps
+ display this information in a scrolling panel on top of their map content.
+
+ Instantiate this type and specify it with the rest of the panel content when initializing your ``CPMapPanel`` object. This type doesn’t support
+ direct interactions, but you can add buttons to your map panel to perform any required actions. If the charging station supports multiple
+ charging configurations, you can create multiple instances of this type for display in your map panel.
+
+ > Note: When displaying charging station connection details, also display configurations the current vehicle supports, if known.
+ */
 API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPChargingStationConnection : NSObject <NSCopying, NSSecureCoding>
 
+/**
+ Creates a charging station connection object with information about a specific charging configuration.
+
+ - Parameters:
+     - connector: The type of connector available at the charging station.
+     - voltage: The voltage the connector supplies to the vehicle.
+     - power: The amount of power the plug delivers to the vehicle.
+ - Returns: An initialized charging station connection object.
+
+ Create one or more `CPChargingStationConnection` objects to represent the primary configurations available at the charging station.
+ */
 - (instancetype)initWithConnector:(CPChargingStationConnectionConnector)connector
                           voltage:(NSMeasurement<NSUnitElectricPotentialDifference *> *)voltage
                             power:(NSMeasurement<NSUnitPower *> *)power;
 
+/// The type of connector the station provides for vehicles.
 @property (nonatomic, assign, readonly) CPChargingStationConnectionConnector connector;
+
+/**
+ The supported voltage level at the charging station.
+
+ Voltage levels determine whether the station supports fast charging of vehicles. For example, a station that supports 240 volts
+ or higher allows someone to charge their vehicle more quickly.
+ */
 @property (nonatomic, strong, readonly) NSMeasurement<NSUnitElectricPotentialDifference *> *voltage;
+
+/// The supported power level at the charging station.
 @property (nonatomic, strong, readonly) NSMeasurement<NSUnitPower *> *power;
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h	2026-11-23 18:18:37
@@ -10,25 +10,40 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- @c CPMessageGridItemConfiguration encapsulates the message configuration options for the grid item.
+ A type that associates message-related information with a grid button.
+
+ Add a `CPMessageGridItemConfiguration` object to a ``CPGridButton`` that represents one of your app’s conversations.
+ This type stores an app-specific conversation identifier, which you can use to look up the conversation in your app’s data structures.
+ It also contains a Boolean value to indicate whether the conversation contains unread messages.
  */
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, watchos)
 @interface CPMessageGridItemConfiguration : NSObject
 
 /**
- Initialize a @c CPMessageGridItemConfiguration for use in a @c CPListTemplate.
+ Creates the configuration object with a conversation identifier and Boolean value.
 
- @param conversationIdentifier A value meaningful to your app to identify this conversation.
- This identifier is not directly displayed to the user; rather, when the user selects this grid item,
- SiriKit will pass this identifier back to your app for your own use.
- @param unread  A Boolean value indicating whether the item shows an unread indicator. The default value of this property is @c NO.
-
+ - Parameters:
+     - conversationIdentifier: A string you use to uniquely identify the conversation in your app. Choose a value that is
+        unique for the conversation. For example, if you assign a <doc://com.apple.documentation/documentation/foundation/uuid>
+        type to each conversation, specify that value as a string.
+     - unread: A Boolean value to set the conversation status to unread. Specify `true` if the conversation contains unread messages, or `false` if it doesn’t.
+ - Returns: An initialized configuration object.
 */
 - (instancetype)initWithConversationIdentifier:(NSString *)conversationIdentifier
                                         unread:(BOOL)unread;
 
+/**
+ A Boolean value that indicates whether the conversation contains unread messages.
+
+ The value of this property is `true` if the conversation contains unread messages, or `false` if it doesn’t.
+ */
 @property (nonatomic, getter=isUnread) BOOL unread;
 
+/**
+ The string you use to uniquely identify the conversation in your app.
+
+ Specify this value at initialization time from the value you use to identify the conversation in your app. 
+ */
 @property (nonatomic, readonly) NSString *conversationIdentifier;
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPImageOverlay.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPImageOverlay.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPImageOverlay.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPImageOverlay.h	2026-11-23 18:18:37
@@ -11,37 +11,68 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Alignment options for positioning.
+ Constants that specify the placement of overlay images in a thumbnail.
+
+ CarPlay displays overlays inside the bounds of the thumbnail image and along the top edge. The constants in this type
+ specify whether the overlay aligns to the leading or trailing edges of the thumbnail or to the center.
  */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 typedef NS_ENUM(NSInteger, CPImageOverlayAlignment) {
+    /// An option to align the overlay to the top leading edge of the thumbnail.
     CPImageOverlayAlignmentLeading,
+    
+    /// An option to align the overlay to the top center of the thumbnail.
     CPImageOverlayAlignmentCenter,
+    
+    /// An option to align the overlay to the top trailing edge of the thumbnail. 
     CPImageOverlayAlignmentTrailing
 } NS_SWIFT_NAME(CPImageOverlay.Alignment);
 
 /**
- An overlay that displays information over an image.
+ A type that manages content you layer on top of a thumbnail image.
+
+ Use a `CPImageOverlay` object to place text or a small image on top of the main image in a ``CPThumbnailImage`` object.
+ Add text content when you want to display a badge on one of the thumbnail images you display in a list interface. Add an
+ image to display an icon or other indicator on top of the thumbnail image instead. Because overlay content is separate from
+ the thumbnail image, you can update it periodically. For example, you might update the badge value when someone reads some
+ messages or plays some songs.
+
+ You can add a `CPImageOverlay` object to a thumbnail image at creation time or any time later. Configure the content for the
+ overlay and specify how you want to align the content. Overlays appear inside the top edge of the thumbnail image and
+ with the alignment you specify.
  */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPImageOverlay : NSObject <NSSecureCoding>
 
 /**
- Initialize an overlay with a UIImage.
+ Creates an overlay that displays an image.
 
- @param image The image to display in the overlay.
- @param alignment The alignment for positioning the overlay.
+ - Parameters:
+     - image: The image to display on top of the thumbnail image.
+     - alignment: The placement of the image on the thumbnail. Overlays appear inside the top edge of the thumbnail image
+        and with the placement you specify in this parameter.
+ - Returns: An overlay object with the image.
+
+ After creating the overlay object, initialize a ``CPThumbnailImage`` object with it or assign it to the thumbnail image’s
+ ``CPThumbnailImage/imageOverlay`` property.
  */
 - (instancetype)initWithImage:(UIImage *)image alignment:(CPImageOverlayAlignment)alignment API_AVAILABLE(ios(26.4));
 
 /**
- Initialize an overlay with properties that control the overlay's appearance and text contents.
+ Creates an overlay that displays text in a colored badge.
 
- @param text The text to display in the overlay.
- @param textColor The color of the overlay text.
- @param backgroundColor The background color of the overlay.
- @param alignment The alignment for positioning the overlay.
+ - Parameters:
+     - text: The text to display in the badge. Restrict the amount of text you provide to only a few characters. If the amount of text is
+        too large to fit in the boundaries of the thumbnail image, CarPlay truncates the text to make it fit.
+     - textColor: The color to apply to the text. Choose a color that contrasts with `backgroundColor`.
+     - backgroundColor: The color to apply to the badge platter. Choose a color that contrasts with `textColor`.
+     - alignment: The placement of the badge on the thumbnail. Overlays appear inside the top edge of the thumbnail image and
+        with the placement you specify in this parameter.
+ - Returns: An overlay object with the specified text information.
+
+ After creating the overlay object, initialize a ``CPThumbnailImage`` object with it or assign it to the thumbnail image’s
+ ``CPThumbnailImage/imageOverlay`` property.
  */
 - (instancetype)initWithText:(NSString *)text
                    textColor:(UIColor *)textColor
@@ -51,27 +82,40 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /**
- The text displayed in the overlay.
+ The text to display in a badge at the top of the thumbnail.
+
+ Specify the text to display at initialization time. The text appears on a badge background using the colors you specified and
+ with the placement in the ``CPImageOverlay/alignment`` property. If you initialized the overlay with an image, the
+ value in this property is `nil`.
  */
 @property (nonatomic, copy, nullable, readonly) NSString *text API_AVAILABLE(ios(26.4));
 
 /**
- The color of the overlay text.
+ The color to apply to the badge's text.
+
+ Specify the text color at initialization time.  If you initialized the overlay with an image, the value in this property is `nil`.
  */
 @property (nonatomic, strong, nullable, readonly) UIColor *textColor API_AVAILABLE(ios(26.4));
 
 /**
- The background color of the overlay.
+ The color to display behind the badge's text.
+
+ Specify the background color at initialization time. If you initialized the overlay with an image, the value in this property is `nil`.
  */
 @property (nonatomic, strong, nullable, readonly) UIColor *backgroundColor API_AVAILABLE(ios(26.4));
 
 /**
- An optional image to display in the overlay.
+ The image to display at top of the thumbnail.
+
+ Specify the image at initialization time. The image appears on the top edge of the thumbnail and with the placement in the
+ ``CPImageOverlay/alignment`` property. If you initialized the overlay with text information, the value in this property is `nil`.
  */
 @property (nonatomic, strong, nullable, readonly) UIImage *image API_AVAILABLE(ios(26.4));
 
 /**
- The alignment for positioning the overlay.
+ The alignment of the overlay inside the top edge of the thumbnail.
+
+ Overlays appear inside the top edge of the thumbnail image and with the alignment in this property.
  */
 @property (nonatomic, assign, readonly) CPImageOverlayAlignment alignment API_AVAILABLE(ios(26.4));
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInstrumentClusterController.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInstrumentClusterController.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInstrumentClusterController.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInstrumentClusterController.h	2026-11-23 18:18:37
@@ -11,64 +11,229 @@
 
 @protocol CPInstrumentClusterControllerDelegate;
 
+/**
+ Constants that indicate when to include or exclude vehicle-related data in your custom content.
+
+ In an instrument cluster interface, the vehicle’s system can ask your app to display specific types of information with
+ navigation or other app-specific content. For example, the vehicle can ask you to display the current compass heading
+ or speed limits for the current road. Use these settings to determine when to include or exclude information from your interface.
+ */
 typedef NS_ENUM(NSUInteger, CPInstrumentClusterSetting) {
+    /**
+     An option that represents no configured value.
+
+     The vehicle didn’t specify an option, so you have discretion about when to display the information.
+     */
     CPInstrumentClusterSettingUnspecified,
+    
+    /**
+     An option to enable the specified setting.
+
+     Display information for the associated setting if you’re able to do so.
+     */
     CPInstrumentClusterSettingEnabled,
+    
+    /**
+     An option to disable the specified setting.
+
+     Don’t display information for the associated setting, even if your app supports doing so.
+     */
     CPInstrumentClusterSettingDisabled,
+    
+    /**
+     An option to enable the setting according to personal preferences your app manages.
+
+     Use your app’s preferences to determine whether to display the setting.
+     */
     CPInstrumentClusterSettingUserPreference,
 } API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(macos, watchos, tvos);
 
+/**
+ The controller you use to configure and manage your instrument cluster interface.
+
+ During the creation of an instrument cluster scene, CarPlay creates a `CPInstrumentClusterController` object to
+ manage the scene’s content. Use this object to configure the UI you want to display in the instrument cluster. To build
+ your instrument cluster UI, create a <doc://com.apple.documentation/documentation/uikit/uiviewcontroller>,
+ fill it with your app-specific content, and attach it to the window provided by this controller object.
+
+ Don’t instantiate this type directly. If your app and the vehicle support content in the instrument cluster, CarPlay creates
+ a ``CPTemplateApplicationInstrumentClusterScene``, the scene’s delegate object, and an instance of this
+ type automatically. The system passes the newly created `CPInstrumentClusterController` object to the
+ delegate object at startup. You can also access the object from the scene’s
+ ``CPTemplateApplicationInstrumentClusterScene/instrumentClusterController`` property.
+
+ When the instrument cluster settings change, the `CPInstrumentClusterController` object notifies its associated
+ delegate object. To receive the notifications, implement the ``CPInstrumentClusterControllerDelegate`` protocol
+ in a custom type and assign an instance of that type to the ``CPInstrumentClusterController/delegate``
+ property of the controller. Assign your delegate object to the controller at the same time you set up the interface for your
+ instrument cluster scene.
+ */
 API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPInstrumentClusterController : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
+/**
+ The custom object you provide to handle controller-related events.
+
+ Assign a custom object to this property to receive information about events related to your instrument cluster UI.
+ Make sure your custom object adopts the ``CPInstrumentClusterControllerDelegate`` protocol and implements
+ the required methods. The controller notifies your delegate when the window changes, when vehicle settings change,
+ and when the vehicle directs you to change the zoom level of your map content.
+ */
 @property (nonatomic, weak) id<CPInstrumentClusterControllerDelegate> delegate;
 
 /**
-   The UIWindow created for this CPInstrumentClusterController
-*/
+ The window you use to display your instrument cluster interface.
+
+ Use the window in this property to configure your instrument cluster interface. Specifically, instantiate a custom
+ view controller your app uses to display content in the instrument cluster and assign it to the window’s
+ <doc://com.apple.documentation/documentation/uikit/uiwindow/rootviewcontroller> property.
+ Maintain a reference to your view controller so you can update its content when the vehicle settings change.
+ */
 @property (nullable, nonatomic, strong, readonly) UIWindow *instrumentClusterWindow;
 
+/**
+ A value that indicates whether to show speed limit information as part of your content.
+
+ Use the value in this property to determine when to include speed limit information with the rest of your app’s content.
+ For information about how to interpret the individual setting values, see the ``CPInstrumentClusterSetting`` type.
+ */
 @property (nonatomic, readonly) CPInstrumentClusterSetting speedLimitSetting;
+
+/**
+ A value that indicates whether to show compass information as part of your content.
+
+ Use the value in this property to determine when to include compass heading information with the rest of your app’s
+ content. For information about how to interpret the individual setting values, see the ``CPInstrumentClusterSetting`` type.
+ */
 @property (nonatomic, readonly) CPInstrumentClusterSetting compassSetting;
 
 /**
- inactiveDescriptionVariants is an array of @c NSString to be displayed when the user is not actively navigating,
- arranged from most to least preferred.
+ Strings for the vehicle to display in the instrument cluster when navigation isn’t active for your app.
+
+ When your app’s navigation isn’t active, configure this property with strings that offer relevant information. For example,
+ you might specify the road on which the person is driving. Provide strings of different lengths and place the more
+ preferred strings at the beginning of the array, followed by the remaining strings. When the vehicle has a place to put
+ your text, it chooses the most preferred string in the array that also fits the available space.
+
+ When setting a value, this property makes a copy of the string you provide. If the vehicle supports styled text, the system prefers
+ the values in the ``CPInstrumentClusterController/attributedInactiveDescriptionVariants`` property over
+ the values in this array.
  */
 @property (nonatomic, copy) NSArray <NSString *> *inactiveDescriptionVariants;
 
 /**
- attributedInactiveDescriptionVariants is an array of @c NSAttributedString to be displayed when the user is not actively navigating,
- arranged from most to least preferred.
- 
- @c attributedInactiveDescriptionVariants will be preferred over inactiveDescriptionVariants.
- 
- Only one type of attribute is presently supported: text attachments. You may annotate the string with images
- by including one or more text attachments. The maximum text attachment image size is 64x25 points.
+ Attributed strings for the vehicle to display in the instrument cluster when navigation isn’t active for your app.
 
- @warning All attributes other than text attachment attributes will be removed from your attributed string.
+ When your app’s navigation isn’t active, configure this property with attributed strings that offer relevant information. For example,
+ you might specify the road on which the person is driving. Provide attributed strings of different lengths and place the
+ more preferred strings at the beginning of the array, followed by the remaining strings. When the vehicle has a place to put
+ your text, it chooses the most preferred attributed string in the array that also fits the available space.
 
- @see +[NSAttributedString attributedStringWithAttachment:], -[NSTextAttachment image]
+ When creating your attributed strings, the only supported attribute is the
+ <doc://com.apple.documentation/documentation/foundation/nsattributedstring/key/attachment> attribute.
+ Use this attribute to annotate the string with images. The maximum allowed size for images is 64x25 points. CarPlay removes
+ all other attributes from your attributed string.
+
+ When setting a value, this property makes a copy of the string you provide. If the vehicle supports styled text, the system
+ prefers the values in this property over the values in the ``CPInstrumentClusterController/inactiveDescriptionVariants`` property.
  */
 @property (nonatomic, copy) NSArray <NSAttributedString *> *attributedInactiveDescriptionVariants;
 
 @end
 
+/**
+ The methods for responding to changes to instrument cluster settings.
+
+ When the instrument cluster settings change, a ``CPInstrumentClusterController`` object notifies its associated
+ delegate object. The `CPInstrumentClusterControllerDelegate` protocol defines the methods you implement in that
+ delegate object to receive and handle the changes. The system notifies your delegate object when the window you use to
+ display your interface changes, when speed limit and compass settings change, or when there’s a request to change the
+ zoom level of the map content you’re displaying.
+
+ Adopt this protocol in a custom type you define. When CarPlay creates your app’s instrument cluster scene, instantiate
+ your custom type and assign it to the ``CPInstrumentClusterController/delegate`` property of the controller
+ object you use to configure your UI.
+ */
 API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(macos, watchos, tvos)
 @protocol CPInstrumentClusterControllerDelegate <NSObject>
 
+/**
+ Tells the delegate that there’s a new window for displaying your content.
+
+ - Parameters:
+     - instrumentClusterWindow: The window object for displaying your content. Install the view controller with your
+    custom content in the window’s <doc://com.apple.documentation/documentation/uikit/uiwindow/rootviewcontroller> property.
+
+ The system creates the window as part of the initial scene setup. However, when you assign a new delegate object to the
+ ``CPInstrumentClusterController/delegate`` property of the controller, the system calls this method on your
+ delegate object to give it a chance to handle the event.
+ */
 - (void)instrumentClusterControllerDidConnectWindow:(UIWindow *)instrumentClusterWindow;
+
+/**
+ Tells the delegate that the system removed the window you use to draw your content.
+
+ - Parameters:
+     - instrumentClusterWindow: The window that the system removed. This parameter can be `nil`.
+
+ When CarPlay stops displaying your content in the instrument cluster, it removes the window and calls this method. In your
+ implementation, perform any needed cleanup of your app-specific content.
+ */
 - (void)instrumentClusterControllerDidDisconnectWindow:(UIWindow *)instrumentClusterWindow;
 
 @optional
 
+/**
+ Tells the delegate to increase map magnification by one level.
+
+ - Parameters:
+     - instrumentClusterController: The controller object associated with your interface.
+
+ Using vehicle controls, someone can change the magnification level of the map you display in the instrument cluster.
+ You define the magnification levels for your content. Each time the system calls this method, increase
+ the magnification of your map’s content by one level. If your map is already at the maximum supported magnification level,
+ don’t magnify it any further.
+ */
 - (void)instrumentClusterControllerDidZoomIn:(CPInstrumentClusterController *)instrumentClusterController;
+
+/**
+ Tells the delegate to decrease map magnification by one level.
+
+ - Parameters:
+     - instrumentClusterController: The controller object associated with your interface.
+
+ Using vehicle controls, someone can change the magnification level of the map you display in the instrument cluster.
+ You define the magnification levels for your content. Each time the system calls this method, decrease
+ the magnification of your map’s content by one level. If your map is already at the minimum supported magnification level,
+ don’t reduce magnification any further.  
+ */
 - (void)instrumentClusterControllerDidZoomOut:(CPInstrumentClusterController *)instrumentClusterController;
 
+/**
+ Tells the delegate to adjust how your app displays compass information.
+
+ - Parameters:
+     - instrumentClusterController: The controller object with the new setting.
+     - compassSetting: The new setting to apply to your content.
+
+ Some vehicles can ask your app to display the current compass heading along with the app’s other content. Use this method
+ to either show or hide the information based on the provided setting value.
+ */
 - (void)instrumentClusterController:(CPInstrumentClusterController *)instrumentClusterController didChangeCompassSetting:(CPInstrumentClusterSetting)compassSetting;
+
+/**
+ Tells the delegate to adjust how your app displays speed limit information.
+
+ - Parameters:
+     - instrumentClusterController: The controller object with the new setting.
+     - speedLimitSetting: The new setting to apply to your content.
+
+ Some vehicles can ask your app to display speed limit information along with the app’s other content. Use this method to
+ either show or hide the information based on the provided setting value.
+ */
 - (void)instrumentClusterController:(CPInstrumentClusterController *)instrumentClusterController didChangeSpeedLimitSetting:(CPInstrumentClusterSetting)speedLimitSetting;
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2026-11-23 18:18:37
@@ -17,6 +17,36 @@
 
 extern NSString * const CarPlayErrorDomain;
 
+/**
+ The type you use to present your app’s CarPlay interface and change what appears on the vehicle’s display.
+
+ When someone launches your app, CarPlay instantiates your app’s main scene so you can display your interface.
+ Instead of creating your interface from views, you create it from system-provided templates, which specify how to
+ lay out and present your content on the vehicle’s display. To display the templates you create, call the methods of
+ the `CPInterfaceController` object your scene provides. The interface controller handles the presentation
+ of your templates on the vehicle display, adjusting your content as needed to fit on different display sizes.
+
+ You don’t create a `CPInterfaceController` object directly. After creating your app’s main scene, the system
+ delivers the interface controller to the scene’s delegate object. You can also retrieve the interface controller from the
+ scene’s ``CPTemplateApplicationScene/interfaceController`` property at other times. Use only the
+ provided interface controller to display the content for your app’s main scene.
+
+ CarPlay apps use a navigation-style interface, which uses a stack-based approach to manage your content. At startup,
+ call the ``CPInterfaceController/setRootTemplate(_:animated:completion:)`` method to install the
+ template with your app’s main content. This template sits at the bottom of the stack and is the starting point for navigating
+ your content. To navigate one level deeper into your content, call the interface controller’s
+ ``CPInterfaceController/pushTemplate(_:animated:completion:)`` method to push a new template onto
+ the stack and display its content. To return to the previous template, call the
+ ``CPInterfaceController/popTemplate(animated:completion:)`` method to remove the top-most template
+ from the stack. You can pop any template off the stack except the root template.
+
+ In addition to displaying content in your app’s navigation interface, you can present specific templates modally or as an
+ overlay. You can present action sheet, alert, and voice-control templates modally. You can also present the voice-control
+ template using an overlay.
+
+ > Note: In navigation apps, dashboard and instrument cluster scenes present their content using ``CPDashboardController``
+ or ``CPInstrumentClusterController`` types instead of `CPInterfaceControllerDelegate`.
+*/
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPInterfaceController : NSObject
@@ -25,118 +55,243 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
- The delegate for this interface controller.
+ A custom object you use to respond when templates appear and disappear.
+
+ When you push and pop templates from your navigation hierarchy, you change your app’s currently visible content.
+ The interface controller reports these changes to the custom object you assign to this property. You might use your
+ delegate object to perform additional tasks related to the interface changes. For example, you might want to perform
+ additional cleanup only after a template’s content isn't visible. When defining your custom object, adopt the
+ ``CPInterfaceControllerDelegate`` protocol and use its methods to implement your changes.
  */
 @property (nonatomic, weak) id<CPInterfaceControllerDelegate> delegate;
 
 /**
- Set the preferred interface style to UIUserInterfaceStyleDark for all templates. Set this value to YES prior to setting a root template
- or pushing any templates for first appearance to have style UIUserInterfaceStyleDark. The default value is NO which will allow templates to change between light and dark styles.
+ A Boolean value that indicates whether you prefer Dark Mode for your interface.
+
+ Before you push any templates or install a root template, set this property to `true` to display your app’s content
+ with a dark user interface style. The default value of this property is `false`, which allows content to change between
+ light and dark styles.
  */
 @property (nonatomic, assign) BOOL prefersDarkUserInterfaceStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos);
 
 #pragma mark - Templates
 
 /**
- Set the root template. If no existing templates exist in the template navigation hierarchy, the animated flag will be ignored.
- If there is an existing template navigation hierarchy, the existing stack will be replaced by the new root template.
- 
- The completion block will be called after the template has been presented. If the template was presented successfully,
- the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
- 
- @note If the template presentation is not successful AND no completion block is specified, an exception will be thrown.
+ Installs the root template of your app’s navigation hierarchy.
+
+ - Parameters:
+   - rootTemplate: The template to use as the root of your app’s navigation hierarchy. This template becomes the
+    main interface for your app, so provide a template that people can use to navigate to the rest of your app’s content.
+   - animated: `true` if you want CarPlay to animate the presentation of the template. When you set the root template
+    for the first time, CarPlay ignores this parameter. CarPlay uses this parameter only when you replace the root template.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an
+    optional error as parameters. The Boolean value is `true` if the installation of the new root template succeeded. If the
+    value is `false`, CarPlay provides an error with information about what happened. If you don’t provide a closure, CarPlay
+    throws an exception when an error occurs. CarPlay runs this closure on your app’s main thread.
+
+ Call this method to install the root template of your app’s navigation interface. Typically, you call this method as part of the
+ initial setup of your interface in the ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:)``
+ or ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:to:)`` method of your
+ scene delegate. If the interface controller already has a root template, this method removes the existing root template and
+ all other pushed templates, and installs the new root template.
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous
+ method without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)setRootTemplate:(__kindof CPTemplate *)rootTemplate
                animated:(BOOL)animated
              completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Push a new template onto the template navigation hierarchy, showing it immediately.
- 
- The completion block will be called after the template has been presented. If the template was presented successfully,
- the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
- 
- @note If the template presentation is not successful AND no completion block is specified, an exception will be thrown.
- */
+ Adds the specified template to the navigation hierarchy and displays it.
+
+ - Parameters:
+   - templateToPush: The template to add to the navigation hierarchy. After a successful push operation, this template
+    becomes the top template in the navigation hierarchy, and you can access it from the ``CPInterfaceController/topTemplate`` property.
+   - animated: If `true`, CarPlay animates the transition between templates.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an optional
+    error as parameters. The Boolean value is `true` if CarPlay successfully pushed the new template. If the value is `false`,
+    CarPlay provides an error with information about what happened. If you don’t provide a closure, CarPlay throws an exception
+    when an error occurs. CarPlay runs this closure on your app’s main thread.
+
+ Call this method to update your navigation interface and display different content. Typically, you use this method to navigate deeper
+ into your app’s content. For example, when someone selects a playlist in a music app, the app pushes a list template with the
+ songs in the playlist. This method requires an already installed root template, which you install using the
+ ``CPInterfaceController/setRootTemplate(_:animated:completion:)`` method. If no root template exists,
+ the method reports an error.
+
+ The type of app you create determines the maximum number of templates you can push onto your app’s navigation stack.
+ The following table lists the total number of templates each app type supports; the root template counts as the first template in the total.
+ For example, an audio app can push four additional templates after installing the root template.
+
+ | App type | Maximum stack depth |
+ |----------|----------|
+ | Audio | 5 templates |
+ | Communication | 5 templates |
+ | Driving task | 3 templates (2 templates in iOS 26.3 and earlier) |
+ | EV charging | 5 templates |
+ | Fueling | 3 templates |
+ | Navigation | 5 templates |
+ | Parking | 5 templates |
+ | Public safety | 5 templates |
+ | Quick food ordering | 3 templates (2 templates in iOS 26.3 and earlier) |
+ | Video | 5 templates |
+ | Voice-based conversation | 3 templates |
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>. */
 - (void)pushTemplate:(__kindof CPTemplate *)templateToPush
             animated:(BOOL)animated
           completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Pop back a single level in the template navigation hierarchy.
- The completion block will be called after the pop completes.
- The success parameter in the completion block indicates if any template was popped.
+ Removes the top-most template from your app’s navigation hierarchy.
+
+ - Parameters:
+   - animated: If `true`, CarPlay animates the transition between templates.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an
+    optional error as parameters. The Boolean value is `true` if CarPlay successfully removes the top template. If the value
+    is `false`, CarPlay provides an error with information about what happened. If you don’t provide a closure, CarPlay
+    throws an exception when an error occurs. CarPlay runs this closure on your app’s main thread.
+
+ Use this method to remove a template you previously added to the navigation stack with the
+ ``CPInterfaceController/pushTemplate(_:animated:completion:)`` method. You can’t use this method to remove
+ the root template, and this method reports an error if you try to do so. After the successful removal of the current top template,
+ CarPlay displays the new top template on the navigation stack.
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)popTemplateAnimated:(BOOL)animated
                  completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Pop back to the first template in the template navigation hierarchy.
- The completion block will be called after the pop completes.
- The success parameter in the completion block indicates if any templates were popped.
+ Removes all of the templates from your app’s navigation hierarchy except the root template.
+
+ - Parameters:
+   - animated: If `true`, CarPlay animates the transition between templates.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an
+    optional error as parameters. The Boolean value is `true` if CarPlay successfully removes all previously pushed templates.
+    If the value is `false`, CarPlay provides an error with information about what happened. If you don’t provide a closure, CarPlay
+    throws an exception when an error occurs. CarPlay runs this closure on your app’s main thread.
+
+ Use this method to remove all templates except the root template from the navigation stack. You might call this method to return
+ someone back to your app’s main interface.
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)popToRootTemplateAnimated:(BOOL)animated
                        completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Pop back to a specified template.
- 
- targetTemplate must exist in the current template navigation hierarchy.
- 
- The completion block will be called after the pop completes.
- If the specified template does not exist in the template stack,
- the completion block will be called with a success parameter of NO and a non-nil NSError.
+ Removes templates from your app’s navigation hierarchy until the specified template becomes visible.
+
+ - Parameters:
+   - targetTemplate: The template to make visible. If this template doesn’t exist in the navigation hierarchy, CarPlay
+    reports an error. Typically, you retrieve this template from the ``CPInterfaceController/templates`` property to ensure it exists.
+   - animated: If `true`, CarPlay animates the transition between templates.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an
+    optional error as parameters. The Boolean value is `true` if CarPlay successfully restores the specified template to the top
+    of the stack. If the value is `false`, CarPlay provides an error with information about what happened. If you don’t provide a closure,
+    CarPlay throws an exception when an error occurs. CarPlay runs this closure on your app’s main thread.
+
+ Use this method to return your interface to a specific point in your navigation. Verify that the specified template is in the current
+ array of templates before calling this method.
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)popToTemplate:(__kindof CPTemplate *)targetTemplate
              animated:(BOOL)animated
            completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Present a template modally over the navigation hierarchy. Only one template may be presented at a time.
+ Presents the template modally over your app’s navigation interface.
 
- @note Supported template types: @c CPActionSheetTemplate, @c CPAlertTemplate, @c CPVoiceControlTemplate
- 
- The completion block will be called after the template has been presented. If the template was presented successfully,
- the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
- 
- @note If the template presentation is not successful AND no completion block is specified, an exception will be thrown.
+ - Parameters:
+   - templateToPresent: The template to present modally. Specify only templates of type ``CPActionSheetTemplate``,
+    ``CPAlertTemplate``, or ``CPVoiceControlTemplate``. All other template types generate an error.
+   - animated: If `true`, CarPlay animates the presentation of the template.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an optional
+    error as parameters. The Boolean value is `true` if CarPlay successfully presented the template modally. If the value is `false`,
+    CarPlay provides an error with information about what happened. If you don’t provide a closure, CarPlay throws an exception
+    when an error occurs. CarPlay runs this closure on your app’s main thread.
+
+ You can present only one modal template at a time from your app. You can determine if there is an existing modal template using
+ the ``CPInterfaceController/presentedTemplate`` property. To dismiss a previously presented template, call the
+ ``CPInterfaceController/dismissTemplate(animated:completion:)`` method.
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)presentTemplate:(__kindof CPTemplate *)templateToPresent
                animated:(BOOL)animated
              completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Dismiss the current modally-presented template, optionally animating the dismissal.
+ Dismisses the template you previously presented modally.
 
- @note If there is no current modally-presented template, this method will have no effect.
- 
- The completion block will be called after the template has been dismissed. If the template was dismissed successfully,
- the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
+ - Parameters:
+   - animated: If `true`, CarPlay animates the dismissal of the modal presentation.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an
+    optional error as parameters. The Boolean value is `true` if CarPlay successfully dismissed the modal presentation.
+    If the value is `false`, CarPlay provides an error with information about what happened. If you don’t provide a closure,
+    CarPlay throws an exception when an error occurs. CarPlay runs this closure on your app’s main thread.
+
+ Call this method to dismiss a template you presented using the ``CPInterfaceController/presentTemplate(_:animated:completion:)``
+ method.
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)dismissTemplateAnimated:(BOOL)animated
                      completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Show a template as an overlay over the current template hierarchy. Only one overlay template may be shown at a time.
+ Displays a voice-control template as an overlay on top of your app’s current content.
 
- @note Supported template types: @c CPVoiceControlTemplate
+ - Parameters:
+   - templateToShow: A template of type ``CPVoiceControlTemplate``. All other template types generate an error.
+   - animated: If `true`, CarPlay animates the presentation of the template.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an
+    optional error as parameters. The Boolean value is `true` if CarPlay successfully displays the template using an overlay.
+    If the value is `false`, CarPlay provides an error with information about what happened. If you don’t provide a closure,
+    CarPlay throws an exception when an error occurs. CarPlay runs this closure on your app’s main thread.
 
- The completion block will be called after the template has been shown. If the template was shown successfully,
- the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
+ You can present only one overlay template at a time from your app. To hide the overlay, call the
+ ``CPInterfaceController/hideOverlayTemplate(animated:completion:)`` method.
 
- @note If the template is not successfully shown AND no completion block is specified, an exception will be thrown.
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)showOverlayTemplate:(__kindof CPTemplate *)templateToShow
                    animated:(BOOL)animated
                  completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(27.0));
 
 /**
- Dismiss the current overlay template, optionally animating the dismissal.
+ Dismisses the template previously displayed as an overlay.
 
- @note If there is no current overlay template, this method will have no effect.
+ - Parameters:
+   - animated: If `true`, CarPlay animates the dismissal of the overlay.
+   - completion: The closure to run with the results of the operation. This closure receives a Boolean value and an
+    optional error as parameters. The Boolean value is `true` if CarPlay successfully dismissed the overlay. If the value
+    is `false`, CarPlay provides an error with information about what happened. If you don’t provide a closure, CarPlay
+    throws an exception when an error occurs. CarPlay runs this closure on your app’s main thread.
 
- The completion block will be called after the template has been dismissed. If the template was dismissed successfully,
- the boolean parameter will be YES. Otherwise, the boolean parameter will be NO and an @c NSError will be provided describing the failure.
+ Call this method to dismiss a template you presented using the ``CPInterfaceController/showOverlayTemplate(_:animated:completion:)`` method.
+
+ > Note: You can call this method from synchronous code using a completion handler, or you can call it as an asynchronous method
+ without the completion handler. For information about concurrency and asynchronous code in Swift, see
+ <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
  */
 - (void)hideOverlayTemplateAnimated:(BOOL)animated
                          completion:(nullable void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(27.0));
@@ -146,36 +301,45 @@
 /**
  The current modally-presented template.
 
- @warning Reading this property may synchronously perform an IPC call to retrieve the current presented template.
+ To present a template modally from your app’s interface, call the ``CPInterfaceController/presentTemplate(_:animated:completion:)``
+ method. If there isn't a modally presented template currently, the value of this property is `nil`.
  */
 @property (nonatomic, readonly, nullable) __kindof CPTemplate *presentedTemplate;
 
 /**
- Returns the root template.
+ The root template in the navigation hierarchy.
+
+ The root template represents your app’s initial interface, and is the starting point from which someone explores your app's content.
+ Use this property to get the root template. To install or change the root template, call the
+ ``CPInterfaceController/setRootTemplate(_:animated:completion:)`` method.
  */
 @property (nonatomic, readonly) __kindof CPTemplate *rootTemplate;
 
 /**
- The top template in the navigation hierarchy.
+ The top-most template in your app’s navigation hierarchy.
 
- @warning Reading this property may synchronously perform an IPC call to retrieve the current top-most template.
+ This property stores the top-most template in your app’s navigation stack. The navigation stack includes the root template
+ and the templates you pushed onto the stack using the ``CPInterfaceController/pushTemplate(_:animated:completion:)``
+ method. It doesn’t include templates you removed from the stack or templates you presented modally or using an
+ overlay. If you haven’t yet installed a root template, this property is `nil`.
  */
 @property (nullable, nonatomic, readonly, strong) CPTemplate *topTemplate;
 
 /**
- The current stack of templates in the navigation hierarchy.
+ The templates currently in your app’s navigation hierarchy.
 
- @warning Reading this property may synchronously perform an IPC call to retrieve the current stack of templates.
+ This property includes the root template and the templates you pushed onto the stack using the
+ ``CPInterfaceController/pushTemplate(_:animated:completion:)`` method. It doesn’t include templates you
+ removed from the stack or templates you presented modally or using an overlay. If you haven’t yet installed a root template,
+ this property is `nil`.
  */
 @property (nonatomic, readonly, strong) NSArray<CPTemplate *> *templates;
 
 /**
- The trait collection for the car's primary screen.
- 
- Your app should use this trait collection when deriving metrics, like screen scale, for
- your templates. For example, images you display in any template should be sized to a
- display scale matching the scale of the @c carTraitCollection, not the scale of the
- iOS device's main screen.
+ The trait collection of the vehicle's primary screen.
+
+ Use this trait collection to derive metrics for the content you display in your CarPlay interface. For example, create or
+ select images at the display scale you get from this trait collection, and not from the display scale from the person’s iPhone.
  */
 @property (nonatomic, readonly, strong) UITraitCollection *carTraitCollection API_AVAILABLE(ios(14.0));
 
@@ -226,8 +390,12 @@
 @end
 
 /**
- CPInterfaceControllerDelegate allows your app to observe template visibility lifecycles for
- the templates presented by your app.
+ The methods you implement to observe the addition and removal of templates in your app’s interface.
+
+ Adopt the `CPInterfaceControllerDelegate` protocol in an custom type when you want to respond to changes in
+ your app’s visible content. When a transition causes a new template to appear, the ``CPInterfaceController`` object
+ calls the methods of this protocol on its delegate before and after the transition. Use the methods to perform additional
+ tasks related to the appearance of the content.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 CARPLAY_TEMPLATE_UI_ACTOR
@@ -235,9 +403,52 @@
 
 @optional
 
+/**
+ Tells the delegate that the controller is about to show the specified template in your interface.
+
+ - Parameters:
+     - aTemplate: The template that's about to appear.
+     - animated: `true` if the system animates the appearance of the template.
+
+ The interface controller calls this method before making the template’s content visible in your app’s interface. Use this
+ method to perform additional tasks before the template’s appearance.
+ */
 - (void)templateWillAppear:(CPTemplate *)aTemplate animated:(BOOL)animated;
+
+/**
+ Tells the delegate that the controller showed the specified template in your interface.
+
+ - Parameters:
+     - aTemplate: The template that appeared.
+     - animated: `true` if the system animates the appearance of the template.
+
+ The interface controller calls this method shortly after the template becomes fully visible in your app’s interface. If `animated`
+ is `true`, this method runs after the animations finish. Use this method to perform additional tasks after the template appears.
+ */
 - (void)templateDidAppear:(CPTemplate *)aTemplate animated:(BOOL)animated;
+
+/**
+ Tells the delegate that the controller is about to remove the specified template in your interface.
+
+ - Parameters:
+     - aTemplate: The template that's about to disappear.
+     - animated: `true` if the system animates the disappearance of the template.
+
+ The interface controller calls this method before removing `aTemplate` from your app’s interface. Use this
+ method to perform additional tasks before the template’s disappears.
+ */
 - (void)templateWillDisappear:(CPTemplate *)aTemplate animated:(BOOL)animated;
+
+/**
+ Tells the delegate that the controller removed the specified template from your interface.
+
+ - Parameters:
+     - aTemplate: The template that disappeared.
+     - animated: `true` if the system animated the disappearance of the template.
+
+ The interface controller calls this method shortly after removing `aTemplate` from your app’s interface. If `animated`
+ is `true`, this method runs after the animations finish. Use this method to perform additional tasks after the template disappears
+ */
 - (void)templateDidDisappear:(CPTemplate *)aTemplate animated:(BOOL)animated;
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2026-11-23 18:18:37
@@ -17,13 +17,43 @@
 #import <CarPlay/CPTemplate.h>
 
 /**
- * The maximum number of images allowed in a @c CPListImageRowItem.
- * The system may display fewer than this number of images, depending on the available width of the car screen.
+ The maximum number of elements the row can display.
+
+ This value impacts the number of items you can add to the ``CPListImageRowItem/elements`` array, which displays elements in a single row.
  */
 extern NSUInteger const CPMaximumNumberOfGridImages;
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ A row type that displays multiple sub-elements horizontally in a variety of styles.
+
+ Create a `CPListImageRowItem` to display image-based content in the rows of your list interface. Each `CPListImageRowItem` represents
+ a single row of content and displays one or more images side-by-side, giving the row a more grid-like appearance. You specify the images in each
+ row using row elements, which are subclasses of `CPListImageRowItemElement`. Each row element subclass defines a unique visual style to apply
+ to the image. You use elements to represent part of your app's content. For example, a music app might display a row for each
+ playlist and fill the row with elements that represent albums in the playlist.
+
+ Create one or more `CPListImageRowItem` types when building the content for your list interface, configure it with elements, and add them
+ to a ``CPListSection`` object. For each element in the row, specify the image to display and any other relevant content. Use the same type
+ for all elements in a single row. Configure the new row with optional closures if you want to respond when someone interacts with the
+ row or one of its elements. Associate any app-specific data with the row using the ``CPListItem/userInfo`` property.
+
+ Use one of the following types to specify the elements of a row:
+
+ - term ``CPListImageRowItemRowElement``:  The type displays an image with some descriptive text.
+ - term  ``CPListImageRowItemCardElement``: The type displays an image and text inside a card-like shape.
+ - term ``CPListImageRowItemCondensedElement``: The type displays an image and text in a vertically condensed shape.
+ - term ``CPListImageRowItemGridElement``: The type displays an image with a border shape.
+ - term ``CPListImageRowItemImageGridElement``: The type displays text and an image with a border shape.
+
+ Rows support a variable number of items, either on a single line or spread across multiple lines. The ``CPMaximumNumberOfGridImages``
+ constant defines the maximum number of items you can include in a single row. If the row supports multiple lines, CarPlay adds extra lines as needed
+ until it displays the items you provided. If the row supports only a single line, CarPlay displays as many elements as it can fit into one line and
+ ignores the rest. Configure a single- or multi-line layout when initializing the row.
+
+ To create a simpler layout with only one item per row, use the ``CPListItem`` type instead.
+ */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListImageRowItem : NSObject <CPSelectableListItem>
@@ -71,90 +101,153 @@
                  imageTitles:(NSArray<NSString *> *)imageTitles API_DEPRECATED("Use initWithText:elements:allowsMultipleLines:", ios(17.4, 26.0));
 
 /**
- Initialize a list image row item with a text string, an array of @c CPListImageRowItemRowElement and a boolean to allow multiple lines in this row.
+ Initializes the row with the specified text and row elements.
 
- If a nil @c text property is provided the cell will resize accordingly to hide the title.
-
- @param text The text visible at the top of the cell.
- @param elements The list of @c CPListImageRowItemRowElement  elements visible below the text.
- @param allowsMultipleLines Determines if the elements could be visible on more than a single line.
+ - Parameters:
+     - text: The text to display above the row. Specify `nil` to omit the text.
+     - elements: The row element types to display. Each row element type contains an image and some descriptive text.
+        Limit the number of items in this parameter to the value in ``CPMaximumNumberOfGridImages``. If your array contains
+        more elements than the maximum, CarPlay doesn’t store references to elements past the maximum number.
+     - allowsMultipleLines: `true` if you allow the row to display multiple lines of elements. Specify `false` to display only
+        one line of elements. If this parameter is `false` and the number of displayable elements don’t fit on one line, CarPlay displays
+        only as many elements as it can and ignores the rest.
+ - Returns: An initialized row with the specified row elements.
  */
 - (instancetype)initWithText:(NSString * _Nullable)text
                     elements:(NSArray<CPListImageRowItemRowElement *> *)elements
          allowsMultipleLines:(BOOL)allowsMultipleLines API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos);
 
 /**
- Initialize a list image row item with a text string, an array of @c CPListImageRowItemCardElement and a boolean to allow multiple lines in this row.
+ Initializes the row with the specified text and card-style elements.
 
- If a nil @c text property is provided the cell will resize accordingly to hide the title.
-
- @param text The text visible at the top of the cell.
- @param elements The list of @c CPListImageRowItemCardElement  elements visible below the text.
- @param allowsMultipleLines Determines if the elements could be visible on more than a single line.
+ - Parameters:
+     - text: The text to display above the row. Specify `nil` to omit the text.
+     - elements: The card elements to display. Each element displays its image and text with a background tint color in a
+        playing card shape. Limit the number of items in this parameter to the value in ``CPMaximumNumberOfGridImages``. If your array
+        contains more elements than the maximum, CarPlay doesn’t store references to elements past the maximum number.
+     - allowsMultipleLines: `true` if you allow the row to display multiple lines of elements. Specify `false` to display only one line of
+        elements. If this parameter is `false` and the number of displayable elements don’t fit on one line, CarPlay displays only as many
+        elements as it can and ignores the rest.
+ - Returns: An initialized row with the specified card elements.
  */
 - (instancetype)initWithText:(NSString * _Nullable)text
                 cardElements:(NSArray<CPListImageRowItemCardElement *> *)elements
          allowsMultipleLines:(BOOL)allowsMultipleLines API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos);
 
 /**
- Initialize a list image row item with a text string, an array of @c CPListImageRowItemCondensedElement and a boolean to allow multiple lines in this row.
+ Initializes the row with the specified text and condensed-height elements.
 
- If a nil @c text property is provided the cell will resize accordingly to hide the title.
-
- @param text The text visible at the top of the cell.
- @param elements The list of @c CPListImageRowItemCondensedElement  elements visible below the text.
- @param allowsMultipleLines Determines if the elements could be visible on more than a single line.
+- Parameters:
+    - text: The text to display above the row. Specify `nil` to omit the text.
+    - elements: The condensed elements to display. Each element displays its image and text in a condensed-height format.
+        Limit the number of items in this parameter to the value in ``CPMaximumNumberOfGridImages``. If your array contains more
+        elements than the maximum, CarPlay doesn’t store references to elements past the maximum number.
+    - allowsMultipleLines: `true` if you allow the row to display multiple lines of elements. Specify `false` to display only one line
+        of elements. If this parameter is `false` and the number of displayable elements don’t fit on one line, CarPlay displays only as
+        many elements as it can and ignores the rest.
+- Returns: An initialized row with the specified condensed elements.
  */
 - (instancetype)initWithText:(NSString * _Nullable)text
            condensedElements:(NSArray<CPListImageRowItemCondensedElement *> *)elements
          allowsMultipleLines:(BOOL)allowsMultipleLines API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos);
 
 /**
- Initialize a list image row item with a text string, an array of @c CPListImageRowItemGridElement and a boolean to allow multiple lines in this row.
+ Initializes the row with the specified text and grid elements.
 
- If a nil @c text property is provided the cell will resize accordingly to hide the title.
-
- @param text The text visible at the top of the cell.
- @param elements The list of @c CPListImageRowItemGridElement  elements visible below the text.
- @param allowsMultipleLines Determines if the elements could be visible on more than a single line.
+- Parameters:
+    - text: The text to display above the row. Specify `nil` to omit the text.
+    - elements: The grid elements to display. Each element displays only an image. Limit the number of items in this parameter to
+        the value in ``CPMaximumNumberOfGridImages``. If your array contains more elements than the maximum, CarPlay doesn’t
+        store references to elements past the maximum number.
+    - allowsMultipleLines: `true` if you allow the row to display multiple lines of elements. Specify `false` to display only
+        one line of elements. If this parameter is `false` and the number of displayable elements don’t fit on one line, CarPlay displays only
+        as many elements as it can and ignores the rest.
+- Returns: An initialized row with the specified grid elements.
  */
 - (instancetype)initWithText:(NSString * _Nullable)text
                 gridElements:(NSArray<CPListImageRowItemGridElement *> *)elements
          allowsMultipleLines:(BOOL)allowsMultipleLines API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos);
 
 /**
- Initialize a list image row item with a text string, an array of @c CPListImageRowItemImageGridElement and a boolean to allow multiple lines in this row.
+ Initializes the row with the specified text and image grid elements.
 
- If a nil @c text property is provided the cell will resize accordingly to hide the title.
-
- @param text The text visible at the top of the cell.
- @param elements The list of @c CPListImageRowItemImageGridElement  elements visible below the text.
- @param allowsMultipleLines Determines if the elements could be visible on more than a single line.
+- Parameters:
+    - text: The text to display above the row. Specify `nil` to omit the text.
+    - elements: The grid elements to display. Each element displays an image and minimal text. Limit the number of items in this
+        parameter to the value in ``CPMaximumNumberOfGridImages``. If your array contains more elements than the maximum,
+        CarPlay doesn’t store references to elements past the maximum number.
+    - allowsMultipleLines: `true` if you allow the row to display multiple lines of elements. Specify `false` to display only one
+        line of elements. If this parameter is `false` and the number of displayable elements don’t fit on one line, CarPlay displays only
+        as many elements as it can and ignores the rest.
+- Returns: An initialized row with the specified image grid elements.
  */
 - (instancetype)initWithText:(NSString * _Nullable)text
            imageGridElements:(NSArray<CPListImageRowItemImageGridElement *> *)elements
          allowsMultipleLines:(BOOL)allowsMultipleLines API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos);
 
 /**
- The primary text shown in a cell displaying this list item.
+ The row’s primary text.
+
+ The row displays this text above the row’s elements.
  */
 @property (nonatomic, copy, nullable) NSString *text;
 
 /**
- Any custom user info related to this item.
+ App-specific data you associate with the item.
+
+ Use this property to attach app-specific data to the row. For example, you might attach the model object from your app that
+ corresponds to the data for the row and its elements. This information is strictly for your app’s usage, and CarPlay doesn’t use it.
+ The default value of this property is `nil`.
  */
 @property (nullable, nonatomic, strong) id userInfo;
 
 /**
- An optional action block, fired when the user selects this item in a list template.
+ The closure to run when someone interacts with any part of the row.
+
+ After creating a `CPListImageRowItem`, set the value of this property to the closure you want CarPlay to run when someone
+ interacts with the row. Define your closure to return no value and receive the following parameters:
+
+ * The row the person selected, which is typically a `CPListImageRowItem` object.
+ * A completion closure to call when you finish processing the selection
+
+ In your closure, perform any necessary work and call the provided completion closure. CarPlay runs the closure on your app’s main queue,
+ so finish your tasks as quickly as possible. If you need to perform work that might take longer to finish, perform that work asynchronously
+ or on a background queue to avoid tying up the main queue.
+
+ As soon as you complete all your work, including any asynchronous work, call the provided completion closure to let CarPlay know
+ you’re done. Until you run the completion closure, CarPlay displays an asynchronous progress indicator in your list item. Running the
+ closure removes this indicator so that people know the task finished.
+
+ The following example shows the handler for a row that pushes a new page onto the app’s navigation stack. The owning type stores
+ the current ``CPInterfaceController``  object in the `interfaceController` property and stores the template for the
+ new page in the `newListPage` variable.
+
+ ```swift
+ myImageRow.handler = { row, completion in
+     guard self.interfaceController != nil else {
+         completion()
+         return
+     }
+             
+     self.interfaceController!.pushTemplate(newListPage, animated: true) { displayed, error in
+         let result = displayed ? "appeared" : "returned an error"
+         Swift.print(“Page \(result)")
+     }
+     completion()
+ }
+ ```
+
+ To detect which of the row's elements someone selected, provide a closure in the ``CPListImageRowItem/listImageRowHandler`` property.
  */
 @property (nullable, nonatomic, copy) void (^handler) (id <CPSelectableListItem> item,
                                                        dispatch_block_t completionBlock) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- A Boolean value indicating whether the list item is enabled.
+ A Boolean value that indicates whether the item is enabled.
 
- @discussion Set the value of this property to @c YES to enable the list item or @c NO to disable it. The default value of this property is @c YES.
+ When the value of this property is `true`, CarPlay displays the item normally and forwards interactions to the ``CPListImageRowItem/handler``
+ and ``CPListImageRowItem/listImageRowHandler`` handlers. When the value of this property is `false`, CarPlay displays
+ the item with a dimmed appearance and doesn’t forward interactions to your handlers. The default value of this property is `true`.
  */
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled API_AVAILABLE(ios(15.0));
 
@@ -194,21 +287,61 @@
 @property (nonatomic, copy, readonly) NSArray <NSString *> *imageTitles API_DEPRECATED("No longer supported", ios(17.4, 26.0));
 
 /**
- The array of elements used to draw visible elements.
+ The elements to display in the row.
+
+ This property contains the elements you provided at initialization time. The type of the elements in this array depends on the initializer
+ you used when you created the ``CPListImageRowItem`` object.
+
+ To change the elements in the array, assign an updated value to this property. Make sure every element in the new array has the same type.
+ If your array contains multiple element types, CarPlay chooses the first element type it finds and discards elements of other types.
+ After you assign the new value, CarPlay refreshes the appearance of your list interface.
  */
 @property (nonatomic, copy) NSArray<CPListImageRowItemElement *> *elements API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos);
 
 /**
- A Boolean value indicating whether the elements should be visible in more than a single line.
+ A Boolean value that indicates whether the row displays elements on more than one line.
 
- @discussion Set the value of this property to @c YES to allow elements to be visible on multiple lines. Set the value of this property to @c NO to only show a single line of elements.
+ When the value of this property is `true`, CarPlay adds extra lines until it displays all the elements. When the value of this property is
+ `false`, CarPlay displays only a single line of elements. If there isn’t enough room to display all of the elements in a single line, CarPlay
+ displays only as many elements as fit and ignores the rest.
  */
 @property (nonatomic, readonly) BOOL allowsMultipleLines API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos);
 
 /**
- A block that is called when the user selects one of the images in this image row item.
- 
- The user may also select the cell itself - for that event, specify a @c handler.
+ The closure to run when someone interacts with one of the elements in the row.
+
+ After creating a `CPListImageRowItem`, set the value of this property to the closure you want CarPlay to run when someone interacts
+ with one of the row’s elements. Define your closure to return no value and receive the following parameters:
+
+ * The row the person selected.
+ * The zero-based index of the element the person selected. Use this value to fetch the element from the row’s ``CPListImageRowItem/elements`` array.
+ * A completion closure to call when you finish processing the selection
+
+ In your closure, perform any necessary work and call the provided completion closure. CarPlay runs the closure on your app’s main queue,
+ so finish your tasks as quickly as possible. If you need to perform work that might take longer to finish, perform that work asynchronously
+ or on a background queue to avoid tying up the main queue.
+
+ As soon as you complete all your work, including any asynchronous work, call the provided completion closure to let CarPlay know you’re done.
+ Until you run the completion closure, CarPlay displays an asynchronous progress indicator in your list item. Running the closure removes this
+ indicator so that people know the task finished.
+
+ The following example shows a handler for a row that contains ``CPListImageRowItemRowElement`` types. When someone selects an
+ element, the handler validates the selected item and processes the selection before running the completion closure.
+
+ ```swift
+ row1.listImageRowHandler = { item, index, completion in
+     guard let selectedItem = item.elements[index] as? CPListImageRowItemRowElement else {
+         Swift.print("Expected a row element but got an unknown type.")
+         completion()
+         return
+     }
+
+     // Process the selected item...
+
+     // Call the completion closure.
+     completion()
+ }
+ ```
  */
 @property (nullable, nonatomic, copy) void (^listImageRowHandler) (CPListImageRowItem *item,          // The image row item that the user selected.
                                                                    NSInteger index,                   // The index of the image in the image row item that the user selected.
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCardElement.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCardElement.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCardElement.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCardElement.h	2026-11-23 18:18:37
@@ -14,18 +14,43 @@
 NS_ASSUME_NONNULL_BEGIN
 
 
+/**
+ A row element that displays an image and text on a card-style background.
+
+ The `CPListImageRowItemCardElement ` class defines an element you add to a row in a list template. Use this class
+ with the ``CPListImageRowItem`` type to place multiple items in each row of your list. This element type displays a required image
+ and an optional title and subtitle on top of a tinted background with a card shape. When possible, provide text values with
+ meaningful information. For example, an element displaying the artwork for an album might display the album’s name and band
+ information in the text fields.
+
+ When building a list interface, create instances of this class and use them to populate your ``CPListImageRowItem`` type.
+ When configuring elements using a thumbnail image, the aspect ratio of the first image defines the layout of the remaining elements.
+ To handle row-related interactions with elements in a row, configure the ``CPListImageRowItem/listImageRowHandler``
+ property of the row itself.
+ */
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListImageRowItemCardElement: CPListImageRowItemElement <NSSecureCoding>
 
 /**
- Initialize a card element with an image.
- 
- @param image The image to display in the card.
- @param showsImageFullHeight Whether the image should fill the full height of the card.
- @param title The title text for the card.
- @param subtitle The subtitle text for the card.
- @param tintColor The tint color for the card.
+ Creates a card row element with the specified image, text, and card background color.
+
+ - Parameters:
+     - image: The image to display as the element’s primary content. If the image originates from an asset catalog, CarPlay
+        manages the light and dark variants of your image and switches them when needed. Specify images at the expected maximum dimensions.
+        If your image is smaller or larger than the maximum dimensions, CarPlay scales the image as needed to fit the space. If the image contains
+        an animated sequence, CarPlay shows only the first image in the sequence.
+     -showsImageFullHeight: When`true`, the element displays the image as the card background instead of the tint color. Specify `false` to display a
+        background color with the image on top.
+     - title: The primary text to display beneath the image. CarPlay displays this string with a visually prominent style.
+     - subtitle: The secondary text to display beneath the title. CarPlay displays this string less prominently than the title.
+     - tintColor: The color to apply to the card’s background.
+ - Returns: An initialized element you can add to a row.
+
+ This method stores the provided image in the inherited ``CPListImageRowItemElement/image`` property and doesn’t populate
+the ``CPListImageRowItemCardElement/thumbnail`` property. If `showsImageFullHeight` is true, the
+ ``CPListImageRowItemCardElement/maximumFullHeightImageSize`` property species the expected dimensions of your image;
+ otherwise, use the value in the ``CPListImageRowItemCardElement/maximumImageSize`` property.
  */
 - (instancetype)initWithImage:(UIImage *)image
          showsImageFullHeight:(BOOL)showsImageFullHeight
@@ -34,15 +59,24 @@
                     tintColor:(nullable UIColor *)tintColor;
 
 /**
- Initialize an element with a thumbnail, title, subtitle, and tint color.
- 
- This initializer uses a CPThumbnailImage which encapsulates the image, aspect ratio,
- image, and sports overlay information.
+ Creates a card row element with a thumbnail image, text, and background color.
 
- @param thumbnail The thumbnail containing image, aspect ratio, image, and sports overlay information.
- @param title The title of the element.
- @param subtitle The subtitle of the element.
- @param tintColor The color used for styling the element.
+ - Parameters:
+     - thumbnail: The thumbnail to display as the element’s primary content. If the image you used to create the thumbnail originates from an
+        asset catalog, CarPlay manages the light and dark variants of the image and switches them when needed. Specify images with
+        the dimensions listed in the ``CPListImageRowItemCardElement/maximumFullHeightImageSize`` property. If your image is smaller or
+        larger than the maximum dimensions, CarPlay scales the image as needed to fit the space. Don't specify an image with an animated sequence.
+     - title: The primary text to display beneath the image. CarPlay displays this string with a visually prominent style.
+     - subtitle: The secondary text to display beneath the title. CarPlay displays this string less prominently than the title.
+     - tintColor: The color to apply to the card’s background. Specify `nil` to use the
+        <doc://com.apple.documentation/documentation/uikit/uicolor/secondarysystembackground> color.
+ - Returns: An initialized element you can add to a row.
+
+ CarPlay stores the `thumbnail` image in the ``CPListImageRowItemCardElement/thumbnail`` property. This method also stores a
+ version of the image in the inherited ``CPListImageRowItemElement/image`` property.
+ 
+ When using this method to initialize the elements of a row, the aspect ratio of the first element you specify dictates the layout for the rest of
+ the row. For example, if the first element contains a landscape image, the row lays out all other elements with the landscape aspect ratio. 
  */
 - (instancetype)initWithThumbnail:(CPThumbnailImage *)thumbnail
                             title:(nullable NSString *)title
@@ -50,49 +84,73 @@
                         tintColor:(nullable UIColor *)tintColor API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
 
 /**
- The thumbnail associated with this element.
+ The thumbnail object that provides the image content.
+
+ If you initialized the element with a thumbnail image, use this property to update the thumbnail image for your type. For example, you might
+ assign a new thumbnail with updated overlay content. If you didn’t initialize your type with a thumbnail object, the value in this property is `nil` initially.
  */
 @property (nonatomic, strong, nullable) CPThumbnailImage *thumbnail API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
 
 /**
- The title associated with this element.
+ The primary text for the element.
+
+ CarPlay displays this text prominently below the element’s image.
  */
 @property (nonatomic, copy) NSString *title;
 
 /**
- The subtitle associated with this element.
+ The secondary text for the element.
+
+ CarPlay displays this text below the element’s title with a less prominent appearance.
  */
 @property (nonatomic, copy, nullable) NSString *subtitle;
 
 /**
- A Boolean value indicating whether the element should be fill with the image.
- 
- @discussion Set the value of this property to @c YES to fill the element with the image or @c NO to use a rounded square image that does not fill the card.
+ A Boolean value that indicates whether to use a full-height image for the card.
+
+ When the value of this property is `true`, the element scales its image to fill the entire card. A card with a full-height image doesn’t draw a
+ background color, and it layers the title and subtitle text over a portion of the image. When the value of this property is `false`, the card
+ fills the background with the tint color and scales the image to fit only a portion of the total space.
+
+ The value in this property affects the maximum dimensions you use for your images. When the value is `true`, use the dimensions in
+ the ``CPListImageRowItemCardElement/maximumFullHeightImageSize`` property. When the value is `false`, use the
+ dimensions in the ``CPListImageRowItemCardElement/maximumImageSize`` property.
  */
 @property (nonatomic, assign, readonly) BOOL showsImageFullHeight;
 
 /**
- A UIColor used to tint the element. When @c showsImageFullHeight is true, the tint color is applied behind the labels at the bottom of the card. Otherwise, this color is part of the gradient color at the bottom of the card.
+ The color to use for the card’s background.
 
- If this value is nil, iOS will use secondarySystemBackground color.
+ When the value in the `showsImageFullHeight` property is `false`, CarPlay fills the card shape with this color before layering
+ the image and text on top of the card. When the value in `showsImageFullHeight` is `true`, CarPlay applies the tint color behind
+ the labels at the bottom of the card.
+
+ If the value in this property is `nil`, CarPlay uses the
+ <doc://com.apple.documentation/documentation/uikit/uicolor/secondarysystembackground> color.
  */
 @property (nonatomic, copy, nullable) UIColor *tintColor;
 
 /**
- The expected image size for the image in your @c CPListImageRowItemCardElement when @c showsImageFullHeight is false. Images provided
- will be resized to this size.
+ The maximum dimensions for normal-height images.
 
- @discussion To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ When the ``CPListImageRowItemCardElement/showsImageFullHeight`` property is `false`, this property defines the
+ maximum size for images. When creating images, adjust the size of your image to match the maximum value.
+ 
+ To determine the maximum pixel dimensions for images, multiply the value in this property by the current scale factor for your
+ CarPlay interface. Get the interface scale factor from the traits in the ``CPInterfaceController/carTraitCollection``
+ property of your interface controller.
  */
 @property (nonatomic, class, readonly) CGSize maximumImageSize;
 
 /**
- The expected image size for the image in your @c CPListImageRowItemCardElement when @c showsImageFullHeight is  true. Images provided
- will be resized to this size.
+ The maximum dimensions for full-height images.
+
+ When the ``CPListImageRowItemCardElement/showsImageFullHeight`` property is `true`, this property defines the
+ maximum size for images. When creating images, adjust the size of your image to match the maximum value.
  
- @discussion To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ To determine the maximum pixel dimensions for images, multiply the value in this property by the current scale factor for your
+ CarPlay interface. Get the interface scale factor from the traits in the ``CPInterfaceController/carTraitCollection``
+ property of your interface controller.
  */
 @property (nonatomic, class, readonly) CGSize maximumFullHeightImageSize;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCondensedElement.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCondensedElement.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCondensedElement.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemCondensedElement.h	2026-11-23 18:18:37
@@ -12,32 +12,51 @@
 
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 /**
- Types of shape used to draw a condensed row element.
+ Shapes you can apply to an element’s image.
+
+ When creating a condensed row element, use the constants in this type to specify the shape to apply to the image in each element.
  */
 typedef NS_ENUM(NSInteger, CPListImageRowItemCondensedElementShape) {
     /**
-     The list item will render an element with a circular image.
+     A circular shape for the element’s image.
      */
     CPListImageRowItemCondensedElementShapeCircular NS_SWIFT_NAME(circular),
 
     /**
-     The list item will render an element with a rounded rectangle image.
+     A rounded rectangle shape for the element’s image.
      */
     CPListImageRowItemCondensedElementShapeRoundedRectangle NS_SWIFT_NAME(roundedRectangle),
 } NS_SWIFT_NAME(CPListImageRowItemCondensedElement.Shape);
 
+/**
+ A row element that displays an image and text in a vertically condensed style.
+
+ The `CPListImageRowItemCondensedElement ` class defines an element you add to a row in a list template. Use this
+ class in conjunction with the ``CPListImageRowItem`` type to include more content in each row of your list. This element
+ type displays a required image, a title string, and an optional subtitle in a vertically compressed layout on a system-provided background.
+
+ When building a list interface, create instances of this class and use them to populate your ``CPListImageRowItem`` type.
+ To handle row-related interactions with elements in a row, configure the ``CPListImageRowItem/listImageRowHandler``
+ property of the row itself.
+ */
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListImageRowItemCondensedElement: CPListImageRowItemElement
 
 /**
- Initialize a list image row condensed element with an image, an image shape, a title, subtitle and a system symbol name.
- 
- @param image The image associated to the element.
- @param imageShape The @c CPListImageRowItemCondensedElementShape shape being applied on the image.
- @param title The title of the element.
- @param subtitle The subtitle of the element.
- @param accessorySymbolName The system symbol used as an accessory view.
+ Creates a condensed row element with the specified image, text, and attributes.
+
+ - Parameters:
+     - image: The image to display as the element’s primary content. If the image originates from an asset catalog, CarPlay
+        manages the light and dark variants of your image and switches them when needed. Specify images with the dimensions listed
+        in the ``CPListImageRowItemCardElement/maximumImageSize`` property. If your image is smaller or larger than the maximum
+        dimensions, CarPlay scales the image as needed to fit the space. Don't specify an image object with an animated sequence of images.
+     - imageShape: The shape to apply to `image`.
+     - title: The primary text to display beneath the image. CarPlay displays this string with a visually prominent style.
+     - subtitle: The secondary text to display beneath the title. CarPlay displays this string less prominently than the title.
+     - accessorySymbolName: The name of an image to display at the trailing edge of the element. Specify the name of an SF Symbol or
+        the name of a custom image resource in your app’s main bundle. Specify `nil` to omit this image.
+ - Returns: An initialized element you can add to a row.
  */
 - (instancetype)initWithImage:(UIImage *)image
                    imageShape:(CPListImageRowItemCondensedElementShape)imageShape
@@ -46,22 +65,29 @@
           accessorySymbolName:(nullable NSString *)accessorySymbolName;
 
 /**
- The title associated with this element.
+ The primary text for the element.
+
+ CarPlay displays this text prominently below the element’s image.
  */
 @property (nonatomic, copy) NSString *title;
 
 /**
- The subtitle associated with this element.
+ The secondary text for the element.
+
+ CarPlay displays this text below the element’s title with a less prominent appearance.
  */
 @property (nonatomic, copy, nullable) NSString *subtitle;
 
 /**
- The name of the system symbol image to use as accessory.
+ The name of an image to display at the trailing edge of the element.
+
+ This property contains the name of an SF Symbol or the name of a custom image resource in your app’s main bundle. If the value of
+ this property is `nil`, or if the system can’t find the image using the provided name, the element doesn’t display the image.
  */
 @property (nonatomic, copy, nullable) NSString *accessorySymbolName;
 
 /**
- Shape used to draw the image of the element.
+ The shape to apply to the current element’s image.
  */
 @property (nonatomic, assign, readonly) CPListImageRowItemCondensedElementShape imageShape;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemElement.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemElement.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemElement.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemElement.h	2026-11-23 18:18:37
@@ -12,7 +12,15 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Abstract superclass for a a row item element object.
+ An abstract class for an element in a row of a list.
+
+ The `CPListImageRowItemElement ` class is an abstract class that defines the shared behavior for row elements.
+ Use properties of this type to access common information about an element, such as the image it displays. You can also
+ change the state of the item to enable or disable interactions.
+ 
+ Row item elements adopt the ``CPPlayableItem`` protocol, which adds media-related metadata to each element. Use
+ this metadata to display playback-related information for each element. For example, add duration and elapsed time details
+ to convey someone's playback progress. 
  */
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
@@ -21,23 +29,31 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /**
- The image associated with this element.
+ The image associated with the element.
+
+ The image in this property constitutes the element’s primary content. If the image originates from an asset catalog, CarPlay
+ manages the light and dark variants of your image and switches them when needed. If the image is smaller or larger than the dimensions
+ in the ``CPListImageRowItemElement/maximumImageSize`` property, CarPlay scales the image as needed to fit the space.
+ Don't specify an image object with an animated sequence of images.
  */
 @property (nonatomic, copy) UIImage *image;
 
 /**
- The expected image size for the image in your @c CPListImageRowItemElement. Images provided
- will be resized to this size.
- 
- @discussion To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ The maximum dimensions for the element’s image.
+
+ Use this property to retrieve the standard maximum image dimensions for images. Card elements define an additional set of
+ dimensions for images that fill the content.
+
+ When the ``CPListImageRowItemCardElement/showsImageFullHeight`` property is `false`, this property defines the
+ maximum size for images. When creating images, adjust the size of your image based on the current maximum value.
  */
 @property (nonatomic, class, readonly) CGSize maximumImageSize;
 
 /**
- A Boolean value indicating whether the list element is enabled.
- 
- @discussion Set the value of this property to @c YES to enable the list element or @c NO to disable it. The default value of this property is @c YES.
+ A Boolean value that indicates whether the item is enabled.
+
+ When the value of this property is `true`, CarPlay displays the item normally and allows interactions to occur. When the value of this
+ property is `false`, CarPlay displays the item with a dimmed appearance and doesn’t allow interactions. The default value of this property is `true`.
  */
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled;
 
@@ -46,6 +62,11 @@
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPListImageRowItemElement() <CPPlayableItem>
 
+/**
+ Accessibility text to apply to the element’s image.
+
+ Use this string to describe the contents of the image. Voice control and other system features can use this string to help people navigate your content.
+ */
 @property (nonatomic, copy, nullable) NSString *accessibilityLabel API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemGridElement.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemGridElement.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemGridElement.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemGridElement.h	2026-11-23 18:18:37
@@ -10,28 +10,33 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ A row element that displays an image.
+
+ The `CPListImageRowItemGridElement ` class defines an element you add to a row in a list template. Use this class
+ with the ``CPListImageRowItem`` type to include more content in each row of your list. This element type displays an image for
+ the specified item without any additional text.
+
+ When building a list interface, create instances of this class and use them to populate your ``CPListImageRowItem`` type.
+ To handle row-related interactions with elements in a row, configure the ``CPListImageRowItem/listImageRowHandler``
+ property of the row itself.
+ */
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListImageRowItemGridElement: CPListImageRowItemElement
 
 /**
- Initialize an element that is constituted of an image.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
- 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- @note The expected image size is given by +[CPListImageRowItemGridElement maximumImageSize]. Images provided will be resized to this size if necessary.
- 
- @discussion To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- 
- @param image The image associated to the element.
- */
+ Creates a grid row element with the specified image.
 
+ - Parameters:
+     - image: The image to display as the element’s primary content. If the image originates from an asset catalog, CarPlay
+        manages the light and dark variants of your image and switches them when needed. Specify images with the dimensions listed
+        in the ``CPListImageRowItemCardElement/maximumImageSize`` property. If your image is smaller or larger than the maximum
+        dimensions, CarPlay scales the image to fit the space. Don't specify an image object with an animated sequence of images.
+ - Returns: An initialized element you can add to a row.
+
+ This method stores a copy of `image` in the inherited ``CPListImageRowItemElement/image`` property.
+ */
 - (instancetype)initWithImage:(UIImage *)image;
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemImageGridElement.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemImageGridElement.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemImageGridElement.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemImageGridElement.h	2026-11-23 18:18:37
@@ -12,63 +12,74 @@
 
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 /**
- Types of shape used to draw a list item.
+ Shapes you can apply to an element’s image.
+
+ When creating an image grid row element, use the constants in this type to specify the shape to apply to the image in each element.
  */
 typedef NS_ENUM(NSInteger, CPListImageRowItemImageGridElementShape) {
     /**
-     The list item will render a row of elements.
+     A circular shape for the element’s image.
      */
-
     CPListImageRowItemImageGridElementShapeCircular NS_SWIFT_NAME(circular),
 
     /**
-     The list item will render a condensed list of rounded rectangle elements.
+     A rounded rectangle shape for the element’s image.
      */
     CPListImageRowItemImageGridElementShapeRoundedRectangle NS_SWIFT_NAME(roundedRectangle),
 } NS_SWIFT_NAME(CPListImageRowItemImageGridElement.Shape);
 
+/**
+ A row element that displays an image with a custom cutout shape and a title.
+
+ The `CPListImageRowItemImageGridElement ` class defines an element you add to a row in a list template. Use this class
+ in conjunction with the ``CPListImageRowItem`` type to include more content in each row of your list. This element type displays
+ an image for the specified item with a title string below the image. You can also include an SF Symbol or other image to display
+ next to the title. For example, you might display the “heart.fill” SF Symbol next to someone’s favorite items.
+
+ When building a list interface, create instances of this class and use them to populate your ``CPListImageRowItem`` type.
+ To handle row-related interactions with elements in a row, configure the ``CPListImageRowItem/listImageRowHandler``
+ property of the row itself.
+ */
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListImageRowItemImageGridElement: CPListImageRowItemElement
 
 /**
- Initialize an element that is constituted of an image and an image shape.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
- 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- @note The expected image size is given by +[CPListImageRowItemImageGridElement maximumImageSize]. Images provided will be resized to this size if necessary.
- 
- @discussion To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- 
- @param image The image associated to the element.
- @param imageShape The @c CPListImageRowItemImageGridElementShape shape being applied on the image.
- @param title The title of the element.
- @param accessorySymbolName The system symbol used as an accessory view.
- */
+ Creates a row element with the specified image, text, and attributes.
 
+ - Parameters:
+     - image: The image to display as the element’s primary content. If the image originates from an asset catalog, CarPlay
+        manages the light and dark variants of your image and switches them when needed. Specify images with the dimensions listed
+ in the ``CPListImageRowItemCardElement/maximumImageSize`` property. If your image is smaller or larger than the maximum dimensions,
+        CarPlay scales the image as needed to fit the space. Don't specify an image object with an animated sequence of images.
+     - imageShape: The shape to apply to `image`.
+     - title: The primary text to display beneath the image. CarPlay displays this string with a visually prominent style.
+     - accessorySymbolName: The name of an image to display next to the title. Specify the name of an SF Symbol or the name of a custom
+        image resource in your app’s main bundle. Specify `nil` to omit this image.
+ - Returns: An initialized element you can add to a row.
+ */
 - (instancetype)initWithImage:(UIImage *)image
                    imageShape:(CPListImageRowItemImageGridElementShape)imageShape
                         title:(NSString *)title
           accessorySymbolName:(nullable NSString *)accessorySymbolName;
 
 /**
- The title associated with this element.
+ The primary text for the element.
+
+ CarPlay displays this text prominently below the element’s image.
  */
 @property (nonatomic, copy) NSString *title;
 
 /**
- The name of the system symbol image to use as accessory.
+ The name of an image to display next to the element’s title.
+
+ This property contains the name of an SF Symbol or the name of a custom image resource in your app’s main bundle. If the value of this
+ property is `nil`, or if the system can’t find the image using the provided name, the element doesn’t display the image.
  */
 @property (nonatomic, copy, nullable) NSString *accessorySymbolName;
 
 /**
- Shape used to draw the image of the element.
+ The shape to apply to the current element’s image.
  */
 @property (nonatomic, assign, readonly) CPListImageRowItemImageGridElementShape imageShape;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemRowElement.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemRowElement.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemRowElement.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItemRowElement.h	2026-11-23 18:18:37
@@ -10,40 +10,50 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ A row element that displays an image, title, and subtitle.
+
+ The `CPListImageRowItemRowElement` class defines an element you add to a row in a list template. Use this class in
+ conjunction with the ``CPListImageRowItem`` type to include more content in each row of your list. This element type
+ displays a required image and an optional title and subtitle on top of the standard background. Provide the text values when
+ possible to add meaningful information. For example, an element displaying the artwork for an album might display the album’s
+ name and band information in the text fields.
+
+ When building a list interface, create instances of this class and use them to populate your ``CPListImageRowItem`` type.
+ To handle row-related interactions with elements in a row, configure the ``CPListImageRowItem/listImageRowHandler``
+ property of the row itself.
+ */
 API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListImageRowItemRowElement: CPListImageRowItemElement
 
 /**
- Initialize an element that is constituted of an image, title and subtitle. Only image is required while the two others can be omitted.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
- 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- @note The expected image size is given by +[CPListImageRowItemRowElement maximumImageSize]. Images provided will be resized to this size if necessary.
- 
- @discussion To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- 
- @param image The image associated to the element.
- @param title The title of the element.
- @param subtitle The subtitle of the element.
+ Creates a row element with the specified image and optional text.
+
+ - Parameters:
+     - image: The image to display as the element’s primary content. If the image originates from an asset catalog, CarPlay
+        manages light and dark variants of your image and switches them when needed. Specify images with the dimensions
+        listed in the ``CPListImageRowItemCardElement/maximumImageSize`` property. If your image is smaller or larger than the
+        maximum dimensions, CarPlay scales the image as needed to fit the space. Don't specify an image object with an animated sequence of images.
+     - title: The primary text to display beneath the image. CarPlay displays this string with a visually prominent style.
+     - subtitle: The secondary text to display beneath the title. CarPlay displays this string less prominently than the title.
+ - Returns: An initialized element you can add to a row.
  */
 - (instancetype)initWithImage:(UIImage *)image
                         title:(nullable NSString *)title
                      subtitle:(nullable NSString *)subtitle;
 
 /**
- The title associated with this element.
+ The primary text for the element.
+
+ CarPlay displays this text prominently below the element’s image.
  */
 @property (nonatomic, copy, nullable) NSString *title;
 
 /**
- The subtitle associated with this element.
+ The secondary text for the element.
+
+ CarPlay displays this text below the element’s title with a less prominent appearance.
  */
 @property (nonatomic, copy, nullable) NSString *subtitle;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2026-11-23 18:18:37
@@ -16,42 +16,88 @@
 @class CPListSection;
 
 /**
- @c CPListItem describes a single object appearing in a list template.
- Each @c CPListItem is displayed as a single cell in the list.
+ A selectable row in a list interface.
+
+ A `CPListItem` object manages the content for a single row in a list interface. The row contains primary and secondary
+ text elements and an image to describe one piece of your app’s content. For example, a row of this type might describe
+ a single song, album, or playlist. CarPlay handles the presentation of the data you provide, adjusting the row’s layout
+ automatically to accommodate additional elements such as an accessory or Now Playing indicator.
+
+ Create one or more `CPListItem` objects when building the content for your list interface, and add them to a ``CPListSection``
+ object. Specify the text and optional image and accessory information for your row initially, and add an optional ``handler``
+ to respond when someone selects the row. If your row represents media content, you can also configure any playback-related
+ information using the properties of this type. If you want to associate app-specific data with the row, put that content into
+ the provided ``CPListItem/userInfo`` property.
+
+ Use this type for simple lists in which each row corresponds to a single data item or selectable choice in your app. To build a more
+ information-dense interface, create rows using the ``CPListImageRowItem`` type instead.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListItem : NSObject <CPSelectableListItem>
 
+/**
+ The standard image types a list item can display in its accessory region.
+
+ Use these constants to set the value of a list item's ``CPListItem/accessoryType`` property. Assigning one of these
+ values displays the specified image in the accessory region of the list item’s row. Choose an accessory type that provides
+ relevant context about the item’s purpose. For example, display a disclosure indicator to signify that tapping the row takes
+ the person to a new page of content.
+ */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 typedef NS_ENUM(NSInteger, CPListItemAccessoryType) {
+    /**
+     A value that indicates the list item has no standard accessory type.
+
+     Specify this value when you don’t want to display an accessory image or when you want to display a custom image you provided.
+     For more information, see ``CPListItem/accessoryType``.
+     */
     CPListItemAccessoryTypeNone = 0,             // The list item will render without a trailing accessory, or using your custom image.
+    
+    /// A chevron image that signifies the item displays new content.
     CPListItemAccessoryTypeDisclosureIndicator,  // The list item will display a disclosure indicator on its trailing side.
+    
+    /// A cloud image that signifies the item contains cloud-based content.
     CPListItemAccessoryTypeCloud                 // The list item will display a cloud image on its trailing side, perhaps indicating remotely-available content.
 };
 
+/**
+ The locations where a list item can display the Now Playing indicator.
+
+ Use these constants to configure the ``CPListItem/playingIndicatorLocation`` property of the list item. When you set
+ a list item's ``CPListItem/isPlaying`` property to `true`, CarPlay displays Now Playing information the item’s row and
+ positions it according to the constant you specified.
+ */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 typedef NS_ENUM(NSInteger, CPListItemPlayingIndicatorLocation) {
+    /// An option to display the Now Playing indicator on the leading edge of the list item’s row.
     CPListItemPlayingIndicatorLocationLeading = 0, // The list item will display its now playing indicator on the leading side.
+    
+    /// An option to display the Now Playing indicator on the trailing edge of the list item’s row.
     CPListItemPlayingIndicatorLocationTrailing,    // The list item will display its now playing indicator on the trailing side.
 };
 
 /**
- Initialize a list item with text, detailtext, an image, an accessory type, and an accessory image.
+ Creates a list item that displays an accessory beside its content.
 
- @note The maximum size of the image is given by +[CPListItem maximumImageSize].
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ - Parameters:
+     - text: The primary text to show in the list item’s row.
+     - detailText: Secondary text to display below the primary text.
+     - image: An image to display on the leading edge of the list item’s row. If the image originates from an asset catalog, CarPlay
+        manages light and dark variants of your image and switches them when needed.
+     - accessoryImage: An image to display on the trailing edge of the item’s row. Use this parameter to specify a custom accessory image.
+        If you specify a value for the `accessoryType` parameter, set this parameter to `nil`.
+     - accessoryType: The accessory that the list item displays in its trailing region. If you specify an image in the `accessoryImage` parameter,
+        CarPlay ignores the value in this parameter and sets the ``CPListItem/accessoryType`` property to ``CPListItemAccessoryType/none``.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- If you specify an @c accessoryImage, your @c accessoryType will be set to @c CPListItemAccessoryTypeNone.
- 
- @discussion To properly size your list images, your app should consider the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ If you create the images for the `image` and `accessoryImage` parameters from an asset catalog resource, CarPlay manages
+ light and dark variants of your image and switches them when needed. Specify images with the dimensions listed in the ``CPListItem/maximumImageSize``
+ property. If your image is smaller or larger than the maximum dimensions, CarPlay scales the image as needed to fit the space. If the image
+ contains an animated sequence, CarPlay shows only the first image in the sequence.
+
+ To determine the maximum pixel dimensions for images, multiply the value in the ``CPListItem/maximumImageSize`` property by the
+ current scale factor for your CarPlay interface. Get the interface scale factor from the traits in the ``CPInterfaceController/carTraitCollection``
+ property of your interface controller.
  */
 - (instancetype)initWithText:(nullable NSString *)text
                   detailText:(nullable NSString *)detailText
@@ -60,169 +106,219 @@
                accessoryType:(CPListItemAccessoryType)accessoryType API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Initialize a list item with text, detail text, and an image.
- 
- Your app should provide a @c UIImage that is display-ready, containing
- two @c UIImageAssets, corresponding to night and day mode.
+ Creates a list item with primary text, secondary text, and an image.
 
- @note The maximum size of the image is given by +[CPListItem maximumImageSize].
-
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
-
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- @discussion To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ - Parameters:
+      - text: The primary text to show in the list item’s row.
+      - detailText: Secondary text to display below the primary text.
+     - image: An image to display on the leading edge of the list item’s row. If the image originates from an asset catalog, CarPlay
+        manages light and dark variants of your image and switches them when needed. Specify images with the dimensions
+        listed in the ``CPListItem/maximumImageSize`` property. If your image is smaller or larger than the maximum dimensions,
+        CarPlay scales the image as needed to fit the space. Don't specify an image object with an animated sequence of images.
+ - Returns: A newly initialized list item.
  */
 - (instancetype)initWithText:(nullable NSString *)text
                   detailText:(nullable NSString *)detailText
                        image:(nullable UIImage *)image;
 
 /**
- Initialize a list item with text and detail text.
+ Creates a list item with primary and secondary text.
+
+ - Parameters:
+   - text: The primary text to show in the list item’s row.
+   - detailText: Secondary text to display below the primary text.
+ - Returns: A newly initialized list item.
  */
 - (instancetype)initWithText:(nullable NSString *)text
                   detailText:(nullable NSString *)detailText;
 
 /**
- A Boolean value indicating whether the list item is enabled.
+ A Boolean value that indicates whether the item is enabled.
 
- @discussion Set the value of this property to @c YES to enable the list item or @c NO to disable it. The default value of this property is @c YES.
+ The default value of this property is `true`. Set the property to `false` to disable the item in your list interface. CarPlay doesn’t
+ report interactions with disabled items and changes their appearance to reflect their disabled state.
  */
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(tvos);
 
 /**
- An accessory image type to display in the trailing portion of this list item.
- 
- @note If you specify a custom accessoryImage, it will take priority over one of the
- built-in accessory types specified here.
+ The standard accessory type to display on the trailing edge of the list item.
+
+ The value in this property determines whether to show a standard accessory image such as a disclosure chevron or a custom image
+ you supply. When the value in this property is a value other than ``CPListItemAccessoryType/none``, the list item displays the
+ specified standard accessory image. Setting the value to ``CPListItemAccessoryType/none`` displays the custom image in
+ the ``CPListItem/accessoryImage`` property if you provided one; otherwise, the item omits the accessory image.
  */
 @property (nonatomic, assign) CPListItemAccessoryType accessoryType API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- If YES, a cell displaying this list item will render with an explicit indicator to the trailing edge of the text
- 
- Defaults to NO.
+ A Boolean value that indicates whether the list item displays an explicit content indicator.
+
+ Set the value of this property to `true` to display an explicit content indicator next to the primary text. The default value
+ of this property is `false`.
  */
 @property (nonatomic, assign, getter=isExplicitContent) BOOL explicitContent API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Set a fractional value between 0 and 1 to display a progress bar on this list item.
+ The current playback progress for a media item.
+
+ Set the value of this property to a floating-point value between `0.0` and `1.0`, with `0.0` indicating the start of playback
+ and `1.0` indicating the end of playback.
+
+ When the ``CPListItem/isPlaying`` property is `true`, CarPlay displays a progress bar and configures it with the value in
+ this property. If you change the value of this property while the list item is visible, CarPlay updates the interface to reflect the new value.
  */
 @property (nonatomic, assign) CGFloat playbackProgress API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Indicate that this list item represents content that is currently playing. This list item
- will render with an icon indicating that this item is playing.
+ A Boolean value that indicates whether the list item displays the Now Playing indicator.
+
+ Set this property to `true` to display the Now Playing indicator for the item. CarPlay places this indicator using the information in
+ the ``CPListItem/playingIndicatorLocation`` property of the item. The default value of this property is `false`.
  */
 @property (nonatomic, assign, getter=isPlaying) BOOL playing API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Specify the location in the list item for the now playing indicator.
- 
- Defaults to CPListItemPlayingIndicatorLocationLeading.
+ The placement of the Now Playing indicator in the list item’s row.
+
+ When the ``CPListItem/isPlaying`` property is `true`, CarPlay displays the Now Playing indicator for the list item and places it
+ according to the value in this property. The default value of this property is ``CPListItemPlayingIndicatorLocation/leading``.
  */
 @property (nonatomic, assign) CPListItemPlayingIndicatorLocation playingIndicatorLocation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- The expected image size for your @c CPListItem.
- 
- To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ The maximum dimensions for the list item images.
+
+ This property contains the maximum permissible dimensions, in points, for the images in the ``CPListItem/image`` and
+ ``CPListItem/accessoryImage`` properties. When creating images for your items, use this information to determine the
+ maximum size of your images.
+
+ To determine the maximum pixel dimensions for images, multiply the value in this property by the current scale factor for your
+ CarPlay interface. Get the interface scale factor from the traits in the ``CPInterfaceController/carTraitCollection``
+ property of your interface controller.
  */
 @property (nonatomic, class, readonly) CGSize maximumImageSize API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 #pragma mark - Dynamic List Item Updates
 
 /**
- Update the detail text in this list item, reloading this item in the table if needed.
+ Updates the secondary text of the list item.
+
+ - Parameters:
+   - detailText: The secondary text to display below the primary text in the list item’s row.
  */
 - (void)setDetailText:(nullable NSString *)detailText API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Update the image in this list item, reloading this item in the table if needed.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ Updates the leading image of the list item.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
+ - Parameters:
+     - image: An image to display on the leading edge of the list item’s row. If the image originates from an asset catalog, CarPlay
+        manages light and dark variants of your image and switches them when needed. Specify images with the dimensions listed in
+        the ``CPListItem/maximumImageSize`` property. If your image is smaller or larger than the maximum dimensions, CarPlay scales
+        the image as needed to fit the space. Don't specify an image object with an animated sequence of images.
  */
 - (void)setImage:(nullable UIImage *)image API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Update the accessory image in this list item, reloading this item in the table if needed.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ The custom accessory image to display on the trailing edge of the list item.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
+ If the ``CPListItem/accessoryType`` property is set to ``CPListItemAccessoryType/none``, the list item displays the image
+ in this property. If the value of this property is `nil`, the system omits the accessory image. To change the accessory image in this
+ property, call the ``CPListItem/setAccessoryImage(_:)`` method.
  */
 - (void)setAccessoryImage:(nullable UIImage *)accessoryImage API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- Assign a new text label to this list item, automatically reloading this item in its list template.
+ Updates the primary text of the list item.
+
+ - Parameters:
+   - text: The primary text to show in the list item’s row.
  */
 - (void)setText:(NSString *)text API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- An optional action block, fired when the user selects this item in a list template.
- 
- You must call the completion block after processing the user's selection.
+ The closure to run when someone interacts with any part of the list item.
+
+ After you create a `CPListItem`, set the value of this property to the closure you want CarPlay to run when someone interacts with it.
+ Define your closure to return no value and receive the following parameters:
+
+ * The item the person selected, which is typically a `CPListItem` object.
+ * A completion closure to call when you finish processing the selection
+
+ In your closure, perform any necessary work and call the provided completion closure. CarPlay runs the closure on your app’s main queue,
+ so finish your tasks as quickly as possible. If you need to perform work that might take longer to finish, perform that work asynchronously
+ or on a background queue to avoid blocking the main queue.
+
+ As soon as you complete all your work, including any asynchronous work, call the provided completion closure to let CarPlay know you’re done.
+ Until you run the completion closure, CarPlay displays an asynchronous progress indicator in your list item. Running the closure removes
+ this indicator so that people know the task finished.
+
+ The following example shows the handler for a list item that pushes a new page onto the app’s navigation stack. The parent type stores the
+ current ``CPInterfaceController``  object in the `interfaceController` property and stores the template for the new page
+ in the `newListPage` variable.
+
+ ```swift
+ myListItem.handler = { item, completion in
+     guard self.interfaceController != nil else {
+         completion()
+         return
+     }
+             
+     self.interfaceController!.pushTemplate(newListPage, animated: true) { displayed, error in
+         let result = displayed ? "appeared" : "returned an error"
+         Swift.print(“Page \(result)")
+     }
+     completion()
+ }
+ ```
  */
 @property (nullable, nonatomic, copy) void (^handler) (id <CPSelectableListItem> item,
                                                        dispatch_block_t completionBlock) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- The primary text shown in a cell displaying this list item.
+ The primary text for the list item.
+
+ CarPlay displays this text prominently in the row, starting at the leading edge. To change the value of this property after creating
+ the list item, call the ``CPListItem/setText(_:)`` method.
  */
 @property (nullable, nonatomic, copy, readonly) NSString *text;
 
 /**
- Any custom user info related to this item.
+ App-specific data you associate with the item.
+
+ Use this property to attach app-specific data to the list item. For example, you might attach the model object from your app that
+ corresponds to the list item’s content. This information is just for your app, and CarPlay doesn’t use it. The default value
+ of this property is `nil`.
  */
 @property (nullable, nonatomic, strong) id userInfo;
 
 /**
- Any extra text displayed below the primary text in a cell displaying this list item.
+ The secondary text for the list item.
+
+ CarPlay displays this text below the primary text with a less prominent font. To change the value of this property after creating
+ the list item, call the ``CPListItem/setDetailText(_:)`` method.
  */
 @property (nullable, nonatomic, copy, readonly) NSString *detailText;
 
 /**
- An image displayed on the leading side of a cell displaying this list item.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ The image to display on the leading edge of the cell.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
+ Use this property to access the image for your row. To change the value of this property after creating the list item, call
+ the ``CPListItem/setImage(_:)`` method.
 
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
- To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ If your image originates from an asset catalog, CarPlay manages light and dark variants of your image and switches
+ them when needed. If the image is smaller or larger than the dimensions in the ``CPListItem/maximumImageSize`` property,
+ CarPlay scales the image as needed to fit the space. Don't specify an image object with an animated sequence of images.
+
+ To change the value of this property after creating the list item, call the ``CPListItem/setImage(_:)`` method.
  */
 @property (nullable, nonatomic, strong, readonly) UIImage *image;
 
 /**
- An image displayed on the trailing side of a cell displaying this list item.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ The custom accessory image to display on the trailing edge of the list item.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
- 
- @note If set, this property takes precedence over the @c accessoryType.
+ If the ``CPListItem/accessoryType`` property is set to ``CPListItemAccessoryType/none``, the list item displays
+ the image in this property. To change the accessory image in this property, call the ``CPListItem/setAccessoryImage(_:)`` method.
  */
 @property (nullable, nonatomic, strong, readonly) UIImage *accessoryImage;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h	2026-11-23 18:18:37
@@ -10,42 +10,63 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- @c CPListTemplateItem describes common properties of list items that can be displayed
- in a @c CPListTemplate.
+ An interface that describes the common properties of all list item types.
+
+ This protocol adds key behaviors to all system-provided list item types. Don’t add this protocol directly to your custom types.
+ Instead, use it through a system type such as ``CPListItem``, ``CPListImageRowItem``, or ``CPMessageListItem``.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @protocol CPListTemplateItem <NSObject>
 
 /**
- The primary text shown in a cell displaying this list item.
+ The primary text to display for the item.
  */
 @property (nullable, nonatomic, copy, readonly) NSString *text;
 
 /**
- Any custom user info related to this item.
+ App-specific data you associate with the item.
+
+ Use this property to attach app-specific data to the item. For example, you might attach the model object from your app that
+ corresponds to the item’s content. This information is just for your app, and CarPlay doesn’t use it. The default value
+ of this property is `nil`.
  */
 @property (nullable, nonatomic, strong) id userInfo;
 
 /**
- A Boolean value indicating whether the button is enabled.
+ A Boolean value that indicates whether the item is enabled.
 
- @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ When the value of this property is `true`, CarPlay displays the item normally and allows interactions to occur. When the value of this
+ property is `false`, CarPlay displays the item with a dimmed appearance and doesn’t allow interactions. The default value of this property is `true`.
  */
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(tvos);
 
 @end
 
 /**
- @c CPListSelectable describes list items that accept a list item handler, called when
- the user selects this list item.
+ An interface for responding to selections in list items.
+
+ This protocol provides system-provided list item types with the support they need to handle interactions. Don’t add this
+ protocol directly to your custom types. Instead, use it through a system type such as ``CPListItem`` or ``CPListImageRowItem``.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @protocol CPSelectableListItem <CPListTemplateItem>
 
 /**
- An optional action block, fired when the user selects this item in a list template.
- 
- You must call the completion block after processing the user's selection.
+ The closure to run when someone interacts with any part of the item.
+
+ After creating an item, set the value of this property to the closure you want CarPlay to run when someone interacts with it.
+ Define your closure to return no value and receive the following parameters:
+
+ * The item the person selected
+ * A completion closure to call when you finish processing the selection
+
+ In your closure, perform any necessary work and call the provided completion closure. CarPlay runs the closure on your app’s main queue,
+ so finish your tasks as quickly as possible. If you need to perform work that might take longer to finish, perform that work asynchronously
+ or on a background queue to avoid tying up the main queue.
+
+ As soon as you complete all your work, including any asynchronous work, call the provided completion closure to let CarPlay know you’re done.
+ Until you run the completion closure, CarPlay displays an asynchronous progress indicator in your list item. Running the closure removes
+ this indicator so that people know the task finished.
  */
 @property (nullable, nonatomic, copy) void (^handler) (id <CPSelectableListItem> item,
                                                        dispatch_block_t completionBlock);
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2026-11-23 18:18:37
@@ -12,64 +12,118 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- The expected maximum size of an image size for your @c CPListSection.
- 
- To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- 
+ The maximum size of images you include in section headers.
+
+ This value is in points. To get the image dimensions in pixels, multiple the size values by the scale factor
+ in the ``CPInterfaceController/carTraitCollection`` property of your interface controller.
  */
 extern CGSize const CPMaximumListSectionImageSize;
 
 /**
- @c CPListSection models a single section of items appearing in a @c CPListTemplate.
+ A container that groups related items in a list interface.
+
+ A `CPListSection` object contains one or more rows of a list interface and optional header information. In a list with a large number of rows,
+ sections organize your content into logical groups so people can navigate it more easily. For example, an alphabetical list of songs
+ might have sections for each letter of the alphabet. The section presents the rows in the order you specify and precedes them with
+ any header information you provide.
+
+ Create a `CPSection` item and fill it with the items you want to display. A single section can mix and match different item types; for example,
+ you can include ``CPListItem`` and ``CPListImageRowItem`` objects in the same section. If you want to display a header
+ for the section, provide that information at creation time along with the items. To display the sections in a list, initialize your
+ ``CPListTemplate`` with the sections or call its ``CPListTemplate/updateSections(_:)`` method.
+
+ > Note: The list interface displays a section only if it contains one or more items. Lists don’t display sections with zero items.
+
+ Vehicles can impose restrictions on the number of sections and items in a single list. Get the maximum number of supported sections
+ from the ``CPListTemplate/maximumSectionCount`` property of ``CPListTemplate``. Similarly, get the maximum number
+ of items from the ``CPListTemplate/maximumItemCount`` property.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPListSection : NSObject <NSSecureCoding>
 
+#if __swift__
 /**
- Create a section with a list of items and an optional header and identifier.
- */
+ Creates a section with list items, a header, and a section index title.
 
-#if __swift__
+ - Parameters:
+     - items: An array of list items to include in the section. CarPlay displays your items in the same order as your array.
+    Specify only ``CPListItem`` types with this initializer. If you specify an empty array, the list interface hides the section.
+    Empty sections count against the maximum number of allowed sections.
+     - header: Text to display in the area immediately above the items.    - headerSubtitle: Secondary text to display below the `header` text.
+     - sectionIndexTitle: The string to display for this section in the index. For long lists, an index helps people navigate quickly to specific sections of content.
+    If you specify a string with more than one character, CarPlay uses only the first character in the string.
+ - Returns: A newly initialized list section.
+ */
 - (instancetype)initWithItems:(NSArray *)items
                        header:(nullable NSString *)header
             sectionIndexTitle:(nullable NSString *)sectionIndexTitle NS_REFINED_FOR_SWIFT;
 #else
+/**
+ Creates a section with the provided items and header information.
+
+ - Parameters:
+     - items: The items to include in the section. CarPlay displays your items in the same order as your array. You can specify
+    only ``CPListItem``, ``CPListImageRowItem``, and ``CPMessageListItem`` types in your array. You can’t specify custom types
+    that conform to the ``CPListTemplateItem`` protocol. If you specify an empty array, the list interface hides the section.
+    Empty sections count against the maximum number of allowed sections.
+     - header: Text to display in the area immediately above the items. CarPlay formats the string to stand out in the list interface.
+     - sectionIndexTitle: The string to display for this section in the index. For long lists, an index helps people navigate quickly to specific sections of content.
+    If you specify a string with more than one character, CarPlay uses only the first character in the string.
+ - Return: An initialized section object.
+ */
 - (instancetype)initWithItems:(NSArray <id <CPListTemplateItem>> *)items
                        header:(nullable NSString *)header
             sectionIndexTitle:(nullable NSString *)sectionIndexTitle;
 #endif
 
 /**
- Create a section with a list of items and an optional header containing labels, an image, and a button.
- 
- @note The maximum size of the section header image is given by CPMaximumListSectionImageSize.
- 
- When providing an image, your app may provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ Creates a section with list items, a header, a section index title, and section header details.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
-  
- @discussion To properly size your header image, your app should consider the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- 
- */
+ - Parameters:
+     - items: The items to include in the section. CarPlay displays your items in the same order as your array. You can specify only
+    ``CPListItem``, ``CPListImageRowItem``, and ``CPMessageListItem`` types in your array. You can’t specify custom types
+    that conform to the ``CPListTemplateItem`` protocol. If you specify an empty array, the list interface hides the section.
+    Empty sections count against the maximum number of allowed sections.
+     - header: Text to display in the area immediately above the items.    - headerSubtitle: Secondary text to display below the `header` text.
+     - headerImage: An image to display in the header. If you initialize your image from an asset catalog resource, CarPlay manages
+    light and dark variants of your image and switches them when needed. The ``CPMaximumListSectionImageSize`` constant
+    contains the maximum dimensions for the image.
+     - headerButton: An interactive button to display in the header. Include a button to give someone the ability to perform some section-related task.
+     - sectionIndexTitle: The string to display for this section in the index. For long lists, an index helps people navigate quickly to specific sections of content.
+    If you specify a string with more than one character, CarPlay uses only the first character in the string.
+ - Returns: A newly initialized list section.
 
+ CarPlay formats the header content based on the information you provide.
+ */
 - (instancetype)initWithItems:(NSArray <id <CPListTemplateItem>> *)items
                        header:(NSString *)header
                headerSubtitle:(nullable NSString *)headerSubtitle
                   headerImage:(nullable UIImage *)headerImage
                  headerButton:(nullable CPButton *)headerButton
             sectionIndexTitle:(nullable NSString *)sectionIndexTitle API_AVAILABLE(ios(15.0));
-/**
- Create a section by specifying a list of items.
- */
 
 #if __swift__
+/**
+ Creates a section with the provided list items.
+
+ - Parameters:
+     - items: An array of list items to include in the section. CarPlay displays your items in the same order as your array.
+    Specify only ``CPListItem`` types with this initializer. If you specify an empty array, the list interface hides the section.
+    Empty sections count against the maximum number of allowed sections.
+ - Return: An initialized section object.
+ */
 - (instancetype)initWithItems:(NSArray *)items NS_REFINED_FOR_SWIFT;
 #else
+/**
+ Creates a section with the provided items.
+
+ - Parameters:
+     - items: The items to include in the section. CarPlay displays your items in the same order as your array. You can specify
+    only ``CPListItem``, ``CPListImageRowItem``, and ``CPMessageListItem`` types in your array. You can’t specify custom types that
+    conform to the ``CPListTemplateItem`` protocol. If you specify an empty array, the list interface hides the section. Empty sections
+    count against the maximum number of allowed sections.
+ - Return: An initialized section object.
+ */
 - (instancetype)initWithItems:(NSArray <id <CPListTemplateItem>> *)items;
 #endif
 
@@ -77,38 +131,66 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
- * Optional string to use for a simple header in this section.
+ The main text to display in the header area of the section.
  */
 @property (nullable, nonatomic, readonly, copy) NSString *header;
 
-/**
- * Optional section header elements used by the enhanced header in this section.
- */
 
+/// The secondary text to display in the header area of the section.
 @property (nullable, nonatomic, readonly, copy) NSString *headerSubtitle API_AVAILABLE(ios(15.0));
+
+/**
+ The image to display in the header area of the section.
+
+ This property contains the image you specified at initialization time. If you assign a new image to this property, create your
+ <doc://com.apple.documentation/documentation/uikit/uiimage> type with an asset catalog resource whenever possible.
+ From the asset catalog resources, CarPlay chooses the appropriate image resource automatically. For example, CarPlay chooses
+ the light and dark variant of your image to match the vehicle settings.
+
+ The ``CPMaximumListSectionImageSize`` constant contains the maximum supported size for images. To get the maximum image
+ dimensions in pixels, multiple the maximum size values by the scale factor in the ``CPInterfaceController/carTraitCollection``
+ property of your interface controller.
+ */
 @property (nullable, nonatomic, copy) UIImage *headerImage API_AVAILABLE(ios(15.0));
+
+/// The button to display in the header area of the section.
 @property (nullable, nonatomic, readonly, copy) CPButton *headerButton API_AVAILABLE(ios(15.0));
 
 /**
- An optional section index title to use in a table displaying this section.
- The system will enforce a maximum length of 1 for each section index title - in other words,
- you must choose single-character section index titles.
+ The string that identifies the current session in an index.
+
+ For long lists, an index helps people navigate quickly to specific sections of content. This property contains the string you
+ specified at initialization time. If your string contains more than one character, CarPlay displays only the first character in the index.
  */
 @property (nullable, nonatomic, readonly, copy) NSString *sectionIndexTitle;
 
 /**
- Items appearing in this section.
+ The items in the section.
+
+ CarPlay displays items in the same order as the array in this property. This property contains only ``CPListItem``, ``CPListImageRowItem``,
+ and ``CPMessageListItem`` item types.
  */
 @property (nonatomic, readonly, copy) NSArray <id <CPListTemplateItem>> *items;
 
 /**
- Search for an item in this section, returning its index
- or @c NSNotFound if not found.
+ Returns the zero-based index of an item in the section.
+
+ - Parameters:
+   - item: The item to find in the section.
+ - Returns: The zero-based index of the item, or <doc://com.apple.documentation/documentation/foundation/nsnotfound-4qp9h>
+    if the item isn’t in the section.
+
+ Call this method to retrieve the index of an item in the ``CPListSection/items`` array.
  */
 - (NSUInteger)indexOfItem:(id <CPListTemplateItem>)item;
 
 /**
- Convenience access to the item in this section at the specified index.
+ Returns the item at the specified index in the section.
+
+ - Parameters:
+   - index: The item's zero-based index in the section. If you specify an index outside of the bounds of the
+    ``CPListSection/items`` array, this method raises an exception.
+ - Returns: The item at the specified index.
  */
 - (id <CPListTemplateItem>)itemAtIndex:(NSUInteger)index;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2026-11-23 18:18:37
@@ -15,31 +15,73 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/*
- Actions that Siri will perform when users select the assistant cell.
- 
- These actions require that your app supports the required SiriKit intents, and your app is of a supporting category.
- For CarPlay audio apps, this is limited to INPlayMediaIntent. For CarPlay communication apps, this is INStartCallIntent.
+/**
+ The supported actions of the assistant cell.
+
+ The assistant cell supports a specific set of actions, and you use these constants to specify
+ an action when configuring the cell. These actions require you to support SiriKit intents and
+ support only audio, video, or communication apps.
  */
 typedef NS_ENUM(NSInteger, CPAssistantCellActionType) {
+    /**
+     An option to to play audio or video content.
+
+     To respond to this action, make sure your app implements an Intents extension capable of handling the
+     <doc://com.apple.documentation/documentation/intents/inplaymediaintent> type. When someone chooses
+     this action, Siri prompts the person to specify the media item to play and passes that information to your app extension.
+     Use the information to locate the specified media item, start playback, and display the ``CPNowPlayingTemplate``.
+
+     > Note: This action is available only to audio or video apps.
+
+     For more information about how to implement an Intents extension, see
+     <doc://com.apple.documentation/documentation/sirikit/creating-an-intents-app-extension>.
+     */
     CPAssistantCellActionTypePlayMedia = 0,
+    
+    /**
+     An option to call a person, group, or business.
+
+     To respond to this action, make sure your app implements an Intents extension capable of handling the
+     <doc://com.apple.documentation/documentation/intents/instartcallintent> type. When someone chooses
+     this action, Siri prompts the person to specify the person, group, or business to call. Use the information to locate the
+     appropriate contact details and start a voice call.
+
+     > Note: This action is available only to communication apps.
+
+     For more information about how to implement an Intents extension, see
+     <doc://com.apple.documentation/documentation/sirikit/creating-an-intents-app-extension>.
+     */
     CPAssistantCellActionTypeStartCall,
 } API_AVAILABLE(ios(15.0));
 
-/*
- Visibility of the Assistant Cell
+/**
+ The visibility options for the assistant cell.
+
+ Specify when you want the assistant cell to be visible from your list interface. You can show or hide
+ the cell at all times, or enable it only at relevant moments.
  */
 typedef NS_ENUM(NSInteger, CPAssistantCellVisibility) {
+    /// An option to hide the assistant cell.
     CPAssistantCellVisibilityOff = 0,               // The list template will render without an assistant cell.
+    
+    /// An option to show the assistant cell only when Limited UI mode is active.
     CPAssistantCellVisibilityWhileLimitedUIActive,  // The list template will render with an assistant cell, only while Limited UI is active.
+    
+    /// An option to always show the assistant cell.
     CPAssistantCellVisibilityAlways,                // the list template will render with an assistant cell at all times.
 } API_AVAILABLE(ios(15.0));
 
-/*
- Position of the Assistant Cell
+/**
+ The supported placement options for the assistant cell.
+
+ The assistant cell supports a specific set of placement options, and you use these constants to indicate
+ whether to place the cell before or after your app’s content.
  */
 typedef NS_ENUM(NSInteger, CPAssistantCellPosition) {
+    /// An option to place the assistant cell below all visible cells in your list template.
     CPAssistantCellPositionTop = 0, // The list template will display the assistant cell at the top of all visible cells.
+    
+    /// An option to place the assistant cell above all visible cells in your list template.
     CPAssistantCellPositionBottom,  // The list template will display the assistant cell at the bottom of all visible cells.
 } API_AVAILABLE(ios(15.0));
 
@@ -48,38 +90,98 @@
 
 API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 /**
- @c CPAssistantCellConfiguration encapsulates the configuration options for your assistant cell.
-  
- @note The Assistant Cell is only supported by CarPlay Audio and Communication apps.
-*/
+ A type that configures a special row in for performing app-related actions using Siri.
+
+ The `CPAssistantCellConfiguration` type tells CarPlay how to display the _assistant cell_ in a list interface. The assistant cell
+ is a system-provided row that allows people to play audio or video content or start a call using Siri. If you’re building an audio, video,
+ or communication app, you can add this cell to your list to give people the ability a hands-free way to perform these actions.
+
+ > Important: The assistant cell is available only in audio, video, and communication apps. Trying to display it in other app types
+ generates a build-time error.
+
+ To add an assistant cell to your app’s interface, create a `CPAssistantCellConfiguration` type and configure it with the type of
+ action to perform and the placement of the cell in your list. When your ``CPListTemplate`` object contains a cell configuration,
+ the list displays an extra row with instructions on how to perform the action you specified. A person can then use Siri to complete
+ the action and deliver details back to your app.
+
+ CarPlay reports Siri-based interactions to your app’s Intents extension, which you implement using
+ <doc://com.apple.documentation/documentation/sirikit>. To play a media file from your audio or video app, CarPlay
+ expects this extension to implement the <doc://com.apple.documentation/documentation/intents/inplaymediaintent> type.
+ To start a call, CarPlay expects the extension to implement the <doc://com.apple.documentation/documentation/intents/instartcallintent> type.
+ If your app extension doesn’t implement the expected type, CarPlay raises an exception. For more information about how to
+ implement an Intents extension, see <doc://com.apple.documentation/documentation/sirikit/creating-an-intents-app-extension>.
+ */
 @interface CPAssistantCellConfiguration : NSObject <NSSecureCoding>
 
 /**
- Initialize an Assistant Cell Configuration with a position, visibility, and action representing the SiriKit intent that should be invoked when users select the assistant cell.
+ Creates a configuration object with the specified position, visibility, and action.
+
+ - Parameters:
+     - position: The placement option within your list interface. For a list of possible values, see ``CPListItem/AssistantCellPosition``.
+     - visibility: The visibility option for the assistant cell. You can display the cell at all times or only in specific situations. For a list of
+    possible values, see ``CPListItem/AssistantCellVisibility``.
+     - assistantAction: The type of action you want Siri to perform. CarPlay uses this value to determine which SiriKit intent to send to
+    your app’s Intents extension. For a list of possible values, see ``CPAssistantCellActionType``.
+ - Returns: A configuration object with the specified information.
+
+ Pass the object you receive from this method to your ``CPListTemplate`` type, either at initialization time or by assigning it
+ to the type’s ``CPListTemplate/assistantCellConfiguration`` property.
  */
 - (instancetype)initWithPosition:(CPAssistantCellPosition)position visibility:(CPAssistantCellVisibility)visibility assistantAction:(CPAssistantCellActionType)assistantAction;
 
 /**
- The position of the Assistant Cell.
- 
- @note The default value of this property is @c CPAssistantCellPositionTop.
+ The position of the assistant cell in the list template.
+
+ Specify the value of this property when creating the assistant cell configuration object.
  */
 @property (nonatomic, readonly) CPAssistantCellPosition position;
 
 /**
- The visibility of the Assistant Cell.
- 
- @note The default value of this property is @c CPAssistantCellVisibilityOff.
+ The visibility of the assistant cell in the list template.
+
+ Specify the value of this property when creating the assistant cell configuration object.
  */
 @property (nonatomic, readonly) CPAssistantCellVisibility visibility;
 
 /**
- The action that Siri will perform when users select the assistant cell.
+ The action that Siri performs when the user selects the assistant cell.
+
+ Specify the value of this property when creating the assistant cell configuration object. Actions require you to support
+ SiriKit intents and support a implement a specific type of CarPlay app. For more information, see ``CPAssistantCellActionType``.
  */
 @property (nonatomic, readonly) CPAssistantCellActionType assistantAction;
 
 @end
 
+/**
+ A template that displays a single-column list of items in one of several visual styles.
+
+ A `CPListTemplate` template presents a single column of items in a scrollable interface. Lists are a versatile way to
+ display content, and frequently play a role in interfaces with hierarchical content. For example, an audio app might display playlists or
+ albums using a list template on one page and allow someone to navigate to a second page with a list of individual songs. Similarly,
+ a communication app might display a list of conversations on one page and a list of messages for a selected conversation on another.
+
+ To create a list interface, assemble the rows of content you want to display, organize them into sections, and create a `CPListTemplate`
+ object with your data. Display a list template as the root template of your interface or in a tab of a tab bar template. You can also push
+ a list template onto your app’s navigation stack using the ``CPInterfaceController/pushTemplate(_:animated:completion:)`` method.
+
+ For a list template, choosing the right row type is the most important consideration because it determines the appearance of your content.
+ Rows support a variety of formats and visual styles, including grid-like appearances. You can create rows with a single row type or mix and match
+ types to create hybrid experiences. When creating the rows of your template, start with one of the following types:
+
+ - term ``CPListItem``: A type that displays a single item in the row. Present the row content using strings and an optional image.
+ - term ``CPListImageRowItem``:  A versatile type that supports visually rich layouts and multiple items per row. Row elements present a grid-like appearance.
+ - term ``CPMessageListItem``: A type that displays message-specific conversation or contact details in a row. This row type is available only to communication apps.
+ - term ``CPAssistantCellConfiguration``: A type that adds support for app-based interactions using Siri to your list interface. This row type is available only to audio and communication apps.
+
+ When configuring the sections and rows of your list template, keep in mind that list interfaces support a
+ finite number of rows and sections. The ``CPListTemplate/maximumSectionCount`` and ``CPListTemplate/maximumItemCount``
+ properties indicate the limits. If you include more items than the maximum values, CarPlay discards items past the specified limits.
+
+ In addition to rows, a list interface can display a prominent header with text, images, and interactive buttons above your row content.
+ Specify the header when creating the template, or add it dynamically using the ``CPListTemplate/listHeader`` property.
+ You can also add header content to each section object to make the start of the section more prominent.
+ */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListTemplate : CPTemplate <CPBarButtonProviding>
@@ -88,26 +190,56 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
- Initialize a list template with one or more sections of items and an optional title.
+ Creates a list template with a title and sections to display.
+
+ - Parameters:
+   - title: The text to display in the navigation bar while the template is visible.
+   - sections: An array of sections, each with zero or more items. This initializer copies the array, trimming sections and
+    items as needed to fit within the limits in the ``CPListTemplate/maximumSectionCount`` and ``CPListTemplate/maximumItemCount``
+    properties. The initializer trims sections from the end of the array, and keeps adding items section by section until it reaches the maximum.
+ - Returns: A newly initialized list template.
  */
 - (instancetype)initWithTitle:(nullable NSString *)title
                      sections:(NSArray <CPListSection *> *)sections;
 
 /**
- Initialize a list template with one or more sections of items, an optional title, and configuration for the assistant cell via a @c CPAssistantCellConfiguration object.
- 
- @note The Assistant Cell is only supported by CarPlay Audio and Communication Apps.
- 
- @discussion Unlike @c CPListItem, your application will not receive a callback when the user selects the cell.
- Instead, configure an Intents app extention to receive user requests from SiriKit, in order to turn the requests into an
- app-specific actions.
+ Creates a list template with a title, sections, and an assistant cell.
+
+ - Parameters:
+   - title: The text to display in the navigation bar while the template is visible.
+   - sections: An array of sections, each with zero or more items. This initializer copies the array, trimming sections and items
+    as needed to fit within the limits in the ``CPListTemplate/maximumSectionCount`` and ``CPListTemplate/maximumItemCount`` properties.
+    The initializer trims sections from the end of the array, and keeps adding items section by section until it reaches the maximum.
+   - assistantCellConfiguration: The configuration attributes for the assistant cell. Audio, video, and communication apps use
+   this cell to facilitate interactions with Siri. Specify `nil` for all other types of apps.
+ - Returns: A newly initialized list template.
+
+ The system provides the text and accessory image for the assistant cell; you can't change these. Use the ``CPListTemplate/assistantCellConfiguration``
+ property to update the cell's configuration after you initialize the template. CarPlay observes this property and automatically updates your
+ app's interface in response to any changes.
+
+ Your app doesn't receive a callback when the user selects the assistant cell. Instead, you configure an Intents extension to handle the
+ type of intent you specify in the cell's configuration; audio apps must support <doc://com.apple.documentation/documentation/intents/inplaymediaintent>
+ and communication apps must support <doc://com.apple.documentation/documentation/intents/instartcallintent>.
  */
 - (instancetype)initWithTitle:(nullable NSString *)title
                      sections:(NSArray <CPListSection *> *)sections
    assistantCellConfiguration:(nullable CPAssistantCellConfiguration *)assistantCellConfiguration API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(tvos);
 
 /**
- Initialize a list template with one or more grid buttons to displayed in a list header.
+ Creates a list template with a title, sections, an optional assistant cell, and one or more buttons to display in the header.
+
+ - Parameters:
+   - title: The text to display in the navigation bar while the template is visible.
+   - sections: An array of sections, each with zero or more items. This initializer copies the array, trimming sections and items
+    as needed to fit within the limits in the ``CPListTemplate/maximumSectionCount`` and ``CPListTemplate/maximumItemCount`` properties.
+    The initializer trims sections from the end of the array, and keeps adding items section by section until it reaches the maximum.
+   - assistantCellConfiguration: The configuration attributes for the assistant cell. Audio, video, and communication apps use
+    this cell to facilitate interactions with Siri. Specify `nil` for all other types of apps.
+   - headerGridButtons: An array of buttons to display in a header section at the top of the list. Use these buttons to specify common actions someone might perform.
+ - Returns: A newly initialized list template.
+
+ If you add a header to your list using the ``CPListTemplate/listHeader`` property, the header appears above the buttons in the `headerGridButtons` parameter.
  */
 - (instancetype)initWithTitle:(nullable NSString *)title
                      sections:(NSArray <CPListSection *> *)sections
@@ -115,7 +247,19 @@
    headerGridButtons:(nullable NSArray<CPGridButton *> *)headerGridButtons API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, watchos);
 
 /**
- Initialize a list template with a details list header.
+ Creates a list template with a title, sections, and a header and assistant cell with optional details.
+
+ - Parameters:
+   - title: The text to display in the navigation bar while the template is visible.
+   - listHeader: The header section to display above the list of items.
+   - sections: An array of sections, each with zero or more items. This initializer copies the array, trimming sections and items
+    as needed to fit within the limits in the ``CPListTemplate/maximumSectionCount`` and ``CPListTemplate/maximumItemCount`` properties.
+    The initializer trims sections from the end of the array, and keeps adding items section by section until it reaches the maximum.
+   - assistantCellConfiguration: The configuration attributes for the assistant cell. Audio, video, and communication apps use
+    this cell to facilitate interactions with Siri. Specify `nil` for all other types of apps.
+ - Returns: A newly initialized list template.
+
+ If you add grid buttons to your list using the ``CPListTemplate/headerGridButtons`` property, the grid buttons appear below the header section.
  */
 - (instancetype)initWithTitle:(nullable NSString *)title
                    listHeader:(nullable CPListTemplateDetailsHeader *)listHeader
@@ -123,13 +267,10 @@
    assistantCellConfiguration:(nullable CPAssistantCellConfiguration *)assistantCellConfiguration API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos);
 
 /**
- An optional details header displayed at the top of the list template.
- 
- The list header provides a way to display additional context or summary information
- above the list sections. When set, the header appears between the navigation bar
- and the first list section.
- 
- Assigning to this property will dynamically update the List Template to show or hide the header.
+ An optional header to display between the navigation bar and first section of content.
+
+ The list header displays additional context or summary information above the sections of the list. Use this property to retrieve the
+ previously configured header. If you modify this property when the list is visible, CarPlay refreshes the appearance of the header to reflect the new content.
  */
 @property (nonatomic, strong, nullable) CPListTemplateDetailsHeader *listHeader API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos);
 
@@ -139,104 +280,129 @@
 @property (nullable, nonatomic, weak) id<CPListTemplateDelegate> delegate API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem handler]", ios(12.0, 14.0));
 
 /**
- The maximum number of items, across all sections, that may appear in a @c CPListTemplate.
- 
- @note Your list template will display the first @c maximumItemCount items, across all sections.
- Any items or sections beyond that limit will be trimmed.
+ The maximum number of items, across all sections, that the template can display.
+
+ When building your content, use this value to determine the maximum number of items to create. A vehicle can provide a specific value
+ for this property to accommodate any user interface limits. You can determine if vehicle-specific limits are in place using the
+ ``CPSessionConfiguration/limitedUserInterfaces`` property of ``CPSessionConfiguration``. Even without
+ vehicle-specific limits, different app types support different limits on the amount of information to display.
  */
 @property (nonatomic, class, readonly) NSUInteger maximumItemCount API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- The maximum number of sections that may appear in a @c CPListTemplate.
- 
- @note Your list template will display the first @c maximumSectionCount sections.
- Any sections beyond that limit will be trimmed.
+ The maximum number of sections the template can display.
+
+ When building your content, use this value to determine the maximum number of sections to create. A vehicle can provide a specific value
+ for this property to accommodate any user interface limits. Determine if vehicle-specific limits are in place using the
+ ``CPSessionConfiguration/limitedUserInterfaces`` property of ``CPSessionConfiguration``.
  */
 @property (nonatomic, class, readonly) NSUInteger maximumSectionCount API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- The sections displayed in this list.
+ The sections that the list displays.
+
+ Specify the sections for your list when creating your list template. To add, remove, reorder, or update the current sections,
+ call the ``CPListTemplate/updateSections(_:)`` method.
  */
 @property (nonatomic, readonly, copy) NSArray <CPListSection *> *sections;
 
 /**
- Title shown in the navigation bar while this template is visible.
+ The title to display in the navigation bar when the list is visible.
  */
 @property (nullable, nonatomic, readonly, copy) NSString *title;
 
 /**
- Update the list of sections displayed in this list template, reloading
- the table view displaying this list.
+ Adds, removes, reorders, or updates the current sections in the list.
+
+ - Parameters:
+   - sections: The array of sections to display in your list. This initializer copies the array, trimming sections and items
+    as needed to fit within the limits in the ``CPListTemplate/maximumSectionCount`` and ``CPListTemplate/maximumItemCount``properties.
+    The initializer trims sections from the end of the array, and keeps adding items section by section until it reaches the maximum.
+
+ If the list is visible when you call this method, CarPlay refreshes the list’s appearance to reflect the new items.
  */
 - (void)updateSections:(NSArray <CPListSection *> *)sections;
 
 /**
- The number of sections currently displayed in this list template.
+ The current number of sections in the list.
+
+ This property reflects the total number of sections in the list. The value never exceeds the maximum number of supported sections,
+ as set in the ``CPListTemplate/maximumSectionCount`` property. If you initialize or update the list with more sections
+ than the allowed maximum, CarPlay discards any sections past the maximum number.
  */
 @property (nonatomic, readonly) NSUInteger sectionCount API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- The number of items currently displayed in this list template, across all sections.
+ The total number of items, across all sections, in the list.
+
+ The value in this property never exceeds the maximum number of items, as set in the ``CPListTemplate/maximumItemCount`` property.
+ If you initialize or update the list with more items than the allowed maximum, CarPlay adds items until it reaches the maximum and discards the rest.
  */
 @property (nonatomic, readonly) NSUInteger itemCount API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 #pragma mark - Item Access
 
 /**
- Return an @c NSIndexPath for the specified item, if it exists in any section
- in this list template, or nil if not found.
+ Returns the index path for the specified item.
+
+ - Parameters:
+   - item: A row in the list.
+ - Returns: The index path to the item, or `nil` if `item` doesn’t appear in the list. This method configures the
+ <doc://com.apple.documentation/documentation/foundation/nsindexpath/section> and
+ <doc://com.apple.documentation/documentation/foundation/nsindexpath/row> properties of the returned type with
+ the index and row information.
  */
 - (nullable NSIndexPath *)indexPathForItem:(id <CPListTemplateItem>)item API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 #pragma mark - Empty View
 
 /**
- An optional array of strings, ordered from most to least preferred.
- The variant strings should be provided as localized, displayable content.
- The system will select the first variant that fits the available space.
- 
- If the list template does not contain any items (itemCount == 0), then
- the template will display an empty view with a title and subtitle to indicate
- that the template has no list items.
- 
- If the list template is updated to contain items, the empty view will be automatically
- removed.
+ An array of localized title strings to display when the list contains no items.
+
+ When the list contains no items in any of its sections, the template displays an empty view with a title and a subtitle string.
+ This property contains the potential strings to display in the title position of the view. CarPlay displays the first string from the
+ array that fits the available space, so arrange your strings in the array from most to least-preferred.
+
+ When you update the list and add one or more items, CarPlay removes the empty view.
  */
 @property (nonatomic, copy) NSArray<NSString *> *emptyViewTitleVariants API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- An optional array of strings, ordered from most to least preferred.
- The variant strings should be provided as localized, displayable content.
- The system will select the first variant that fits the available space.
- 
- If the list template does not contain any items (itemCount == 0), then
- the template will display an empty view with a title and subtitle to indicate
- that the template has no list items.
+ An array of localized subtitle strings to display when the list contains no items.
 
- If the list template is updated to contain items, the empty view will be automatically
- removed.
+ When the list contains no items in any of its sections, the template displays an empty view with a title and a subtitle string.
+ This property contains the potential strings to display in the subtitle position of the view. CarPlay displays the first string from the
+ array that fits the available space, so arrange your strings in the array from most- to least-preferred.
+
+ When you update the list and add one or more items, CarPlay removes the empty view.
  */
 @property (nonatomic, copy) NSArray<NSString *> *emptyViewSubtitleVariants API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- If YES, a spinning activity indicator will be displayed while the list template contains no items.
- The activity indicator will be displayed in addition to any @c emptyViewTitleVariants or
- @c emptyViewSubtitleVariants.
+ A Boolean value that indicates whether to display a spinning activity indicator when the list contains no items.
+
+ If the value of this property is `true` and the list contains no items, the list interface displays a spinning activity indicator
+ in addition to content from the ``CPListTemplate/emptyViewTitleVariants`` and ``CPListTemplate/emptyViewSubtitleVariants``
+ properties. You might enable this property if you display your list interface first and load its contents asynchronously.
  */
 @property (nonatomic, assign) BOOL showsSpinnerWhileEmpty API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos);
 
 #pragma mark - Assistant Cell
 
 /**
- The configuration of the Assistant Cell.
+ The object that provides the configuration attributes for the assistant cell.
 
- Assigning to this property will dynamically update the List Template to reflect the visibility, position, and intent identifier of the Assistant Cell.
+ In an audio, video, or communication app, this property tells CarPlay whether to configure an additional row with a Siri action.
+ The object in this property tells CarPlay the type of action to perform and where to display the row in your list interface.
+ If you’re not creating an audio, video, or communication app, leave the value of this property set to `nil`.
 
- @note The Assistant Cell is only supported by CarPlay Audio and Communication Apps.
- 
- @discussion Unlike @c CPListItem, your application will not receive a callback when the user selects the cell.
- Instead, configure an Intents app extention to receive user requests from SiriKit, in order to turn the requests into an
- app-specific actions.
+ An audio or video app uses this cell to play media files, and a communication app uses this cell to initiate a call using Siri.
+ CarPlay handles all interactions with the cell and reports results to your Intents extension using one of the following SiriKit intents:
+
+ * The <doc://com.apple.documentation/documentation/intents/inplaymediaintent> type tells your audio or video app to play the specified media file.
+ * The <doc://com.apple.documentation/documentation/intents/instartcallintent> type tells your communication app to start a call.
+
+ If you modify this property when the list is visible, CarPlay automatically refreshes your app's interface to reflect the new value.
  */
 @property (nonatomic, nullable, strong) CPAssistantCellConfiguration *assistantCellConfiguration API_AVAILABLE(ios(15.0)) API_UNAVAILABLE(tvos);
 
@@ -244,23 +410,25 @@
 #pragma mark - Header Grid Buttons
 
 /**
- The maximum number of grid buttons that may appear in a @c CPListTemplate.
- 
- @note Your list template will display the first @c maximumHeaderGridButtonCount buttons.
- Any sections beyond that limit will be trimmed.
+ The maximum number of grid buttons you can display in the header.
+
+ If you initialize your list template with more buttons than the maximum, the list template ignores any buttons in your array past the specified maximum.
  */
 @property (nonatomic, class, readonly) NSUInteger maximumHeaderGridButtonCount API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, watchos);
 
 /**
- The expected image size for your @c CPGridButton.
+ The expected image size for any grid buttons you add to the header.
 
- To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ This property specifies the size of the image in points. The trait collection in your ``CPInterfaceController`` provides
+ the scale factor to apply to this size to get the image's dimensions in pixels. 
  */
 @property (nonatomic, class, readonly) CGSize maximumGridButtonImageSize API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, watchos);
 
 /**
- Assigning to this property will dynamically update the List Template and show the new header.
+ Buttons to display in the header area above the list content.
+
+ The list displays these buttons below the header in ``CPListTemplate/listHeader`` and above the items in the list.
+ If you modify this property when the list is visible, CarPlay automatically refreshes the appearance of the header to reflect the new content.
  */
 @property (nonatomic, nullable, copy) NSArray<CPGridButton *> *headerGridButtons API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, watchos);
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplateDetailsHeader.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplateDetailsHeader.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplateDetailsHeader.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplateDetailsHeader.h	2026-11-23 18:18:37
@@ -13,44 +13,34 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- * A header for list templates that displays rich media content with action buttons.
- * 
- * CPListTemplateDetailsHeader provides a prominent header section for list templates
- * that includes a thumbnail image, title, subtitle, and configurable action buttons.
- * This component is ideal for displaying media items, content details, or featured
- * items at the top of a list template in CarPlay applications.
- *
- * The header supports:
- * - A thumbnail image with overlay and progress indicators
- * - Primary title and subtitle text
- * - Up to a maximum number of action buttons for user interaction
- * - Automatic layout and styling appropriate for CarPlay interfaces
- *
- * @discussion This class is designed specifically for CarPlay templates and follows
- *             CarPlay design guidelines for typography, spacing, and interaction patterns.
- *             The header automatically adapts to different screen sizes and orientations
- *             while maintaining optimal readability and touch target sizes.
+ A header section that displays rich media content and action buttons above a list of items.
+
+ A `CPListTemplateDetailsHeader` object stores header content to display at the top of a list interface. You create this type
+ and specify the title and subtitle text, thumbnail image, and optional action buttons you want to display in the header section of your list.
+ CarPlay takes the content you provide and displays it for you, adapting the content automatically to different screen sizes and interface styles.
+
+ To add a header to your list interface, create a `CPListTemplateDetailsHeader` and assign it to your ``CPListTemplate`` object.
+ After creating the list template object, assign your header to the template’s ``CPListTemplate/listHeader`` property. If you
+ assign a header to your list template after the template is visible on the vehicle’s display, CarPlay updates the list interface to display the header.
  */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPListTemplateDetailsHeader: NSObject <NSSecureCoding, CPPlayableItem>
 
 /**
- * Creates a new details header with the specified content and action buttons.
- *
- * @param thumbnail The thumbnail image to display in the header. This image may include
- *                  overlays, progress indicators, or other visual enhancements.
- * @param title The primary title text to display. Pass nil to hide the title.
- * @param subtitle The secondary subtitle text to display below the title. Pass nil to hide the subtitle.
- * @param actionButton An array of CPButton objects representing user actions. The number of buttons
- *                     is limited by maximumActionButtonCount. Additional buttons beyond the limit
- *                     will be ignored.
- *
- * @return A newly initialized CPListTemplateDetailsHeader instance.
- *
- * @discussion The thumbnail parameter is required and should not be nil. The title and subtitle
- *             are optional but at least one should be provided for meaningful content display.
- *             Action buttons will be displayed in the order provided in the array.
+ Creates a details header with a thumbnail image, optional text, and action buttons.
+
+ - Parameters:
+     - thumbnail: The thumbnail image to display in the header. This type displays the image you specify and any optional overlay content.
+     - title: The primary text to display in the header. Specify `nil` if you don’t want to display the title text.
+     - subtitle: The secondary text to display below the title. Specify `nil` if you don’t want to display the secondary text.
+     - actionButtons: An array of actions someone can perform. CarPlay displays the buttons in the same order they appear in the array.
+        The ``CPListTemplateDetailsHeader/maximumActionButtonCount`` property specifies the maximum number of buttons
+        that CarPlay includes in the header. If your array contains more buttons than the maximum, CarPlay ignores any extra buttons.
+ - Returns: An initialized details header you can assign to your ``CPListTemplate`` object.
+
+ Although the `title` and `subtitle` parameters are optional, specify one or both whenever possible to convey meaningful information.
+ For example, if the list shows the songs of an album, you might display the album title in the header.
  */
 - (instancetype)initWithThumbnail:(CPThumbnailImage *)thumbnail
                             title:(nullable NSString *)title
@@ -58,22 +48,22 @@
                     actionButtons:(NSArray <CPButton *> *)actionButton API_AVAILABLE(ios(26.4));
 
 /**
- * Creates a new details header with the specified content and action buttons.
- *
- * @param thumbnail The thumbnail image to display in the header. This image may include
- *                  overlays, progress indicators, or other visual enhancements.
- * @param title The primary title text to display. Pass nil to hide the title.
- * @param subtitle The secondary subtitle text to display below the title. Pass nil to hide the subtitle.
- * @param bodyVariants The multiline metadata text to display below the subtitle. Pass nil to hide the metadata.
- * @param actionButton An array of CPButton objects representing user actions. The number of buttons
- *                     is limited by maximumActionButtonCount. Additional buttons beyond the limit
- *                     will be ignored.
- *
- * @return A newly initialized CPListTemplateDetailsHeader instance.
- *
- * @discussion The thumbnail parameter is required and should not be nil. The title and subtitle
- *             are optional but at least one should be provided for meaningful content display.
- *             Action buttons will be displayed in the order provided in the array.
+ Creates a details header with a thumbnail image, optional text, and action buttons.
+
+- Parameters:
+    - thumbnail: The thumbnail image to display in the header. This type displays the image you specify plus optional overlay content.
+    - title: The primary text to display in the header. Specify `nil` if you don’t want to display the title text.
+    - subtitle: The secondary text to display below the title. Specify `nil` if you don’t want to display the subtitle text.
+    - bodyVariants: Additional text to display below the `subtitle`. Specify strings in the preferred display order, and provide strings of
+        different lengths. CarPlay chooses the first string from the array that fits the available space. Specify `nil` if you don’t want to
+        display any text below the subtitle.
+    - actionButtons: An array of actions someone can perform. CarPlay displays the buttons in the same order they appear in the array.
+        The ``CPListTemplateDetailsHeader/maximumActionButtonCount`` property specifies the maximum number of buttons that
+        CarPlay includes in the header. If your array contains more buttons than the maximum, CarPlay ignores any extra buttons.
+- Returns: An initialized header object you can assign to your ``CPListTemplate`` object.
+
+ Although the `title` and `subtitle` parameters are optional, provide one or both whenever possible to convey meaningful information.
+ For example, if the list shows the songs of an album, you might display the album title in the header.
  */
 - (instancetype)initWithThumbnail:(CPThumbnailImage *)thumbnail
                             title:(nullable NSString *)title
@@ -82,80 +72,72 @@
                     actionButtons:(NSArray<CPButton *> *)actionButtons API_AVAILABLE(ios(26.4));
 
 /**
- * The thumbnail image displayed in the header.
- *
- * This property represents the primary visual content of the header. The thumbnail
- * may include image overlays, playback progress indicators, or sports overlays
- * depending on the content type.
+ The thumbnail image to display in the header.
+
+ The image in this property represents the primary visual content of the header. You can augment the thumbnail image to include
+ overlays or playback progress indicators. For example, you can place sports scores on top the image using a sports overlay.
  */
 @property (nonatomic, strong) CPThumbnailImage *thumbnail API_AVAILABLE(ios(26.4));
 
 /**
- * The primary title text displayed in the header.
- *
- * The title appears prominently below or alongside the thumbnail image.
- * Use this property for the main content identifier such as song titles,
- * show names, or primary content descriptions.
+ The primary text to display in the header.
+
+ Use this property to specify song titles, show names, or primary content descriptions. The text from this property appears prominently
+ below or alongside the thumbnail image in the header area.
  */
 @property (nonatomic, copy, nullable) NSString *title API_AVAILABLE(ios(26.4));
 
 /**
- * The secondary subtitle text displayed below the title.
- *
- * The subtitle provides additional context or metadata about the content,
- * such as artist names, episode descriptions, or secondary information.
- * This text is displayed with reduced visual prominence compared to the title.
+ The text to display in the header below the title.
+
+ Use this property to specify additional metadata or contextual information about the content. For example, you might specify the name
+ of an artist or a description of an episode. The text from this property appears below the title, and it displays with reduced visual prominence.
  */
 @property (nonatomic, copy, nullable) NSString *subtitle API_AVAILABLE(ios(26.4));
 
 /**
- * An optional array of strings, ordered from most to least preferred.
- *
- * The variant strings should be provided as localized, displayable content.
- * The system will select the first variant that fits the available space.
+ An optional array of localized strings to display beneath the subtitle.
+
+ Specify strings in the array from most to least preferred. The system chooses the first string that fits the available space and displays it below the subtitle.
  */
 @property (nonatomic, copy) NSArray<NSAttributedString *> *bodyVariants API_AVAILABLE(ios(26.4));
 
 /**
- * An array of action buttons displayed in the header.
- *
- * These buttons provide user interaction capabilities such as play/pause,
- * favorite/unfavorite, share, or other content-specific actions. The buttons
- * are displayed horizontally and are limited by maximumActionButtonCount.
- *
- * @discussion Buttons should have clear, concise titles or recognizable icons.
- *             The order of buttons in the array determines their display order
- *             from leading to trailing in the interface.
+ An array of action buttons to display in the header.
+
+ Use the buttons to give people a way to perform relevant interactions on your content. Limit the number of buttons to the maximum value, which is
+ available in the ``CPListTemplateDetailsHeader/maximumActionButtonCount`` property. The system displays the buttons horizontally in
+ the header in the same order they appear in this array.
+ 
+ If you assign a ``CPPlaybackConfiguration`` object to the header's inherited ``CPPlayableItem/playbackConfiguration`` property, that
+ object replaces the appearance of the first button in the array. The new appearance contains play/pause controls and other media-related information
+ to support media playback. When someone interacts with the play/pause controls, CarPlay calls your button's handler, which you use to start or stop playback.
  */
 @property (nonatomic, copy) NSArray <CPButton *> *actionButtons API_AVAILABLE(ios(26.4));
 
 /**
- * A Boolean value that determines whether to use a custom background style.
- *
- * When set to YES, the header will use a custom background style derived from
- * the thumbnail image. This creates an adaptive background that automatically
- * generates light and dark mode variants.
- *
- * When set to NO (default), the header uses the standard CarPlay background.
- *
- * @discussion The custom background style uses perceptually-aware color transformation
- *             to create visually harmonious backgrounds that adapt to the user's
- *             interface style preference.
+ A Boolean value that indicates whether to apply a custom background style to the header.
+
+When the value of this property is `true`, the system uses perceptually aware color transformations to create a background from the
+ header’s thumbnail image. The background adapts to the current interface style preferences and adjusts automatically to light and
+ dark interfaces. When the value of this property is `false`, CarPlay displays the standard background. The default value of this property is `false`.
  */
 @property (nonatomic, assign, getter=wantsAdaptiveBackgroundStyle) BOOL adaptiveBackgroundStyle API_AVAILABLE(ios(26.4));
 
 /**
- * The maximum number of action buttons that can be displayed in the header.
- *
- * This class property defines the upper limit for action buttons to ensure
- * proper layout and usability within the CarPlay interface constraints.
- * Any buttons beyond this limit in the actionButtons array will be ignored.
- *
- * @return The maximum number of action buttons supported by this header type.
+ The maximum number of action buttons the header can display.
+
+ When configuring a header, use this class property to determine how many ``CPButton`` types you can include in the header.
+ CarPlay limits the total number of buttons to ensure usability and a readable layout. If you configure the header with more than the maximum
+ number of buttons, CarPlay ignores any extra buttons.
  */
 @property (nonatomic, readonly, class) NSInteger maximumActionButtonCount API_AVAILABLE(ios(26.4));
 
+/**
+ The maximum size of the images you use to create action buttons.
 
+ An action button displays an image to represent the intended action. This property contains the maximum supported image dimensions in points.
+ */
 @property (nonatomic, readonly, class) CGSize maximumActionButtonSize API_AVAILABLE(ios(26.4));
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h	2026-11-23 18:18:37
@@ -9,23 +9,33 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ A button that activates Siri and initiates the process for composing a message.
+
+ Include a `CPMessageComposeBarButton` in your template’s navigation bar to support the creation of new messages
+ in your communication app. When someone taps the button, CarPlay launches Siri to compose the message. The message composition
+ workflow relies on your app’s SiriKit support for messages to build and send the message.
+
+ > Note: This button works only in communication apps.
+ */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPMessageComposeBarButton : CPBarButton
 
 /**
-Convenience initializer that creates a message compose button with a system-provided image.
+ Creates a button for composing messages that uses the system-provided image.
 
-@note This button type does not use a handler. Instead, tapping this button will activate Siri
- and launch into a compose message flow.
-*/
+ - Returns: An initialized message compose bar button.
+ */
 - (instancetype)init;
 + (instancetype)new NS_SWIFT_UNAVAILABLE("-init");
 
 /**
- Convenience initializer that creates a message compose button with a custom image.
- 
- @note This button type does not use a handler. Instead, tapping this button will activate Siri
- and launch into a compose message flow.
+ Creates a button for composing messages that uses a custom image you provide.
+
+ - Parameters:
+     - image: The image to display in the button. Provide an image that scales to different sizes.
+        For best results, initialize your image object with an SF Symbol.
+ - Returns: An initialized bar button for composing messages
  */
 - (instancetype)initWithImage:(UIImage *)image;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2026-11-23 18:18:37
@@ -10,74 +10,107 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Maximum size of an image or accessory image in a @c CPMessageListItem.
+ The maximum size for images in the leading and trailing regions of a message list item.
+
+ This constant contains the maximum size for custom images you use with the ``CPMessageListItemLeadingConfiguration``
+ and ``CPMessageListItemTrailingConfiguration`` types. The size values are in points. To get the pixel values, multiply
+ this constant by the scale factor in the current traits collection for the vehicle, which you can get from the current
+ ``CPInterfaceController`` object.
  */
 extern CGSize const CPMaximumMessageItemImageSize;
 
 /**
- Maximum size of an image for the detailed text leading image.
+ The maximum size for images in the detail text image of a message list item.
+
+ This constant contains the maximum size for images you assign to the ``CPMessageListItem/leadingDetailTextImage``
+ property of a message list item. The size values are in points. To get the pixel values, multiply this constant by the scale factor
+ in the current traits collection for the vehicle, which you can get from the current ``CPInterfaceController`` object.
  */
 extern CGSize const CPMaximumMessageItemLeadingDetailTextImageSize;
 
 /**
- Types of glyphs that may appear in the leading region of a message cell.
+ Constants that indicate the type of symbol to display at the leading edge of a message list row.
+
+ Use these constants to specify symbols that are common to conversations and contacts.
  */
 typedef NS_ENUM(NSInteger, CPMessageLeadingItem) {
-    /**
-     The list item will render without a leading glyph.
-     */
+    /// An option to display no symbol.
     CPMessageLeadingItemNone = 0,
-    /**
-     The list item will render with a pin glyph on the leading side.
-     */
+
+    /// An option to display a pin image in the row.
     CPMessageLeadingItemPin,
+    
     /**
-     The list item will render with a star glyph on the leading side.
+     An option to display a star image in the row.
+
+     Use this option to mark a conversation or contact as a favorite item.
      */
     CPMessageLeadingItemStar
 };
 
 /**
- Types of glyphs that may appear in the trailing region of a message cell.
+ Constants that indicate the type of symbol to display at the trailing edge of a message list row.
+
+ Use these constants to specify relevant symbols for the conversation or contact.
  */
 typedef NS_ENUM(NSInteger, CPMessageTrailingItem) {
-    /**
-     The list item will render without a trailing glyph.
-     */
+    /// An option to display no symbol.
     CPMessageTrailingItemNone,
-    /**
-     The list item will render with a mute glyph on the trailing side.
-     */
+    
+    /// An option to display a mute symbol.
     CPMessageTrailingItemMute
 };
 
 /**
- @c CPMessageListItemLeadingConfiguration encapsulates the configuration options for
- the leading side of your message list cell.
+ A type that defines the content at the leading edge of a message list item’s row.
+
+ A `CPMessageListItemLeadingConfiguration` object contains the content to display at the leading edge of the row for a
+ ``CPMessageListItem``. Use this type to specify standard visual elements such as a symbol that indicates something is unread, or a star symbol
+ for a favorite item. You can also specify a custom image to display before the rest of the message information. CarPlay places
+ this content before the portion of the row that shows the conversation name, contact name, and other primary text.
+
+ Create an instance of this type and configure it with the information you want to display for the current message list item. Initialize
+ your ``CPMessageListItem`` object with the instance you create. You can also change the leading information later by assigning
+ a new instance of this class to the ``CPMessageListItem/leadingConfiguration`` property of the item.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPMessageListItemLeadingConfiguration : NSObject
 
+/**
+ A Boolean value that indicates the unread status of the conversation.
+
+ Specify this value at initialization time. When the value of this property is `true`, CarPlay displays an unread indicator in the
+ row’s leading region. When the value is `false`, CarPlay doesn’t display this indicator.
+ */
 @property (nonatomic, readonly, getter=isUnread) BOOL unread;
+
+/**
+ The standard system symbol to display in the row’s leading region.
+
+ Specify this information at initialization time.
+ */
 @property (nonatomic, readonly) CPMessageLeadingItem leadingItem;
+
+/**
+ The custom image to display in the row’s leading region.
+
+ Specify this image at initialization time.
+ */
 @property (nonatomic, readonly, nullable) UIImage *leadingImage;
 
 /**
- @param leadingItem An optional glyph displayed on the leading side of the cell.
- @param leadingImage An optional image displayed on the leading side of the cell.
- @param unread Whether this conversation is unread. If unread, the list item
- will render with an unread indicator and tapping this item will read the conversation. If read,
- no unread indicator will be displayed and tapping this item will compose a new message.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ Creates the configuration object with the items to display at the leading edge of the row.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- @discussion To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ - Parameters:
+     - leadingItem: A standard system symbol to display. Specify ``CPMessageLeadingItem/none`` if you don’t want to display a standard symbol.
+     - leadingImage: A custom image you provide. If the image originates from an asset catalog, CarPlay manages
+        light and dark variants of your image and switches them when needed. If you specify an image larger or smaller than the value in
+        ``CPMaximumMessageItemImageSize``, the initializer scales the image to that size. If the image contains an animated sequence,
+        CarPlay shows only the first image in the sequence.
+     - unread: A Boolean that indicates the unread status of the message. When you specify `true`, CarPlay marks the message as unread
+        and tells Siri to read the message when someone interacts with the row. When you specify `false`, CarPlay doesn’t display an unread
+        indicator and tells Siri to initiate a workflow for composing a message in response to interactions.
+ - Returns: An initialized configuration object.
  */
 - (instancetype)initWithLeadingItem:(CPMessageLeadingItem)leadingItem
                        leadingImage:(nullable UIImage *)leadingImage
@@ -86,28 +119,45 @@
 @end
 
 /**
- @c CPMessageListItemTrailingConfiguration encapsulates the configuration options for
- the trailing side of your message list cell.
+ A type that defines the content at the trailing edge of a message list item’s row.
+
+ A `CPMessageListItemLeadingConfiguration` object contains the content to display at the trailing edge of the row for a
+ ``CPMessageListItem``. Use this type to specify standard visual elements such as a mute button. You can also specify a custom
+ image to display after the rest of the message information. CarPlay places this content after the portion of the row that shows
+ the conversation name, contact name, and other primary text.
+
+ Create an instance of this type and configure it with the information you want to display for the current message list item. Initialize
+ your ``CPMessageListItem`` object with the instance you create. You can also change the trailing information later by assigning
+ a new instance of this class to the ``CPMessageListItem/trailingConfiguration`` property of the item.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPMessageListItemTrailingConfiguration : NSObject
 
+/**
+ The standard system symbol to display in the row’s trailing region.
+
+ Specify this information at initialization time.
+ */
 @property (nonatomic, readonly) CPMessageTrailingItem trailingItem;
+
+/**
+ The custom image to display in the row’s trailing region.
+
+ Specify this image at initialization time.
+ */
+
 @property (nonatomic, readonly, nullable) UIImage *trailingImage;
 
 /**
- @param trailingItem An optional glyph displayed on the trailing side of the cell.
- @param trailingImage An optional image displayed on the trailing side of the cell.
- 
- When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
- light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
- or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
- both styles.
+ Creates the configuration object with the items to display at the leading edge of the row.
 
- UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
- 
- @discussion To properly size your list images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
+ - Parameters:
+     - trailingItem: A standard system symbol to display. Specify ``CPMessageTrailingItem/none`` if you don’t want to display a standard symbol.
+     - trailingImage: A custom image you provide. If the image originates from an asset catalog, CarPlay manages
+        light and dark variants of your image and switches them when needed. If you specify an image larger or smaller than the value in
+        ``CPMaximumMessageItemImageSize``, the initializer scales the image to that size. If the image contains an animated sequence,
+        CarPlay shows only the first image in the sequence.
+ - Returns: An initialized configuration object.
  */
 - (instancetype)initWithTrailingItem:(CPMessageTrailingItem)trailingItem
                        trailingImage:(nullable UIImage *)trailingImage;
@@ -115,41 +165,49 @@
 @end
 
 /**
- @c CPMessageListItem is a special variant of a list item for use in a @c CPListTemplate.
- Unlike @c CPListItem, your application will not receive a callback when the user
- selects a @c CPMessageListItem in your list template. Instead, Siri will be invoked
- using the parameters you specify in your message item and the user will continue a
- message compose, read, or reply flow through Siri.
- 
- There are two modes of operation for @c CPMessageListItem:
- 
-   To represent an existing conversation with one or more recipients, use the @c CPMessageListItem
-   initializer that accepts a conversation identifier. This identifier is not directly displayed
-   to the user; rather, it should be a value meaningful to your app to identify the conversation.
- 
-   To represent a contact or person entity, use the @c CPMessageListItem initializer that
-   accepts a full name and phone/email. When the user selects this item, Siri will perform
-   a message compose flow.
+ A list template row that manages a text message thread or contact.
+
+ When your communication app displays a list of someone’s contacts or conversations, create the rows of your list using
+ `CPMessageListItem` objects instead of a custom type. Message list items offer a standard way for communication apps to
+ share conversation and contact information, while still giving you ways to customize the content for your app. Each row shows
+ the name of the thread or contact and offers ways to display additional text and images. Rows also offer ways to show common
+ information. For example, message list items offer standard ways to mark a conversation as unread or mark a contact as a favorite.
+
+ Unlike most rows in a list, `CPMessageListItem` objects don’t require you to provide a handler to respond to interactions with
+ the row. Interactions occur via Siri, which uses your app’s existing SiriKit support to compose, read, and reply to messages or
+ phone calls. If you create the item with a phone number or email address, Siri initiates your app’s workflow for composing a message.
+ If an item has an unread indicator, Siri reads the message. In all other cases, Siri initiates the message reply workflow. To support the
+ required workflows, make sure to handle the <doc://com.apple.documentation/documentation/intents/insendmessageintent>,
+ <doc://com.apple.documentation/documentation/intents/insearchformessagesintent>, and
+ <doc://com.apple.documentation/documentation/intents/insetmessageattributeintent> types in your app’s SiriKit code.
+
+ Each `CPMessageListItem` object you create has three regions: a leading region, a content region, and a trailing region. The leading
+ region displays unread or favorite indicators and an optional image. The trailing region displays optional images and text that are
+ relevant for your content. The content region contains the name of the contact or message thread and additional information you
+ want the person to know. For example, a contact row might have additional text to explain whether it’s the person’s work or personal
+ phone number. Configure this information when you first create the row and update it as needed using the properties of this class.
+
+ > Note: You can use this class in your app only if it has the CarPlay communication entitlement.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPMessageListItem : NSObject <CPListTemplateItem>
 
 /**
- Initialize a @c CPMessageListItem for use in a @c CPListTemplate.
+ Creates a message list item with the identifier for one of your app’s conversations.
 
- @param conversationIdentifier A value meaningful to your app to identify this conversation.
- This identifier is not directly displayed to the user; rather, when the user selects this list item,
- SiriKit will pass this identifier back to your app for your own use.
- @param text This is the main text label displayed to the user as well as spoken by
- Siri when the user selects this list item.
- @param leadingConfiguration A set of configuration options for the leading side of the list item.
- @param trailingConfiguration A set of configuration options for the trailing side of the list item.
- @param detailText Any additional text displayed underneath the @c conversationName.
- @param trailingText Any additional text displayed along the trailing side of the cell.
+ - Parameters:
+     - conversationIdentifier: An app-specific conversation identifier. Specify a unique string your app can use to differentiate
+        the conversation from others. CarPlay doesn’t display the provided string in the row. When someone selects the row, SiriKit provides
+        this identifier to your app so you can identify the referenced conversation.
+     - text: The main text to display in the row. When someone selects the row, Siri speaks the text.
+     - leadingConfiguration: Configuration options for the leading edge of the row.
+     - trailingConfiguration: Configuration options for the trailing edge of the row.
+     - detailText: Additional text to display below the main text string. Specify `nil` to omit this string from the row.
+     - trailingText: Additional text to display at the trailing edge of the row. Specify `nil` to omit this string from the row.
+ - Returns: An initialized message list item to add to your list content.
 
- @note The maximum image size is CPMaximumMessageItemImageSize. If you supply a larger image,
- it will be scaled down to this size.
-*/
+ Use this initializer to create a row that represents a conversation with one or more people.
+ */
 - (instancetype)initWithConversationIdentifier:(NSString *)conversationIdentifier
                                           text:(NSString *)text
                           leadingConfiguration:(CPMessageListItemLeadingConfiguration *)leadingConfiguration
@@ -158,20 +216,21 @@
                                   trailingText:(nullable NSString *)trailingText;
 
 /**
- Initialize a @c CPMessageListItem for use in a @c CPListTemplate.
+ Creates a message list item with the identifier for one of your app’s conversations.
 
- @param fullName The full name of the contact entity represented by this list item. This text
- will be displayed as the main text label in the cell and will be spoken by Siri.
- @param phoneOrEmailAddress A phone or email address for this contact entity that can be used
- to compose a message.
- @param leadingConfiguration A set of configuration options for the leading side of the list item.
- @param trailingConfiguration A set of configuration options for the trailing side of the list item.
- @param detailText Any additional text displayed underneath the @c conversationName.
- @param trailingText Any additional text displayed along the trailing side of the cell.
+ - Parameters:
+     - fullName: The full name of the contact. CarPlay displays this text prominently in the row. When someone selects the row,
+        Siri speaks this name as part of the workflow for composing a message.
+     - phoneOrEmailAddress: The contact’s phone or email address. Siri composes a message that targets the value you
+        provide. CarPlay doesn’t display this text in the row.
+     - leadingConfiguration: Configuration options for the leading edge of the row.
+     - trailingConfiguration: Configuration options for the trailing edge of the row.
+     - detailText: Additional text to display below the main text string. Specify `nil` to omit this string from the row.
+     - trailingText: Additional text to display at the trailing edge of the row. Specify `nil` to omit this string from the row.
+ - Returns: An initialized message list item to add to your list content.
 
- @note The maximum image size is CPMaximumMessageItemImageSize. If you supply a larger image,
- it will be scaled down to this size.
-*/
+ Use this initializer to create a row that represents a conversation with one or more people.
+ */
 - (instancetype)initWithFullName:(NSString *)fullName
              phoneOrEmailAddress:(NSString *)phoneOrEmailAddress
             leadingConfiguration:(CPMessageListItemLeadingConfiguration *)leadingConfiguration
@@ -180,32 +239,84 @@
                     trailingText:(nullable NSString *)trailingText;
 
 /**
- To update the @c CPMessageListItem, assign to any of these properties. If displayed in a
- list template, the list item will be automatically reloaded.
+ The primary text to display in the message list item’s row.
+
+ CarPlay displays this string prominently in the message list item’s row. If you initialize the message list item with a conversation
+ identifier, this property contains the string from the `text` parameter of the initializer. If you initialize it with a contact, this
+ property contains the contact name.
  */
 @property (nonatomic, copy, nullable) NSString *text;
+
+/**
+ The app-specific identifier for the message conversation.
+
+ This property represents a unique string your app can use to identify the message conversation. CarPlay passes this string to
+ your SiriKit intents during the message flows, but doesn’t use it otherwise. If you initialized the message list item with a contact,
+ the value of this property is `nil`.
+ */
 @property (nonatomic, copy, nullable) NSString *conversationIdentifier;
+
+/**
+ The phone or email address of the contact.
+
+ This property represents the primary way to communicate with the contact. CarPlay passes this string to your SiriKit intents during
+ message flows, but doesn’t use it otherwise. If you initialized the message list item with a conversation identifier, the value of this property is `nil`.
+ */
 @property (nonatomic, copy, nullable) NSString *phoneOrEmailAddress;
+
+/**
+ Additional content to display at the leading edge of the row.
+
+ This property specifies visual elements to display before the row text. For example, you can tell CarPlay to display an unread
+ indicator or a custom image.
+ */
 @property (nonatomic, strong) CPMessageListItemLeadingConfiguration *leadingConfiguration;
+
+/**
+ Additional content to display at the trailing edge of the row.
+
+ This property specifies visual elements to display after the row text. For example, you can tell CarPlay to display a mute button or a custom image.
+ */
 @property (nonatomic, strong, nullable) CPMessageListItemTrailingConfiguration *trailingConfiguration;
+
+/**
+ Additional text to display less prominently below the row’s main text.
+
+ Specify the detail text at initialization time.
+ */
 @property (nonatomic, copy, nullable) NSString *detailText;
+
+/**
+ Additional text to display after the trailing configuration items.
+
+ Specify the trailing text at initialization time. CarPlay places the text after any content from the ``CPMessageListItem/trailingConfiguration`` property.
+ */
 @property (nonatomic, copy, nullable) NSString *trailingText;
 
 /**
- A Boolean value indicating whether the list item is enabled.
+ A Boolean value that indicates whether the row is enabled.
 
- @discussion Set the value of this property to @c YES to enable the list item or @c NO to disable it. The default value of this property is @c YES.
+ When the value of this property is `true`, interactions with the row cause CarPlay to launch Siri to perform message-related tasks.
+ When the value of this property is `false`, interactions with the row don’t trigger Siri.
  */
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled API_AVAILABLE(ios(15.0));
 
 /**
- Any custom user info related to this item.
+ Custom information you want to store with the message list item.
+
+ Store any app-specific data for the item in this property. For example, store the unique ID of the conversation or contact object.
+ The item maintains a strong reference to the object you specify.
  */
 @property (nonatomic, strong, nullable) id userInfo;
 
 /**
-Image shown on the leading edge of the detail text.
-*/
+ An image to display before the row’s detail text.
+
+ CarPlay places the image in front of the text in ``CPMessageListItem/detailText`` and on the same line. If you specify an
+ image larger or smaller than ``CPMaximumMessageItemLeadingDetailTextImageSize``, CarPlay scales your image to those
+ dimensions. Use the image to add a visual element for your conversation or contact. For example, if you display the person’s
+ phone number in the detail text, you might display an icon to indicate whether it’s their home or cellular phone.
+ */
 @property (nonatomic, copy, nullable) UIImage *leadingDetailTextImage API_AVAILABLE(ios(26.0));
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2026-11-23 18:18:37
@@ -10,8 +10,24 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ The dimensions for images in custom buttons.
+
+ This constant specifies the expected dimensions for images you use with a ``CPNowPlayingImageButton`` object.
+ The image dimensions are in points. To get the image dimensions in pixels, multiple the width and height values by the
+ current display scale from the vehicle’s trait collection. You can get the current traits from the
+ ``CPInterfaceController/carTraitCollection`` property of your interface controller.
+ */
 extern CGSize const CPNowPlayingButtonMaximumImageSize;
 
+/**
+ The abstract base class for buttons in the Now Playing interface.
+
+ `CPNowPlayingButton` is an abstract base class that provides common behavior for buttons you add to a
+ ``CPNowPlayingTemplate`` object. Don’t instantiate this class directly or define any custom subclasses. Instead, use
+ the properties of this class to affect the behavior of concrete subclasses such as ``CPNowPlayingImageButton``
+ or ``CPNowPlayingShuffleButton``.
+ */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingButton : NSObject <NSSecureCoding>
@@ -20,34 +36,55 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /**
- Initialize a now playing button with a handler. The handler will be called when the user
- selects this button.
- 
- @note Your app should use this method in one of the six concrete subclasses of @c CPNowPlayingButton.
- Do not initialize this class directly.
+ Creates a button and sets its action to the provided handler.
+
+ - Parameters:
+     - handler: The handler to run when someone interacts with the button. This closure takes the button as a parameter and returns no value.
+ - Returns: An initialized button.
+
+ When you instantiate a concrete subclass of ``CPNowPlayingButton``, use this initializer to specify the code to run when
+ someone interacts with the button.
  */
 - (instancetype)initWithHandler:(void (^ _Nullable)(__kindof CPNowPlayingButton *))handler;
 
 /**
- A Boolean value indicating whether the button is enabled.
+ A Boolean value that indicates whether the button is enabled.
 
- @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ When the value of this property is `true`, CarPlay draws the button with an enabled appearance and reports interactions to the handler you
+ provided at initialization time. When the value of this property is `false`, CarPlay draws the button with a dimmed appearance and doesn’t
+ report interactions. The default value of this property is `true`.
  */
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled;
 
 /**
- A Boolean value indicating whether the button is selected. When selected, the button draws with a selected appearance to
- indicate its selected state.
- 
- @discussion Only custom image buttons may display a custom selected state. Other system-provided buttons, like repeat
- and shuffle, change their selected states depending on what your app reports for current repeat and shuffle states.
+ A Boolean value that indicates the selected state of a custom button.
+
+ Use this property in ``CPNowPlayingImageButton`` objects to change the selected state of your button. Setting this property
+ to `true` draws the button with a selected appearance. Setting the property to `false` draws the button with its unselected appearance.
+ The default value of this property is `false`.
+
+ > Note: You can’t change the selected state of system-provided button types such as ``CPNowPlayingShuffleButton`` or
+ ``CPNowPlayingRepeatButton``. Those buttons manage their own selected state and ignore any attempts to change this value.
  */
 @property (nonatomic, assign, getter=isSelected) BOOL selected;
 
 @end
 
 /**
- A now playing button that indicates the current shuffle mode for your app.
+ A button for toggling shuffle mode on and off.
+
+ Include the `CPNowPlayingShuffleButton` in your Now Playing template if your app supports different shuffle modes.
+ The system provides the appearance of the button and automatically updates the appearance in response to interactions.
+ You use the button to update your app’s behavior when someone enables or disables shuffle mode.
+
+ Create the button and add it as one of the ``CPNowPlayingTemplate/nowPlayingButtons`` in your Now Playing template.
+ At creation time, provide a handler you want the system to call when someone interacts with the button, and use your handler
+ to enable and disable shuffle mode for your app’s playback queue.
+
+ > Note: CarPlay uses the shared <doc://com.apple.documentation/documentation/mediaplayer/mpremotecommandcenter>
+ object to observe changes to shuffle mode and update the button’s appearance. If your app supports the command center object,
+ provide the same behavior in your button’s handler as you provide for the
+ <doc://com.apple.documentation/documentation/mediaplayer/mpchangeshufflemodecommand> type.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
@@ -55,8 +92,15 @@
 @end
 
 /**
- A now playing button that can be used to allow the user to add the current
- playing item to a collection, like their library.
+ A button for adding the current item to a collection, such as the person’s library.
+
+ Include the `CPNowPlayingAddToLibraryButton ` in your Now Playing template if your app supports adding items to playlists
+ or other collections. The system provides the appearance of the button. Respond to button interactions by adding the item to the
+ appropriate collection in your app.
+
+ Create the button and add it as one of the ``CPNowPlayingTemplate/nowPlayingButtons`` in your Now Playing template.
+ At creation time, provide a handler you want the system to call when someone interacts with the button, and use your handler
+ to update your app’s data structures.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
@@ -64,9 +108,15 @@
 @end
 
 /**
- A now playing button that shows a callout-style action. For example,
- your app could present a @c CPActionSheetTemplate to show more actions
- when the user taps this button.
+ A button for displaying additional playback options.
+
+ Include a `CPNowPlayingMoreButton` object in your Now Playing template if your app can display additional options.
+ The system provides the appearance of the button, and you provide the button’s response in a custom handler. Use your handler
+ to display additional content relevant to your app. For example, if your app is playing a podcast, you might display information
+ about the podcast using an alert template.
+
+ Create the button and add it as one of the ``CPNowPlayingTemplate/nowPlayingButtons`` in your Now Playing template.
+ At creation time, provide the handler you want the system to call when someone interacts with the button.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
@@ -74,8 +124,20 @@
 @end
 
 /**
- A now playing button that shows the current playback rate and allows
- the user to cycle between different playback rates provided by your app.
+ A button for changing the playback rate of the media.
+
+ Include the `CPNowPlayingRepeatButton ` in your Now Playing template if your app supports different playback rates for
+ content. The system provides the appearance of the button and automatically updates the appearance to reflect the playback rate
+ of the current media file. When someone interacts with the button, respond by changing the playback rate programmatically from your app.
+
+ Create the button and add it as one of the ``CPNowPlayingTemplate/nowPlayingButtons`` in your Now Playing template.
+ At creation time, provide a handler you want the system to call when someone interacts with the button, and use your handler
+ to change the current playback speed.
+
+ > Note: CarPlay uses the shared <doc://com.apple.documentation/documentation/mediaplayer/mpremotecommandcenter>
+ object to observe changes to the playback rate and update the button’s appearance. If your app supports the command center object,
+ provide the same behavior in your button’s handler as you provide for the
+ <doc://com.apple.documentation/documentation/mediaplayer/mpchangeplaybackratecommand> type.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
@@ -83,8 +145,20 @@
 @end
 
 /**
- A now playing button that shows the current repeat state, like "once"
- or "all".
+ A button for cycling through the available repeat modes.
+
+ Include the `CPNowPlayingRepeatButton ` in your Now Playing template if your app supports repeating one or more tracks
+ in the queue. The system provides the appearance of the button and automatically updates the appearance in response to interactions.
+ You use the button to update your app’s behavior when someone changes the repeat mode.
+
+ Create the button and add it as one of the ``CPNowPlayingTemplate/nowPlayingButtons`` in your Now Playing template.
+ At creation time, provide a handler you want the system to call when someone interacts with the button, and use your handler to
+ update the repeat mode for your app’s playback queue.
+
+ > Note: CarPlay uses the shared <doc://com.apple.documentation/documentation/mediaplayer/mpremotecommandcenter>
+ object to observe changes to repeat mode and update the button’s appearance. If your app supports the command center object,
+ provide the same behavior in your button’s handler as you provide for the
+ <doc://com.apple.documentation/documentation/mediaplayer/mpchangerepeatmodecommand> type.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
@@ -92,28 +166,41 @@
 @end
 
 /**
- A now playing button that shows a custom image provided by your app
- for any other custom actions on the now playing screen.
+ A custom Now Playing button that displays an image.
+
+ Use a `CPNowPlayingImageButton` object to add custom actions to the Now Playing interface. This button type displays the
+ image you provide and calls your handler in response to interactions. The system displays your image with a tint color, so specify
+ images with a single color for the best results.
+
+ Create the button and add it as one of the ``CPNowPlayingTemplate/nowPlayingButtons`` in your Now Playing template.
+ Create this type of button only for custom actions, and don’t use it to replicate the behavior of system-provided types like
+ ``CPNowPlayingShuffleButton`` or ``CPNowPlayingRepeatButton``.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingImageButton : CPNowPlayingButton
 
 /**
- Initialize a button with a custom image.
- 
- @param image A custom image for this button. The maximum image size is CPNowPlayingButtonMaximumImageSize; larger images will be scaled down.
- @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
- 
- @discussion Provided image should be dark variant and will be recolored.
+ Creates a button with the specified image and handler.
+
+ - Parameters:
+     - image: The image to display for the button. Specify an SF Symbol or an image with the dimensions in
+        ``CPNowPlayingButtonMaximumImageSize``. This method scales images to the expected dimensions
+        as needed. If you specify an animated image, the system uses only the first image in the animation sequence.
+     - handler: The handler to run when someone interacts with the button. This closure takes the button as a parameter and returns no value.
+ - Returns: An initialized image button.
+
+ When calculating the size of your image, multiply the dimensions in ``CPNowPlayingButtonMaximumImageSize`` by the current
+ display scale to get the image size in pixels. You can retrieve the current display scale from the vehicle’s trait collection, which you get
+ from the ``CPInterfaceController/carTraitCollection`` property of your interface controller.
  */
 - (instancetype)initWithImage:(UIImage *)image
                       handler:(void (^ _Nullable)(__kindof CPNowPlayingButton *))handler;
 
 /**
- The custom image, if any, displayed on the button.
+ The image to display for the button.
 
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used. If an empty or zero-size image is provided, a system placeholder glyph will be displayed instead.
+ If you specified an image with a width and height of zero, the system displays a placeholder image instead.
  */
 @property (nullable, nonatomic, readonly, strong) UIImage *image;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingMode.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingMode.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingMode.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingMode.h	2026-11-23 18:18:37
@@ -11,14 +11,30 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ A type that defines the appearance and layout of the Now Playing interface.
+
+ Use the `CPNowPlayingMode` type to retrieve the default mode for the Now Playing interface. The default mode specifies
+ a layout suitable for showing the currently playing audio track from a playlist. For example, it shows the track title, artist information,
+ album artwork, and any custom controls to manage playback behaviors.
+
+ You don’t create an instance of this class directly. When you need to return the Now Playing interface to the default mode,
+ retrieve the ``CPNowPlayingMode/default`` object and assign it to the ``CPNowPlayingTemplate/nowPlayingMode``
+ property of the Now Playing template. Return the interface to the default mode when you’re not actively using a different mode.
+ For example, a sports app might return the interface to the default mode after a match finishes.
+ */
 API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingMode : NSObject <NSSecureCoding>
 
 /**
- The default now playing mode. While this mode is active,
- your app will display now playing metadata as donated to
- the shared system now playing info center.
+ The default appearance and layout for the Now Playing interface.
+
+ This mode shows the currently playing audio track, either on its own or as part of a playlist. With this layout, you
+ specify artist, album, and track information for the current content. You can also add buttons for playlist-related behaviors
+ such as shuffle and repeat modes.
+
+ If you change the mode of the Now Playing interface, return the interface to the default mode after the sporting event ends.
  */
 @property (nonatomic, class, readonly) CPNowPlayingMode *defaultNowPlayingMode;
 
@@ -30,33 +46,44 @@
 @class CPNowPlayingSportsEventStatus;
 
 /**
- The sports mode represents a layout for now playing suited to live-streaming or
- recorded playback of a sporting event that features exactly two teams.
+ A mode that manages the sporting event details to display in the Now Playing interface.
+
+ The `CPNowPlayingModeSports` type reconfigures the Now Playing interface to display information from a sporting event.
+ This type is for apps that want to show information about the sporting event while they play event-related audio. When you apply
+ this mode to your app’s ``CPNowPlayingTemplate`` object, the Now Playing interface displays match information you specify
+ instead of information about the current audio track. For example, while your app plays audio for a football match, the interface
+ displays the team names and logos, the current score, and the elapsed or remaining time.
+
+ At the start of a sporting event, create an instance of this type and configure it with the team information and other event details.
+ To display the information, assign your `CPNowPlayingModeSports` object to the ``CPNowPlayingTemplate/nowPlayingMode``
+ property of your app’s ``CPNowPlayingTemplate`` object. As the event progresses, update the team and event information to
+ reflect changes to the score or match state. For example, update the game clock information when gameplay pauses or resumes.
+ When the match ends, restore the ``CPNowPlayingMode/default`` mode to the ``CPNowPlayingTemplate``
+ object to return the interface to its standard configuration.
+
+ Play audio or video for a match using the <doc://com.apple.documentation/documentation/mediaplayer> or
+ <doc://com.apple.documentation/documentation/avkit> framework. Each framework has its own form of Now Playing support,
+ which CarPlay uses to manage interactions with the controls of the Now Playing interface.
  */
 API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingModeSports : CPNowPlayingMode <NSSecureCoding>
 
 /**
- Initialize a sports mode for display on the CarPlay now playing screen.
- 
- @param leftTeam The sports team that should appear on the left side of the
- now playing screen. This is commonly (but not always) the AWAY or VISITING team.
- This team will be on the left in all layouts; it does not flip to the right
- side when in a right-to-left language or a right-hand-drive vehicle.
- 
- @param rightTeam The sports team that should appear on the right side of the
- now playing screen. This is commonly (but not always) the HOME team.
- This team will be on the right in all layouts; it does not flip to the left
- side when in a right-to-left language or a right-hand-drive vehicle.
- 
- @param eventStatus A representation of the current event status. See
- @c CPNowPlayingSportsEventStatus for more information.
- 
- @param backgroundArtwork A large colorful image for the background of the
- now playing screen. A gradient or crossfade image works best, especially
- when it includes the primary colors of each team. Provide an image no larger
- than 500x500.
+ Creates an object with information about a sporting event and the teams playing.
+
+ - Parameters:
+     - leftTeam: The visiting team information to display on the left side of the display.
+     - rightTeam: The home team information to display on the right side of the display.
+     - eventStatus: The current state of the match. Specify the match clock information and match-specific details. For example,
+        a baseball game might display the inning number, the current runner positions, the number of outs, and the number
+        of balls and strikes for the current batter.
+     - backgroundArtwork: An image to display behind the match information. Specify an image that is 500 by 500 points in size.
+        CarPlay scales images to the expected size.
+ - Returns: An initialized sports mode object.
+
+ After creating this object, assign it to the ``CPNowPlayingTemplate/nowPlayingMode`` property of your app’s
+ ``CPNowPlayingTemplate`` object to display the information.
  */
 - (instancetype)initWithLeftTeam:(CPNowPlayingSportsTeam *)leftTeam
                        rightTeam:(CPNowPlayingSportsTeam *)rightTeam
@@ -64,60 +91,74 @@
                backgroundArtwork:(nullable UIImage *)backgroundArtwork;
 
 /**
- The sports team that should appear on the left side of the
- now playing screen. This is commonly (but not always) the AWAY or VISITING team.
- This team will be on the left in all layouts; it does not flip to the right
- side when in a right-to-left language or a right-hand-drive vehicle.
+ Team-specific details to display on the left side of the Now Playing interface.
+
+ This property displays information about the team, including its name, logo artwork, and the team’s current points. CarPlay displays
+ this information on the left side of the display, even for right-to-left languages and right-hand-drive vehicles. Typically, the
+ visiting team appears on the left side and the home team appears on the right side of the display.
  */
 @property (nonatomic, strong, readonly) CPNowPlayingSportsTeam *leftTeam;
 
 /**
- The sports team that should appear on the right side of the
- now playing screen. This is commonly (but not always) the HOME team.
- This team will be on the right in all layouts; it does not flip to the left
- side when in a right-to-left language or a right-hand-drive vehicle.
+ Details for the team that appears on the right side of the display.
+
+ This property displays information about a team, including its name, logo artwork, and the team’s current points. CarPlay displays
+ this information on the right side of the display, even for right-to-left languages and right-hand-drive vehicles. Typically, the
+ visiting team appears on the left side and the home team appears on the right side of the display.
  */
 @property (nonatomic, strong, readonly) CPNowPlayingSportsTeam *rightTeam;
 
 /**
- A representation of the current event status. See
- @c CPNowPlayingSportsEventStatus for more information.
+ Match details to display in the center of the Now Playing interface.
+
+ Use this property to get details about the playing of the match. For example, a baseball game might display the inning number,
+ the current runner positions, the number of outs, and the number of balls and strikes for the current batter.
  */
 @property (nonatomic, strong, nullable, readonly) CPNowPlayingSportsEventStatus *eventStatus;
 
 /**
- A large colorful image for the background of the
- now playing screen. A gradient or crossfade image works best, especially
- when it includes the primary colors of each team. Provide an image no larger
- than 500x500.
+ The image to display behind the match information.
+
+ This property stores the image at the expected size, which is 500 by 500 points. A gradient or crossfade image works
+ best for backgrounds, especially when it includes the primary colors of the competing teams.
  */
 @property (nonatomic, copy, nullable, readonly) UIImage *backgroundArtwork;
 
 @end
 
 /**
- A representation of a sports team for the now playing screen,
- in sports that have exactly two teams.
+ A type that specifies team-specific details, including the name, standings, and current score in the match.
+
+ A `CPNowPlayingSportsTeam` object manages the details for one of the opponents in a match. This type stores team-specific
+ information, such as the team’s name, logo artwork, their standings, and whether it’s a person’s favorite team. This type also
+ stores the current score for the team, which you update each time the team scores. CarPlay displays team information prominently
+ in the Now Playing interface on the left or ride side of the display.
+
+ At the start of a match, create two `CPNowPlayingSportsTeam` objects and fill them with information about the opposing teams.
+ To display the team information in the Now Playing interface, create a ``CPNowPlayingModeSports`` object, initialize it with
+ the teams you created, and assign it to the ``CPNowPlayingTemplate/nowPlayingMode`` property of the shared
+ ``CPNowPlayingTemplate`` object. When the score changes during the match, recreate the team objects with the new score
+ values and update the object in the ``CPNowPlayingTemplate/nowPlayingMode`` property.
  */
 API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingSportsTeam : NSObject <NSSecureCoding>
 
 /**
- Initialize a sports team for display on the now playing screen.
- 
- @param name A localized, user-visible name for this sports team.
- @param logo The team logo or, if no logo is available, the initials/abbreviation for this team.
- @param teamStandings An optional additional label displayed near the team name. This could be a
- win-loss ratio string, team standings, or other statistics relevant to this team.
- Depending on the size of the car screen, a maximum of 15-20 characters may
- be displayed.
- @param eventScore The score string for this team in the current event. Depending on the size
- of the car screen, a maximum of 3 to 5 characters may be displayed.
- @param possessionIndicator An optional indicator used to indicate possession by this team.
- Only one team should have possession at a given time.
- @param favorite If true, the team is marked with a star to indicate it has been saved as a
- user favorite.
+ Creates an object using a team's name, logo, and other information.
+
+ - Parameters:
+     - name: The name of the team. Specify the name as a string localized for the current language settings.
+     - logo: The team’s logo information. Specify an image or a text abbreviation people can use to identify the team.
+     - teamStandings: Additional information about the team. Specify the team’s win-loss record, the team standings, or other
+        relevant statistics. The amount of text CarPlay can display depends on the vehicle, but is typically no more than 15 to 20 characters.
+     - eventScore: The team’s current score. The amount of text you can display depends on the vehicle, but limit strings to no more than
+        three to five characters.
+     - possessionIndicator: An image to indicate the team has possession of the ball. If the team isn’t in possession of the ball, or the sport
+        doesn’t support the concept of possession, specify `nil`.
+     - favorite: `true` if the person marked this as one of their favorite teams. Specify `false` if the team isn’t one of the person’s
+        favorites or if your app doesn’t support this information. Set the value of this property based on data you manage for a person’s favorite teams.
+ - Returns: An initialized team object to display in the Now Playing interface.
  */
 - (instancetype)initWithName:(NSString *)name
                         logo:(CPNowPlayingSportsTeamLogo *)logo
@@ -127,39 +168,48 @@
                     favorite:(BOOL)favorite;
 
 /**
- A localized, user-visible name for this sports team.
+ The localized name of the team.
+
+ CarPlay displays this string with the team logo in the Now Playing interface.
  */
 @property (nonatomic, copy, readonly) NSString *name;
 
 /**
- The team logo or, if no logo is available, the initials/abbreviation for this team.
- See @c CPNowPlayingSportsTeamLogo.
+ The logo information for the team.
+
+ Logo information can include either an image with the team’s logo or an abbreviation of the team’s name.
  */
 @property (nonatomic, copy, readonly) CPNowPlayingSportsTeamLogo *logo;
 
 /**
- An optional additional label displayed near the team name. This could be a
- win-loss ratio string, team standings, or other statistics relevant to this team.
- Depending on the size of the car screen, a maximum of 15-20 characters may
- be displayed.
+ Team-specific information to display with the team’s name and logo.
+
+ This property stores additional team-specific information that people might find interesting. For example, it can display
+ the team’s win-loss record, their standings in the league, or other relevant statistics. The amount of text CarPlay can show
+ depends on the display, but is typically no more than 15 to 20 characters.
  */
 @property (nonatomic, copy, nullable, readonly) NSString *teamStandings;
 
 /**
- The numeric score string for this team in the current event. Depending on the size
- of the car screen, a maximum of 3 to 5 characters may be displayed.
+ The number of points or current score for the team.
+
+ The amount of text CarPlay can show depends on the available space, but is typically no more than three to five characters.
  */
 @property (nonatomic, copy, readonly) NSString *eventScore;
 
 /**
- An optional indicator used to indicate possession by this team.
- Only one team should have possession at a given time.
+ An optional image to display next to the team in possession of the ball.
+
+ For sports that have a concept of possession, this property stores the image to display next to the team in possession
+ of the ball. For example, one team in American football has possession of the ball and drives toward the goal while the other team
+ plays defense. This property can be `nil` if the sport doesn’t have the concept of possession, or if displaying an indicator doesn’t make sense.
  */
 @property (nonatomic, copy, nullable, readonly) UIImage *possessionIndicator;
 
 /**
- If true, the team is marked with a star to indicate it has been saved as a
- user favorite.
+ A Boolean value that indicates whether the team is one of the person’s favorites.
+
+ When the value of this property is `true`, CarPlay displays a star next to the team information.
  */
 @property (nonatomic, assign, readonly, getter=isFavorite) BOOL favorite;
 
@@ -169,60 +219,72 @@
 @end
 
 /**
- A representation of the status of a sporting event.
+ A type that manages match-focused information, including the event clock.
+
+ A `CPNowPlayingSportsEventStatus` object contains information that isn’t tied to a particular team. You specify this
+ content using a combination of text and images, so it can be anything that’s relevant for the sport. For example, a baseball game
+ might display the inning information, the bases that have runners, the number of outs, and the number of balls and strikes for
+ the current batter. CarPlay displays this information in the center area of the Now Playing interface between the team details.
+
+ Create a `CPNowPlayingSportsEventStatus` object during the creation of match-related content for the Now Playing interface.
+ Use the object you create to initialize the ``CPNowPlayingModeSports`` objects you assign to the ``CPNowPlayingTemplate/nowPlayingMode``
+ property of the shared ``CPNowPlayingTemplate`` object. During the course of the event, update the information in this
+ object as needed to reflect changes. For example, update the inning information in a baseball match, or update the clock information
+ when the play clock pauses and resumes.
  */
 API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingSportsEventStatus : NSObject <NSSecureCoding>
 
 /**
- Initialize an event status with optional event status text, an optional event status image,
- and an optional event clock.
- 
- @param eventStatusText Up to three separate strings for event status may be displayed.
- 
- The first string should always be used to show the play period (quarter, inning, period)
- using as few characters as possible; e.g. "2nd" for the 2nd quarter.
- 
- The second and third strings can be used to display additional information, like "1st & 10" and "SF 15"
- for an American football game.
- 
- All three strings should be kept as brief as possible to ensure they display well on car screens
- of various sizes.
- @param eventStatusImage An optional event status image for this event, if it applies to this event. For example,
- a baseball game could display a representation of the bases and outs, indicating
- how many bases are loaded and the number of outs in the current inning.
- @param eventClock The event timer, if it applies to this event. See @c CPNowPlayingSportsClock.
+ Creates an event status object from information you provide.
 
+ - Parameters:
+     - eventStatusText: An array of up to three strings. The system displays the strings in the center of the Now Playing interface,
+        stacking them vertically with the first string in the array at the top. If you specify more than three strings, the interface displays
+        only the first three in the array. Specify `nil` if you don’t want to display any additional strings.
+     - eventStatusImage: An image to display above the event status text. Specify an image that is 30 by 30 points in size. For example,
+        a baseball app might display an image that shows which bases have runners. Specify `nil` if you don’t want to display an image.
+     - eventClock: The current event clock information. You can specify a clock that counts up or down from an initial value. When the clock
+        is running, CarPlay increments or decrements the clock value automatically. Specify a new clock object only when there's a pause or
+        resumption in gameplay, or to adjust the current clock time. Specify `nil`if the sport doesn’t use an event clock.
+
+ If the `eventClock` parameter has a valid value, CarPlay displays the clock information next to the first string from the `eventStatusText`
+ array, using the same font for both. For sports with an event clock, choose an initial string that makes sense for the event. For example, you
+ might specify the current period of a basketball or hockey game in this string.
  */
 - (instancetype)initWithEventStatusText:(nullable NSArray <NSString *> *)eventStatusText
                        eventStatusImage:(nullable UIImage *)eventStatusImage
                              eventClock:(nullable CPNowPlayingSportsClock *)eventClock;
 
 /**
- Up to three separate strings for event status may be displayed.
- 
- The first string should always be used to show the play period (quarter, inning, period)
- using as few characters as possible; e.g. "2nd" for the 2nd quarter.
- 
- The second and third strings can be used to display additional information, like "1st & 10" and "SF 15"
- for an American football game.
- 
- All three strings should be kept as brief as possible to ensure they display well on car screens
- of various sizes.
+ One to three strings you use to convey event-related details in the Now Playing interface.
+
+ If the array contains more than three strings, CarPlay displays only the first three. If the sport has an event clock, CarPlay combines the
+ clock information with the first string in this array before displaying it. In that situation, choose an initial string that combines well with the
+ event. For example, specify a string with the current period of a basketball or hockey game.
  */
 @property (nonatomic, copy, nullable, readonly) NSArray <NSString *> *eventStatusText;
 
 /**
- The event timer, if it applies to this event. See @c CPNowPlayingSportsClock.
+ The clock information you provided for the event.
+
+ If you specify clock information for the event, CarPlay combines the current clock time with the first string from the
+ ``CPNowPlayingSportsEventStatus/eventStatusText`` property.
+ 
+ CarPlay increments and decrements the clock value once a second. You don’t have to
+ update the clock information manually. However, CarPlay doesn’t make the incremented or decremented value available to your app.
+ Initialize new ``CPNowPlayingSportsClock`` objects from actual game data when a game pauses or resumes to ensure the content
+ synchronizes.
  */
 @property (nonatomic, copy, nullable, readonly) CPNowPlayingSportsClock *eventClock;
 
 /**
- An optional event status image for this event, if it applies to this event. For example,
- a baseball game could display a representation of the bases and outs, indicating
- how many bases are loaded and the number of outs in the current inning.
- */
+ An image you use to convey event-related details in the Now Playing interface.
+
+ CarPlay displays this image above the strings in the `eventStatusText` property. Use the image to convey information graphically.
+ For example, you might use the image to show the positions of runners in a baseball game. If the property is `nil`, CarPlay doesn’t display
+ an image. */
 @property (nonatomic, copy, nullable, readonly) UIImage *eventStatusImage;
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -231,59 +293,77 @@
 @end
 
 /**
- A representation of the amount of time elapsed so far in this event,
- for events where the clock counts UP.
- 
- Or, a representation of the amount of time remaining in the event,
- or a section of the event (period/quarter/etc.) for events where the
- clock counts DOWN.
+ A type that specifies the elapsed or remaining time in a match and the state of the clock.
+
+ Use a `CPNowPlayingSportsClock` object to specify clock-related information for the current section of a sporting event. Clocks in
+ sporting events either count up to reflect the elapsed time of the match or count down to indicate the amount of time remaining. For example,
+ the clock in a hockey game counts down from an initial value of 20 minutes.
+
+ Create a `CPNowPlayingSportsClock` object with the initial time information when configuring the Now Playing interface. Create additional
+ instances throughout the match when gameplay pauses or resumes, or when you need to adjust the time on the clock. Assign your clock
+ objects to the ``CPNowPlayingSportsEventStatus`` object you use to report the state of the match to the Now Playing interface.
+
+ Keep the clock in the Now Playing interface synchronized with the rest of your content. When the
+ ``CPNowPlayingSportsClock/isPaused`` property is `false`, CarPlay increments and decrements the clock value once a second as a
+ convenience so you don’t have to update the clock information yourself. However, CarPlay doesn’t make the updated clock value available
+ to your app. When you need to create new ``CPNowPlayingSportsClock`` objects, initialize them with actual game data to ensure
+ the displayed clock remains synchronized with the rest of your content.
  */
 API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingSportsClock : NSObject <NSSecureCoding>
 
 /**
- Represents a duration of time that has elapsed so far in this event, or play period of the event (quarter/inning/period).
- 
- When displayed on the now playing screen, the clock will count UP.
- 
- @property elapsedTime The amount of time elapsed so far in this event.
- @property paused If YES, the clock will be paused at the specified elapsed time value. If NO, the clock will count up.
+ Creates a clock that counts up to measure the elapsed time from the specified value.
+
+ - Parameters:
+     - elapsedTime: The number of elapsed seconds in the match. Specify `0` to represent the start of the match.
+     - paused: `true` to prevent CarPlay from incrementing the time value automatically, or `false` to start counting up.
+
+ Use this method for sports events in which the game clock counts up from `0`. After updating the Now Playing interface with this information,
+ CarPlay starts the clock if the `paused` parameter is `false`.
  */
 - (instancetype)initWithElapsedTime:(NSTimeInterval)elapsedTime
                              paused:(BOOL)paused;
 
 /**
- Represents an amount of time remaining in the event, or play period of the event (quarter/inning/period).
- 
- When displayed on the now playing screen, the clock will count DOWN.
- 
- @property timeRemaining The amount of time remaining in the event, or a play period of the event (quarter/inning/period).
- @property paused If YES, the clock will be paused at the specified time remaining value. If NO, the clock will count down.
+ Creates a clock that counts down from the specified value.
+
+ - Parameters:
+     - timeRemaining: The number of seconds remaining in the match or period.
+     - paused: `true` to prevent CarPlay from decrementing the time value automatically, or `false` to start counting down.
+
+ Use this method for sports events in which the game clock counts down for the current period or the overall match. After updating the
+ Now Playing interface with this information, CarPlay starts the clock if the `paused` parameter is `false`.
  */
 - (instancetype)initWithTimeRemaining:(NSTimeInterval)timeRemaining
                                paused:(BOOL)paused;
 
 /**
- The time value in the clock; either elapsed time or time remaining.
+ The time value you specify at initialization.
+
+ This property contains the time value you specify at initialization time. Use this value as a reference for when you initialized
+ the clock object. CarPlay doesn’t change the value in this property.
  */
 @property (nonatomic, assign, readonly) NSTimeInterval timeValue;
 
 /**
- Whether the clock should be paused, e.g. due to a stoppage in play.
- 
- If YES, the clock will be paused at the specified value.
- 
- If NO, the clock will count up (or down).
+ A Boolean value that indicates whether the clock is paused.
+
+ When the value of this property is `true`, CarPlay holds the clock at the value in ``CPNowPlayingSportsClock/timeValue``
+ and doesn’t increment or decrement it. When the value of this property is `false`, CarPlay updates the clock every second,
+ counting up or down based on the clock’s configuration.
  */
 @property (nonatomic, assign, readonly, getter=isPaused) BOOL paused;
 
 /**
- If true, the timer is counting UP, so as to indicate an amount of time elapsed
- so far in this event.
- 
- If false, the timer is counting DOWN, so as to indicate an amount of time
- remaining in the event, or a play period of the event (quarter/inning/period).
+ A Boolean value that indicates whether the event clock counts up.
+
+ When the value of this property is `true`, the clock counts up from ``CPNowPlayingSportsClock/timeValue`` to show the
+ elapsed time of the match or current period. When the value of this property is `false`, the clock counts down from the initial time
+ to show the time remaining in the sports event or in the current period. The clock starts counting from the value you provide at initialization time.
+ If the clock counts down, CarPlay automatically stops the countdown when the number of seconds reaches `0`. CarPlay doesn’t
+ stop a clock that counts upward.
  */
 @property (nonatomic, assign, readonly) BOOL countsUp;
 
@@ -293,35 +373,57 @@
 @end
 
 /**
- A logo image or, if no image is available, an abbreviation
- or initialism for this team.
+ A type that manages logo information for a sports team.
+
+ A `CPNowPlayingSportsTeamLogo` object manages the identifying content for a team. Specify a team’s logo using an image
+ or an abbreviation of the team’s name. For example, an American football team might display an image with the team’s helmet design.
+ CarPlay displays logo information prominently for each team in the Now Playing interface.
+
+ Create two `CPNowPlayingSportsTeamLogo` objects during the creation of sports event-related information for the Now Playing interface.
+ Use the logo objects you create to initialize the ``CPNowPlayingSportsTeam`` objects you use to specify the team information.
  */
 API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingSportsTeamLogo : NSObject <NSSecureCoding>
 
 /**
- Initialize a team logo with an image representation of this team.
- Provide an image no larger than 350x350; larger images will be resized down.
+ Creates a logo object using a team-specific image.
+
+ - Parameters:
+     - teamLogo: The official logo of the team. Specify an image that is 350 by 350 points in size. This method resizes
+        larger or smaller images to fit the expected size.
+ - Returns: An initialized logo object.
+
+ If the team doesn’t have an official logo, use the ``CPNowPlayingSportsTeamLogo/init(teamInitials:)`` method to
+ specify the team’s initials instead.
  */
 - (instancetype)initWithTeamLogo:(UIImage *)teamLogo;
 
 /**
- If no team logo image is available, initialize a team logo
- with an abbreviation or initialism for this team.
- 
- A maximum of 3 characters may be displayed for the team initials.
+ Creates a logo object using the team’s initials or the official abbreviation of the team name.
+
+ - Parameters:
+     - teamInitials: An abbreviation of the team name. If the team name has an official abbreviation in the league, specify that abbreviation.
+        Otherwise, specify the team’s initials. Specify no more than three characters in this string. If your string contains more
+        than three characters, this method uses only the first three.
+ - Returns: An initialized logo object.
+
+ Use this initializer when you don’t have relevant artwork to display for the team’s logo.
  */
 - (instancetype)initWithTeamInitials:(NSString *)teamInitials;
 
 /**
- A team logo image for this team.
+ The image with the team’s logo.
+
+ This property contains an image that is 350 by 350 points in size. If you initialize the logo object with the team’s initials, this property is `nil`.
  */
 @property (nonatomic, copy, nullable, readonly) UIImage *logo;
 
 /**
- An abbreviation or initialism for this team, used only if
- no logo image is available for this team.
+ The team’s initials or official team-name abbreviation.
+
+ This property contains only the first three characters of the string you specify at initialization time.
+ If you initialize the logo object with an image, this property is `nil`.
  */
 @property (nonatomic, copy, nullable, readonly) NSString *initials;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	2026-11-23 18:18:37
@@ -15,37 +15,83 @@
 
 @class CPNowPlayingTemplate;
 
+/**
+ Methods for responding to interactions with buttons in the Now Playing template.
+
+ If you enable the Album Artist or Up Next button in the Now Playing interface, use this protocol to respond to interactions with
+ those buttons. Implement this protocol in one of your app’s custom objects, and register the object as an observer using the
+ ``CPNowPlayingTemplate/add(_:)`` method of ``CPNowPlayingTemplate``. For each of the protocol’s methods,
+ provide a response when someone interacts with the button. For example, when someone selects the Album Artist
+ button, update your app’s interface to display the artist information for the currently playing item.
+ */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @protocol CPNowPlayingTemplateObserver <NSObject>
 @optional
 
 /**
- The user has selected the Up Next button on the now playing template. Your application
- should push a new template displaying the list of upcoming or queued content.
+ Tells the delegate that someone wants to view the Up Next content.
+
+ - Parameters:
+   - nowPlayingTemplate: The Now Playing template that originated the request.
+
+ In your implementation of this method, push a ``CPListTemplate`` object onto your interface and fill it with the upcoming or
+ queued content. Don’t push other types of templates.
  */
 - (void)nowPlayingTemplateUpNextButtonTapped:(CPNowPlayingTemplate *)nowPlayingTemplate;
 
 /**
- The user has selected the album/artist button on the now playing template. Your application
- should push a new template displaying the content appearing in this container (album, playlist, or show).
+ Tells the delegate that someone wants to view album artist information.
+
+ - Parameters:
+   - nowPlayingTemplate: The Now Playing template that originated the request.
+
+ In your implementation of this method, present or push a new template to display content for the current album, playlist, or podcast.
  */
 - (void)nowPlayingTemplateAlbumArtistButtonTapped:(CPNowPlayingTemplate *)nowPlayingTemplate;
 
 @end
 
+/**
+ A shared system template that shows the currently selected audio content and offers controls to manage playback.
+
+ Apps that play audio or video content update the `CPNowPlayingTemplate` to reflect their current and queued content.
+ When visible, the default template layout shows information about the currently playing item and offers controls for someone
+ to start and stop playback, play the next queued item, and manage other playback-related features. If your app manages sports
+ content, you can change the layout to show team and score information for a live or prerecorded sporting event.
+
+ Access the shared `CPNowPlayingTemplate` from the ``CPNowPlayingTemplate/shared`` property and configure it when
+ your CarPlay app launches. You can push the Now Playing template onto your app’s navigation stack, but the system also displays it
+ in other situations. For example, the Now Playing app shows the interface from the app responsible for the most recently played content.
+ Configuring the template at launch time ensures it’s available when the system needs it. The actual configuration of the template depends
+ on the features you support. If you support the Album Artist or Up Next buttons, call the ``CPNowPlayingTemplate/add(_:)`` method
+ to register an observer to respond to interactions with those buttons.
+
+ To provide the Now Playing interface with information about the media you’re playing, play your media using the types of the
+ <doc://com.apple.documentation/documentation/mediaplayer> and <doc://com.apple.documentation/documentation/avkit>
+ frameworks. Each framework has its own form of Now Playing support, which CarPlay uses to populate the template. For example, a
+ type like <doc://com.apple.documentation/documentation/mediaplayer/mpmusicplayercontroller> manages a queue
+ of songs to play, and communicates the current and next song directly to the Now Playing interface. CarPlay also starts and stops
+ playback and performs other media-related tasks using the framework types.
+
+ When designing your interface hierarchy, you typically don’t push other templates on top of the Now Playing interface. However, if you
+ support the Up Next button, you can push a list template with the queued items on top of the `CPNowPlayingTemplate` type.
+ Don’t push other types of templates.
+
+ > Note: Audio, video, communication, and public safety apps can display the Now Playing template.
+ You can’t use this template from other types of apps.
+ */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPNowPlayingTemplate : CPTemplate
 
 /**
- Access the shared now playing template for your app. Instead of creating your own
- now playing template, you should configure the properties of this shared instance.
- 
- You should present this shared instance when your app needs to present now playing,
- for example in response to the user selecting a playable item.
- 
- When the system needs to present now playing on behalf of your app, it will present
- this shared instance.
+ The shared Now Playing template for you to configure and display.
+
+ Use this property to access the singleton `CPNowPlayingTemplate` object and configure it. At launch time, configure this
+ instance and register an observer to support features like the Album Artist and Up Next button. While your app is running, you
+ can present the template directly from your interface to reflect the currently playing item. For example, if someone plays
+ an album, you might show this interface so the person can monitor playback and see upcoming tracks. The system can also
+ present your app's shared Now Playing interface from the Now Playing app.
  */
 @property (nonatomic, strong, class, readonly) CPNowPlayingTemplate *sharedTemplate;
 
@@ -53,67 +99,101 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
- Add an observer. Observers are notified about now playing template events.
+ Registers an observer to handle events related to the Now Playing interface.
+
+ - Parameters:
+   - observer: An object that implements the ``CPNowPlayingTemplateObserver`` protocol.
+
+ Call this method if your app supports the Album Artist or Up Next buttons in the Now Playing interface. The template directs
+ interactions with these buttons to all registered observers.
  */
 - (void)addObserver:(id <CPNowPlayingTemplateObserver>)observer;
 
 /**
- Remove an observer.
+ Unregisters an observer and stops it from receiving events related to the Now Playing interface.
+
+ - Parameters:
+   - observer: An object you previously registered as an observer.
+
+ Call this method to remove an observer object you previously registered with a call to the ``CPNowPlayingTemplate/add(_:)`` method.
  */
 - (void)removeObserver:(id <CPNowPlayingTemplateObserver>)observer;
 
 /**
- Playback control buttons on the Now Playing screen, like repeat, shuffle, and more.
- 
- Your application may specify a maximum of 5 now playing buttons.
- 
- @discussion Buttons are filled in array order, from the leading side to the trailing side of the screen.
+ Additional app-specific playback controls to display in the lower region of the Now Playing interface.
+
+ This property contains the buttons for any additional features your app supports during playback. The template places the
+ buttons in the lower region of the interface starting at the leading edge, and displays them in the same order as they appear in the array.
+
+ The default value of this property is an empty array. To specify buttons for your interface, call the
+ ``CPNowPlayingTemplate/updateNowPlayingButtons(_:)`` method. For example, you might include buttons to shuffle
+ the queued songs, repeat songs, or change the playback rate.
  */
 @property (nonatomic, strong, readonly) NSArray<__kindof CPNowPlayingButton *> *nowPlayingButtons;
 
 /**
- A Boolean value indicating whether the "Up Next" button on the upper right of a Now Playing view is enabled.
+ A Boolean value that indicates whether the Now Playing interface displays the Up Next button.
 
- @discussion Set the value of this property to @c YES to enable the button.
- 
- Defaults to NO.
+ When the value of this property is `true`, the Now Playing interface displays an Up Next button in the upper-right corner of the
+ Now Playing interface. This button provides access to content that’s queued and ready for playback. The default value of this
+ property is `false`.
+
+ If you set this property to `true`, add an observer object to the Now Playing template. When someone taps the Up Next button,
+ the template calls your observer’s  ``CPNowPlayingTemplateDelegate/nowPlayingTemplateUpNextButtonTapped(_:)``
+ method to notify you of the interaction.
  */
 @property (nonatomic, assign, getter=isUpNextButtonEnabled) BOOL upNextButtonEnabled;
 
 /**
- A Boolean value indicating whether the mini player is allowed to appear.
+ A Boolean value that indicates whether the app supports the mini-player interface.
 
- @discussion Set the value of this property to @c NO to hide the mini player.
-
- Defaults to YES.
+ When the Now Playing template isn’t visible, the system adds a mini-player interface to the navigation bar of your app’s other templates.
+ This interface summarizes the currently playing content and offers a way to start and stop playback, change tracks, and navigate back
+ to the Now Playing interface. If your app has its own compact interface for currently playing content, you can set this property to
+ `false` to disable the system-provided miniature interface. The default value of this property is `true`, which displays the mini-player
+ interface in your other templates.
  */
 @property (nonatomic, assign) BOOL allowsMiniPlayer API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(tvos);
 
 /**
- If your template elects to display the "Up Next" button, you may optionally specify a string
- indicating the title for the up next button. If no title is specified, a default system title
- will be used.
- 
- @see -[CPNowPlayingTemplate upNextButtonEnabled].
+ The text to display in the Up Next button.
+
+ Set this property to the text you want to display in the Up Next button of the Now Playing interface. When the
+ ``CPNowPlayingTemplate/isUpNextButtonEnabled`` property is `true`, the system displays the button and sets its title to
+ the provided text. If you don’t specify a value for this property, the system supplies a default value for the button title.
  */
 @property (nonatomic, copy) NSString *upNextTitle;
 
 /**
- A Boolean value indicating whether the string that displays the album and artist above the playback controls should be a tappable button
- 
- @discussion Set the value of this property to @c YES to enable the button.
- 
- Defaults to NO.
+ A Boolean value that indicates whether the album and artist information is a tappable button.
+
+ The Now Playing interface displays album and artist information above the playback controls. When the value of this property is `true`,
+ the interface displays this information using a button that makes the content interactive. When the value of this property is `false`,
+ the system displays the album and artist information as static text. The default value of this property is `false`.
+
+ If you set this property to `true`, add an observer object to the Now Playing template. When someone taps the Up Next button, the
+ template calls your observer’s  ``CPNowPlayingTemplateDelegate/nowPlayingTemplateAlbumArtistButtonTapped(_:)``
+ method to notify you of the interaction.
  */
 @property (nonatomic, assign, getter=isAlbumArtistButtonEnabled) BOOL albumArtistButtonEnabled;
 
 /**
- Update the buttons displayed in this Now Playing template.
+ Updates the app-specific playback controls that appear in the lower region of the Now Playing interface.
+
+ - Parameters:
+   - nowPlayingButtons: The array of buttons to display. Specify a maximum of five buttons in this array, and specify the
+        buttons in the order you want them to appear.
+
+ The template arranges the buttons in the same order as they appear in the array, starting from the leading edge of the interface.
  */
 - (void)updateNowPlayingButtons:(NSArray <__kindof CPNowPlayingButton *> *)nowPlayingButtons;
 
 /**
- The currently-active now playing mode. See @c CPNowPlayingMode.
+ The type that determines the layout of the Now Playing interface.
+
+ The default value of this property is the ``CPNowPlayingMode/default`` type, which configures the Now Playing interface to
+ display audio-related content. To change the interface layout, assign a different type to this property. For example, to display sports
+ information, assign a ``CPNowPlayingModeSports`` type with the information you want to display.
  */
 @property (nonatomic, strong, nullable) CPNowPlayingMode *nowPlayingMode API_AVAILABLE(ios(18.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos);
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPPlaybackConfiguration.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPPlaybackConfiguration.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPPlaybackConfiguration.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPPlaybackConfiguration.h	2026-11-23 18:18:37
@@ -13,75 +13,165 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- The style of media presentation shown after selecting the item.
+ Constants that specify the presentation style for the media of a selected item.
+
+ These constants specify the presentation style to apply to media items in a list when someone selects them. The system can
+ present system media interfaces automatically in response to interactions. For example, when someone selects an audio item,
+ the system can show your app’s Now Playing interface and configure it to display the item. If you prefer to present your app’s
+ media interface, choose the ``CPPlaybackConfiguration/Presentation/none`` option and configure the interface
+ using your custom code.
  */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 typedef NS_ENUM(NSInteger, CPPlaybackPresentation) {
+    /**
+     An option to handle media selections from your app.
+
+     When someone selects an item, the system doesn’t provide an automatic response. Use your app’s handler code to
+     display the appropriate interface and begin playback of the item.
+     */
     CPPlaybackPresentationNone = 0, // Playback will not present directly from selection of this item
+    
+    /**
+     An option to display the Now Playing interface automatically and configure it with the item.
+
+     When someone selects the item, the system automatically displays your app’s shared ``CPNowPlayingTemplate`` object.
+     You don't need to push the ``CPNowPlayingTemplate`` object programmatically from your app when someone selects the item.
+     */
     CPPlaybackPresentationAudio,    // Show now playing
+    
+    /**
+     An option to display the system video player automatically if it’s available and supported.
+
+     If video playback isn’t available, the system displays your app’s shared ``CPNowPlayingTemplate`` instead. You don't need to push the
+     ``CPNowPlayingTemplate`` object programmatically from your app in response to the item’s selection.
+     */
     CPPlaybackPresentationVideo     // Present video if available, otherwise show now playing
 } NS_SWIFT_NAME(CPPlaybackConfiguration.Presentation);
 
 /**
- The playback action to perform on the item.
+ The action to perform when someone selects the item.
+
+ These constants specify the automatic actions the system can take when someone selects media items in a list. These actions
+ offer a convenient way to start, stop, or restart playback of an item when someone selects it in your app’s interface. If you prefer
+ to handle these actions yourself, choose the ``CPPlaybackConfiguration/Action/none`` option and use your app’s
+ code to manage playback.
  */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 typedef NS_ENUM(NSInteger, CPPlaybackAction) {
+    /// An option to do nothing when someone selects the item.
     CPPlaybackActionNone = 0,   // No representation of playback action for this item
+    
+    /// An option to start or resume playback.
     CPPlaybackActionPlay,       // Start or resume playback
+    
+    /// An option to pause playback.
     CPPlaybackActionPause,      // Pause playback
+    
+    /// An option to start playback of the item from the beginning.
     CPPlaybackActionReplay      // Replay content from the beginning
 } NS_SWIFT_NAME(CPPlaybackConfiguration.Action);
 
 /**
- @c CPPlaybackConfiguration represents the playback status of the media content that is represented by template items.
- @note The preferred presentation of playback may be used to prepare the system for playback of that content.
+ Media metadata you add to audio or video items to support automatic system behaviors.
+
+ When your app displays audio or video content in a list, create `CPPlaybackConfiguration` objects for your list’s rows
+ and row elements to enable automatic system behaviors. Specifically, the system can display playback progress as part of
+ your row or row element’s content. When someone interacts with the item, the system can also display the relevant system
+ interface and automatically start playing the media item. Specify the behaviors you want individually for each item in your list.
+
+ Create an instance of this class for each row or row element in your interface that contains playable audio or video content.
+ For each instance you create, enable the behaviors you want and assign the instance to the ``CPPlayableItem/playbackConfiguration``
+ property of the item. You can assign playback configuration objects to ``CPListItem`` objects, to instances of the
+ system-defined ``CPListImageRowItem`` subclasses, and to the ``CPListTemplateDetailsHeader`` type. If you don’t provide
+ a `CPPlaybackConfiguration` object for an item, the system doesn’t provide any automatic behaviors for it.
+ 
+ > Note: To determine if video playback is available, check the ``CPSessionConfiguration/videoPlaybackSupported`` property
+ of the session configuration object.
  */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPPlaybackConfiguration : NSObject <NSCopying, NSSecureCoding>
 
 /**
-Initialize a description of the playable media content that is represented by template items.
+ Creates a playback configuration object with the specified presentation style, playback action, and media details.
 
-@note Video presentation may be unsupported for this session  (see `-[CPSessionConfiguration videoPlaybackSupported]`) or may be unavailable due to playback policy.
-
-@param preferredPresentation The preferred style of media presentation shown after selecting the item.
-@param playbackAction The playback action to perform on this item, such as play, pause, or replay.
-@param elapsedTime The elapsed playback time as a CMTime value.
-@param duration The total duration of the media content as a CMTime value. Provide 0 if the duration of the content is unknown or unavailable, for example in live-streaming content.
-*/
+ - Parameters:
+     - preferredPresentation: The preferred way to present the media when someone selects it. The system can configure a playback
+        interface automatically, or you can present the interface yourself.
+     - playbackAction: The action to take when someone selects the item.
+     - elapsedTime: The elapsed playback time for the media. This parameter indicates at which point to start playing the media.
+     - duration: The duration of the media content in seconds. Specify `0` if the duration is unknown or unavailable. For example,
+        you might specify `0` for live-streaming content.
+ - Returns: An initialized configuration object.
+ */
 - (instancetype)initWithPreferredPresentation:(CPPlaybackPresentation)preferredPresentation
                                playbackAction:(CPPlaybackAction)playbackAction
                                   elapsedTime:(CMTime)elapsedTime
                                      duration:(CMTime)duration API_AVAILABLE(ios(26.4));
 
 /**
- The style of media presentation shown after selecting the item.
+ The preferred presentation behavior when someone selects the media item.
+
+ When someone selects a media item, this property tells the system whether to update the app’s interface automatically to reflect
+ the selection. For example, when someone selects an audio file, the system can display the app’s shared ``CPNowPlayingTemplate``
+ interface automatically. If the value of this property is ``CPPlaybackConfiguration/Presentation/none``, the system
+ doesn’t provide any automatic behavior and your app is responsible for updating its interface.
  */
 @property(nonatomic, assign, readonly) CPPlaybackPresentation preferredPresentation API_AVAILABLE(ios(26.4));
 
 /**
- The playback action to perform on this item, such as play, pause, or replay.
+ The action to perform on the media item when someone selects it.
+
+ When someone selects an item, this property tells the system whether to begin playing the item. You can direct the system to play or
+ pause the item, play the item from the beginning, or do nothing.
  */
 @property (nonatomic, assign, readonly) CPPlaybackAction playbackAction API_AVAILABLE(ios(26.4));
 
 /**
- The elapsed playback time as a CMTime value.
+ The elapsed time since the start of playback.
+
+ For a paused item, this value represents the amount of the media file already played. For live-streamed content, this value might
+ represent the amount of time from the beginning of the event or the point at which someone joined the stream. The system uses
+ this value and the value in the ``CPPlaybackConfiguration/duration`` property to determine the playback progress.
  */
 @property (nonatomic, assign, readonly) CMTime elapsedTime API_AVAILABLE(ios(26.4));
 
 /**
- The total duration of the media content as a CMTime value. Provide 0 if the duration of the content is unknown or unavailable, for example in live-streaming content.
+ The duration of the media file in seconds.
+
+ The system uses this value and the value in the ``CPPlaybackConfiguration/elapsedTime`` property to determine the
+ playback progress. If the duration of the media file is unknown or unavailable, the value of this property is `0`. For example, the
+ value is typically `0` for live-streaming content.
  */
 @property (nonatomic, assign, readonly) CMTime duration API_AVAILABLE(ios(26.4));
 
 @end
 
+/**
+ An interface that adds media-based metadata to items with audio or video content.
 
+ In list interfaces, row and row elements adopt this protocol to support audio and video content. This protocol allows items to
+ display playback progress, and it allows the system to perform automatic actions on your app’s behalf. For example, the system
+ can open the appropriate player interface and automatically start playing an item in response to interactions. These behaviors
+ improve the experience of viewing media in CarPlay and minimize the amount of code you need to provide.
+
+ Don’t adopt this protocol in custom types you define. The system uses this protocol only with the following types:
+
+ * ``CPListItem``
+ * ``CPListImageRowItem``
+ * ``CPListTemplateDetailsHeader``
+
+ When creating a list interface with the above items, configure the playback configuration data for each item. This data includes
+ the item’s duration and elapsed time. It also includes the actions you want the system to perform automatically.
+ */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @protocol CPPlayableItem <NSObject>
 
+/**
+ The media-related metadata to associate with the item.
+
+ Assign a value to this property to associate media-related metadata with an item. The default value of this property is `nil`.
+ */
 @property (nonatomic, copy, nullable) CPPlaybackConfiguration *playbackConfiguration API_AVAILABLE(ios(26.4));
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2026-11-23 18:18:37
@@ -10,49 +10,172 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ The types of interfaces to which a vehicle can limit access.
+
+ A vehicle might limit access to specific features for safety reasons or to support vehicle constraints. For example, a
+ vehicle might limit access to virtual keyboards when the vehicle is in motion. A ``CPSessionConfiguration``
+ object reports these limitations in its ``CPSessionConfiguration/limitedUserInterfaces`` property,
+ which stores a bitmask of the available constants.
+ */
 typedef NS_OPTIONS(NSUInteger, CPLimitableUserInterface) {
+    /// A type that indicates the vehicle limits the display of virtual keyboards.
     CPLimitableUserInterfaceKeyboard        = 1 << 0,
+    
+    /// A type that indicates the vehicle limits the number of items you can display in lists.
     CPLimitableUserInterfaceLists           = 1 << 1,
-} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
 
 typedef NS_OPTIONS(NSUInteger, CPContentStyle) {
     CPContentStyleLight = 1 << 0,
     CPContentStyleDark  = 1 << 1,
-} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
 
 @protocol CPSessionConfigurationDelegate;
 
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+/**
+ An object that keeps you informed of changes to the CarPlay environment.
+
+ A `CPSessionConfiguration` object provides your app with the current configuration of the CarPlay environment.
+ When building a CarPlay app, use the information in this object to make decisions about what content to display and
+ how to display it. For example, you might disable your app’s video features if the ``supportsVideoPlayback``
+ property is `false`.
+
+ Create an instance of `CPSessionConfiguration` when your app starts and use it to get the current values. When
+ instantiating this type, you also provide a custom delegate object to respond to subsequent environment changes.
+ Define this type in your code and use the methods of the ``CPSessionConfigurationDelegate`` protocol to
+ receive the updated values. Keep a strong reference to the `CPSessionConfiguration` object and your
+ custom delegate object while your app runs.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos)
 @interface CPSessionConfiguration : NSObject
 
+/**
+ Configures a session configuration with the custom delegate object you provide.
+
+ - Parameters:
+     - delegate: A custom type you use to handle subsequent changes to environment values.
+ - Returns: A new session configuration object with the specified delegate.
+ */
 - (instancetype)initWithDelegate:(id <CPSessionConfigurationDelegate>)delegate NS_DESIGNATED_INITIALIZER;
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
-// A bitmask of what type of user interfaces are limited
+/**
+ A bitmask of the interface restrictions that currently apply to your app.
+
+ Use this property to determine which interface features are unavailable or limited. A vehicle might limit interface features
+ for safety reasons or to support vehicle constraints. For example, a vehicle might prevent an app from displaying a keyboard
+ while the vehicle is in motion. The following example shows how to check for the available features from a delegate method:
+
+ @TabNavigator {
+     @Tab("Swift") {
+         ```swift
+         func sessionConfiguration(_ sessionConfiguration: CPSessionConfiguration,
+                                                    limitedUserInterfacesChanged limitedUserInterfaces: CPLimitableUserInterface) {
+             let hasKeyboard = limitedUserInterfaces.contains(.keyboard)
+             // Do something with the value.
+         }
+         ```
+     }
+     @Tab("Objective-C") {
+         ```objc
+         - (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration limitedUserInterfacesChanged:(CPLimitableUserInterface)limitedUserInterfaces {
+             Boolean hasKeyboard = limitedUserInterfaces & CPLimitableUserInterfaceKeyboard;
+             // Do something with the value.
+         }
+         ```
+     }
+ }
+ */
 @property (nonatomic, readonly) CPLimitableUserInterface limitedUserInterfaces;
 
-// The current content style suggested by the connected CarPlay system.
-@property (nonatomic, readonly) CPContentStyle contentStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+/**
+ The preferred interface style for your app’s content.
 
+ The value in this property tells you whether to render your app using a light or dark style. A vehicle might set
+ the value in this property based on ambient light levels and update the value as the levels change.
+ */
+@property (nonatomic, readonly) CPContentStyle contentStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
+
+/**
+ The custom object you use to handle changes to environment values.
+
+ This property stores the object you provide at initialization time, but you can change it later if needed. When environment
+ values change, the ``CPSessionConfiguration`` object responds by calling the methods of the object in this property.
+ */
 @property (nonatomic, weak) id<CPSessionConfigurationDelegate> delegate;
 
 /**
- The connected CarPlay system supports video playback.
- @note Video playback will remain supported throughout the session but the availability of video playback may change at any time.
+ A Boolean value that indicates whether CarPlay supports playing video content.
+
+ Use this property to determine when to enable your app’s video playback interface. The value of this property doesn’t
+ change while your app runs. If a vehicle supports video playback, that support remains available throughout the
+ current session. However, the system might disable the rendering of video content to ensure the safe operation of the vehicle.
+ For example, the vehicle might play only the audio portion of a video while it's in motion.
  */
 @property (nonatomic, readonly) BOOL supportsVideoPlayback API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
 
 @end
 
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+/**
+ Methods you use to respond to changes in the CarPlay environment.
+
+ Implement this protocol in the custom delegate object you create and assign to a ``CPSessionConfiguration`` object.
+ When the CarPlay environment changes, the session configuration reports the changes to the methods of this protocol.
+ For example, vehicles typically disable keyboard input when the vehicle starts moving and reenable it when the vehicle
+ parks. Use your implementations of these methods to update your app’s interface.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @protocol CPSessionConfigurationDelegate <NSObject>
 
 @optional
-// This delegate is called whenever the types of limited user interfaces have changed.
+
+/**
+ Tells the delegate about changes to the availability of interface features.
+
+ - Parameters:
+     - sessionConfiguration: The session configuration object that reports the change.
+     - limitedUserInterfaces: The new set of limited user interfaces. Use this value to determine which features to enable or
+    disable in your app. For example, if this value contains the ``CPLimitableUserInterface/keyboard`` value, don’t
+    display any templates that show a virtual keyboard.
+
+ The following example shows how to determine if keyboard interfaces are supported.
+
+ @TabNavigator {
+     @Tab("Swift") {
+         ```swift
+         func sessionConfiguration(_ sessionConfiguration: CPSessionConfiguration,
+                                                    limitedUserInterfacesChanged limitedUserInterfaces: CPLimitableUserInterface) {
+             let hasKeyboard = limitedUserInterfaces.contains(.keyboard)
+             // Do something with the value.
+         }
+         ```
+     }
+     @Tab("Objective-C") {
+         ```objc
+         - (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration limitedUserInterfacesChanged:(CPLimitableUserInterface)limitedUserInterfaces {
+             Boolean hasKeyboard = limitedUserInterfaces & CPLimitableUserInterfaceKeyboard;
+             // Do something with the value.
+         }
+         ```
+     }
+ }
+ */
 - (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration limitedUserInterfacesChanged:(CPLimitableUserInterface)limitedUserInterfaces;
-- (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration contentStyleChanged:(CPContentStyle)contentStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/**
+ Tells the delegate about changes to the interface’s appearance.
+
+ - Parameters:
+     - sessionConfiguration: The session configuration object that reports the change.
+     - contentStyleChanged: The new content style to apply to your interface.
+
+ Use this method to toggle your interface between a light or dark style. When the ambient light levels change, a vehicle
+ might update this value to ensure content on the center display remains easy to see.
+ */
+- (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration contentStyleChanged:(CPContentStyle)contentStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, visionos) API_UNAVAILABLE(macos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSportsOverlay.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSportsOverlay.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSportsOverlay.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSportsOverlay.h	2026-11-23 18:18:37
@@ -13,34 +13,58 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- A sports overlay that displays left and right team information.
+ A type that displays sporting event details on top of a thumbnail image.
+
+ Use a `CPSportsOverlay` object to place the score and details from a sporting event on top of the main image in a
+ ``CPThumbnailImage`` object. Sports apps use this overlay to show multiple game scores in the rows of a list interface.
+ For example, the app might display division matches in a row and use row elements to show the current scores of games in that division.
+
+ You can add a `CPSportsOverlay` object to a thumbnail image at any time. CarPlay places the overlay content on the
+ bottom half of the thumbnail image. Add a sports overlay to a thumbnail image close to the start of a match. When the match
+ ends, remove the overlay after a reasonable delay to give someone time to see the final score. For example, remove the overlay
+ an hour after the match finishes.
  */
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPSportsOverlay : NSObject <NSSecureCoding>
 
 /**
- Initialize a sports overlay with left and right team objects.
+ Creates a now playing mode object configured with the specified team and sporting event information.
 
- @param leftTeam The left team information.
- @param rightTeam The right team information.
+ - Parameters:
+     - leftTeam: The visiting team information. CarPlay displays this information on the left side of the thumbnail image.
+     - rightTeam: The home team information. CarPlay displays this information on the right side of the thumbnail image.
+     - eventStatus: The current state of the sports event. Specify the event clock information and event-specific details.
+ - Returns: An initialized sports overlay object.
+
+ After creating the overlay object, initialize a ``CPThumbnailImage`` object with it or assign it to the thumbnail image’s
+ ``CPThumbnailImage/sportsOverlay`` property.
  */
 - (instancetype)initWithLeftTeam:(CPNowPlayingSportsTeam *)leftTeam
                        rightTeam:(CPNowPlayingSportsTeam *)rightTeam
                      eventStatus:(nullable CPNowPlayingSportsEventStatus *)eventStatus API_AVAILABLE(ios(26.4));
 
 /**
- The left team information.
+ Team-specific details to display in the left-bottom portion of the thumbnail image.
+
+ This property contains information about the team, including its name, logo artwork, and the number of points the team scored. Typically, the
+ visiting team appears on the left side of the element and the home team appears on the right side.
  */
 @property (nonatomic, strong, readonly) CPNowPlayingSportsTeam *leftTeam API_AVAILABLE(ios(26.4));
 
 /**
- The right team information.
+ Team-specific details to display in the right-bottom portion of the thumbnail image.
+
+ This property contains information about the team, including its name, logo artwork, and the number of points the team scored. Typically, the
+ visiting team appears on the left side of the element and the home team appears on the right side.
  */
 @property (nonatomic, strong, readonly) CPNowPlayingSportsTeam *rightTeam API_AVAILABLE(ios(26.4));
 
 /**
- The event status label.
+ Match details to display in the bottom center of the thumbnail image.
+
+ Use this property to get details about the playing of the sports event. For example, a baseball game might display the inning number,
+ the current runner positions, the number of outs, and the number of balls and strikes for the current batter.
  */
 @property (nonatomic, strong, readonly, nullable) CPNowPlayingSportsEventStatus *eventStatus API_AVAILABLE(ios(26.4));
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationInstrumentClusterScene.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationInstrumentClusterScene.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationInstrumentClusterScene.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationInstrumentClusterScene.h	2026-11-23 18:18:37
@@ -12,6 +12,44 @@
 NS_ASSUME_NONNULL_BEGIN
 @class CPTemplateApplicationInstrumentClusterScene;
 
+/**
+ The methods for responding to the life cycle events in your app's instrument cluster scene.
+
+ This protocol defines methods that CarPlay calls when it connects or disconnects an instrument cluster scene, as well
+ as a method for updating the style of your interface. Adopt this protocol in one of your app’s custom types and use
+ its methods to implement the expected behaviors. Your delegate object is responsible for setting up the instrument
+ cluster content and handling any cleanup when the scene closes.
+
+ After you adopt this protocol in a custom type, you don’t instantiate that type directly. Instead, you specify the name
+ of that type in your app’s scene manifest along with rest of your app’s scene information. In a vehicle that supports
+ instrument cluster content, CarPlay instantiates the scene and your delegate type at appropriate times using the
+ information in the scene manifest. The following example shows the keys and values for an instrument cluster scene.
+ The `MyInstrumentClusterSceneDelegate ` string is the name of an app-specific type that implements this protocol.
+
+ ```plist
+ <key>CPSupportsInstrumentClusterNavigationScene</key>
+ <bool>YES</bool>
+ <key>CPTemplateApplicationInstrumentClusterSceneSessionRoleApplication</key>
+ <array>
+     <dict>
+         <!-- Specify the name of the scene class. -->
+         <key>UISceneClassName</key>
+         <string> CPTemplateApplicationInstrumentClusterScene </string>
+         <key>UISceneConfigurationName</key>
+         <string>MyInstrumentClusterSceneConfiguration</string>
+         <key>UISceneDelegateClassName</key>
+         <string>MyInstrumentClusterSceneDelegate</string>
+     </dict>
+ </array>
+ ```
+
+ When CarPlay connects a new scene to your app, use the information in the ``CPInstrumentClusterController`` to
+ configure your instrument cluster interface. The controller object contains the window you use to display your content
+ and additional properties to consider when building your content.
+
+ For information about how to specify your app’s scene manifest, see
+ <doc://com.apple.documentation/documentation/uikit/specifying-the-scenes-your-app-supports>.
+ */
 API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(macos, watchos, tvos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @protocol CPTemplateApplicationInstrumentClusterSceneDelegate <UISceneDelegate>
@@ -19,37 +57,114 @@
 @optional
 
 /**
- The instrument cluster navigation scene has connected.
+ Tells the delegate that CarPlay added an instrument cluster scene to your app.
+
+ - Parameters:
+   - templateApplicationInstrumentClusterScene: The instrument cluster scene that CarPlay added.
+   - instrumentClusterController: The object you use to manage the scene’s interface. This type contains the
+    scene’s window in its ``CPInstrumentClusterController/instrumentClusterWindow`` property.
+
+ CarPlay calls this method when it adds an instrument cluster scene to your app. The object in the `instrumentClusterController`
+ parameter provides a window you can use to install your custom content and details about additional content to show. Set the
+ <doc://com.apple.documentation/documentation/uikit/uiwindow/rootviewcontroller> property of this window
+ to the view controller you use to manage the content. Present your content using the scene’s suggested interface style,
+ which can get from the scene’s ``CPTemplateApplicationInstrumentClusterScene/contentStyle`` property.
  */
 - (void)templateApplicationInstrumentClusterScene:(CPTemplateApplicationInstrumentClusterScene *)templateApplicationInstrumentClusterScene didConnectInstrumentClusterController:(CPInstrumentClusterController *)instrumentClusterController;
 
 /**
- The instrument cluster navigation scene has connected.
+ Tells the delegate about the removal of an instrument cluster scene from your app.
+
+ - Parameters:
+   - templateApplicationInstrumentClusterScene: The scene that CarPlay disconnected from your app.
+   - didDisconnectInstrumentClusterController: The controller you used to manage the interface for the scene.
+
+ When CarPlay disconnects an instrument cluster scene from your app, it calls this method so you can perform any app-specific cleanup.
  */
 - (void)templateApplicationInstrumentClusterScene:(CPTemplateApplicationInstrumentClusterScene *)templateApplicationInstrumentClusterScene didDisconnectInstrumentClusterController:(CPInstrumentClusterController *)instrumentClusterController;
 
 /**
- The CarPlay system suggested content style for this scene has changed.
+ Tells your app that the suggested content style for this scene changed.
+
+ - Parameters:
+     - contentStyle: The new content style to apply to your instrument cluster interface.
+
+ Refresh your instrument cluster interface as needed to match the specified content style. For more information about managing interface
+ style changes for your content, see <doc://com.apple.documentation/documentation/uikit/supporting-dark-mode-in-your-interface>.
  */
 - (void)contentStyleDidChange:(UIUserInterfaceStyle)contentStyle;
 
 @end
 
+/**
+ A CarPlay scene that presents navigation-related instructions in the vehicle’s instrument display.
+
+ A `CPTemplateApplicationInstrumentClusterScene` object manages the content that appears in a vehicle’s instrument
+ cluster display. When you implement a navigation app, add support for this scene type to your app and use it to display
+ navigation-related details. For example, you might use it to display upcoming maneuvers, arrival times, or other information.
+ The scene provides the interface controller you use to display your content and reports scene-related events to its associated delegate object.
+
+ You don’t create a `CPTemplateApplicationInstrumentClusterScene ` object directly. Instead, you specify the type name
+ in your app’s scene manifest along with other information about the scene such as the type of its associated delegate object. In a vehicle
+ with an instrument cluster display, CarPlay instantiates the scene and delegate types at appropriate times using the information in
+ the scene manifest. The following example shows the keys and values for an instrument cluster scene. The
+ <doc://com.apple.documentation/documentation/bundleresources/information-property-list/uiapplicationscenemanifest/uisceneconfigurations/cptemplateapplicationinstrumentclusterscenesessionroleapplication/uisceneclassname>
+ key contains the name of this scene class. The
+ <doc://com.apple.documentation/documentation/bundleresources/information-property-list/uiapplicationscenemanifest/cpsupportsinstrumentclusternavigationscene>
+ key tells CarPlay that your app supports this type of scene.
+
+ ```plist
+ <key>CPSupportsInstrumentClusterNavigationScene</key>
+ <bool>YES</bool>
+ <key>CPTemplateApplicationInstrumentClusterSceneSessionRoleApplication</key>
+ <array>
+     <dict>
+         <!-- Specify the name of the scene class. -->
+         <key>UISceneClassName</key>
+         <string> CPTemplateApplicationInstrumentClusterScene </string>
+         <key>UISceneConfigurationName</key>
+         <string>MyInstrumentClusterSceneConfiguration</string>
+         <key>UISceneDelegateClassName</key>
+         <string>MyInstrumentClusterSceneDelegate</string>
+     </dict>
+ </array>
+ ```
+
+ At the start of a session, the system delivers a ``CPInstrumentClusterController`` object to the delegate’s
+ ``CPTemplateApplicationSceneDelegate/instrumentClusterControllerDidConnect(_:)`` method. You can also retrieve
+ this object from the scene’s ``CPTemplateApplicationScene/instrumentClusterController `` property at any time.
+ Use this controller object to present the instrument cluster content.
+ */
 API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPTemplateApplicationInstrumentClusterScene : UIScene
 
 /**
- The delegate for a CPTemplateApplicationInstrumentClusterScene must conform to the CPTemplateApplicationInstrumentClusterSceneDelegate protocol.
+ The custom object you provide to handle scene’s life-cycle events.
+
+ The scene’s delegate object serves as the entry point to your CarPlay app and handles high-level interactions involving the scene.
+ The delegate is a custom type you define in your app and associate with your scene in the scene manifest of your app’s
+ information property list file. When launching your CarPlay app, the system instantiates your delegate type and places the
+ resulting object in this property.
  */
 @property (nullable, nonatomic, strong) id<CPTemplateApplicationInstrumentClusterSceneDelegate> delegate;
 
 /**
- The instrumentClusterController object for this scene.
+ The controller object you use to present your map content in the instrument cluster.
+
+ This property contains the interface controller you use to build your app’s instrument-cluster interface. CarPlay apps use a
+ template-based approach to presenting content, which automatically adapts your interface to different vehicles and display
+ sizes. Each template contains the data to display and the expected presentation style. The interface controller creates the
+ views necessary to display that content in the instrument cluster.
  */
 @property (nonnull, nonatomic, strong, readonly) CPInstrumentClusterController *instrumentClusterController;
 
 /**
- The current content style for this scene suggested by the connected CarPlay system.
+ The current interface style for the instrument-cluster content.
+
+ This property indicates whether your app displays instrument-cluster content using a light, dark, or unspecified appearance.
+ The vehicle settings define the style, which can change while CarPlay is active. When the style changes, CarPlay reports the
+ change to the ``CPTemplateApplicationInstrumentClusterSceneDelegate/contentStyleDidChange(_:)``
+ method of the scene’s delegate object.
  */
 @property (nonatomic, readonly) UIUserInterfaceStyle contentStyle;
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h	2026-11-23 18:18:37
@@ -13,6 +13,45 @@
 
 @class CPTemplateApplicationScene;
 
+/**
+ Methods for responding to  life-cycle events in your app's scene.
+
+ This protocol defines methods that CarPlay calls when it connects or disconnects a scene, as well as methods for responding
+ to specific interactions with your interface. Adopt this protocol in one of your app’s custom types and use its methods to
+ implement the expected behaviors. Your delegate object is responsible for setting up your app’s initial interface and handling
+ any cleanup when the scene closes.
+
+ After you adopt this protocol in a custom type, you don’t instantiate that type directly. Instead, you specify the name of that
+ type in your app’s scene manifest along with rest of the scene information. When someone launches your app, CarPlay instantiates
+ the scene and your delegate type using the information in the scene manifest. The following example shows the keys and
+ values from an app’s main CarPlay scene. The `MyCarPlaySceneDelegate` string is the name of an app-specific type
+ that implements this protocol.
+
+ ```plist
+ <key>CPTemplateApplicationSceneSessionRoleApplication</key>
+ <array>
+     <dict>
+         <key>UISceneClassName</key>
+         <string>CPTemplateApplicationScene</string>
+         <key>UISceneConfigurationName</key>
+         <string>MyCarPlaySceneConfiguration</string>
+         <!-- Specify the name of your scene delegate class. -->
+         <key>UISceneDelegateClassName</key>
+         <string>MyCarPlaySceneDelegate</string>
+     </dict>
+ </array>
+ ```
+
+ At the start of a session, the system delivers a ``CPInterfaceController`` object to your delegate’s
+ ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:)`` or
+ ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:to:)`` method. You can also
+ retrieve this object from the scene’s ``CPTemplateApplicationScene/interfaceController`` property at any time.
+ Use this controller object to present the content for your app’s interface. If you’re creating a navigation app, you also need
+ to present your map content using the scene’s window object.
+
+ For information about how to specify your app’s scene manifest, see
+ <doc://com.apple.documentation/documentation/uikit/specifying-the-scenes-your-app-supports>.
+ */
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @protocol CPTemplateApplicationSceneDelegate <UISceneDelegate>
@@ -20,85 +59,199 @@
 @optional
 
 /**
- The CarPlay screen has connected and is ready to present content.
- 
- Your app should create its view controller and assign it to the @c rootViewController property
- of this window.
- 
- @note The interfaceController object will be strongly retained by the CPTemplateApplicationScene, the delegate does not need to retain it.
- 
- @note This method is provided only for navigation apps; other apps should use the variant that does not provide a window.
+ Tells the delegate that CarPlay added a main scene to your navigation app.
+
+ - Parameters:
+   - templateApplicationScene: The new scene that CarPlay creates.
+   - interfaceController: The object you use to manage the interface for the scene.
+   - window: The window you use to draw your app’s map content.
+
+ CarPlay calls this method when it launches your navigation app and connects a scene. This method is the entry point for your app,
+ and you use it to prepare your app and configure its interface. In your implementation, set the root view controller of the provided
+ `window` object to the view controller object you use to display your custom map content. In addition, set the root template
+ of the provided `interfaceController` object to an instance of the ``CPMapTemplate`` type. CarPlay requires you to
+ install the root template and set the window’s view controller before this method returns.
+
+ > Important: CarPlay calls this method exclusively for navigation apps. If you create a different type of app, implement the
+ ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didDisconnect:from:)`` method
+ instead of this one.
  */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
    didConnectInterfaceController:(CPInterfaceController *)interfaceController
                         toWindow:(CPWindow *)window;
 
 /**
- The CarPlay screen has connected and is ready to present content.
- 
- Your app should create its view controller and assign it to the @c rootViewController property
- of this window.
- 
- @note The interfaceController object will be strongly retained by the CPTemplateApplicationScene, the delegate does not need to retain it.
-  */
+ Tells the delegate that CarPlay added a main scene to your app.
+
+ - Parameters:
+   - templateApplicationScene: The new scene that CarPlay creates.
+   - interfaceController: The object you use to manage the interface for the scene.
+
+ CarPlay calls this method when it connects a new scene to a non-navigation app. This method is an entry point for your app,
+ and you use it to prepare your app’s interface and any other content you need. In your implementation of this method, prepare
+ the root template for your interface and install it using the object in the `interfaceController` parameter. CarPlay requires
+ you to install a root template before this method returns.
+
+ > Important: CarPlay calls this method for all app types except navigation apps. If you create a navigation app,
+ implement the ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:to:)``
+ method instead of this one.
+ */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
    didConnectInterfaceController:(CPInterfaceController *)interfaceController API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- The CarPlay screen has disconnected.
- 
- @note This method is provided only for navigation apps; other apps should use the variant that does not provide a window.
+ Tells the delegate about the removal of a CarPlay scene from your navigation app.
+
+ - Parameters:
+   - templateApplicationScene: The scene that CarPlay disconnects from your app.
+   - interfaceController: The controller you use to manage the interface for the scene.
+   - window: The window you use to draw your app’s map content.
+
+ When CarPlay disconnects a scene from your navigation app, it calls this method so you can perform any app-specific cleanup.
+
+ > Important: CarPlay calls this method exclusively for navigation apps. If you create a different type of app, implement the
+ ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didDisconnectInterfaceController:)`` method
+ instead of this one.
  */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
 didDisconnectInterfaceController:(CPInterfaceController *)interfaceController
                       fromWindow:(CPWindow *)window;
 
 /**
- The CarPlay screen has disconnected.
+ Tells the delegate about the removal of a CarPlay scene from your app.
+
+ - Parameters:
+   - templateApplicationScene: The scene that CarPlay disconnects from your app.
+   - interfaceController: The controller you use to manage the interface for the scene.
+
+ When CarPlay disconnects a scene from your app, it calls this method so you can perform any app-specific cleanup.
+
+ > Important: CarPlay calls this method for all app types except navigation apps. If you create a navigation app, implement the
+ ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didDisconnect:from:)`` method
+ instead of this one.
  */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
 didDisconnectInterfaceController:(CPInterfaceController *)interfaceController API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /**
- If your application posts a @c CPNavigationAlert while backgrounded, a notification banner may be presented to the user.
- If the user taps on that banner, your application will launch on the car screen and this method will be called
- with the alert the user tapped.
+ Tells your navigation app that someone selected a navigation alert while your app was in the background.
+
+ - Parameters:
+   - templateApplicationScene: The active scene.
+   - navigationAlert: The selected navigation alert.
+
+ If your navigation app posts a navigation alert while in the background, CarPlay displays a notification banner on the vehicle
+ display. If the person taps the banner, CarPlay brings your app to the foreground and calls this method.
  */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didSelectNavigationAlert:(CPNavigationAlert *)navigationAlert;
 
 /**
- If your application posts a @c CPManeuver while backgrounded, a notification banner may be presented to the user.
- If the user taps on that banner, your application will launch on the car screen and this method will be called
- with the maneuver the user tapped.
+ Tells your navigation app when someone selects a maneuver while your app is in the background.
+
+ - Parameters:
+   - templateApplicationScene: The active scene.
+   - maneuver: The selected maneuver.
+
+ If your navigation app posts a maneuver while in the background, CarPlay displays a notification banner on the vehicle display.
+ If the person taps the banner, CarPlay brings your app to the foreground and calls this method.
  */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didSelectManeuver:(CPManeuver *)maneuver;
 
 /**
- The CarPlay system suggested content style for this scene has changed.
+ Tells your app that the suggested content style for this scene changed.
+
+ - Parameters:
+     - contentStyle: The new content style to apply to your interface.
+
+ Refresh your app’s interface as needed to match the specified content style. For more information about managing interface
+ style changes for your content, see <doc://com.apple.documentation/documentation/uikit/supporting-dark-mode-in-your-interface>.
  */
 - (void)contentStyleDidChange:(UIUserInterfaceStyle)contentStyle API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos);
 
 @end
 
 
+/**
+ A CarPlay scene that manages your app's interface on the vehicle’s center display.
+
+ The `CPTemplateApplicationScene` class is an extension of the <doc://com.apple.documentation/documentation/uikit/uiscene> type,
+ and it manages an instance of your app’s CarPlay interface. Scenes serve as the main entry point to your CarPlay app. When someone launches
+ your app from their vehicle, CarPlay starts a session and creates your app’s main scene. During the session, use the scene object to
+ retrieve the interface controller you need to create your app’s interface.
+
+ You don’t create a `CPTemplateApplicationScene` object directly. Instead, you specify the type name in your app’s
+ scene manifest, along with other information about the scene such as the type of its associated delegate object. When someone
+ launches your app, CarPlay instantiates the scene and delegate types using the information in the scene manifest. The following
+ example shows the keys and values from an app’s main CarPlay scene. The
+ <doc://com.apple.documentation/documentation/bundleresources/information-property-list/uiapplicationscenemanifest/uisceneconfigurations/cptemplateapplicationinstrumentclusterscenesessionroleapplication/uisceneclassname>
+ key contains the name of this scene class.
+
+ ```plist
+ <key>CPTemplateApplicationSceneSessionRoleApplication</key>
+ <array>
+     <dict>
+         <!-- Specify the name of the scene class. -->
+         <key>UISceneClassName</key>
+         <string>CPTemplateApplicationScene</string>
+         <key>UISceneConfigurationName</key>
+         <string>MyCarPlaySceneConfiguration</string>
+         <key>UISceneDelegateClassName</key>
+         <string>MyCarPlaySceneDelegate</string>
+     </dict>
+ </array>
+ ```
+
+ At the start of a session, the system delivers a ``CPInterfaceController`` object to the delegate’s
+ ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:)`` or
+ ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:to:)`` method. You can also
+ retrieve this object from the scene’s ``CPTemplateApplicationScene/interfaceController`` property at any time.
+ Use this controller object to present the content for your app’s interface. If you’re creating a navigation app, you also need to
+ present your map content using the scene’s window object.
+
+ For information about how to specify your app’s scene manifest, see
+ <doc://com.apple.documentation/documentation/uikit/specifying-the-scenes-your-app-supports>.
+ */
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPTemplateApplicationScene : UIScene
 
 /**
-    The delegate for a CPTemplateApplicationScene must conform to the CPTemplateApplicationSceneDelegate protocol.
+ The custom object you provide to handle scene’s life-cycle events.
+
+ The scene’s delegate object serves as the entry point to your CarPlay app and handles high-level interactions involving the scene.
+ The delegate is a custom type you define in your app and associate with your scene in the scene manifest of your app’s
+ information property list file. When launching your CarPlay app, the system instantiates your delegate type and places
+ the resulting object in this property.
  */
 @property (nullable, nonatomic, strong) id<CPTemplateApplicationSceneDelegate> delegate;
 
 /**
-    The interfaceController object for this scene.
+ The controller object you use to present your app’s interface.
+
+ This property contains the interface controller you use to build the interface for your CarPlay app. CarPlay apps use a
+ template-based approach to presenting content, which insulates you from having to customize your interface for different
+ vehicles and different display sizes. Each template contains the data to display and the expected presentation style.
+ The interface controller creates the views necessary to display that content on the current vehicle’s display.
+
+ All apps use the interface controller in this property to build their interface. If you’re building a navigation app, you present
+ most of your content using this interface controller but also add your custom map content to the scene’s window.
  */
 @property (nonnull, nonatomic, strong, readonly) CPInterfaceController *interfaceController;
 
 /**
-    The CPWindow created for this CPTemplateApplicationScene
+ The window that displays the scene’s content.
+
+ The system uses the scene’s window to manage its content. Navigation apps also use this window to display their custom
+ map content. All other apps use a ``CPInterfaceController`` to present their interface content and don’t use this window.
  */
 @property (nonnull, nonatomic, strong, readonly) CPWindow *carWindow;
 
+/**
+ The current interface style for your app’s content.
+
+ This property indicates whether your app displays content using a light, dark, or unspecified appearance. The vehicle settings
+ define the style, which can change while CarPlay is active. When the style changes, CarPlay reports the change to the
+ ``CPTemplateApplicationSceneDelegate/contentStyleDidChange(_:)`` method of the scene’s delegate object.
+ */
 @property (nonatomic, readonly) UIUserInterfaceStyle contentStyle API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos);
 
 @end
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPThumbnailImage.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPThumbnailImage.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPThumbnailImage.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPThumbnailImage.h	2026-11-23 18:18:37
@@ -9,24 +9,48 @@
 #import <CarPlay/CPSportsOverlay.h>
 #import <UIKit/UIKit.h>
 
+/**
+ An image that can display overlays and metadata on top of the image.
+
+ A `CPThumbnailImage` provides an alternative to a plain image in the rows or header of a list. A thumbnail image contains
+ a base image and optional overlay content. Use the overlays to add a badge to the image, tag it with a specific icon, or
+ display information from a sporting event.
+
+ When creating a list, configure row elements with `CPThumbnailImage` objects if you think you might need overlays later.
+ You can add overlays at creation time or after you create the thumbnail image. For example, a sports app might create thumbnail
+ images for different sports events and update the overlays each time the scores change.
+ */
 NS_ASSUME_NONNULL_BEGIN
 API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 CARPLAY_TEMPLATE_UI_ACTOR
 @interface CPThumbnailImage : NSObject <NSSecureCoding>
 
 /**
- Initialize a thumbnail with an image.
+ Creates a thumbnail with an image object.
 
- @param image The image to display in the thumbnail.
+ - Parameters:
+     - image: The image to display. Get the maximum image size from the ``CPThumbnailImage/maximumImageSize(forAspectRatio:)``
+        method. If you specify a larger or smaller image, this initializer scales the image to the maximum size. When scaling the image,
+        the method retains the image’s width/height aspect ratio if that ratio is greater than `0.5` and less than `1.8`. If the image’s
+        aspect ratio is outside those bounds, the method changes the aspect ratio to the nearest boundary before rescaling.
+ - Returns: An initialized thumbnail image without any overlays.
  */
 - (instancetype)initWithImage:(UIImage *)image API_AVAILABLE(ios(26.4));
 
 /**
- Initialize a thumbnail with a combination of properties.
- 
- @param image The image to display in the thumbnail.
- @param imageOverlay The image overlay for the thumbnail.
- @param sportsOverlay The sports overlay for the thumbnail.
+ Creates a thumbnail with an image object and optional overlays.
+
+ - Parameters:
+     - image: The image to display. Get the maximum image size from the ``CPThumbnailImage/maximumImageSize(forAspectRatio:)``
+        method. If you specify a larger or smaller image, this initializer scales the image to the maximum size. When scaling the image,
+        the method retains the image’s width/height aspect ratio if that ratio is greater than `0.5` and less than `1.8`. If the image’s
+        aspect ratio is outside those bounds, the method changes the aspect ratio to the nearest boundary before rescaling.
+     - imageOverlay: An overlay to display on top of the thumbnail image. Specify `nil` to omit this overlay.
+     - sportsOverlay: A sports overlay to display on top of the thumbnail image. Specify `nil` to omit this overlay.
+ - Returns: An initialized thumbnail image with optional overlays.
+
+ You can combine an image and sports overlay on the same thumbnail image. Sports overlays have a fixed placement for content,
+ but you can customize the placement of an image overlay.
  */
 - (instancetype)initWithImage:(UIImage *)image
                  imageOverlay:(nullable CPImageOverlay *)imageOverlay
@@ -35,29 +59,39 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /**
- The image displayed in the thumbnail.
+ The main image to display.
+
+ This method resizes the image to fit the expected size of row elements. If you assign a new image to this property, make sure the
+ image’s width/height aspect ratio is in the range `0.5` to `1.8`. If the aspect ratio is outside those bounds, the method changes
+ the aspect ratio to the nearest boundary before resizing.
  */
 @property (nonatomic, strong) UIImage *image API_AVAILABLE(ios(26.4));
 
 /**
- An optional overlay for the thumbnail.
+ An overlay with a custom image or text badge.
+
+ Use this property to add or update the overlay for the thumbnail image. This overlay displays the specified image or text with the alignment
+ your overlay specifies. If you didn’t provide an overlay at initialization time, the default value of this property is `nil`.
  */
 @property (nonatomic, strong, nullable) CPImageOverlay *imageOverlay API_AVAILABLE(ios(26.4));
 
 /**
- An optional sports overlay for the thumbnail.
+ An overlay with sporting event details, including the teams and current score.
+
+ Use this property to add or update the overlay for the thumbnail image. This overlay displays the team, score, and event information you
+ provide. If you didn’t provide an overlay at initialization time, the default value of this property is `nil`.
  */
 @property (nonatomic, strong, nullable) CPSportsOverlay *sportsOverlay API_AVAILABLE(ios(26.4));
 
 /**
- Returns the recommended maximum image size for a @c CPThumbnailImage with the given aspect ratio.
+ Calculates the maximum image size for a thumbnail image with the specified aspect ratio.
 
- @discussion Use this method to determine the correct size for images before providing them to
- @c CPThumbnailImage. Supplying a correctly-sized image avoids unnecessary memory use from
- oversized images being held in the thumbnail pipeline.
+ - Parameters:
+     - aspectRatio: The width-to-height ratio of the image. Divide the width of the image by its height to get this value.
+ - Returns: The maximum size of the thumbnail image in points. To calculate the image dimensions in pixels, multiply the returned
+        value by the scale factor from the current CarPlay traits, which you can get from your scene’s ``CPInterfaceController`` object.
 
- @param aspectRatio The width-to-height ratio of the image.
- @return The recommended @c CGSize at which to size the image.
+ Call this method to calculate the maximum size of the image you use for the main image of a ``CPThumbnailImage`` object.
  */
 + (CGSize)maximumImageSizeForAspectRatio:(CGFloat)aspectRatio API_AVAILABLE(ios(27.0));
 
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h	2026-11-04 03:32:11
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h	2026-11-23 18:18:37
@@ -12,13 +12,35 @@
 @class CPTemplateApplicationScene;
 
 /**
- @c CPWindow is the main window for content presented on the car screen.
+ A type that navigation apps use to present their map content.
+
+ The `CPWindow` type provides navigation apps with the environment for displaying their map imagery. When implementing
+ a navigation app, fetch this type and assign a view controller with your map content to the window’s
+ <doc://com.apple.documentation/documentation/uikit/uiwindow/rootviewcontroller> property. For the
+ rest of your navigation app’s content, present templates using the ``CPInterfaceController`` object of your app’s
+ main scene. If you’re not implementing a navigation app, don’t use this type at all.
+
+ You don’t create `CPWindow` objects directly. When CarPlay creates the scene for your navigation app, it creates a window
+ object and delivers it to the ``CPTemplateApplicationSceneDelegate/templateApplicationScene(_:didConnect:to:)``
+ method of your scene delegate. In that method, configure a view controller with your map content and assign it as the
+ window’s root view controller. The window provides a layout guide for its _safe area_, which you use to ensure important
+ content remains visible. If you need to change your content, you can access the window from the scene’s
+ ``CPTemplateApplicationScene/carWindow`` property.
+
+ CarPlay doesn’t deliver tap or drag events to the view controller you associate with a `CPWindow` object. All interactions
+ with your map content occur through the ``CPMapTemplate`` type you add as the root template of your app’s interface.
+ When interactions occur, the map template reports them to its delegate object. Implement a custom type that adopts the
+ ``CPMapTemplateDelegate`` protocol to receive the data you need to update your view controller’s content.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, watchos)
 @interface CPWindow : UIWindow
 
 /**
- @c mapButtonSafeAreaLayoutGuide can be used to layout content that appears above the map buttons presented on the map template.
+ A layout guide that represents the portion of the window unobscured by other content.
+
+ The ``CPMapTemplate`` type adds buttons and other content to your navigation interface. When displaying map content
+ in your custom view controller, this layout guide defines the area not covered by that other content. Use this guide to position
+ map-related content that needs to remain visible.
  */
 @property (nonatomic, readonly) UILayoutGuide *mapButtonSafeAreaLayoutGuide;
 
@@ -28,7 +50,9 @@
 @property(nullable, nonatomic, weak) UIWindowScene *windowScene NS_UNAVAILABLE;
 
 /**
- @c back-reference to the CPTemplateApplicationScene containing this CPWindow
+ The scene associated with the window.
+
+ While the window’s associated scene is active, you can access it from this property.
  */
 @property(nullable, nonatomic, weak) CPTemplateApplicationScene *templateApplicationScene;
 

```