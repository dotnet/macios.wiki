#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/9479/files

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	2020-07-31 13:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	2020-08-13 13:11:59.000000000 -0400
@@ -13,40 +13,19 @@
 /**
  This class isn't meant to be initialized directly; instead, please see @c CPListItem and @c CPListImageRowItem.
  */
+API_DEPRECATED_WITH_REPLACEMENT("CPSelectableListItem", ios(14.0, 14.0))
 @interface CPBaseListItem : NSObject <NSSecureCoding>
 
-typedef void (^CPListItemHandler) (__kindof CPBaseListItem *item,     // The list item that the user selected in your list template
-                                   dispatch_block_t completionBlock); // A completion block that must be called after you process the user's selection.
-
-/**
- An optional action block, fired when the user selects this item in a list template.
- */
-@property (nullable, nonatomic, copy) CPListItemHandler listItemHandler;
-
-/**
- The primary text shown in a cell displaying this list item.
- */
-@property (nullable, nonatomic, copy, readonly) NSString *text;
-
 /**
  Any custom user info related to this item.
  */
 @property (nullable, nonatomic, strong) id userInfo;
 
 /**
- Base initializer. Only to be used by subclasses.
- */
-- (instancetype)initWithText:(nullable NSString *)text;
-
-#pragma mark - Dynamic List Item Updates
-
-/**
- Assign a new text label to this list item, automatically reloading this item in its list template.
+ An optional action block, fired when the user selects this item in a list template.
  */
-- (void)setText:(NSString *)text API_AVAILABLE(ios(14.0));
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
+@property (nullable, nonatomic, copy) void (^listItemHandler) (__kindof CPBaseListItem *item,
+                                                               dispatch_block_t completionBlock) API_DEPRECATED_WITH_REPLACEMENT("-handler", ios(14.0, 14.0));
 
 @end 
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationRatingItem.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationRatingItem.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationRatingItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationRatingItem.h	2020-08-13 13:11:59.000000000 -0400
@@ -0,0 +1,34 @@
+//
+//  CPInformationRatingItem.h
+//  CarPlay
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CarPlay/CPInformationItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPInformationRatingItem : CPInformationItem
+
+/**
+ Initializes a new  item to be used with @c CPInformationTemplate.
+ 
+ @param rating A number incremented by 0.5 intervals between 0 and maximumRating that will be styled by the template as the rating of the item.
+ @param maximumRating A whole number between 1 - 5 that will be styled by the template as the maximum rating of the item.
+ @param title An optional string that will be styled by the template as the title text of the item.
+ @param detail An optional string that will be styled by the template as the detail text of the item.
+ */
+- (instancetype)initWithRating:(nullable NSNumber *)rating maximumRating:(nullable NSNumber *)maximumRating title:(nullable NSString *)title detail:(nullable NSString *)detail NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly, nullable) NSNumber *rating;
+@property (nonatomic, readonly, nullable) NSNumber *maximumRating;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	2020-07-31 13:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInformationTemplate.h	2020-08-13 13:11:59.000000000 -0400
@@ -8,6 +8,7 @@
 #import <CarPlay/CPTextButton.h>
 #import <CarPlay/CPTemplate.h>
 #import <CarPlay/CPInformationItem.h>
+#import <CarPlay/CPInformationRatingItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-07-31 13:10:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2020-08-13 13:09:58.000000000 -0400
@@ -147,9 +147,9 @@
  The trait collection for the car's primary screen.
  
  Your app should use this trait collection when deriving metrics, like screen scale, for
- your templates. For example, images you display in your @c CPListTemplate should use a
+ your templates. For example, images you display in any template should be sized to a
  display scale matching the scale of the @c carTraitCollection, not the scale of the
