#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/9479/files

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h	2020-05-02 22:40:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -21,9 +21,12 @@
 /**
  Initialize a @c CPAlertTemplate by specifying a list of title variants and at least one action.
 
- @param titleVariants a list of title variants
- @param actions the alert actions
-
+ @param titleVariants An array of strings, ordered longest to shortest. The template will display
+ the longest string that fits in the available space on the current size of the car screen,
+ dropping down to shorter strings as necessary.
+ 
+ @param actions An array of alert actions to display in this alert template. You must specify at
+ least one action.
  */
 - (instancetype)initWithTitleVariants:(NSArray<NSString *> *)titleVariants
                               actions:(NSArray <CPAlertAction *> *)actions;
@@ -35,6 +38,13 @@
 
 #pragma mark - Actions
 
+/**
+ Maximum number of action buttons that may appear in any @c CPAlertTemplate.
+ If you add more than this number of buttons, only the most recently-added buttons
+ (up to this count) will be kept.
+*/
+@property (nonatomic, class, readonly) NSUInteger maximumActionCount;
+
 @property (nonatomic, strong, readonly) NSArray <CPAlertAction *> *actions;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2020-05-02 22:40:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2020-06-18 10:43:24.000000000 -0400
@@ -10,12 +10,20 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Specifies the style of a @c CPBarButton
+ Specifies the style used to display a @c CPBarButton.
+ */
+typedef NS_ENUM(NSUInteger, CPBarButtonStyle) {
+    CPBarButtonStyleNone,   // The button will be displayed with no additional styling.
+    CPBarButtonStyleRounded // The button will be displayed with a rounded background.
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/**
+ Specifies the type of a @c CPBarButton.
  */
 typedef NS_ENUM(NSUInteger, CPBarButtonType) {
     CPBarButtonTypeText,
-    CPBarButtonTypeImage,
-} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+    CPBarButtonTypeImage
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos) API_DEPRECATED_WITH_REPLACEMENT("-[CPBarButton initWithImage:handler:] or -[CPBarButton initWithTitle:handler:]", ios(12.0, 14.0));
 
 /**
  A button for placement in a navigation bar.
@@ -23,16 +31,22 @@
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPBarButton : NSObject <NSSecureCoding>
 
+typedef void (^CPBarButtonHandler) (CPBarButton *);
+
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
 /**
- Initialize a new bar button of the specified type.
+ Convenience initializer that creates a bar button that renders with an image.
+ */
+- (instancetype)initWithImage:(UIImage *)image
+                      handler:(nullable CPBarButtonHandler)handler API_AVAILABLE(ios(14.0));
 
- @param type The button type. See @c CPBarButtonType for the possible values.
- @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+/**
+ Convenience initializer that creates a bar button that displays a text label.
  */
-- (instancetype)initWithType:(CPBarButtonType)type handler:(void (^ _Nullable)(CPBarButton *barButton))handler NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithTitle:(NSString *)title
+                      handler:(nullable CPBarButtonHandler)handler API_AVAILABLE(ios(14.0));
 
 /**
  A Boolean value indicating whether the button is enabled.
@@ -42,28 +56,36 @@
 @property (nonatomic, assign, getter=isEnabled) BOOL enabled;
 
 /**
- The button type.
-
- @discussion See @c CPBarButtonType for the possible values.
+ The style used to display this button.
+ 
+ Defaults to @c CPBarButtonStyleNone.
  */
-@property (nonatomic, readonly, assign) CPBarButtonType buttonType;
+@property (nonatomic, assign) CPBarButtonStyle buttonStyle API_AVAILABLE(ios(14.0));
 
 /**
  The image displayed on the button.
 
  @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
-
- @note The setter has no effect unless the button is of type @c CPBarButtonTypeImage
+ 
+ @note If both an image and title are specified, the title will take precedence.
+ To use an image, ensure that the button's title is nil.
  */
 @property (nullable, nonatomic, strong) UIImage *image;
 
 /**
  The title displayed on the button.
-
- @note The setter has no effect unless the button is of type @c CPBarButtonTypeText
+ 
+ @note If both an image and title are specified, the title will take precedence.
+ To use an image, ensure that the button's title is nil.
  */
 @property (nullable, nonatomic, copy) NSString *title;
 
