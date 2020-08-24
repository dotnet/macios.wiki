#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/9479/files

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h	2020-07-01 15:14:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h	2020-07-17 21:42:43.000000000 -0400
@@ -43,7 +43,7 @@
  If you add more than this number of buttons, only the most recently-added buttons
  (up to this count) will be kept.
 */
-@property (nonatomic, class, readonly) NSUInteger maximumActionCount;
+@property (nonatomic, class, readonly) NSUInteger maximumActionCount API_AVAILABLE(ios(14.0));
 
 @property (nonatomic, strong, readonly) NSArray <CPAlertAction *> *actions;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2020-07-17 21:42:43.000000000 -0400
@@ -12,7 +12,7 @@
 /**
  Specifies the style used to display a @c CPBarButton.
  */
-typedef NS_ENUM(NSUInteger, CPBarButtonStyle) {
+typedef NS_ENUM(NSInteger, CPBarButtonStyle) {
     CPBarButtonStyleNone,   // The button will be displayed with no additional styling.
     CPBarButtonStyleRounded // The button will be displayed with a rounded background.
 } API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h	2020-07-17 21:42:43.000000000 -0400
@@ -0,0 +1,65 @@
+//
+//  CPButton.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPButton : NSObject
+
+extern CGSize const CPButtonMaximumImageSize;
+
+/**
+ Initialize a button for the Contact, POI, or Information templates with a custom image and a handler, called when
+ the user taps this button.
+ 
+ @param image An image to be displayed in this button. The maximum image size is given by @c CPContactMaximumImageSize.
+ @param handler A block that will be called when the user taps this button.
+ 
+ @note This class is only available in templates that support buttons with custom images, like the Contact template.
+ 
+ @discussion When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
+ */
+- (instancetype)initWithImage:(UIImage *)image
+                      handler:(void (^ _Nullable)(__kindof CPButton *button))handler NS_DESIGNATED_INITIALIZER;
+
+/**
+ An optional image, displayed only in templates that support custom images, like the Contact template.
+ 
+ @discussion When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
+ */
+@property (nonatomic, copy, nullable, readonly) UIImage *image;
+
+/**
+ A custom title to display for this button, displayed only in templates that allow for custom titles.
+ */
+@property (nonatomic, copy, nullable) NSString *title;
+
+/**
+ A Boolean value indicating whether the button is enabled.
+ 
+ @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ */
+@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h	2020-07-01 15:14:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h	2020-07-17 21:42:43.000000000 -0400
@@ -6,13 +6,10 @@
 //
 
 #import <UIKit/UIKit.h>
+#import <CarPlay/CPButton.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-extern CGSize const CPContactMaximumImageSize;
-
-@class CPEntityButton, UIImage;
-
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPContact : NSObject <NSSecureCoding>
 
@@ -22,15 +19,18 @@
  @param name The name to be displayed for this contact.
  @param image An image for this contact. The maximum image size in points is CPContactMaximumImageSize; larger images will be scaled down.
 
- @note Your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ @note When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
  light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
  or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
  both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  @discussion To properly size your list images, your app should consider the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
  */
-- (instancetype)initWithName:(NSString *)name image:(UIImage *)image;
+- (instancetype)initWithName:(NSString *)name
+                       image:(UIImage *)image;
 
 /**
  The name that will be displayed for this contact.
@@ -38,14 +38,14 @@
 @property (nonatomic, copy) NSString *name;
 
 /**
- Image representing the contact
+ An image representing the contact.
  */
 @property (nonatomic, strong) UIImage *image;
 
 /**
- Action buttons that will be displayed with the contact information.
+ Action buttons that will be displayed when this @c CPContact is displayed in a @c CPContactTemplate.
  */
-@property (nullable, nonatomic, copy) NSArray <CPEntityButton *> *actionButtons;
+@property (nullable, nonatomic, copy) NSArray <__kindof CPButton *> *actions;
 
 /**
  Optional text that will be displayed in addition to the contact name
@@ -59,4 +59,51 @@
 
 @end
 
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPContactCallButton : CPButton
+
+/**
+ Create a contact button with a system-provided call image that, when tapped, calls your custom handler.
+ 
+ @param handler A block that will be called when the user taps this button.
+ */
+- (instancetype)initWithHandler:(void (^ _Nullable)(__kindof CPButton *contactButton))handler;
+
+- (instancetype)initWithImage:(UIImage *)image
+                      handler:(void (^ _Nullable)(__kindof CPButton *contactButton))handler NS_UNAVAILABLE;
+
+@end
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPContactMessageButton : CPButton
+
+/**
+ Create a contact button that, when tapped, launches to Siri to compose a message to this entity.
+ When tapped, this button does NOT call a handler in your app. Instead, it will launch to Siri.
+ To compose a message, you must provide a phone OR email for this contact.
+ 
+ @param phoneOrEmail A phone or email address for this contact. This will not be displayed in the button,
+ but it is necessary for Siri to compose a message to this contact entity.
+ */
+- (instancetype)initWithPhoneOrEmail:(NSString *)phoneOrEmail;
+
+@property (nonatomic, copy, readonly) NSString *phoneOrEmail;
+
+@end
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPContactDirectionsButton : CPButton
+
+/**
+ Create a contact button with a system-provided navigation directions image that, when tapped, calls your custom handler.
+ 
+ @param handler A block that will be called when the user taps this button.
+ */
+- (instancetype)initWithHandler:(void (^ _Nullable)(__kindof CPButton *contactButton))handler;
+
+- (instancetype)initWithImage:(UIImage *)image
+                      handler:(void (^ _Nullable)(__kindof CPButton *contactButton))handler NS_UNAVAILABLE;
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h	2020-07-01 15:14:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h	2020-07-17 21:42:43.000000000 -0400
@@ -19,12 +19,13 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
-Default Initializer for CPContactTemplate
+ Initialize a @c CPContactTemplate by providing a @c CPContact.
 */
 - (instancetype)initWithContact:(CPContact *)contact NS_DESIGNATED_INITIALIZER;
 
 /**
-Contact view model, setting updated instance will update template contents.
+ The contact currently displayed by this template. Assigning a new contact
+ will update the template.
 */
 @property (nonatomic, strong) CPContact *contact;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,37 +0,0 @@
-//
-//  CPDetailLabel.h
-//  CarPlay
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
-A line item representing a pair of side-by-side labels
-*/
-
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPDetailLabel : NSObject
-
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
-
-/**
-Label that arranges  leading and trailing strings
-*/
-- (instancetype)initWithAttributedString:(NSAttributedString *)leadingAttributedString trailingAttributedString:(nullable NSAttributedString *)trailingAttributedString NS_DESIGNATED_INITIALIZER;
-
-/**
-Label that spans the provided width
-*/
-- (instancetype)initWithAttributedString:(NSAttributedString *)attributedString;
-
-@property (nonatomic, readonly) NSAttributedString *attributedString;
-@property (nonatomic, readonly) NSAttributedString *trailingAttributedString;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,79 +0,0 @@
-//
-//  CPEntityButton.h
-//  CarPlay
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <UIKit/UIKit.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-typedef NS_ENUM(NSUInteger, CPEntityButtonType) {
-    CPEntityButtonTypeDefault,
-    CPEntityButtonTypeMessage,
-    CPEntityButtonTypeCall,
-    CPEntityButtonTypeDirections,
-    CPEntityButtonTypeCustom,
-};
-
-typedef NS_ENUM(NSUInteger, CPEntityButtonColors) {
-    CPEntityButtonColors_None,
-    CPEntityButtonColors_Gray,
-    CPEntityButtonColors_Green
-};
-
-typedef NS_ENUM(NSUInteger, CPEntityButtonStyle) {
-    CPEntityButtonStyle_None,
-    CPEntityButtonStyle_Rounded
-};
-
-
-/**
- Button attribute keys
- */
-
-// Optional button label for buttons of type CPEntityButtonTypeCustom
-extern NSString *const CPEntityButtonLabelKey;
-extern NSString *const CPEntityButtonBackgroundColorKey;    // CPEntityButtonColors
-extern NSString *const CPEntityButtonIsRoundedKey;          // CPEntityButtonStyle
-
-
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPEntityButton : NSObject
-
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
-
-/**
- Initialize a button with a system-provided default image.
- 
- @param buttonType A CPEntityButtonType enum. Specifies which CPEntityButton corresponds to which system-provided default image.
- @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
- */
-- (instancetype)initWithButtonType:(CPEntityButtonType)buttonType
-                           handler:(void (^ _Nullable)(CPEntityButton *entityButton))handler NS_DESIGNATED_INITIALIZER;
-
-/**
- The type of button on the entity template.
- */
-@property (nonatomic, readonly) CPEntityButtonType entityButtonType;
-
-/**
- A Boolean value indicating whether the button is enabled.
- 
- @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
- */
-@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
-
-
-/**
- Attributes for button customization
- 
- @discussion Attributes used by buttons of type CPEntityButtonTypeCustom. includes CPEntityButtonLabelKey, CPEntityButtonBackgroundColorKey, and CPEntityButtonIsRoundedKey.
- */
-@property (nonatomic, strong, nullable) NSDictionary *buttonAttributes;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationItem.h	2020-07-17 21:42:42.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  CPInformationItem.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPInformationItem : NSObject <NSSecureCoding>
+
+/**
+ Initializes a new  item to be used with @c CPInformationTemplate.
+ 
+ @param title An optional string that will be styled by the template as the title text of the item.
+ @param detail An optional string that will be styled by the template as the detail text of the item.
+ */
+- (instancetype)initWithTitle:(nullable NSString *)title detail:(nullable NSString *)detail NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly, nullable) NSString *title;
+@property (nonatomic, readonly, nullable) NSString *detail;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	2020-07-01 15:14:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	2020-07-17 21:42:43.000000000 -0400
@@ -5,52 +5,69 @@
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
+#import <CarPlay/CPTextButton.h>
 #import <CarPlay/CPTemplate.h>