- iOS device's screen.
+ iOS device's main screen.
  */
 @property (nonatomic, readonly, strong) UITraitCollection *carTraitCollection API_AVAILABLE(ios(14.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-07-31 13:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-08-13 13:11:58.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <CarPlay/CPImageSet.h>
 #import <CarPlay/CPListSection.h>
+#import <CarPlay/CPListItemTypes.h>
 #import <CarPlay/CPBaseListItem.h>
 
 /**
@@ -18,7 +19,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPListImageRowItem : CPBaseListItem
+@interface CPListImageRowItem : CPBaseListItem <CPSelectableListItem>
 
 /**
  Initialize a list image row item with a text string and an array of @c UIImage
@@ -40,6 +41,22 @@
 - (instancetype)initWithText:(NSString *)text images:(NSArray<UIImage *> *)images;
 
 /**
+ The primary text shown in a cell displaying this list item.
+ */
+@property (nonatomic, copy, nullable) NSString *text;
+
+/**
+ Any custom user info related to this item.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
+/**
+ An optional action block, fired when the user selects this item in a list template.
+ */
+@property (nullable, nonatomic, copy) void (^handler) (id <CPSelectableListItem> item,
+                                                       dispatch_block_t completionBlock) API_AVAILABLE(ios(14.0));
+
+/**
  Read-only access to the grid images shown in a row in the cell.
  
  @note The maximum number of images shown is @c CPMaximumNumberOfGridImages.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-07-31 13:10:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-08-13 13:09:59.000000000 -0400
@@ -7,17 +7,19 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
-#import <CarPlay/CPListSection.h>
+#import <CarPlay/CPListItemTypes.h>
 #import <CarPlay/CPBaseListItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class CPListSection;
+
 /**
  @c CPListItem describes a single object appearing in a list template.
  Each @c CPListItem is displayed as a single cell in the list.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPListItem : CPBaseListItem
+@interface CPListItem : CPBaseListItem <CPSelectableListItem>
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSInteger, CPListItemAccessoryType) {
@@ -53,7 +55,7 @@
                   detailText:(nullable NSString *)detailText
                        image:(nullable UIImage *)image
               accessoryImage:(nullable UIImage *)accessoryImage
-               accessoryType:(CPListItemAccessoryType)accessoryType NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0));
+               accessoryType:(CPListItemAccessoryType)accessoryType API_AVAILABLE(ios(14.0));
 
 /**
  Initialize a list item with text, detail text, and an image.
@@ -156,6 +158,27 @@
 - (void)setAccessoryImage:(UIImage *)accessoryImage API_AVAILABLE(ios(14.0));
 
 /**
+ Assign a new text label to this list item, automatically reloading this item in its list template.
+ */
+- (void)setText:(NSString *)text API_AVAILABLE(ios(14.0));
+
+/**
+ An optional action block, fired when the user selects this item in a list template.
+ */
+@property (nullable, nonatomic, copy) void (^handler) (id <CPSelectableListItem> item,
+                                                       dispatch_block_t completionBlock) API_AVAILABLE(ios(14.0));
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
  Any extra text displayed below the primary text in a cell displaying this list item.
  */
 @property (nullable, nonatomic, copy, readonly) NSString *detailText;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h	2020-08-13 13:11:58.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  CPListItemTypes.h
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
+ @c CPBaseListItem describes common properties of list items that can be displayed
+ in a @c CPListTemplate.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPListTemplateItem <NSObject>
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
+@end
+
+/**
+ @c CPListSelectable describes list items that accept a list item handler, called when
+ the user selects this list item.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPSelectableListItem <CPListTemplateItem>
+
+/**
+ An optional action block, fired when the user selects this item in a list template.
+ */
+@property (nullable, nonatomic, copy) void (^handler) (id <CPSelectableListItem> item,
+                                                       dispatch_block_t completionBlock);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2020-07-31 13:12:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2020-08-13 13:11:58.000000000 -0400
@@ -6,10 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
-#import <CarPlay/CPBaseListItem.h>
-#import <CarPlay/CPListItem.h>
-#import <CarPlay/CPListImageRowItem.h>
-#import <CarPlay/CPMessageListItem.h>
+#import <CarPlay/CPListItemTypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -22,14 +19,14 @@
 /**
  Create a section with a list of items and an optional header and identifier.
  */
-- (instancetype)initWithItems:(NSArray<__kindof CPBaseListItem *> *)items
+- (instancetype)initWithItems:(NSArray /* <id <CPListTemplateItem>> */ *)items
                        header:(nullable NSString *)header
             sectionIndexTitle:(nullable NSString *)sectionIndexTitle;
 
 /**
  Create a section by specifying a list of items.
  */
-- (instancetype)initWithItems:(NSArray <__kindof CPBaseListItem *> *)items;
+- (instancetype)initWithItems:(NSArray /* <id <CPListTemplateItem>> */ *)items;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -49,18 +46,18 @@
 /**
  Items appearing in this section.
  */
-@property (nonatomic, readonly, copy) NSArray <__kindof CPBaseListItem *> *items;
+@property (nonatomic, readonly, copy) NSArray /* <id <CPListTemplateItem>> */ *items;
 
 /**
  Search for an item in this section, returning its index
  or @c NSNotFound if not found.
  */
-- (NSUInteger)indexOfItem:(__kindof CPBaseListItem *)item;
+- (NSUInteger)indexOfItem:(id <CPListTemplateItem>)item;
 
 /**
  Convenience access to the item in this section at the specified index.
  */
-- (__kindof CPBaseListItem *)itemAtIndex:(NSUInteger)index;
+- (id <CPListTemplateItem>)itemAtIndex:(NSUInteger)index;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-07-31 13:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-08-13 13:18:54.000000000 -0400
@@ -6,7 +6,7 @@
 //
 
 #import <CarPlay/CPBarButtonProviding.h>
-#import <CarPlay/CPBaseListItem.h>
+#import <CarPlay/CPListItemTypes.h>
 #import <CarPlay/CPListSection.h>
 #import <CarPlay/CPTemplate.h>
 #import <Foundation/Foundation.h>
@@ -14,6 +14,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol CPListTemplateDelegate;
+@class CPListItem;
 
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPListTemplate : CPTemplate <CPBarButtonProviding>
@@ -80,7 +81,7 @@
  Return an @c NSIndexPath for the specified item, if it exists in any section
  in this list template, or nil if not found.
  */
-- (nullable NSIndexPath *)indexPathForItem:(__kindof CPBaseListItem *)item API_AVAILABLE(ios(14.0));
+- (nullable NSIndexPath *)indexPathForItem:(id <CPListTemplateItem>)item API_AVAILABLE(ios(14.0));
 
 #pragma mark - Empty View
 
@@ -130,7 +131,7 @@
  @param item The item selected by the user
  @param completionHandler A completion block you must call after you have updated your UI.
  */
-- (void)listTemplate:(CPListTemplate *)listTemplate didSelectListItem:(__kindof CPBaseListItem *)item completionHandler:(void (^)(void))completionHandler;
+- (void)listTemplate:(CPListTemplate *)listTemplate didSelectListItem:(CPListItem *)item completionHandler:(void (^)(void))completionHandler;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2020-07-31 13:10:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMessageListItem.h	2020-08-13 13:12:00.000000000 -0400
@@ -5,7 +5,7 @@
 //  Copyright © 2019 Apple Inc. All rights reserved.
 //
 
-#import <CarPlay/CPBaseListItem.h>
+#import <CarPlay/CPListItemTypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -127,7 +127,7 @@
    a message compose flow.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPMessageListItem : CPBaseListItem
+@interface CPMessageListItem : NSObject <CPListTemplateItem>
 
 /**
  Initialize a @c CPMessageListItem for use in a @c CPListTemplate.
@@ -178,6 +178,7 @@
  To update the @c CPMessageListItem, assign to any of these properties. If displayed in a
  list template, the list item will be automatically reloaded.
  */
+@property (nonatomic, copy, nullable) NSString *text;
 @property (nonatomic, copy, nullable) NSString *conversationIdentifier;
 @property (nonatomic, copy, nullable) NSString *phoneOrEmailAddress;
 @property (nonatomic, strong) CPMessageListItemLeadingConfiguration *leadingConfiguration;
@@ -186,11 +187,9 @@
 @property (nonatomic, copy, nullable) NSString *trailingText;
 
 /**
- Handlers are not invoked when the user selects this list item in a list template. Instead, Siri
- will be invoked using the parameters you specify in your message list item and the user will
- continue a message compose, read, or reply flow through Siri.
+ Any custom user info related to this item.
  */
-@property (nonatomic, copy, nullable) CPListItemHandler listItemHandler API_UNAVAILABLE(ios);
+@property (nonatomic, strong, nullable) id userInfo;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2020-07-31 13:12:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNowPlayingButton.h	2020-08-13 13:11:58.000000000 -0400
@@ -42,13 +42,6 @@
  */
 @property (nonatomic, assign, getter=isSelected) BOOL selected;
 
-/**
- The custom image, if any, displayed on the button.
-
- @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
- */
-@property (nullable, nonatomic, readonly, strong) UIImage *image;
-
 @end
 
 /**
@@ -101,6 +94,13 @@
 - (instancetype)initWithImage:(UIImage *)image
                       handler:(void (^ _Nullable)(__kindof CPNowPlayingButton *))handler;
 
+/**
+ The custom image, if any, displayed on the button.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ */
+@property (nullable, nonatomic, readonly, strong) UIImage *image;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-07-31 13:12:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-08-13 13:11:58.000000000 -0400
@@ -39,7 +39,7 @@
  */
 - (instancetype)initWithTitle:(NSString *)title
              pointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest
-                selectedIndex:(NSInteger)selectedIndex NS_DESIGNATED_INITIALIZER;
+                selectedIndex:(NSUInteger)selectedIndex NS_DESIGNATED_INITIALIZER;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -57,14 +57,14 @@
  
  @note the maximum number of POIs is 12. If you provide more than 12, only the first 12 will be used.
  */
-- (void)setPointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest selectedIndex:(NSInteger)selectedIndex;
+- (void)setPointsOfInterest:(NSArray<CPPointOfInterest*> *)pointsOfInterest selectedIndex:(NSUInteger)selectedIndex;
 
 @property (nonatomic, readonly) NSArray<CPPointOfInterest*> *pointsOfInterest;
 
 /**
  Designate an instance in the pointsOfInterest array to highlight. Use NSNotFound to indicate no selection.
  */
-@property (nonatomic) NSInteger selectedIndex;
+@property (nonatomic, assign) NSUInteger selectedIndex;
 
 /**
  The Point of Interest template's delegate is informed of user events.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-07-31 03:18:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-08-13 06:07:15.000000000 -0400
@@ -40,7 +40,6 @@
     SwiftName: 'pointOfInterestTemplate(_:didChangeMapRegion:)'
     MethodKind: Instance
 
-
 Tags:
 - Name: CPAlertActionStyle
   SwiftName: CPAlertAction.Style
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-07-31 13:08:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-08-13 13:07:15.000000000 -0400
@@ -42,6 +42,7 @@
 #import <CarPlay/CPPointOfInterest.h>
 #import <CarPlay/CPPointOfInterestTemplate.h>
 #import <CarPlay/CPSearchTemplate.h>
+#import <CarPlay/CPListItemTypes.h>
 #import <CarPlay/CPSessionConfiguration.h>
 #import <CarPlay/CPTabBarTemplate.h>
 #import <CarPlay/CPTemplate.h>

```