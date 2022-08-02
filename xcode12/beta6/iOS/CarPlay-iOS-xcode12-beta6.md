#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/9479

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	2020-08-13 13:11:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBaseListItem.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,32 +0,0 @@
-//
-//  CPBaseListItem.h
-//  CarPlay
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <UIKit/UIKit.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- This class isn't meant to be initialized directly; instead, please see @c CPListItem and @c CPListImageRowItem.
- */
-API_DEPRECATED_WITH_REPLACEMENT("CPSelectableListItem", ios(14.0, 14.0))
-@interface CPBaseListItem : NSObject <NSSecureCoding>
-
-/**
- Any custom user info related to this item.
- */
-@property (nullable, nonatomic, strong) id userInfo;
-
-/**
- An optional action block, fired when the user selects this item in a list template.
- */
-@property (nullable, nonatomic, copy) void (^listItemHandler) (__kindof CPBaseListItem *item,
-                                                               dispatch_block_t completionBlock) API_DEPRECATED_WITH_REPLACEMENT("-handler", ios(14.0, 14.0));
-
-@end 
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h	2020-08-13 13:11:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPButton.h	2020-08-21 13:01:05.000000000 -0400
@@ -18,7 +18,7 @@
  Initialize a button for the Contact, POI, or Information templates with a custom image and a handler, called when
  the user taps this button.
  
- @param image An image to be displayed in this button. The maximum image size is given by @c CPContactMaximumImageSize.
+ @param image An image to be displayed in this button. The maximum image size is given by @c CPButtonMaximumImageSize.
  @param handler A block that will be called when the user taps this button.
  
  @note This class is only available in templates that support buttons with custom images, like the Contact template.
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h	2020-08-13 13:11:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPContact.h	2020-08-21 13:01:06.000000000 -0400
@@ -17,7 +17,7 @@
  Initializes a new contact to be used with @c CPContactTemplate, with a name and image
  
  @param name The name to be displayed for this contact.
- @param image An image for this contact. The maximum image size in points is CPContactMaximumImageSize; larger images will be scaled down.
+ @param image An image for this contact. The maximum image size in points is CPButtonMaximumImageSize; larger images will be scaled down.
 
  @note When providing an image, your app should provide a @c UIImage that is display-ready. If necessary for the image, provide
  light and dark styles by using an asset from your asset catalog, prepared with light and dark styles
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-08-13 13:11:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-08-21 12:57:22.000000000 -0400
@@ -8,7 +8,6 @@
 #import <CarPlay/CPImageSet.h>
 #import <CarPlay/CPListSection.h>
 #import <CarPlay/CPListItemTypes.h>
-#import <CarPlay/CPBaseListItem.h>
 
 /**
  * The maximum number of images allowed in a @c CPListImageRowItem.
@@ -19,7 +18,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPListImageRowItem : CPBaseListItem <CPSelectableListItem>
+@interface CPListImageRowItem : NSObject <CPSelectableListItem>
 
 /**
  Initialize a list image row item with a text string and an array of @c UIImage
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-08-13 13:09:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2020-08-21 13:01:06.000000000 -0400
@@ -8,7 +8,6 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
 #import <CarPlay/CPListItemTypes.h>
-#import <CarPlay/CPBaseListItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -19,7 +18,7 @@
  Each @c CPListItem is displayed as a single cell in the list.
  */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPListItem : CPBaseListItem <CPSelectableListItem>
+@interface CPListItem : NSObject <CPSelectableListItem>
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSInteger, CPListItemAccessoryType) {
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h	2020-08-13 13:11:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItemTypes.h	2020-08-21 13:01:04.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- @c CPBaseListItem describes common properties of list items that can be displayed
+ @c CPListTemplateItem describes common properties of list items that can be displayed
  in a @c CPListTemplate.
  */
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2020-08-13 13:11:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2020-08-21 13:01:04.000000000 -0400
@@ -19,14 +19,14 @@
 /**
  Create a section with a list of items and an optional header and identifier.
  */
-- (instancetype)initWithItems:(NSArray /* <id <CPListTemplateItem>> */ *)items
+- (instancetype)initWithItems:(NSArray <id <CPListTemplateItem>> *)items
                        header:(nullable NSString *)header
             sectionIndexTitle:(nullable NSString *)sectionIndexTitle;
 
 /**
  Create a section by specifying a list of items.
  */
-- (instancetype)initWithItems:(NSArray /* <id <CPListTemplateItem>> */ *)items;
+- (instancetype)initWithItems:(NSArray <id <CPListTemplateItem>> *)items;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -46,7 +46,7 @@
 /**
  Items appearing in this section.
  */
-@property (nonatomic, readonly, copy) NSArray /* <id <CPListTemplateItem>> */ *items;
+@property (nonatomic, readonly, copy) NSArray <id <CPListTemplateItem>> *items;
 
 /**
  Search for an item in this section, returning its index
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-08-13 13:12:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-08-21 13:01:06.000000000 -0400
@@ -95,6 +95,11 @@
 @property (nullable, nonatomic, strong) CPTextButton *primaryButton;
 @property (nullable, nonatomic, strong) CPTextButton *secondaryButton;
 
+/**
+ Any custom data or an object associated with this Point of Interest.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-08-13 13:11:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterestTemplate.h	2020-08-21 13:01:04.000000000 -0400
@@ -23,6 +23,12 @@
  */
 - (void)pointOfInterestTemplate:(CPPointOfInterestTemplate *)pointOfInterestTemplate didChangeMapRegion:(MKCoordinateRegion)region;
 
+@optional
+/**
+ The user has selected the @c pointOfInterest and the details are being shown.
+ */
+- (void)pointOfInterestTemplate:(CPPointOfInterestTemplate *)pointOfInterestTemplate didSelectPointOfInterest:(CPPointOfInterest *)pointOfInterest;
+
 @end
 
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos)
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-08-13 06:07:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-08-21 02:40:30.000000000 -0400
@@ -39,6 +39,9 @@
   - Selector: 'pointOfInterestTemplate:didChangeMapRegion:'
     SwiftName: 'pointOfInterestTemplate(_:didChangeMapRegion:)'
     MethodKind: Instance
+  - Selector: 'pointOfInterestTemplate:didSelectPointOfInterest:'
+    SwiftName: 'pointOfInterestTemplate(_:didSelectPointOfInterest:)'
+    MethodKind: Instance
 
 Tags:
 - Name: CPAlertActionStyle
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-08-13 13:07:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-08-21 12:54:31.000000000 -0400
@@ -28,6 +28,7 @@
 #import <CarPlay/CPInterfaceController.h>
 #import <CarPlay/CPListImageRowItem.h>
 #import <CarPlay/CPListItem.h>
+#import <CarPlay/CPListItemTypes.h>
 #import <CarPlay/CPListSection.h>
 #import <CarPlay/CPListTemplate.h>
 #import <CarPlay/CPManeuver.h>

```