-#import <CarPlay/CPDetailLabel.h>
-
-@class CPEntityButton;
+#import <CarPlay/CPInformationItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NS_ENUM(NSInteger, CPInformationTemplateLayout) {
+    /**
+     A layout that will align all items on the leading edge of the template.
+     */
+    CPInformationTemplateLayoutLeading = 0,
+    /**
+     A layout that will split each item into two columns.
+     */
+    CPInformationTemplateLayoutTwoColumn,
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPInformationTemplate : CPTemplate
 
 /**
  Initialize a CPInformationTemplate with a title, optional labels, and optional action buttons.
 
- @param title Information template title
- @param labels Information elements of types CPDetailLabel
- @param actionButtons Optional buttons to appear at the button of the template
+ @param layout Information template layout, either leading aligned or two columns
+ @param title Information template title, appears at the top of the template
+ @param items Information items that will appear in the template
+ @param actions Optional actions that appear at the bottom of the template
 
- @note The maximum number of labels is 10. If you specify more than 10 labels, only the first 10 will be used.
- @note The maximum number of action buttons is 3. If you specify more than 3, only the first 3 will be used.
+ @note The maximum number of @c CPInformationItem is 10. If you specify more than 10 items, only the first 10 will be used.
+       The maximum number of @c CPTextButton is 3. If you specify more than 3, only the first 3 will be used.
 */