+#pragma mark - Deprecated
+
+- (instancetype)initWithType:(CPBarButtonType)type handler:(nullable CPBarButtonHandler)handler API_DEPRECATED_WITH_REPLACEMENT("-[CPBarButton initWithImage:handler:] or -[CPBarButton buttonWithTitle:handler:]", ios(12.0, 14.0));
+
+@property (nonatomic, readonly) CPBarButtonType buttonType API_DEPRECATED_WITH_REPLACEMENT("-[CPBarButton initWithImage:handler:] or -[CPBarButton initWithTitle:handler:]", ios(12.0, 14.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,50 @@
+//
+//  CPBaseListItem.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ This class isn't meant to be initialized directly; instead, please see @c CPListItem and @c CPListImageRowItem.
+ */
+@interface CPBaseListItem : NSObject <NSSecureCoding>
+
+typedef void (^CPListItemHandler) (__kindof CPBaseListItem *item,     // The list item that the user selected in your list template
+                                   dispatch_block_t completionBlock); // A completion block that must be called after you process the user's selection.
+
+/**
+ An optional action block, fired when the user selects this item in a list template.
+ */
+@property (nullable, nonatomic, copy) CPListItemHandler listItemHandler;
+
+/**
+ The primary text shown in a cell displaying this list item.
+ */
+@property (nullable, nonatomic, copy, readonly) NSString *text;
+
+/**
+ Any custom user info related to this item.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
+/**
+ Base initializer. Only to be used by subclasses.
+ */
+- (instancetype)initWithText:(nullable NSString *)text;
+
+#pragma mark - Dynamic List Item Updates
+
+/**
+ Assign a new text label to this list item, automatically reloading this item in its list template.
+ */
+- (void)setText:(NSString *)text API_AVAILABLE(ios(14.0));
+
+@end 
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactEntity.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,50 @@
+//
+//  CPContactEntity.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CarPlay/CPEntity.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CPImageSet, CPEntityButton;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPContactEntity : CPEntity
+
+/**
+Initializes a new person entity to be used with CPEntityTemplate.
+*/
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+/**
+Primary contact name
+*/
+@property (nonatomic, strong) NSAttributedString *name;
+
+/**
+Image representing the contact
+*/
+@property (nullable, nonatomic, strong) CPImageSet *imageSet;
+
+/**
+Buttons appearing at the bottoms of the Contact template
+*/
+@property (nullable, nonatomic, strong) NSArray<CPEntityButton *> *actionButtons;
+
+/**
+Optional: label appearing below the name
+*/
+@property (nullable, nonatomic, strong) NSAttributedString *subtitle;
+
+/**
+Optional: label appearing below the subtitle
+*/
+@property (nullable, nonatomic, strong) NSAttributedString *informativeText;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContactTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  CPContactTemplate.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPContactEntity.h>
+#import <CarPlay/CPBarButtonProviding.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPContactTemplate : CPTemplate <CPBarButtonProviding>
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+Default Initializer for CPContactTemplate
+*/
+- (instancetype)initWithContact:(CPContactEntity *)contact NS_DESIGNATED_INITIALIZER;
+
+/**
+Contact view model, setting updated instance will update template contents.
+*/
+@property (nonatomic, strong) CPContactEntity *contact;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDetailLabel.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  CPDetailLabel.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+A line item representing a pair of side-by-side labels
+*/
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPDetailLabel : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/**
+Label that arranges  leading and trailing strings
+*/
+- (instancetype)initWithAttributedString:(NSAttributedString *)leadingAttributedString trailingAttributedString:(nullable NSAttributedString *)trailingAttributedString NS_DESIGNATED_INITIALIZER;
+
+/**
+Label that spans the provided width
+*/
+- (instancetype)initWithAttributedString:(NSAttributedString *)attributedString;
+
+@property (nonatomic, readonly) NSAttributedString *attributedString;
+@property (nonatomic, readonly) NSAttributedString *trailingAttributedString;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntity.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntity.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntity.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntity.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  CPEntity.h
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
+@interface CPEntity : NSObject <NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPEntityButton.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,79 @@
+//
+//  CPEntityButton.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSUInteger, CPEntityButtonType) {
+    CPEntityButtonTypeDefault,
+    CPEntityButtonTypeMessage,
+    CPEntityButtonTypeCall,
+    CPEntityButtonTypeDirections,
+    CPEntityButtonTypeCustom,
+};
+
+typedef NS_ENUM(NSUInteger, CPEntityButtonColors) {
+    CPEntityButtonColors_None,
+    CPEntityButtonColors_Gray,
+    CPEntityButtonColors_Green
+};
+
+typedef NS_ENUM(NSUInteger, CPEntityButtonStyle) {
+    CPEntityButtonStyle_None,
+    CPEntityButtonStyle_Rounded
+};
+
+
+/**
+ Button attribute keys
+ */
+
+// Optional button label for buttons of type CPEntityButtonTypeCustom
+extern NSString *const CPEntityButtonLabelKey;
+extern NSString *const CPEntityButtonBackgroundColorKey;    // CPEntityButtonColors
+extern NSString *const CPEntityButtonIsRoundedKey;          // CPEntityButtonStyle
+
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPEntityButton : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/**
+ Initialize a button with a system-provided default image.
+ 
+ @param buttonType A CPEntityButtonType enum. Specifies which CPEntityButton corresponds to which system-provided default image.
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+ */
+- (instancetype)initWithButtonType:(CPEntityButtonType)buttonType
+                           handler:(void (^ _Nullable)(CPEntityButton *entityButton))handler NS_DESIGNATED_INITIALIZER;
+
+/**
+ The type of button on the entity template.
+ */
+@property (nonatomic, readonly) CPEntityButtonType entityButtonType;
+
+/**
+ A Boolean value indicating whether the button is enabled.
+ 
+ @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ */
+@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+
+
+/**
+ Attributes for button customization
+ 
+ @discussion Attributes used by buttons of type CPEntityButtonTypeCustom. includes CPEntityButtonLabelKey, CPEntityButtonBackgroundColorKey, and CPEntityButtonIsRoundedKey.
+ */
+@property (nonatomic, strong, nullable) NSDictionary *buttonAttributes;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h	2020-05-02 22:40:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h	2020-06-18 10:43:24.000000000 -0400
@@ -23,6 +23,9 @@
  @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
 
  The image must be non-nil and the title must be a non-zero length string for the button to be displayed.
+ 
+ @discussion To properly size your images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
  */
 - (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants image:(UIImage *)image handler:(void (^ _Nullable)(CPGridButton *barButton))handler NS_DESIGNATED_INITIALIZER;
 
@@ -37,6 +40,8 @@
  The image displayed on the button.
 
  @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
  */
 @property (nonatomic, readonly) UIImage *image;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h	2020-05-02 22:40:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -19,7 +19,8 @@
  @note A grid template will only display the first 8 buttons in the provided gridButtons array.
  A grid template presenting more than 4 buttons will balance the buttons between 2 rows.
  */
-- (instancetype)initWithTitle:(nullable NSString *)title gridButtons:(NSArray <CPGridButton *> *)gridButtons;
+- (instancetype)initWithTitle:(nullable NSString *)title
+                  gridButtons:(NSArray <CPGridButton *> *)gridButtons;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,54 @@
+//
+//  CPInformationTemplate.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPDetailLabel.h>
+
+@class CPEntityButton;
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPInformationTemplate : CPTemplate
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+
+/**
+Default Initializer for CPInformationTemplate
+
+@param title Information template title
+@param labels Information elements of types CPDetailLabel
+@param actionButtons Optional  buttons to appear at the button of the template
+
+CPInformationTemplate shows textual information with optional buttons
+*/
+
+- (instancetype)initWithTitle:(NSAttributedString *)title
+                       labels:(nullable NSArray<CPDetailLabel *> *)labels
+                actionButtons:(nullable NSArray<CPEntityButton *> *)actionButtons NS_DESIGNATED_INITIALIZER;
+
+/**
+Template top most title
+*/
+@property (nonatomic, strong) NSAttributedString *title;
+
+/**
+A list of label elements of type  CPDetailLabel
+*/
+@property (nonatomic, strong) NSArray<CPDetailLabel *> *labels;
+
+/**
+Buttons appearing at the bottoms of the Information template
+*/
+@property (nonatomic, strong) NSArray<CPEntityButton *> *actionButtons;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-05-02 22:37:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-06-18 10:42:07.000000000 -0400
@@ -102,6 +102,16 @@
  */
 @property (nonatomic, readonly, strong) NSArray<CPTemplate *> *templates;
 
+/**
+ The trait collection for the car's primary screen.
+ 
+ Your app should use this trait collection when deriving metrics, like screen scale, for
+ your templates. For example, images you display in your @c CPListTemplate should use a
+ display scale matching the scale of the @c carTraitCollection, not the scale of the
+ iOS device's screen.
+ */
+@property (nonatomic, readonly, strong) UITraitCollection *carTraitCollection;
+
 @end
 
 
@@ -138,12 +148,12 @@
 
  @note It is the responsibility of the delegate to maintain a reference to the interface controller beyond the scope of this method.
  */
-- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(CPWindow *)window;
+- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(nullable CPWindow *)window;
 
 /**
  The CarPlay screen has disconnected.
  */
-- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(CPWindow *)window;
+- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(nullable CPWindow *)window;
 
 @optional
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,75 @@
+//
+//  CPListImageRowItem.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPImageSet.h>
+#import <CarPlay/CPListSection.h>
+#import <CarPlay/CPBaseListItem.h>
+
+/**
+ * The maximum number of images allowed in a @c CPListImageRowItem.
+ * The system may display fewer than this number of images, depending on the available width of the car screen.
+ */
+extern NSUInteger const CPMaximumNumberOfGridImages;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPListImageRowItem : CPBaseListItem
+
+/**
+ Initialize a list image row item with a text string and an array of CPImageSets to use
+ for the grid of images.
+ 
+ @note The expected image size is given by CPImageRowImageSize. Images provided
+ will be resized to this size.
+ 
+ @discussion To properly size your images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+- (instancetype)initWithText:(NSString *)text gridImages:(NSArray<CPImageSet *> *)gridImages;
+
+/**
+ Read-only access to the grid images shown in a row in the cell.
+ 
+ @note The maximum number of images shown is CPMaximumNumberOfGridImages.
+ If you supply more images, only the first CPMaximumNumberOfGridImages will be used.
+ */
+@property (nonatomic, strong, readonly) NSArray<UIImage *> *gridImages;
+
+/**
+ Update the grid images displayed in this image row item. If this image row
+ item is already displayed in a list template, this image row item will be
+ automatically reloaded.
+ 
+ @see To update/reload the title of the image row item, assign to
+ the @c text property of the image row item.
+ */
+- (void)updateGridImages:(NSArray <CPImageSet *> *)gridImages;
+
+typedef void (^CPListImageRowHandler) (CPListImageRowItem *item,          // The image row item that the user selected.
+                                       NSInteger index,                   // The index of the image in the image row item that the user selected.
+                                       dispatch_block_t completionBlock); // A completion block you must call after processing the user's selection.
+
+/**
+ A block that is fired when the user selects one of the images in this image row item.
+ 
+ The user may also select the cell itself - for that event, specify a @c listItemHandler.
+ */
+@property (nullable, nonatomic, copy) CPListImageRowHandler listImageRowHandler;
+
+/**
+ The expected image size for the grid images in your @c CPListImageRowItem. Images provided
+ will be resized to this size.
+ 
+ @discussion To properly size your images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+@property (nonatomic, class, readonly) CGSize maximumImageSize;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-05-02 22:40:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-06-06 11:00:26.000000000 -0400
@@ -7,34 +7,70 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
+#import <CarPlay/CPListSection.h>
+#import <CarPlay/CPBaseListItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-extern CGSize const CPMaximumListItemImageSize; // 44 x 44
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSUInteger, CPListItemAccessoryType) {
+    CPListItemAccessoryTypeNone = 0,             // The list item will render without a trailing accessory, or using your custom image.
+    CPListItemAccessoryTypeDisclosureIndicator,  // The list item will display a disclosure indicator on its trailing side.
+    CPListItemAccessoryTypeCloud                 // The list item will display a cloud image on its trailing side, perhaps indicating remotely-available content.
+};
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSInteger, CPListItemPlayingIndicatorLocation) {
+    CPListItemPlayingIndicatorLocationLeading = 0, // The list item will display its now playing indicator on the leading side.
+    CPListItemPlayingIndicatorLocationTrailing,    // The list item will display its now playing indicator on the trailing side.
+};
 
 /**
  @c CPListItem describes a single object appearing in a list template.
- Each @c CPListItem is displayed in a single cell in the list.
+ Each @c CPListItem is displayed as a single cell in the list.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPListItem : NSObject <NSSecureCoding>
+@interface CPListItem : CPBaseListItem
+
+/**
+ Initialize a list item with text, detailtext, an image, an accessory type, and an accessory image.
+
+ @note The expected size of the image is given by +[CPListItem maximumImageSize].
+ Images that are not exactly this size will be resized.
+ 
+ If you specify an @c accessoryImage, your @c accessoryType will be set to @c CPListItemAccessoryTypeNone.
+ 
+ @discussion To properly size your list images, your app should consider the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+- (instancetype)initWithText:(nullable NSString *)text
+                  detailText:(nullable NSString *)detailText
+                       image:(nullable UIImage *)image
+              accessoryImage:(nullable UIImage *)accessoryImage
+               accessoryType:(CPListItemAccessoryType)accessoryType NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0));
 
 /**
  Initialize a list item with text, detailtext, an image, and a disclosure indicator.
 
- @note The maximum image size is 44 points by 44 points. If you supply a larger image,
- it will be scaled down to this size.
+ @note The expected size of the image is given by +[CPListItem maximumImageSize].
+ Images that are not exactly this size will be resized.
+ 
+ @discussion To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
  */
 - (instancetype)initWithText:(nullable NSString *)text
                   detailText:(nullable NSString *)detailText
                        image:(nullable UIImage *)image
-    showsDisclosureIndicator:(BOOL)showsDisclosureIndicator;
+    showsDisclosureIndicator:(BOOL)showsDisclosureIndicator API_DEPRECATED_WITH_REPLACEMENT("initWithText:detailText:image:accessoryImage:accessoryType:", ios(12.0, 14.0));
 
 /**
  Initialize a list item with text, detail text, and an image.
 
- @note The maximum image size is 44 points by 44 points. If you supply a larger image,
- it will be scaled down to this size.
+ @note The expected size of the image is given by +[CPListItem maximumImageSize].
+ Images that are not exactly this size will be resized.
+ 
+ @discussion To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
  */
 - (instancetype)initWithText:(nullable NSString *)text
                   detailText:(nullable NSString *)detailText
@@ -47,34 +83,99 @@
                   detailText:(nullable NSString *)detailText;
 
 /**
- The primary text shown in a cell displaying this list item.
- */
-@property (nullable, nonatomic, readonly, copy) NSString *text;
-
-/**
  Any extra text displayed below the primary text in a cell displaying this list item.
  */
-@property (nullable, nonatomic, readonly, copy) NSString *detailText;
+@property (nullable, nonatomic, copy, readonly) NSString *detailText;
 
 /**
  An image displayed on the leading side of a cell displaying this list item.
 
  @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
  */
-@property (nullable, nonatomic, readonly, strong) UIImage *image;
+@property (nullable, nonatomic, strong, readonly) UIImage *image;
+
+/**
+ An image displayed on the trailing side of a cell displaying this list item.
+ 
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ 
+ @note The expected size of the image is given by +[CPListItem maximumImageSize].
+ Images that are not exactly this size will be resized.
+ 
+ @note If set, this property takes precedence over the @c accessoryType.
+ */
+@property (nullable, nonatomic, strong, readonly) UIImage *accessoryImage;
+
+/**
+ An accessory image type to display in the trailing portion of this list item.
+ 
+ @note If you specify a custom accessoryImage, it will take priority over one of the
+ built-in accessory types specified here.
+ */
+@property (nonatomic, assign) CPListItemAccessoryType accessoryType API_AVAILABLE(ios(14.0));
 
 /**
  If YES, a cell displaying this list item will render with a disclosure indicator
  in the trailing side of the cell.
+ 
+ @note If set, this property takes precedence over showsCloudLabel.
+
+ Defaults to NO.
+ */
+@property (nonatomic, readonly, assign) BOOL showsDisclosureIndicator API_DEPRECATED_WITH_REPLACEMENT("CPListItemAccessoryType", ios(12.0, 14.0));
 
+/**
+ If YES, a cell displaying this list item will render with an explicit label to the trailing edge of the text
+ 
  Defaults to NO.
  */
-@property (nonatomic, readonly, assign) BOOL showsDisclosureIndicator;
+@property (nonatomic, assign) BOOL showsExplicitLabel API_AVAILABLE(ios(14.0));
+
+/**
+ Set a fractional value between 0 and 1 to display a progress bar on this list item.
+ */
+@property (nonatomic, assign) CGFloat playbackProgress API_AVAILABLE(ios(14.0));
+
+/**
+ Indicate that this list item represents content that is currently playing. This list item
+ will render with an icon indicating that this item is playing.
+ */
+@property (nonatomic, assign, getter=isPlaying) BOOL playing API_AVAILABLE(ios(14.0));
+
+/**
+ Specify the location in the list item for the now playing indicator.
+ 
+ Defaults to CPListItemPlayingIndicatorLocationLeading.
+ */
+@property (nonatomic, assign) CPListItemPlayingIndicatorLocation playingIndicatorLocation API_AVAILABLE(ios(14.0));
+
+/**
+ The expected image size for your @c CPListItem.
+ 
+ @discussion Images that are not exactly this size will be resized.
+ To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+@property (nonatomic, class, readonly) CGSize maximumImageSize API_AVAILABLE(ios(14.0));
+
+#pragma mark - Dynamic List Item Updates
+
+/**
+ Update the detail text in this list item, reloading this item in the table if needed.
+ */
+- (void)setDetailText:(NSString *)detailText API_AVAILABLE(ios(14.0));
+
+/**
+ Update the image in this list item, reloading this item in the table if needed.
+ */
+- (void)setImage:(UIImage *)image API_AVAILABLE(ios(14.0));
 
 /**
- Any custom user info related to this item.
+ Update the accessory image in this list item, reloading this item in the table if needed.
  */
-@property (nullable, nonatomic, strong) id userInfo;
+- (void)setAccessoryImage:(UIImage *)accessoryImage API_AVAILABLE(ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2020-05-02 22:40:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2020-06-18 10:43:24.000000000 -0400
@@ -5,8 +5,11 @@
 //  Copyright © 2018 Apple Inc. All rights reserved.
 //
 
-#import <CarPlay/CPListItem.h>
 #import <Foundation/Foundation.h>
+#import <CarPlay/CPBaseListItem.h>
+#import <CarPlay/CPListItem.h>
+#import <CarPlay/CPListImageRowItem.h>
+#import <CarPlay/CPMessageListItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -19,14 +22,14 @@
 /**
  Create a section with a list of items and an optional header and identifier.
  */
-- (instancetype)initWithItems:(NSArray<CPListItem *> *)items
+- (instancetype)initWithItems:(NSArray<__kindof CPBaseListItem *> *)items
                        header:(nullable NSString *)header
             sectionIndexTitle:(nullable NSString *)sectionIndexTitle;
 
 /**
  Create a section by specifying a list of items.
  */
-- (instancetype)initWithItems:(NSArray <CPListItem *> *)items;
+- (instancetype)initWithItems:(NSArray <__kindof CPBaseListItem *> *)items;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -46,7 +49,18 @@
 /**
  Items appearing in this section.
  */
-@property (nonatomic, readonly, copy) NSArray <CPListItem *> *items;
+@property (nonatomic, readonly, copy) NSArray <__kindof CPBaseListItem *> *items;
+
+/**
+ Search for an item in this section, returning its index
+ or @c NSNotFound if not found.
+ */
+- (NSUInteger)indexOfItem:(__kindof CPBaseListItem *)item;
+
+/**
+ Convenience access to the item in this section at the specified index.
+ */
+- (__kindof CPBaseListItem *)itemAtIndex:(NSUInteger)index;
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-05-02 22:40:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -6,7 +6,7 @@
 //
 
 #import <CarPlay/CPBarButtonProviding.h>
-#import <CarPlay/CPListItem.h>
+#import <CarPlay/CPBaseListItem.h>
 #import <CarPlay/CPListSection.h>
 #import <CarPlay/CPTemplate.h>
 #import <Foundation/Foundation.h>
@@ -30,7 +30,23 @@
 /**
  The list template's delegate is informed of list selection events.
  */
-@property (nullable, nonatomic, weak) id<CPListTemplateDelegate> delegate;
+@property (nullable, nonatomic, weak) id<CPListTemplateDelegate> delegate API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem listItemHandler]", ios(12.0, 14.0));
+
+/**
+ The maximum number of items, across all sections, that may appear in a @c CPListTemplate.
+ 
+ @note An exception will be thrown if your app initializes a list template with more than
+ this number of items.
+ */
+@property (nonatomic, class, readonly) NSUInteger maximumItemCount;
+
+/**
+ The maximum number of sections that may appear in a @c CPListTemplate.
+ 
+ @note An exception will be thrown if your app initializes a list template with more than
+ this number of sections.
+ */
+@property (nonatomic, class, readonly) NSUInteger maximumSectionCount;
 
 /**
  The sections displayed in this list.
@@ -48,9 +64,58 @@
  */
 - (void)updateSections:(NSArray <CPListSection *> *)sections;
 
+/**
+ The number of sections currently displayed in this list template.
+ */
+@property (nonatomic, readonly) NSUInteger sectionCount API_AVAILABLE(ios(14_0));
+
+/**
+ The number of items currently displayed in this list template, across all sections.
+ */
+@property (nonatomic, readonly) NSUInteger itemCount API_AVAILABLE(ios(14_0));
+
+#pragma mark - Item Access
+
+/**
+ Return an @c NSIndexPath for the specified item, if it exists in any section
+ in this list template, or nil if not found.
+ */
+- (nullable NSIndexPath *)indexPathForItem:(__kindof CPBaseListItem *)item;
+
+#pragma mark - Empty View
+
+/**
+ An optional array of strings, ordered from most to least preferred.
+ The variant strings should be provided as localized, displayable content.
+ The system will select the first variant that fits the available space.
+ 
+ If the list template does not contain any items (itemCount == 0), then
+ the template will display an empty view with a title and subtitle to indicate
+ that the template has no list items.
+ 
+ If the list template is updated to contain items, the empty view will be automatically
+ removed.
+ */
+@property (nonatomic, copy) NSArray<NSString *> *emptyViewTitleVariants API_AVAILABLE(ios(14_0));
+
+/**
+ An optional array of strings, ordered from most to least preferred.
+ The variant strings should be provided as localized, displayable content.
+ The system will select the first variant that fits the available space.
+ 
+ If the list template does not contain any items (itemCount == 0), then
+ the template will display an empty view with a title and subtitle to indicate
+ that the template has no list items.
+
+ If the list template is updated to contain items, the empty view will be automatically
+ removed.
+ */
+@property (nonatomic, copy) NSArray<NSString *> *emptyViewSubtitleVariants API_AVAILABLE(ios(14_0));
+
 @end
 
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem listItemHandler]", ios(12.0, 14.0))
 @protocol CPListTemplateDelegate <NSObject>
 
 /**
@@ -65,7 +130,7 @@
  @param item The item selected by the user
  @param completionHandler A completion block you must call after you have updated your UI.
  */
-- (void)listTemplate:(CPListTemplate *)listTemplate didSelectListItem:(CPListItem *)item completionHandler:(void (^)(void))completionHandler;
+- (void)listTemplate:(CPListTemplate *)listTemplate didSelectListItem:(__kindof CPBaseListItem *)item completionHandler:(void (^)(void))completionHandler;
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2020-05-02 22:40:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2020-06-18 10:42:08.000000000 -0400
@@ -62,6 +62,67 @@
 @property (nonatomic, copy) NSArray<NSAttributedString *> *attributedInstructionVariants;
 
 /**
+ dashboardSymbolImage is a @c UIImage representing the maneuver that will be used on the dashboard. Provide variants for UIUserInterfaceStyleLight and UIUserInterfaceStyleDark that will be used against light backgrounds and dark backgrounds. If no dashboard image
+ is provided, symbolImage will be used.
+ */
+@property (nullable, nonatomic, strong) UIImage *dashboardSymbolImage;
+
+/**
+ dashboardJunctionImage is a @c UIImage used to display a junction for the maneuver on the dashboard. If no dashboard junction image is provided, junctionImage will be used.
+ 
+ @note The maximum image size is 140 points by 100 points. If necessary, images will be scaled down to fit while maintaining the aspect ratio.
+ */
+@property (nullable, nonatomic, strong) UIImage *dashboardJunctionImage;
+
+/**
+ dashboardInstructionVariants is an array of @c NSString representing the instruction for this maneuver on the dashboard, arranged from most to least preferred. If no dashboard variants are provided, the system will check for attributedInstructionVariants, then instructionVariants.
+ The variant strings should be provided as localized, displayable content.
+ */
+@property (nonatomic, copy) NSArray<NSString *> *dashboardInstructionVariants;
+
+/**
+ dashboardAttributedInstructionVariants is an array of @c NSAttributedString representing the instruction for this maneuver on the dashboard,
+ arranged from most to least preferred.
+ 
+ @c dashboardAttributedInstructionVariants will be preferred over dashboardInstructionVariants. If no dashboard attributed variants are provided, dashboardInstructionVariants will be used.
+ 
+ Only one attribute is presently supported: text attachments. You may annotate a maneuver instruction with an image
+ by including a text attachment. The maximum text attachment image size is 64x16 points.
+
+ @warning All attributes other than text attachment attributes will be removed from your attributed string.
+
+ @see +[NSAttributedString attributedStringWithAttachment:], -[NSTextAttachment image]
+ */
+@property (nonatomic, copy) NSArray<NSAttributedString *> *dashboardAttributedInstructionVariants;
+
+/**
+ notificationSymbolImage is a @c UIImage representing the maneuver that will be used in a notification banner. Provide variants for UIUserInterfaceStyleLight and UIUserInterfaceStyleDark that will be used against light backgrounds and dark backgrounds. If no
+ notification symbol image is provided, symbolImage will be used.
+ */
+@property (nullable, nonatomic, strong) UIImage *notificationSymbolImage;
+
+/**
+ notificationInstructionVariants is an array of @c NSString representing the instruction for this maneuver in a notification banner, arranged from most to least preferred. If no notification instruction variants are provided, the system will check for attributedInstructionVariants, then instructionVariants.
+ The variant strings should be provided as localized, displayable content.
+ */
+@property (nonatomic, copy) NSArray<NSString *> *notificationInstructionVariants;
+
+/**
+ notificationAttributedInstructionVariants is an array of @c NSAttributedString representing the instruction for this maneuver in a notification banner,
+ arranged from most to least preferred.
+ 
+ @c notificationAttributedInstructionVariants will be preferred over instructionVariants. If no notification attributed variants are provided, notificationInstructionVariants will be used.
+ 
+ Only one attribute is presently supported: text attachments. You may annotate a maneuver instruction with an image
+ by including a text attachment. The maximum text attachment image size is 64x16 points.
+
+ @warning All attributes other than text attachment attributes will be removed from your attributed string.
+
+ @see +[NSAttributedString attributedStringWithAttachment:], -[NSTextAttachment image]
+ */
+@property (nonatomic, copy) NSArray<NSAttributedString *> *notificationAttributedInstructionVariants;
+
+/**
  Any custom user info related to this maneuver.
  */
 @property (nullable, nonatomic, strong) id userInfo;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2020-05-02 22:37:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2020-06-06 11:00:26.000000000 -0400
@@ -78,6 +78,13 @@
 - (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration;
 
 /**
+* Display a preview for a trip. Used to provide an overview for the upcoming trip or can show multiple trip options,
+* such as for search results. Trip previews can appear over an active navigation session. Number of trips will be
+* limited to 12. Optionally provide a CPTrip object from the list of trips to be selected when initially presented.
+*/
+- (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews selectedTrip:(nullable CPTrip *)selectedTrip textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration;
+
+/**
  * Display the route choices for a single trip. Trip previews can appear over an active navigation session.
  */
 - (void)showRouteChoicesPreviewForTrip:(CPTrip *)tripPreview textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageComposeBarButton.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  CPMessageComposeBarButton.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CarPlay.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface CPMessageComposeBarButton : CPBarButton
+
+/**
+Convenience initializer that creates a message compose button with a system-provided image.
+
+@note This button type does not use a handler. Instead, tapping this button will activate Siri
+ and launch into a compose message flow.
+*/
+- (instancetype)init;
+
+/**
+ Convenience initializer that creates a message compose button with a custom image.
+ 
+ @note This button type does not use a handler. Instead, tapping this button will activate Siri
+ and launch into a compose message flow.
+ */
+- (instancetype)initWithImage:(UIImage *)image;
+
+@property (nullable, nonatomic, copy) NSString *title NS_UNAVAILABLE;
+
+- (instancetype)initWithImage:(UIImage *)image
+                      handler:(nullable CPBarButtonHandler)handler NS_UNAVAILABLE;
+- (instancetype)initWithTitle:(NSString *)title
+                      handler:(nullable CPBarButtonHandler)handler NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2020-06-06 11:00:26.000000000 -0400
@@ -0,0 +1,168 @@
+//
+//  CPMessageListItem.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPBaseListItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Maximum size of an image or accessory image in a @c CPMessageListItem.
+ */
+extern CGSize const CPMaximumMessageItemImageSize;
+
+/**
+ Types of glyphs that may appear in the leading region of a message cell.
+ */
+typedef NS_ENUM(NSUInteger, CPMessageLeadingItem) {
+    CPMessageLeadingItemNone, // The list item will render without a leading glyph.
+    CPMessageLeadingItemPin,  // The list item will render with a pin glyph on the leading side.
+    CPMessageLeadingItemStar  // The list item will render with a star glyph on the leading side.
+};
+
+/**
+ Types of glyphs that may appear in the trailing region of a message cell.
+ */
+typedef NS_ENUM(NSUInteger, CPMessageTrailingItem) {
+    CPMessageTrailingItemNone, // The list item will render without a trailing glyph.
+    CPMessageTrailingItemMute  // The list item will render with a mute glyph on the trailing side.
+};
+
+/**
+ @c CPMessageListItemLeadingConfiguration encapsulates the configuration options for
+ the leading side of your message list cell.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPMessageListItemLeadingConfiguration : NSObject
+
+@property (nonatomic, readonly, getter=isUnread) BOOL unread;
+@property (nonatomic, readonly) CPMessageLeadingItem leadingItem;
+@property (nonatomic, readonly, nullable) UIImage *leadingImage;
+
+/**
+ @param leadingItem An optional glyph displayed on the leading side of the cell.
+ @param leadingImage An optional image displayed on the leading side of the cell.
+ @param unread Whether this conversation is unread. If unread, the list item
+ will render with an unread indicator and tapping this item will read the conversation. If read,
+ no unread indicator will be displayed and tapping this item will compose a new message.
+ 
+ @discussion To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+- (instancetype)initWithLeadingItem:(CPMessageLeadingItem)leadingItem
+                       leadingImage:(nullable UIImage *)leadingImage
+                             unread:(BOOL)unread NS_SWIFT_NAME(init(leadingItem:leadingImage:unread:));
+
+@end
+
+/**
+ @c CPMessageListItemTrailingConfiguration encapsulates the configuration options for
+ the trailing side of your message list cell.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPMessageListItemTrailingConfiguration : NSObject
+
+@property (nonatomic, readonly) CPMessageTrailingItem trailingItem;
+@property (nonatomic, readonly, nullable) UIImage *trailingImage;
+
+/**
+ @param trailingItem An optional glyph displayed on the trailing side of the cell.
+ @param trailingImage An optional image displayed on the trailing side of the cell.
+ 
+ @discussion To properly size your list images, your app should size them to the display scale of the car screen.
+ See -[CPInterfaceController carTraitCollection].
+ */
+- (instancetype)initWithTrailingItem:(CPMessageTrailingItem)trailingItem
+                       trailingImage:(nullable UIImage *)trailingImage;
+
+@end
+
+/**
+ @c CPMessageListItem is a special variant of a list item for use in a @c CPListTemplate.
+ Unlike @c CPListItem, your application will not receive a callback when the user
+ selects a @c CPMessageListItem in your list template. Instead, Siri will be invoked
+ using the parameters you specify in your message item and the user will continue a
+ message compose, read, or reply flow through Siri.
+ 
+ There are two modes of operation for @c CPMessageListItem:
+ 
+   To represent an existing conversation with one or more recipients, use the @c CPMessageListItem
+   initializer that accepts a conversation identifier. This identifier is not directly displayed
+   to the user; rather, it should be a value meaningful to your app to identify the conversation.
+ 
+   To represent a contact or person entity, use the @c CPMessageListItem initializer that
+   accepts a full name and phone/email. When the user selects this item, Siri will perform
+   a message compose flow.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPMessageListItem : CPBaseListItem
+
+/**
+ Initialize a @c CPMessageListItem for use in a @c CPListTemplate.
+
+ @param conversationIdentifier A value meaningful to your app to identify this conversation.
+ This identifier is not directly displayed to the user; rather, when the user selects this list item,
+ SiriKit will pass this identifier back to your app for your own use.
+ @param text This is the main text label displayed to the user as well as spoken by
+ Siri when the user selects this list item.
+ @param leadingConfiguration A set of configuration options for the leading side of the list item.
+ @param trailingConfiguration A set of configuration options for the trailing side of the list item.
+ @param detailText Any additional text displayed underneath the @c conversationName.
+ @param trailingText Any additional text displayed along the trailing side of the cell.
+
+ @note The maximum image size is CPMaximumMessageItemImageSize. If you supply a larger image,
+ it will be scaled down to this size.
+*/
+- (instancetype)initWithConversationIdentifier:(NSString *)conversationIdentifier
+                                          text:(NSString *)text
+                          leadingConfiguration:(CPMessageListItemLeadingConfiguration *)leadingConfiguration
+                         trailingConfiguration:(nullable CPMessageListItemTrailingConfiguration *)trailingConfiguration
+                                    detailText:(nullable NSString *)detailText
+                                  trailingText:(nullable NSString *)trailingText;
+
+/**
+ Initialize a @c CPMessageListItem for use in a @c CPListTemplate.
+
+ @param fullName The full name of the contact entity represented by this list item. This text
+ will be displayed as the main text label in the cell and will be spoken by Siri.
+ @param phoneOrEmailAddress A phone or email address for this contact entity that can be used
+ to compose a message.
+ @param leadingConfiguration A set of configuration options for the leading side of the list item.
+ @param trailingConfiguration A set of configuration options for the trailing side of the list item.
+ @param detailText Any additional text displayed underneath the @c conversationName.
+ @param trailingText Any additional text displayed along the trailing side of the cell.
+
+ @note The maximum image size is CPMaximumMessageItemImageSize. If you supply a larger image,
+ it will be scaled down to this size.
+*/
+- (instancetype)initWithFullName:(NSString *)fullName
+             phoneOrEmailAddress:(NSString *)phoneOrEmailAddress
+            leadingConfiguration:(CPMessageListItemLeadingConfiguration *)leadingConfiguration
+           trailingConfiguration:(nullable CPMessageListItemTrailingConfiguration *)trailingConfiguration
+                      detailText:(nullable NSString *)detailText
+                    trailingText:(nullable NSString *)trailingText;
+
+/**
+ To update the @c CPMessageListItem, assign to any of these properties. If displayed in a
+ list template, the list item will be automatically reloaded.
+ */
+@property (nonatomic, copy, nullable) NSString *conversationIdentifier;
+@property (nonatomic, copy, nullable) NSString *phoneOrEmailAddress;
+@property (nonatomic, strong) CPMessageListItemLeadingConfiguration *leadingConfiguration;
+@property (nonatomic, strong, nullable) CPMessageListItemTrailingConfiguration *trailingConfiguration;
+@property (nonatomic, copy, nullable) NSString *detailText;
+@property (nonatomic, copy, nullable) NSString *trailingText;
+
+/**
+ Handlers are not invoked when the user selects this list item in a list template. Instead, Siri
+ will be invoked using the parameters you specify in your message list item and the user will
+ continue a message compose, read, or reply flow through Siri.
+ */
+@property (nonatomic, copy, nullable) CPListItemHandler listItemHandler API_UNAVAILABLE(ios);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,77 @@
+//
+//  CPNowPlayingButton.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSUInteger, CPNowPlayingButtonType) {
+    CPNowPlayingButtonTypeShuffle,
+    CPNowPlayingButtonTypeAddToLibrary,
+    CPNowPlayingButtonTypeMore,
+    CPNowPlayingButtonTypePlaybackRate,
+    CPNowPlayingButtonTypeRepeat,
+    CPNowPlayingButtonTypeImage
+};
+
+extern CGSize const CPNowPlayingButtonMaximumImageSize;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPNowPlayingButton : NSObject <NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/**
+ Initialize a button with a system-provided default image.
+ 
+ @param buttonType A CPNowPlayingButtonType enum. Specifies which CPNowPlayingButton corresponds to which system-provided default image.
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+ */
+- (instancetype)initWithButtonType:(CPNowPlayingButtonType)buttonType
+                           handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler;
+
+/**
+ Initialize a button with a custom image.
+ 
+ @param image A custom image for this button. The maximum image size is CPNowPlayingButtonMaximumImageSize; larger images will be scaled down.
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+ */
+- (instancetype)initWithImage:(UIImage *)image
+                      handler:(void (^ _Nullable)(CPNowPlayingButton *nowPlayingButton))handler;
+
+/**
+ The type of button on the now playing template. For buttons using a custom image, the type is CPNowPlayingButtonTypeImage.
+ */
+@property (nonatomic, readonly) CPNowPlayingButtonType nowPlayingButtonType;
+
+/**
+ A Boolean value indicating whether the button is enabled.
+
+ @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ */
+@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+
+/**
+ A Boolean value indicating whether the button is selected. When selected, the button draws with a selected appearance to
+ indicate its selected state.
+ 
+ @discussion Only custom image buttons may display a custom selected state. Other system-provided buttons, like repeat
+ and shuffle, change their selected states depending on what your app reports for current repeat and shuffle states.
+ */
+@property (nonatomic, assign, getter=isSelected) BOOL selected;
+
+/**
+ The custom image, if any, displayed on the button.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ */
+@property (nullable, nonatomic, readonly, strong) UIImage *image;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,102 @@
+//
+//  CPNowPlayingTemplate.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CarPlay/CPTemplate.h>
+#import <UIKit/UIKit.h>
+#import <CarPlay/CPNowPlayingButton.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CPNowPlayingTemplate;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPNowPlayingTemplateDelegate <NSObject>
+@optional
+
+/**
+ The user has selected the Up Next button on the now playing template. Your application
+ should push a new template displaying the list of upcoming or queued content.
+ */
+- (void)nowPlayingTemplateUpNextButtonTapped:(CPNowPlayingTemplate *)nowPlayingTemplate;
+
+/**
+ The user has selected the album/artist button on the now playing template. Your application
+ should push a new template displaying the content appearing in this container (album, playlist, or show).
+ */
+- (void)nowPlayingTemplateAlbumArtistButtonTapped:(CPNowPlayingTemplate *)nowPlayingTemplate;
+
+@end
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPNowPlayingTemplate : CPTemplate
+
+/**
+ Access the shared now playing template for your app. Instead of creating your own
+ now playing template, you should configure the properties and set the delegate of
+ this shared instance.
+ 
+ You should present this shared instance when your app needs to present now playing,
+ for example in response to the user selecting a playable item.
+ 
+ When the system needs to present now playing on behalf of your app, it will present
+ this shared instance.
+ */
++ (instancetype)sharedNowPlayingTemplate;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ The template's delegate is informed of Now Playing events.
+ */
+@property (nullable, nonatomic, weak) id<CPNowPlayingTemplateDelegate> delegate;
+
+/**
+ Playback control buttons on the Now Playing screen, like repeat, shuffle, and more.
+ 
+ Your application may specify a maximum of 5 now playing buttons.
+ 
+ @discussion Buttons are filled in array order, from the leading side to the trailing side of the screen.
+ */
+@property (nonatomic, strong, readonly) NSArray<CPNowPlayingButton *> *nowPlayingButtons;
+
+/**
+ A Boolean value indicating whether the "Up Next" button on the upper right of a Now Playing view is enabled.
+
+ @discussion Set the value of this property to @c YES to enable the button.
+ 
+ Defaults to NO.
+ */
+@property (nonatomic, assign, getter=isUpNextButtonEnabled) BOOL upNextButtonEnabled;
+
+/**
+ If your template elects to display the "Up Next" button, you may optionally specify a string
+ indicating the title for the up next button. If no title is specified, a default system title
+ will be used.
+ 
+ @see -[CPNowPlayingTemplate upNextButtonEnabled].
+ */
+@property (nonatomic, copy) NSString *upNextTitle;
+
+/**
+ A Boolean value indicating whether the string that displays the album and artist above the playback controls should be a tappable button
+ 
+ @discussion Set the value of this property to @c YES to enable the button.
+ 
+ Defaults to NO.
+ */
+@property (nonatomic, assign, getter=isAlbumArtistButtonEnabled) BOOL albumArtistButtonEnabled;
+
+/**
+ Update the buttons displayed in this Now Playing template.
+ */
+- (void)updateNowPlayingButtons:(NSArray <CPNowPlayingButton *> *)nowPlayingButtons;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,69 @@
+//
+//  CPPointOfInterest.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPEntity.h>
+#import <Foundation/Foundation.h>
+
+@class MKMapItem, CPImageSet, CPEntityButton;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPPointOfInterest : CPEntity
+
+/**
+Default Initializer for  CPPointOfInterestTemplate
+
+@param location Location indicator use by map annotations.
+@param title Primary title for this point of interest
+@param subtitle Optional: Secondary title for this point of interest
+@param informativeText Optional: tertirary label for this point of interest
+@param pinImageSet Optional: a custom map annotation image
+
+CPPointOfInterest instances appear on the Point of Interest map view as both selectable items in the table view overlay and as map annotations.
+*/
+
+- (instancetype)initWithLocation:(MKMapItem *)location
+                           title:(NSAttributedString *)title
+                        subtitle:(nullable NSAttributedString *)subtitle
+                 informativeText:(nullable NSAttributedString *)informativeText
+                    pinImageSet:(nullable CPImageSet *)pinImageSet NS_DESIGNATED_INITIALIZER;
+
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) MKMapItem *location;
+
+/**
+ Point of Interest table cell properties
+*/
+@property (nonatomic, readonly) NSAttributedString *title;
+@property (nonatomic, readonly) NSAttributedString *subtitle;
+@property (nonatomic, readonly) NSAttributedString *informativeText;
+
+/**
+Image used for map view annotations
+*/
+@property (nonatomic, strong) CPImageSet *pinImageSet;
+
+/**
+Point of Interest secondary card details
+*/
+@property (nonatomic, strong, nullable) NSAttributedString *detailsTitle;
+@property (nonatomic, strong, nullable) NSAttributedString *detailsSubtitle;
+@property (nonatomic, strong, nullable) NSAttributedString *detailsInformativeText;
+
+/**
+Point of Interest secondary card buttons
+*/
+@property (nullable, nonatomic, strong) CPEntityButton *primaryButton;
+@property (nullable, nonatomic, strong) CPEntityButton *secondaryButton;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,75 @@
+//
+//  CPPointOfInterestTemplate.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPPointOfInterest.h>
+#import <MapKit/MKGeometry.h>
+
+@class CPPointOfInterestTemplate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+
+@protocol CPPointOfInterestTemplateDelegate <NSObject>
+
+/**
+ The user has changed the map region on the Points of Interest template. Your application
+ should return an updated entity reflecting points of interest contained by the new region..
+ */
+@required
+- (void)pointOfInterestTemplate:(CPPointOfInterestTemplate *)aTemplate didChangeMapRegion:(MKCoordinateRegion)region;
+
+@end
+
+
+@interface CPPointOfInterestTemplate : CPTemplate
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+
+/**
+Default Initializer for CPPointOfInterestTemplate
+
+CPPointOfInterestTemplate display a map view with selectable points of interest.
+ 
+ @param title Template title
+ @param pointsOfInterest Points ot Interests to be presented in a map view
+ @param selectedIndex  Index of selected point of interest instance referenced in the pointsOfInterest arary, use NSNotFound to indicate no selection.
+*/
+
+- (instancetype)initWithTitle:(NSAttributedString *)title pointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest selectedIndex:(NSInteger)selectedIndex NS_DESIGNATED_INITIALIZER;
+
+/**
+Template title appears on the template point of interest picker
+*/
+@property (nonatomic, strong) NSAttributedString *title;
+
+/**
+Update the template with a list of points of interests to dispay
+ 
+ @param pointsOfInterest Points ot Interests to be presented in a map view
+ @param selectedIndex  Index of selected point of interest instance references in the pointsOfInterest arary, use NSNotFound to indicate no selection.
+*/
+- (void)setPointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest selectedIndex:(NSInteger)selectedIndex;
+
+@property (nonatomic, readonly) NSArray<CPPointOfInterest*> *pointsOfInterest;
+
+/**
+Designate an instance in the pointsOfInterest array to highlight.
+*/
+@property (nonatomic) NSInteger selectedIndex;
+
+/**
+ The Point of Interest template's delegate is informed of user events.
+ */
+@property (nullable, nonatomic, weak) id<CPPointOfInterestTemplateDelegate> pointOfInterestDelegate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTabBarTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -0,0 +1,69 @@
+//
+//  CPTabBarTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPTemplate.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol CPTabBarTemplateDelegate;
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPTabBarTemplate : CPTemplate
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ Initialize the tab bar with an array of templates. The tab bar supports a maximum of 4 templates.
+ Each template in the array becomes a tab on the tab bar.
+ */
+- (instancetype)initWithTemplates:(NSArray <__kindof CPTemplate *> *)templates;
+
+/**
+ The tab bar delegate is informed of tab bar events, like selecting a tab.
+ */
+@property (nullable, nonatomic, weak) id<CPTabBarTemplateDelegate> delegate;
+
+/**
+ The maximum number of tabs that your app may display in a @c CPTabBarTemplate,
+ depending on the entitlements that your app declares.
+ 
+ @warning The system will throw an exception if your app attempts to display more
+ than this number of tabs in your tab bar template.
+ */
+@property (nonatomic, class, readonly) NSUInteger maximumTabCount;
+
+/**
+ The currently-visible templates in the tab bar. Each template corresponds to
+ a single tab on the tab bar.
+ */
+@property (nonatomic, strong, readonly) NSArray <__kindof CPTemplate *> *templates;
+
+/**
+ The currently-selected template in the tab bar.
+ */
+@property (nonatomic, strong, readonly, nullable) __kindof CPTemplate *selectedTemplate;
+
+/**
+ Update the tabs displayed in this tab bar, replacing the currently-visible tabs.
+ Each template in the array becomes a tab on the tab bar.
+ */
+- (void)updateTemplates:(NSArray <__kindof CPTemplate *> *)newTemplates;
+
+@end
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPTabBarTemplateDelegate <NSObject>
+
+/**
+ The user has selected one of the tabs in the tab bar template, bringing the selected template to the foreground.
+ */
+- (void)tabBarTemplate:(CPTabBarTemplate *)tabBarTemplate didSelectTemplate:(__kindof CPTemplate *)selectedTemplate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	2020-05-02 22:40:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	2020-06-18 10:43:24.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -20,6 +21,42 @@
  */
 @property (nullable, nonatomic, strong) id userInfo;
 
+#pragma mark - Tabs
+
+/**
+ When this template is the first template displayed in a @c CPTabBarTemplate's tab, the tab will inherit
+ the @c tabTitle specified in this template.
+ 
+ @note If no @c tabTitle is specified, the tab will inherit the template's title, if any.
+ 
+ @note Your template should specify either a @c tabSystemItem OR both a @c tabImage and @c tabTitle.
+ */
+@property (nullable, nonatomic, copy) NSString *tabTitle;
+
+/**
+ When this template is the first template displayed in a @c CPTabBarTemplate's tab, the tab will inherit
+ the image specified in this template. If a tabSystemItem is also specified, tabImage will take precedence.
+ 
+ @note Your template should specify either a @c tabSystemItem OR both a @c tabImage and @c tabTitle.
+ */
+@property (nullable, nonatomic, strong) UIImage *tabImage;
+
+/**
+ When this template is the first template displayed in a @c CPTabBarTemplate's tab, the tab will inherit
+ the system image AND system title specified in this template.
+ 
+ @note Your template should specify either a @c tabSystemItem OR both a @c tabImage and @c tabTitle.
+ */
+@property (nonatomic) UITabBarSystemItem tabSystemItem;
+
+/**
+ When this template is the first template displayed in a @c CPTabBarTemplate's tab, the tab may optionally
+ display a badge indicator.
+ 
+ @note This defaults to NO. Specify YES to display a badge indicator on this tab.
+*/
+@property (nonatomic) BOOL showsTabBadge;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h	2020-05-02 22:40:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h	2020-06-18 10:43:24.000000000 -0400
@@ -25,13 +25,38 @@
  of this window.
  
  @note The interfaceController object will be strongly retained by the CPTemplateApplicationScene, the delegate does not need to retain it.
+ 
+ @note This method is provided only for navigation apps; other apps should use the variant that does not provide a window.
+ */
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
+   didConnectInterfaceController:(CPInterfaceController *)interfaceController
+                        toWindow:(CPWindow *)window;
+
+/**
+ The CarPlay screen has connected and is ready to present content.
+ 
+ Your app should create its view controller and assign it to the @c rootViewController property
+ of this window.
+ 
+ @note The interfaceController object will be strongly retained by the CPTemplateApplicationScene, the delegate does not need to retain it.
+  */
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
+   didConnectInterfaceController:(CPInterfaceController *)interfaceController;
+
+/**
+ The CarPlay screen has disconnected.
+ 
+ @note This method is provided only for navigation apps; other apps should use the variant that does not provide a window.
  */
-- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didConnectInterfaceController:(CPInterfaceController *)interfaceController toWindow:(CPWindow *)window;
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
+didDisconnectInterfaceController:(CPInterfaceController *)interfaceController
+                      fromWindow:(CPWindow *)window;
 
 /**
  The CarPlay screen has disconnected.
  */
-- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didDisconnectInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(CPWindow *)window;
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene
+didDisconnectInterfaceController:(CPInterfaceController *)interfaceController;
 
 /**
  If your application posts a @c CPNavigationAlert while backgrounded, a notification banner may be presented to the user.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-04-22 02:19:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-06-18 04:00:28.000000000 -0400
@@ -34,6 +34,11 @@
   - Selector: 'templateApplicationDashboardScene:didConnectDashboardController:toWindow:'
     SwiftName: 'templateApplicationDashboardScene(_:didConnect:to:)'
     MethodKind: Instance
+- Name: CPPointOfInterestTemplateDelegate
+  Methods:
+  - Selector: 'pointOfInterestTemplate:didChangeMapRegion:'
+    SwiftName: 'pointOfInterestTemplate(_:didChangeMapRegion:)'
+    MethodKind: Instance
 
 
 Tags:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-05-02 22:40:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-06-18 10:43:24.000000000 -0400
@@ -12,25 +12,39 @@
 #import <CarPlay/CPAlertTemplate.h>
 #import <CarPlay/CPBarButton.h>
 #import <CarPlay/CPBarButtonProviding.h>
+#import <CarPlay/CPContactEntity.h>
+#import <CarPlay/CPContactTemplate.h>
 #import <CarPlay/CPDashboardButton.h>
 #import <CarPlay/CPDashboardController.h>
+#import <CarPlay/CPEntity.h>
+#import <CarPlay/CPEntityButton.h>
 #import <CarPlay/CPGridButton.h>
 #import <CarPlay/CPGridTemplate.h>
 #import <CarPlay/CPImageSet.h>
+#import <CarPlay/CPInformationTemplate.h>
 #import <CarPlay/CPInterfaceController.h>
+#import <CarPlay/CPDetailLabel.h>
+#import <CarPlay/CPListImageRowItem.h>
 #import <CarPlay/CPListItem.h>
 #import <CarPlay/CPListSection.h>
 #import <CarPlay/CPListTemplate.h>
 #import <CarPlay/CPManeuver.h>
 #import <CarPlay/CPMapButton.h>
 #import <CarPlay/CPMapTemplate.h>
+#import <CarPlay/CPMessageComposeBarButton.h>
+#import <CarPlay/CPMessageListItem.h>
 #import <CarPlay/CPNavigationAlert.h>
 #import <CarPlay/CPNavigationSession.h>
+#import <CarPlay/CPNowPlayingButton.h>
+#import <CarPlay/CPNowPlayingTemplate.h>
+#import <CarPlay/CPPointOfInterest.h>
+#import <CarPlay/CPPointOfInterestTemplate.h>
 #import <CarPlay/CPSearchTemplate.h>
 #import <CarPlay/CPSessionConfiguration.h>
+#import <CarPlay/CPTabBarTemplate.h>
 #import <CarPlay/CPTemplate.h>
-#import <CarPlay/CPTemplateApplicationScene.h>
 #import <CarPlay/CPTemplateApplicationDashboardScene.h>
+#import <CarPlay/CPTemplateApplicationScene.h>
 #import <CarPlay/CPTravelEstimates.h>
 #import <CarPlay/CPTrip.h>
 #import <CarPlay/CPTripPreviewTextConfiguration.h>

```