-- (instancetype)initWithTitle:(NSAttributedString *)title
-                       labels:(nullable NSArray<CPDetailLabel *> *)labels
-                actionButtons:(nullable NSArray<CPEntityButton *> *)actionButtons NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithTitle:(NSString *)title
+                       layout:(CPInformationTemplateLayout)layout
+                        items:(NSArray<__kindof CPInformationItem *> *)items
+                      actions:(NSArray<CPTextButton *> *)actions NS_DESIGNATED_INITIALIZER;
 
 /**
-Template top most title
-*/
-@property (nonatomic, strong) NSAttributedString *title;
+ Information template layout, either leading aligned or two columns.
+ */
+@property (nonatomic, readonly) CPInformationTemplateLayout layout;
 
 /**
- An array of label elements of type CPDetailLabel.
+ Title that will appear at the top of the template.
+ */
+@property (nonatomic, copy) NSString *title;
+
+/**
+ An array of @c CPInformationItem.
  
- To update the labels appearing in this information template, assign a new array to this property.
+ To update the items appearing in this information template, assign a new array to this property.
  
- @note The maximum number of labels is 10. If you specify more than 10 labels, only the first 10 will be used.
-*/
-@property (nonatomic, strong) NSArray<CPDetailLabel *> *labels;
+ @note The maximum number of items is 10. If you specify more than 10 items, only the first 10 will be used.
+ */
+@property (nonatomic, copy) NSArray<__kindof CPInformationItem *> *items;
 
 /**
- An array of action buttons for the information template.
+ An array of actions that appear at the bottom of the template.
  
- To update the labels appearing in this information template, assign a new array to this property.
+ To update the actions appearing in this information template, assign a new array to this property.
  
- @note The maximum number of action buttons is 3. If you specify more than 3, only the first 3 will be used.
+ @note The maximum number of actions is 3. If you specify more than 3, only the first 3 will be used.
 */
-@property (nonatomic, strong) NSArray<CPEntityButton *> *actionButtons;
+@property (nonatomic, copy) NSArray<__kindof CPTextButton *> *actions;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-07-17 21:40:42.000000000 -0400
@@ -233,12 +233,12 @@
 
  @note It is the responsibility of the delegate to maintain a reference to the interface controller beyond the scope of this method.
  */
-- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(nullable CPWindow *)window;
+- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(CPWindow *)window;
 
 /**
  The CarPlay screen has disconnected.
  */
-- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(nullable CPWindow *)window;
+- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(CPWindow *)window;
 
 @optional
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-07-17 21:42:42.000000000 -0400
@@ -24,9 +24,12 @@
  Initialize a list image row item with a text string and an array of @c UIImage
  for the grid of images.
   
- Each image should be display-ready, with light and dark variants for day
- and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
- night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  @note The expected image size is given by @c CPImageRowImageSize. Images provided
  will be resized to this size.
@@ -49,9 +52,12 @@
  item is already displayed in a list template, this image row item will be
  automatically reloaded.
  
- Each image should be display-ready, with light and dark variants for day
- and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
- night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  @see To update/reload the title of the image row item, assign to
  the @c text property of the image row item.
@@ -79,30 +85,4 @@
 
 @end
 
-@interface CPListImageRowItem (Deprecated)
-
-/**
- Initialize a list image row item with a text string and an array of @c CPImageSet
- for the grid of images.
- 
- @note The expected image size is given by @c CPImageRowImageSize. Images provided
- will be resized to this size.
- 
- @discussion To properly size your images, your app should size them to the display scale of the car screen.
- See -[CPInterfaceController carTraitCollection].
- */
-- (instancetype)initWithText:(NSString *)text gridImages:(NSArray<CPImageSet *> *)gridImages API_DEPRECATED_WITH_REPLACEMENT("-initWithText:images:", ios(14.0, 14.0));
-
-/**
- Update the grid images displayed in this image row item. If this image row
- item is already displayed in a list template, this image row item will be
- automatically reloaded.
- 
- @see To update/reload the title of the image row item, assign to
- the @c text property of the image row item.
- */
-- (void)updateGridImages:(NSArray <CPImageSet *> *)gridImages API_DEPRECATED_WITH_REPLACEMENT("-updateImages:", ios(14.0, 14.0));
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-07-01 15:12:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-07-17 21:42:43.000000000 -0400
@@ -35,11 +35,14 @@
 /**
  Initialize a list item with text, detailtext, an image, an accessory type, and an accessory image.
 
- @note The expected size of the image is given by +[CPListItem maximumImageSize].
- Images that are not exactly this size will be resized.
+ @note The maximum size of the image is given by +[CPListItem maximumImageSize].
  
- Your app should provide a @c UIImage that is display-ready, containing
- two @c UIImageAssets, corresponding to night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  If you specify an @c accessoryImage, your @c accessoryType will be set to @c CPListItemAccessoryTypeNone.
  
@@ -58,8 +61,14 @@
  Your app should provide a @c UIImage that is display-ready, containing
  two @c UIImageAssets, corresponding to night and day mode.
 
- @note The expected size of the image is given by +[CPListItem maximumImageSize].
- Images that are not exactly this size will be resized.
+ @note The maximum size of the image is given by +[CPListItem maximumImageSize].
+
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  @discussion To properly size your list images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
@@ -110,7 +119,6 @@
 /**
  The expected image size for your @c CPListItem.
  
- @discussion Images that are not exactly this size will be resized.
  To properly size your list images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
  */
@@ -126,16 +134,24 @@
 /**
  Update the image in this list item, reloading this item in the table if needed.
  
- Your app should provide a @c UIImage that is display-ready, containing
- two @c UIImageAssets, corresponding to night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  */
 - (void)setImage:(UIImage *)image API_AVAILABLE(ios(14.0));
 
 /**
  Update the accessory image in this list item, reloading this item in the table if needed.
  
- Your app should provide a @c UIImage that is display-ready, containing
- two @c UIImageAssets, corresponding to night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  */
 - (void)setAccessoryImage:(UIImage *)accessoryImage API_AVAILABLE(ios(14.0));
 
@@ -145,10 +161,14 @@
 @property (nullable, nonatomic, copy, readonly) NSString *detailText;
 
 /**
- An image displayed on the leading side of a cell displaying this list item
+ An image displayed on the leading side of a cell displaying this list item.
  
- Your app should provide a @c UIImage that is display-ready, containing
- two @c UIImageAssets, corresponding to night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
 
  @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
  To properly size your list images, your app should size them to the display scale of the car screen.
@@ -159,14 +179,15 @@
 /**
  An image displayed on the trailing side of a cell displaying this list item.
  
- Your app should provide a @c UIImage that is display-ready, containing
- two @c UIImageAssets, corresponding to night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
  
- @note The expected size of the image is given by +[CPListItem maximumImageSize].
- Images that are not exactly this size will be resized.
- 
  @note If set, this property takes precedence over the @c accessoryType.
  */
 @property (nullable, nonatomic, strong, readonly) UIImage *accessoryImage;
@@ -198,8 +219,7 @@
 /**
  Initialize a list item with text, detailtext, an image, and a disclosure indicator.
 
- @note The expected size of the image is given by +[CPListItem maximumImageSize].
- Images that are not exactly this size will be resized.
+ @note The maximum size of the image is given by +[CPListItem maximumImageSize].
  
  @discussion To properly size your list images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-07-17 21:42:43.000000000 -0400
@@ -35,18 +35,18 @@
 /**
  The maximum number of items, across all sections, that may appear in a @c CPListTemplate.
  
- @note An exception will be thrown if your app initializes a list template with more than
- this number of items.
+ @note Your list template will display the first @c maximumItemCount items, across all sections.
+ Any items or sections beyond that limit will be trimmed.
  */
-@property (nonatomic, class, readonly) NSUInteger maximumItemCount;
+@property (nonatomic, class, readonly) NSUInteger maximumItemCount API_AVAILABLE(ios(14.0));
 
 /**
  The maximum number of sections that may appear in a @c CPListTemplate.
  
- @note An exception will be thrown if your app initializes a list template with more than
- this number of sections.
+ @note Your list template will display the first @c maximumSectionCount sections.
+ Any sections beyond that limit will be trimmed.
  */
-@property (nonatomic, class, readonly) NSUInteger maximumSectionCount;
+@property (nonatomic, class, readonly) NSUInteger maximumSectionCount API_AVAILABLE(ios(14.0));
 
 /**
  The sections displayed in this list.
@@ -67,12 +67,12 @@
 /**
  The number of sections currently displayed in this list template.
  */
-@property (nonatomic, readonly) NSUInteger sectionCount API_AVAILABLE(ios(14_0));
+@property (nonatomic, readonly) NSUInteger sectionCount API_AVAILABLE(ios(14.0));
 
 /**
  The number of items currently displayed in this list template, across all sections.
  */
-@property (nonatomic, readonly) NSUInteger itemCount API_AVAILABLE(ios(14_0));
+@property (nonatomic, readonly) NSUInteger itemCount API_AVAILABLE(ios(14.0));
 
 #pragma mark - Item Access
 
@@ -80,7 +80,7 @@
  Return an @c NSIndexPath for the specified item, if it exists in any section
  in this list template, or nil if not found.
  */
-- (nullable NSIndexPath *)indexPathForItem:(__kindof CPBaseListItem *)item;
+- (nullable NSIndexPath *)indexPathForItem:(__kindof CPBaseListItem *)item API_AVAILABLE(ios(14.0));
 
 #pragma mark - Empty View
 
@@ -96,7 +96,7 @@
  If the list template is updated to contain items, the empty view will be automatically
  removed.
  */
-@property (nonatomic, copy) NSArray<NSString *> *emptyViewTitleVariants API_AVAILABLE(ios(14_0));
+@property (nonatomic, copy) NSArray<NSString *> *emptyViewTitleVariants API_AVAILABLE(ios(14.0));
 
 /**
  An optional array of strings, ordered from most to least preferred.
@@ -110,7 +110,7 @@
  If the list template is updated to contain items, the empty view will be automatically
  removed.
  */
-@property (nonatomic, copy) NSArray<NSString *> *emptyViewSubtitleVariants API_AVAILABLE(ios(14_0));
+@property (nonatomic, copy) NSArray<NSString *> *emptyViewSubtitleVariants API_AVAILABLE(ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2020-06-06 11:00:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2020-07-17 21:42:43.000000000 -0400
@@ -65,20 +65,20 @@
  dashboardSymbolImage is a @c UIImage representing the maneuver that will be used on the dashboard. Provide variants for UIUserInterfaceStyleLight and UIUserInterfaceStyleDark that will be used against light backgrounds and dark backgrounds. If no dashboard image
  is provided, symbolImage will be used.
  */
-@property (nullable, nonatomic, strong) UIImage *dashboardSymbolImage;
+@property (nullable, nonatomic, strong) UIImage *dashboardSymbolImage API_AVAILABLE(ios(14.0));
 
 /**
  dashboardJunctionImage is a @c UIImage used to display a junction for the maneuver on the dashboard. If no dashboard junction image is provided, junctionImage will be used.
  
  @note The maximum image size is 140 points by 100 points. If necessary, images will be scaled down to fit while maintaining the aspect ratio.
  */
-@property (nullable, nonatomic, strong) UIImage *dashboardJunctionImage;
+@property (nullable, nonatomic, strong) UIImage *dashboardJunctionImage API_AVAILABLE(ios(14.0));
 
 /**
  dashboardInstructionVariants is an array of @c NSString representing the instruction for this maneuver on the dashboard, arranged from most to least preferred. If no dashboard variants are provided, the system will check for attributedInstructionVariants, then instructionVariants.
  The variant strings should be provided as localized, displayable content.
  */
-@property (nonatomic, copy) NSArray<NSString *> *dashboardInstructionVariants;
+@property (nonatomic, copy) NSArray<NSString *> *dashboardInstructionVariants API_AVAILABLE(ios(14.0));
 
 /**
  dashboardAttributedInstructionVariants is an array of @c NSAttributedString representing the instruction for this maneuver on the dashboard,
@@ -93,19 +93,19 @@
 
  @see +[NSAttributedString attributedStringWithAttachment:], -[NSTextAttachment image]
  */
-@property (nonatomic, copy) NSArray<NSAttributedString *> *dashboardAttributedInstructionVariants;
+@property (nonatomic, copy) NSArray<NSAttributedString *> *dashboardAttributedInstructionVariants API_AVAILABLE(ios(14.0));
 
 /**
  notificationSymbolImage is a @c UIImage representing the maneuver that will be used in a notification banner. Provide variants for UIUserInterfaceStyleLight and UIUserInterfaceStyleDark that will be used against light backgrounds and dark backgrounds. If no
  notification symbol image is provided, symbolImage will be used.
  */
-@property (nullable, nonatomic, strong) UIImage *notificationSymbolImage;
+@property (nullable, nonatomic, strong) UIImage *notificationSymbolImage API_AVAILABLE(ios(14.0));
 
 /**
  notificationInstructionVariants is an array of @c NSString representing the instruction for this maneuver in a notification banner, arranged from most to least preferred. If no notification instruction variants are provided, the system will check for attributedInstructionVariants, then instructionVariants.
  The variant strings should be provided as localized, displayable content.
  */
-@property (nonatomic, copy) NSArray<NSString *> *notificationInstructionVariants;
+@property (nonatomic, copy) NSArray<NSString *> *notificationInstructionVariants API_AVAILABLE(ios(14.0));
 
 /**
  notificationAttributedInstructionVariants is an array of @c NSAttributedString representing the instruction for this maneuver in a notification banner,
@@ -120,7 +120,7 @@
 
  @see +[NSAttributedString attributedStringWithAttachment:], -[NSTextAttachment image]
  */
-@property (nonatomic, copy) NSArray<NSAttributedString *> *notificationAttributedInstructionVariants;
+@property (nonatomic, copy) NSArray<NSAttributedString *> *notificationAttributedInstructionVariants API_AVAILABLE(ios(14.0));
 
 /**
  Any custom user info related to this maneuver.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2020-07-01 15:12:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2020-07-17 21:40:44.000000000 -0400
@@ -82,7 +82,7 @@
 * such as for search results. Trip previews can appear over an active navigation session. Number of trips will be
 * limited to 12. Optionally provide a CPTrip object from the list of trips to be selected when initially presented.
 */
-- (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews selectedTrip:(nullable CPTrip *)selectedTrip textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration;
+- (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews selectedTrip:(nullable CPTrip *)selectedTrip textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration API_AVAILABLE(ios(14.0));
 
 /**
  * Display the route choices for a single trip. Trip previews can appear over an active navigation session.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h	2020-07-17 21:42:43.000000000 -0400
@@ -9,6 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPMessageComposeBarButton : CPBarButton
 
 /**
@@ -18,6 +19,7 @@
  and launch into a compose message flow.
 */
 - (instancetype)init;
++ (instancetype)new NS_SWIFT_UNAVAILABLE("-init");
 
 /**
  Convenience initializer that creates a message compose button with a custom image.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2020-07-01 15:12:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2020-07-17 21:42:44.000000000 -0400
@@ -15,21 +15,44 @@
 extern CGSize const CPMaximumMessageItemImageSize;
 
 /**
- @c CPMessageListItemLeadingConfiguration encapsulates the configuration options for
- the leading side of your message list cell.
+ Types of glyphs that may appear in the leading region of a message cell.
  */
-API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPMessageListItemLeadingConfiguration : NSObject
+typedef NS_ENUM(NSInteger, CPMessageLeadingItem) {
+    /**
+     The list item will render without a leading glyph.
+     */
+    CPMessageLeadingItemNone = 0,
+    /**
+     The list item will render with a pin glyph on the leading side.
+     */
+    CPMessageLeadingItemPin,
+    /**
+     The list item will render with a star glyph on the leading side.
+     */
+    CPMessageLeadingItemStar
+};
 
 /**
- Types of glyphs that may appear in the leading region of a message cell.
+ Types of glyphs that may appear in the trailing region of a message cell.
  */
-typedef NS_ENUM(NSUInteger, CPMessageLeadingItem) {
-    CPMessageLeadingItemNone, // The list item will render without a leading glyph.
-    CPMessageLeadingItemPin,  // The list item will render with a pin glyph on the leading side.
-    CPMessageLeadingItemStar  // The list item will render with a star glyph on the leading side.
+typedef NS_ENUM(NSInteger, CPMessageTrailingItem) {
+    /**
+     The list item will render without a trailing glyph.
+     */
+    CPMessageTrailingItemNone,
+    /**
+     The list item will render with a mute glyph on the trailing side.
+     */
+    CPMessageTrailingItemMute
 };
 
+/**
+ @c CPMessageListItemLeadingConfiguration encapsulates the configuration options for
+ the leading side of your message list cell.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPMessageListItemLeadingConfiguration : NSObject
+
 @property (nonatomic, readonly, getter=isUnread) BOOL unread;
 @property (nonatomic, readonly) CPMessageLeadingItem leadingItem;
 @property (nonatomic, readonly, nullable) UIImage *leadingImage;
@@ -41,9 +64,12 @@
  will render with an unread indicator and tapping this item will read the conversation. If read,
  no unread indicator will be displayed and tapping this item will compose a new message.
  
- The image should be display-ready, with light and dark variants for day
- and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
- night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  @discussion To properly size your list images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
@@ -61,14 +87,6 @@
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPMessageListItemTrailingConfiguration : NSObject
 
-/**
- Types of glyphs that may appear in the trailing region of a message cell.
- */
-typedef NS_ENUM(NSUInteger, CPMessageTrailingItem) {
-    CPMessageTrailingItemNone, // The list item will render without a trailing glyph.
-    CPMessageTrailingItemMute  // The list item will render with a mute glyph on the trailing side.
-};
-
 @property (nonatomic, readonly) CPMessageTrailingItem trailingItem;
 @property (nonatomic, readonly, nullable) UIImage *trailingImage;
 
@@ -76,9 +94,12 @@
  @param trailingItem An optional glyph displayed on the trailing side of the cell.
  @param trailingImage An optional image displayed on the trailing side of the cell.
  
- The image should be display-ready, with light and dark variants for day
- and night mode. Your @c UIImage should contain two @c UIImageAssets, corresponding to
- night and day mode.
+ When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
+ light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
+ or by using @c UIImageAsset to combine two @c UIImage instances into a single image with
+ both styles.
+
+ UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  
  @discussion To properly size your list images, your app should size them to the display scale of the car screen.
  See -[CPInterfaceController carTraitCollection].
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2020-07-17 21:42:42.000000000 -0400
@@ -49,40 +49,6 @@
  */
 @property (nullable, nonatomic, readonly, strong) UIImage *image;
 
-#pragma mark - Deprecated
-
-typedef NS_ENUM(NSInteger, CPNowPlayingButtonType) {
-    CPNowPlayingButtonTypeShuffle,
-    CPNowPlayingButtonTypeAddToLibrary,
-    CPNowPlayingButtonTypeMore,
-    CPNowPlayingButtonTypePlaybackRate,
-    CPNowPlayingButtonTypeRepeat,
-    CPNowPlayingButtonTypeImage
-} API_DEPRECATED_WITH_REPLACEMENT("Please use -initWithHandler: in a concrete subclass of CPNowPlayingButton.", ios(14.0, 14.0));
-
-/**
- Initialize a button with a system-provided default image.
- 
- @param buttonType A CPNowPlayingButtonType enum. Specifies which CPNowPlayingButton corresponds to which system-provided default image.
- @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
- */
-- (instancetype)initWithButtonType:(CPNowPlayingButtonType)buttonType
-                           handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler API_DEPRECATED_WITH_REPLACEMENT("Please use -initWithHandler: in a concrete subclass of CPNowPlayingButton.", ios(14.0, 14.0));
-
-/**
- Initialize a button with a custom image.
- 
- @param image A custom image for this button. The maximum image size is CPNowPlayingButtonMaximumImageSize; larger images will be scaled down.
- @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
- */
-- (instancetype)initWithImage:(UIImage *)image
-                      handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler API_DEPRECATED_WITH_REPLACEMENT("Please use -initWithHandler: in a concrete subclass of CPNowPlayingButton.", ios(14.0, 14.0));
-
-/**
- The type of button on the now playing template. For buttons using a custom image, the type is CPNowPlayingButtonTypeImage.
- */
-@property (nonatomic, readonly) CPNowPlayingButtonType nowPlayingButtonType API_DEPRECATED_WITH_REPLACEMENT("Please use concrete subclasses of CPNowPlayingButton.", ios(14.0, 14.0));
-
 @end
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	2020-07-17 21:42:43.000000000 -0400
@@ -32,17 +32,12 @@
 
 @end
 
-API_DEPRECATED_WITH_REPLACEMENT("CPNowPlayingTemplateObserver", ios(14.0, 14.0))
-@protocol CPNowPlayingTemplateDelegate <CPNowPlayingTemplateObserver>
-@end
-
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPNowPlayingTemplate : CPTemplate
 
 /**
  Access the shared now playing template for your app. Instead of creating your own
- now playing template, you should configure the properties and set the delegate of
- this shared instance.
+ now playing template, you should configure the properties of this shared instance.
  
  You should present this shared instance when your app needs to present now playing,
  for example in response to the user selecting a playable item.
@@ -52,7 +47,6 @@
  */
 @property (nonatomic, strong, class) CPNowPlayingTemplate *sharedTemplate;
 
-+ (instancetype)sharedNowPlayingTemplate API_DEPRECATED_WITH_REPLACEMENT("+sharedTemplate", ios(14.0, 14.0));
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
@@ -107,13 +101,6 @@
  */
 - (void)updateNowPlayingButtons:(NSArray <__kindof CPNowPlayingButton *> *)nowPlayingButtons;
 
-#pragma mark - Deprecated
-
-/**
- The template's delegate is informed of Now Playing events.
- */
-@property (nullable, nonatomic, weak) id<CPNowPlayingTemplateDelegate> delegate API_DEPRECATED_WITH_REPLACEMENT("-addObserver:", ios(14.0, 14.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-07-01 15:14:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-07-17 21:42:44.000000000 -0400
@@ -6,10 +6,11 @@
 //
 
 #import <UIKit/UIKit.h>
+#import <CarPlay/CPTextButton.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class MKMapItem, CPEntityButton;
+@class MKMapItem;
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPPointOfInterest : NSObject <NSSecureCoding>
@@ -91,8 +92,8 @@
 /**
 Point of Interest detail card buttons
 */
-@property (nullable, nonatomic, strong) CPEntityButton *primaryButton;
-@property (nullable, nonatomic, strong) CPEntityButton *secondaryButton;
+@property (nullable, nonatomic, strong) CPTextButton *primaryButton;
+@property (nullable, nonatomic, strong) CPTextButton *secondaryButton;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-07-17 21:42:42.000000000 -0400
@@ -14,19 +14,18 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-
 @protocol CPPointOfInterestTemplateDelegate <NSObject>
 @required
 
 /**
- The user has changed the map region on the Points of Interest template. Your application
- should return an updated entity reflecting points of interest contained by the new region..
+ The user has changed the map region on the @c CPPointOfInterestTemplate. Your application
+ should respond by updating @c pointsOfInterest to show new points of interest for the new region.
  */
-- (void)pointOfInterestTemplate:(CPPointOfInterestTemplate *)aTemplate didChangeMapRegion:(MKCoordinateRegion)region;
+- (void)pointOfInterestTemplate:(CPPointOfInterestTemplate *)pointOfInterestTemplate didChangeMapRegion:(MKCoordinateRegion)region;
 
 @end
 
-
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPPointOfInterestTemplate : CPTemplate
 
 /**
@@ -37,8 +36,8 @@
  @param selectedIndex Index of selected point of interest instance referenced in the pointsOfInterest array. Use NSNotFound to indicate no selection.
  
  @note the maximum number of POIs is 12. If you provide more than 12, only the first 12 will be used.
-*/
-- (instancetype)initWithTitle:(NSAttributedString *)title
+ */
+- (instancetype)initWithTitle:(NSString *)title
              pointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest
                 selectedIndex:(NSInteger)selectedIndex NS_DESIGNATED_INITIALIZER;
 
@@ -46,25 +45,25 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
-Template title appears on the template point of interest picker
-*/
-@property (nonatomic, strong) NSAttributedString *title;
+ Template title appears on the template point of interest picker
+ */
+@property (nonatomic, copy) NSString *title;
 
 /**
-Update the template with a list of points of interests to dispay
+ Update the template with a list of points of interests to dispay
  
  @param pointsOfInterest Points of interest to be presented in the map.
  @param selectedIndex  Index of selected point of interest instance referenced in the pointsOfInterest array. Use NSNotFound to indicate no selection.
  
  @note the maximum number of POIs is 12. If you provide more than 12, only the first 12 will be used.
-*/
+ */
 - (void)setPointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest selectedIndex:(NSInteger)selectedIndex;
 
 @property (nonatomic, readonly) NSArray<CPPointOfInterest*> *pointsOfInterest;
 
 /**
-Designate an instance in the pointsOfInterest array to highlight.
-*/
+ Designate an instance in the pointsOfInterest array to highlight. Use NSNotFound to indicate no selection.
+ */
 @property (nonatomic) NSInteger selectedIndex;
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h	2020-07-17 21:42:42.000000000 -0400
@@ -18,8 +18,10 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
- Initialize the tab bar with an array of templates. The tab bar supports a maximum of 4 templates.
- Each template in the array becomes a tab on the tab bar.
+ Initialize the tab bar with an array of templates. Each template in the array
+ becomes a tab on the tab bar.
+ 
+ The maximum number of tabs in the tab bar template is given by @c maximumTabCount.
  */
 - (instancetype)initWithTemplates:(NSArray <__kindof CPTemplate *> *)templates;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h	2020-07-17 21:42:43.000000000 -0400
@@ -41,7 +41,7 @@
  @note The interfaceController object will be strongly retained by the CPTemplateApplicationScene, the delegate does not need to retain it.
   */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
-   didConnectInterfaceController:(CPInterfaceController *)interfaceController;
+   didConnectInterfaceController:(CPInterfaceController *)interfaceController API_AVAILABLE(ios(14.0));
 
 /**
  The CarPlay screen has disconnected.
@@ -56,7 +56,7 @@
  The CarPlay screen has disconnected.
  */
 - (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
-didDisconnectInterfaceController:(CPInterfaceController *)interfaceController;
+didDisconnectInterfaceController:(CPInterfaceController *)interfaceController API_AVAILABLE(ios(14.0));
 
 /**
  If your application posts a @c CPNavigationAlert while backgrounded, a notification banner may be presented to the user.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTextButton.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTextButton.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTextButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTextButton.h	2020-07-17 21:42:44.000000000 -0400
@@ -0,0 +1,57 @@
+//
+//  CPTextButton.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPButton.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, CPTextButtonStyle) {
+    /**
+     A style that indicates a default action.
+     */
+    CPTextButtonStyleNormal = 0,
+    /**
+     A style that indicates the action will cancel and leave data unchanged.
+     */
+    CPTextButtonStyleCancel,
+    /**
+     A style that indicates the button will confirm an action.
+     */
+    CPTextButtonStyleConfirm,
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPTextButton : NSObject
+
+/**
+ Create a button with text and a style that, when tapped, calls your custom handler.
+ 
+ @param title A title that will appear in the button.
+ @param textStyle A style that will be applied by the system for this button.
+ @param handler A block that will be called when the user taps this button.
+ */
+- (instancetype)initWithTitle:(NSString *)title textStyle:(CPTextButtonStyle)textStyle handler:(void (^ _Nullable)(__kindof CPTextButton *contactButton))handler NS_DESIGNATED_INITIALIZER;
+
+/**
+ A custom title to display for this button, displayed only in templates that allow for custom titles.
+ */
+@property (nonatomic, copy) NSString *title;
+
+/**
+ A @c CPButtonTextStyle value indicating the style for this button, when displayed in a template
+ that supports button styling, like the Information template.
+ 
+ @discussion This value defaults to @c CPTextButtonStyleNormal.
+ */
+@property (nonatomic, assign) CPTextButtonStyle textStyle;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-07-01 06:11:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-07-17 19:07:03.000000000 -0400
@@ -52,6 +52,10 @@
   SwiftName: CPNavigationAlert.DismissalContext
 - Name: CPTripPauseReason
   SwiftName: CPNavigationSession.PauseReason
+- Name: CPMaximumMessageItemImageSize
+  SwiftName: CPMessageListItem.maximumImageSize
+- Name: CPButtonMaximumImageSize
+  SwiftName: CPButton.maximumImageSize
 
 Globals:
 - Name: CPTemplateApplicationSceneSessionRoleApplication
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-07-01 15:14:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-07-17 21:36:29.000000000 -0400
@@ -17,13 +17,15 @@
 #import <CarPlay/CPDashboardButton.h>
 #import <CarPlay/CPDashboardController.h>
 #import <CarPlay/CPEntity.h>
-#import <CarPlay/CPEntityButton.h>
+#import <CarPlay/CPButton.h>
 #import <CarPlay/CPGridButton.h>
 #import <CarPlay/CPGridTemplate.h>
 #import <CarPlay/CPImageSet.h>
 #import <CarPlay/CPInformationTemplate.h>
 #import <CarPlay/CPInterfaceController.h>
-#import <CarPlay/CPDetailLabel.h>
+#import <CarPlay/CPInformationItem.h>
+#import <CarPlay/CPInformationTemplate.h>
+#import <CarPlay/CPInterfaceController.h>
 #import <CarPlay/CPListImageRowItem.h>
 #import <CarPlay/CPListItem.h>
 #import <CarPlay/CPListSection.h>
@@ -45,6 +47,7 @@
 #import <CarPlay/CPTemplate.h>
 #import <CarPlay/CPTemplateApplicationDashboardScene.h>
 #import <CarPlay/CPTemplateApplicationScene.h>
+#import <CarPlay/CPTextButton.h>
 #import <CarPlay/CPTravelEstimates.h>
 #import <CarPlay/CPTrip.h>
 #import <CarPlay/CPTripPreviewTextConfiguration.h>

```