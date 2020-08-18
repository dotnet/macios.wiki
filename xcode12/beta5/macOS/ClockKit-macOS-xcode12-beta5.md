#ClockKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  CLKComplication.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplication : NSObject <NSCopying>
+
+/// The family of this complication.
+@property (nonatomic, readonly) CLKComplicationFamily family;
+
+/// The identifier of this complication.
+@property (nonatomic, readonly) NSString *identifier API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+/// An optional dictionary, defined in this complication's CLKComplicationDescriptor.
+@property (nonatomic, readonly, nullable) NSDictionary *userInfo API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+/// An optional user activity, defined in this complication's CLKComplicationDescriptor.
+@property (nonatomic, readonly, nullable) NSUserActivity *userActivity API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2020-08-13 13:11:18.000000000 -0400
@@ -0,0 +1,135 @@
+//
+//  CLKComplicationDataSource.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CLKComplication;
+@class CLKTextProvider;
+@class CLKComplicationTemplate;
+@class CLKComplicationTimelineEntry;
+@class CLKComplicationDescriptor;
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@protocol CLKComplicationDataSource <NSObject>
+
+#pragma mark Timeline Configuration
+
+/// If you provide an end date then we will ask you for future entries up to the date.
+/// If you return nil or do not implement this method we will only ask for your current timeline entry.
+/// Timeline entries after the timeline end date will not be displayed.
+@optional
+- (void)getTimelineEndDateForComplication:(CLKComplication *)complication
+                              withHandler:(void(^)(NSDate * __nullable date))handler;
+
+/// Indicate whether your complication's data should be hidden when the watch is locked.
+@optional
+- (void)getPrivacyBehaviorForComplication:(CLKComplication *)complication
+                              withHandler:(void(^)(CLKComplicationPrivacyBehavior behavior))handler;
+
+/// Indicate your complication's animation behavior when transitioning between timeline entries.
+@optional
+- (void)getTimelineAnimationBehaviorForComplication:(CLKComplication *)complication
+                                        withHandler:(void(^)(CLKComplicationTimelineAnimationBehavior behavior))handler;
+
+/// Provide the entry that should currently be displayed during always on time.
+/// If you pass back nil, we will continue to show the current timeline entry if it exists.
+@optional
+- (void)getAlwaysOnTemplateForComplication:(CLKComplication *)complication
+                               withHandler:(void(^)(CLKComplicationTemplate * __nullable))handler API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios);
+
+
+#pragma mark Timeline Population
+
+/// Provide the entry that should currently be displayed.
+/// If you pass back nil, we will conclude you have no content loaded and will stop talking to your until you next call -reloadTimelineForComplication:.
+@required
+- (void)getCurrentTimelineEntryForComplication:(CLKComplication *)complication
+                                   withHandler:(void(^)(CLKComplicationTimelineEntry * __nullable))handler;
+
+/// The owning complication will use these methods to extend its timeline forward.
+/// @param date The date of the last entry we already have. Return the batch of entries after this date.
+/// @param limit Maximum number of entries to return.
+@optional
+- (void)getTimelineEntriesForComplication:(CLKComplication *)complication
+                                afterDate:(NSDate *)date
+                                    limit:(NSUInteger)limit
+                              withHandler:(void(^)(NSArray<CLKComplicationTimelineEntry *> * __nullable entries))handler;
+
+
+#pragma mark - Sample Templates
+
+/// This method will be called once per supported complication when your extension is installed, and the results cached.
+/// It will be called again for each complication after you call -reloadComplicationDescriptors, and the results cached.
+
+/// Provide a localizable template (that is, a template populated with localizable text providers) showing sample data for this complication. The template
+/// should as much as possible reflect what your complication would normally look like, but the data should be fake.
+/// If you pass back nil, we will use the default placeholder template (which is a combination of your icon and app name).
+@optional
+- (void)getLocalizableSampleTemplateForComplication:(CLKComplication *)complication
+                                        withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
+
+#pragma mark - Multiple Complications
+
+/// This method will be called once when your extension is installed, and the results cached.
+/// If you need to invalidate this, call -reloadComplicationDescriptors.
+/// Provide a complete list of the current complication descriptors that your extension supports. These will be available
+/// during complication editing.
+@optional
+- (void)getComplicationDescriptorsWithHandler:(void(^)(NSArray<CLKComplicationDescriptor *> *))handler API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+/// This method will be called each time a watch face is shared with this device that contains complications
+/// from your extension. Ensure you do any necessary work to support these complications as much as possible.
+@optional
+- (void)handleSharedComplicationDescriptors:(NSArray<CLKComplicationDescriptor *> *)complicationDescriptors API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+
+
+#pragma mark - Deprecated
+
+@optional
+- (void)getPlaceholderTemplateForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler API_DEPRECATED_WITH_REPLACEMENT("getLocalizableSampleTemplateForComplication:withHandler:", watchos(2.0, 4.0));
+
+#pragma mark Time Travel
+
+@optional
+- (void)getSupportedTimeTravelDirectionsForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTimeTravelDirections directions))handler API_DEPRECATED("Time Travel is no longer supported. Use CLKComplicationDataSource's getTimelineEndDateWithHandler: to specify forward timeline support.", watchos(2.0, 7.0));
+
+@optional
+- (void)getTimelineStartDateForComplication:(CLKComplication *)complication withHandler:(void(^)(NSDate * __nullable date))handler API_DEPRECATED("Time Travel and backwards extension of timelines are no longer supported.", watchos(2.0, 7.0));
+
+@optional
+- (void)getTimelineEntriesForComplication:(CLKComplication *)complication beforeDate:(NSDate *)date limit:(NSUInteger)limit
+                              withHandler:(void(^)(NSArray<CLKComplicationTimelineEntry *> * __nullable entries))handler API_DEPRECATED("Time Travel and backwards extension of timelines are no longer supported.", watchos(2.0, 7.0));
+
+#pragma mark Update Scheduling
+
+/// These methods will no longer be called for clients adopting the WKRefreshBackgroundTask APIs, which are the recommended means of scheduling updates.
+/// In a future release these methods will no longer be called.
+
+/// Return the date when you would next like to be given the opportunity to update your complication content.
+/// We will make an effort to launch you at or around that date, subject to power and budget limitations.
+@optional
+- (void)getNextRequestedUpdateDateWithHandler:(void(^)(NSDate * __nullable updateDate))handler API_DEPRECATED("Use WKRefreshBackgroundTask instead", watchos(2.0, 4.0));
+
+/// This method will be called when you are woken due to a requested update. If your complication data has changed you can
+/// then call -reloadTimelineForComplication: or -extendTimelineForComplication: to trigger an update.
+@optional
+- (void)requestedUpdateDidBegin API_DEPRECATED("Use WKRefreshBackgroundTask instead", watchos(2.0, 4.0));
+
+/// This method will be called when we would normally wake you for a requested update but you are out of budget. You can can
+/// trigger one more update at this point (by calling -reloadTimelineForComplication: or -extendTimelineForComplication:) but
+/// this will be the last time you will be woken until your budget is replenished.
+@optional
+- (void)requestedUpdateBudgetExhausted API_DEPRECATED("Use WKRefreshBackgroundTask instead", watchos(2.0, 4.0));
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  CLKComplicationDescriptor.h
+//  ClockKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationDescriptor : NSObject
+
+/// Identifies this complication.
+@property (nonatomic, readonly) NSString *identifier;
+
+/// The display name for this complication.
+/// This will be displayed when editing complications of a watch face.
+@property (nonatomic, readonly) NSString *displayName;
+
+/// An array of `CLKComplicationFamily`s that this complication supports.
+@property (nonatomic, readonly) NSArray<NSNumber *> *supportedFamilies NS_REFINED_FOR_SWIFT;
+
+/// An optional dictionary that can be used to pass information back to your extension via CLKComplication.
+@property (nonatomic, readonly, nullable) NSDictionary *userInfo;
+
+/// An optional user activity that can be used to pass information back to your extension via CLKComplication.
+/// This activity will be used to launch your app when the complication is tapped on.
+@property (nonatomic, readonly, nullable) NSUserActivity *userActivity;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                       displayName:(NSString *)displayName
+                 supportedFamilies:(NSArray<NSNumber *> *)supportedFamilies NS_REFINED_FOR_SWIFT;
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                       displayName:(NSString *)displayName
+                 supportedFamilies:(NSArray<NSNumber *> *)supportedFamilies
+                          userInfo:(NSDictionary *)userInfo NS_REFINED_FOR_SWIFT;
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                       displayName:(NSString *)displayName
+                 supportedFamilies:(NSArray<NSNumber *> *)supportedFamilies
+                      userActivity:(NSUserActivity *)userActivity NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  CLKComplicationServer.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CLKComplication;
+
+extern NSString * const CLKComplicationServerActiveComplicationsDidChangeNotification API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationServer : NSObject
+
++ (instancetype)sharedInstance;
+
+@property (nonatomic, readonly, nullable) NSArray<CLKComplication *> *activeComplications;
+
+- (void)reloadTimelineForComplication:(CLKComplication *)complication;
+- (void)extendTimelineForComplication:(CLKComplication *)complication;
+
+- (void)reloadComplicationDescriptors API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+@property (nonatomic, readonly) NSDate *earliestTimeTravelDate API_DEPRECATED("Time Travel is no longer supported.", watchos(2.0, 7.0));
+@property (nonatomic, readonly) NSDate *latestTimeTravelDate API_DEPRECATED("Time Travel is no longer supported.", watchos(2.0, 7.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2020-08-13 13:11:18.000000000 -0400
@@ -0,0 +1,1056 @@
+//
+//  CLKComplicationTemplate.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <ClockKit/CLKDefines.h>
+
+@class CLKTextProvider;
+@class CLKImageProvider;
+@class UIColor;
+
+@class CLKGaugeProvider;
+@class CLKFullColorImageProvider;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplate : NSObject <NSCopying>
+
+- (instancetype)init API_DEPRECATED("Initializing a template without parameters is deprecated in watchOS 7.0. Use an init with parameters instead.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Creating a template without parameters is deprecated in watchOS 7.0. Use a factory method with parameters instead.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
+@property (nonatomic, copy, nullable) UIColor *tintColor;
+
+@end
+
+
+#pragma mark - Modular Small
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularSmallSimpleText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularSmallSimpleImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularSmallRingText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularSmallRingImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularSmallStackText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *line1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
+@property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularSmallStackImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *line1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
+@property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularSmallColumnsText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
+
+@property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
+@property (nonatomic) BOOL highlightColumn2;
+
+- (instancetype)initWithRow1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                        row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                        row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                        row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithRow1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                            row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                            row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                            row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Modular Large
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularLargeStandardBody : CLKComplicationTemplate
+
+@property (nonatomic, copy, nullable) CLKImageProvider *headerImageProvider;
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider;
+@property (nonatomic, copy) CLKTextProvider *body1TextProvider;
+@property (nonatomic, copy, nullable) CLKTextProvider *body2TextProvider; // optional. if omitted, the first line of body text will be allowed to wrap.
+
+- (instancetype)initWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                         body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                         body1TextProvider:(CLKTextProvider *)body1TextProvider
+                         body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderImageProvider:(nullable CLKImageProvider *)headerImageProvider
+                         headerTextProvider:(CLKTextProvider *)headerTextProvider
+                          body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderImageProvider:(nullable CLKImageProvider *)headerImageProvider
+                         headerTextProvider:(CLKTextProvider *)headerTextProvider
+                          body1TextProvider:(CLKTextProvider *)body1TextProvider
+                          body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                             body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                             body1TextProvider:(CLKTextProvider *)body1TextProvider
+                             body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderImageProvider:(nullable CLKImageProvider *)headerImageProvider
+                             headerTextProvider:(CLKTextProvider *)headerTextProvider
+                              body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderImageProvider:(nullable CLKImageProvider *)headerImageProvider
+                             headerTextProvider:(CLKTextProvider *)headerTextProvider
+                              body1TextProvider:(CLKTextProvider *)body1TextProvider
+                              body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularLargeTallBody : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider;
+@property (nonatomic, copy) CLKTextProvider *bodyTextProvider;
+
+- (instancetype)initWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                          bodyTextProvider:(CLKTextProvider *)bodyTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                              bodyTextProvider:(CLKTextProvider *)bodyTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularLargeTable : CLKComplicationTemplate
+
+@property (nonatomic, copy, nullable) CLKImageProvider *headerImageProvider;
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
+
+@property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
+
+- (instancetype)initWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                   row1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                   row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                   row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                   row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderImageProvider:(nullable CLKImageProvider *)headerImageProvider
+                         headerTextProvider:(CLKTextProvider *)headerTextProvider
+                    row1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                    row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                    row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                    row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                       row1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                       row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                       row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                       row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderImageProvider:(nullable CLKImageProvider *)headerImageProvider
+                             headerTextProvider:(CLKTextProvider *)headerTextProvider
+                        row1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                        row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                        row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                        row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateModularLargeColumns : CLKComplicationTemplate
+
+@property (nonatomic, copy, nullable) CLKImageProvider *row1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
+@property (nonatomic, copy, nullable) CLKImageProvider *row2ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
+@property (nonatomic, copy, nullable) CLKImageProvider *row3ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *row3Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row3Column2TextProvider;
+
+@property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
+
+- (instancetype)initWithRow1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                        row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                        row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                        row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider
+                        row3Column1TextProvider:(CLKTextProvider *)row3Column1TextProvider
+                        row3Column2TextProvider:(CLKTextProvider *)row3Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithRow1ImageProvider:(nullable CLKImageProvider *)row1ImageProvider
+                  row1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                  row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                        row2ImageProvider:(nullable CLKImageProvider *)row2ImageProvider
+                  row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                  row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider
+                        row3ImageProvider:(nullable CLKImageProvider *)row3ImageProvider
+                  row3Column1TextProvider:(CLKTextProvider *)row3Column1TextProvider
+                  row3Column2TextProvider:(CLKTextProvider *)row3Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithRow1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                            row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                            row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                            row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider
+                            row3Column1TextProvider:(CLKTextProvider *)row3Column1TextProvider
+                            row3Column2TextProvider:(CLKTextProvider *)row3Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithRow1ImageProvider:(nullable CLKImageProvider *)row1ImageProvider
+                      row1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                      row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                            row2ImageProvider:(nullable CLKImageProvider *)row2ImageProvider
+                      row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                      row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider
+                            row3ImageProvider:(nullable CLKImageProvider *)row3ImageProvider
+                      row3Column1TextProvider:(CLKTextProvider *)row3Column1TextProvider
+                      row3Column2TextProvider:(CLKTextProvider *)row3Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Utilitarian Small
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateUtilitarianSmallSquare : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateUtilitarianSmallRingText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateUtilitarianSmallRingImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Utilitarian Small  &  Utilitarian Small Flat
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateUtilitarianSmallFlat : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+@property (nonatomic, copy, nullable) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                       imageProvider:(nullable CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                           imageProvider:(nullable CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Utilitarian Large
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateUtilitarianLargeFlat : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+@property (nonatomic, copy, nullable) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                       imageProvider:(nullable CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                           imageProvider:(nullable CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Circular Small
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateCircularSmallSimpleText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateCircularSmallSimpleImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateCircularSmallRingText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateCircularSmallRingImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateCircularSmallStackText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *line1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateCircularSmallStackImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *line1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider  *line2TextProvider;
+
+- (instancetype)initWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Extra Large
+
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateExtraLargeSimpleText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateExtraLargeSimpleImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateExtraLargeRingText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateExtraLargeRingImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *imageProvider;
+@property (nonatomic) float fillFraction;
+@property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateExtraLargeStackText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *line1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
+@property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateExtraLargeStackImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKImageProvider *line1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
+@property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateExtraLargeColumnsText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
+
+@property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
+@property (nonatomic) BOOL highlightColumn2;
+
+- (instancetype)initWithRow1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                        row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                        row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                        row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithRow1Column1TextProvider:(CLKTextProvider *)row1Column1TextProvider
+                            row1Column2TextProvider:(CLKTextProvider *)row1Column2TextProvider
+                            row2Column1TextProvider:(CLKTextProvider *)row2Column1TextProvider
+                            row2Column2TextProvider:(CLKTextProvider *)row2Column2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Graphic Corner
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCornerGaugeText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy, nullable) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy, nullable) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *outerTextProvider;
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                    outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                 trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                    outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:outerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                        outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                     trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                        outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCornerGaugeImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy, nullable) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy, nullable) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                 trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:imageProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                     trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCornerTextImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                       imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCornerStackText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *innerTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *outerTextProvider;
+
+- (instancetype)initWithInnerTextProvider:(CLKTextProvider *)innerTextProvider
+                        outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithInnerTextProvider:(CLKTextProvider *)innerTextProvider
+                            outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCornerCircularImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Graphic Circular
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircular : CLKComplicationTemplate
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularImage : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularOpenGaugeRangeText : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  leadingTextProvider:(CLKTextProvider *)leadingTextProvider
+                 trailingTextProvider:(CLKTextProvider *)trailingTextProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      leadingTextProvider:(CLKTextProvider *)leadingTextProvider
+                     trailingTextProvider:(CLKTextProvider *)trailingTextProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularOpenGaugeSimpleText : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *bottomTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                   bottomTextProvider:(CLKTextProvider *)bottomTextProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:bottomTextProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                       bottomTextProvider:(CLKTextProvider *)bottomTextProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularOpenGaugeImage : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKFullColorImageProvider *bottomImageProvider;
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:bottomImageProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularClosedGaugeText : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_NAME(init(gaugeProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularClosedGaugeImage : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularStackText : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKTextProvider *line1TextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicCircularStackImage : CLKComplicationTemplateGraphicCircular
+
+@property (nonatomic, copy) CLKFullColorImageProvider *line1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+
+- (instancetype)initWithLine1ImageProvider:(CLKFullColorImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKFullColorImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Graphic Bezel
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicBezelCircularText : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKComplicationTemplateGraphicCircular *circularTemplate;
+@property (nonatomic, copy, nullable) CLKTextProvider *textProvider;
+
+- (instancetype)initWithCircularTemplate:(CLKComplicationTemplateGraphicCircular *)circularTemplate API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithCircularTemplate:(CLKComplicationTemplateGraphicCircular *)circularTemplate
+                            textProvider:(nullable CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithCircularTemplate:(CLKComplicationTemplateGraphicCircular *)circularTemplate API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithCircularTemplate:(CLKComplicationTemplateGraphicCircular *)circularTemplate
+                                textProvider:(nullable CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Graphic Rectangular
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicRectangularFullImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicRectangularLargeImage : CLKComplicationTemplate
+
+@property (nonatomic, copy) CLKTextProvider *textProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                       imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicRectangularStandardBody : CLKComplicationTemplate
+
+@property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *body1TextProvider; // Supports multi-color text.
+// Optional. if omitted, the first line of body text will be allowed to wrap.
+@property (nonatomic, copy, nullable) CLKTextProvider *body2TextProvider; // Supports multi-color text.
+
+- (instancetype)initWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                         body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                         body1TextProvider:(CLKTextProvider *)body1TextProvider
+                         body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderImageProvider:(nullable CLKFullColorImageProvider *)headerImageProvider
+                         headerTextProvider:(CLKTextProvider *)headerTextProvider
+                          body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderImageProvider:(nullable CLKFullColorImageProvider *)headerImageProvider
+                         headerTextProvider:(CLKTextProvider *)headerTextProvider
+                          body1TextProvider:(CLKTextProvider *)body1TextProvider
+                          body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                             body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                             body1TextProvider:(CLKTextProvider *)body1TextProvider
+                             body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderImageProvider:(nullable CLKFullColorImageProvider *)headerImageProvider
+                             headerTextProvider:(CLKTextProvider *)headerTextProvider
+                              body1TextProvider:(CLKTextProvider *)body1TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderImageProvider:(nullable CLKFullColorImageProvider *)headerImageProvider
+                             headerTextProvider:(CLKTextProvider *)headerTextProvider
+                              body1TextProvider:(CLKTextProvider *)body1TextProvider
+                              body2TextProvider:(nullable CLKTextProvider *)body2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicRectangularTextGauge : CLKComplicationTemplate
+
+@property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *body1TextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+
+- (instancetype)initWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                         body1TextProvider:(CLKTextProvider *)body1TextProvider
+                             gaugeProvider:(CLKGaugeProvider *)gaugeProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithHeaderImageProvider:(nullable CLKFullColorImageProvider *)headerImageProvider
+                         headerTextProvider:(CLKTextProvider *)headerTextProvider
+                          body1TextProvider:(CLKTextProvider *)body1TextProvider
+                              gaugeProvider:(CLKGaugeProvider *)gaugeProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithHeaderTextProvider:(CLKTextProvider *)headerTextProvider
+                             body1TextProvider:(CLKTextProvider *)body1TextProvider
+                                 gaugeProvider:(CLKGaugeProvider *)gaugeProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithHeaderImageProvider:(nullable CLKFullColorImageProvider *)headerImageProvider
+                             headerTextProvider:(CLKTextProvider *)headerTextProvider
+                              body1TextProvider:(CLKTextProvider *)body1TextProvider
+                                  gaugeProvider:(CLKGaugeProvider *)gaugeProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+
+#pragma mark - Graphic Extra Large Circular
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircular : CLKComplicationTemplate
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularImage : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKFullColorImageProvider *)imageProvider;
+
++ (instancetype)templateWithImageProvider:(CLKFullColorImageProvider *)imageProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularOpenGaugeRangeText : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  leadingTextProvider:(CLKTextProvider *)leadingTextProvider
+                 trailingTextProvider:(CLKTextProvider *)trailingTextProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:leadingTextProvider:trailingTextProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      leadingTextProvider:(CLKTextProvider *)leadingTextProvider
+                     trailingTextProvider:(CLKTextProvider *)trailingTextProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularOpenGaugeSimpleText : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *bottomTextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                   bottomTextProvider:(CLKTextProvider *)bottomTextProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:bottomTextProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                       bottomTextProvider:(CLKTextProvider *)bottomTextProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularOpenGaugeImage : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKFullColorImageProvider *bottomImageProvider;
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:bottomImageProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularClosedGaugeText : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_NAME(init(gaugeProvider:centerTextProvider:));
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularClosedGaugeImage : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider;
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularStackText : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKTextProvider *line1TextProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider;
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicExtraLargeCircularStackImage : CLKComplicationTemplateGraphicExtraLargeCircular
+
+@property (nonatomic, copy) CLKFullColorImageProvider *line1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+
+- (instancetype)initWithLine1ImageProvider:(CLKFullColorImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider;
+
++ (instancetype)templateWithLine1ImageProvider:(CLKFullColorImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider NS_SWIFT_UNAVAILABLE("Use initializer");
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  CLKComplicationTimelineEntry.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CLKComplicationTemplate;
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTimelineEntry : NSObject
+
++ (instancetype)entryWithDate:(NSDate *)date complicationTemplate:(CLKComplicationTemplate *)complicationTemplate;
++ (instancetype)entryWithDate:(NSDate *)date complicationTemplate:(CLKComplicationTemplate *)complicationTemplate timelineAnimationGroup:(NSString * __nullable)timelineAnimationGroup;
+
+@property (nonatomic, retain) NSDate *date;
+@property (nonatomic, copy) CLKComplicationTemplate *complicationTemplate;
+@property (nonatomic, copy) NSString * __nullable timelineAnimationGroup;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,74 @@
+//
+//  CLKDefines.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+typedef NS_ENUM(NSInteger, CLKComplicationFamily) {
+    CLKComplicationFamilyModularSmall                                                                       = 0,
+    CLKComplicationFamilyModularLarge                                                                       = 1,
+    CLKComplicationFamilyUtilitarianSmall                                                                   = 2,
+    CLKComplicationFamilyUtilitarianSmallFlat API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios) /* subset of UtilitarianSmall */ = 6,
+    CLKComplicationFamilyUtilitarianLarge                                                                   = 3,
+    CLKComplicationFamilyCircularSmall                                                                      = 4,
+    CLKComplicationFamilyExtraLarge API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)                    = 7,
+    
+    CLKComplicationFamilyGraphicCorner API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)                 = 8,
+    CLKComplicationFamilyGraphicBezel API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)                  = 9,
+    CLKComplicationFamilyGraphicCircular API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)               = 10,
+    CLKComplicationFamilyGraphicRectangular API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)            = 11,
+    CLKComplicationFamilyGraphicExtraLarge API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)             = 12,
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+typedef NS_OPTIONS(NSUInteger, CLKComplicationTimeTravelDirections) {
+    CLKComplicationTimeTravelDirectionNone      = 0,
+    CLKComplicationTimeTravelDirectionForward   = 1 << 0,
+    CLKComplicationTimeTravelDirectionBackward  = 1 << 1,
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+typedef NS_ENUM(NSUInteger, CLKComplicationPrivacyBehavior) {
+    CLKComplicationPrivacyBehaviorShowOnLockScreen,
+    CLKComplicationPrivacyBehaviorHideOnLockScreen,
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+typedef NS_ENUM(NSUInteger, CLKComplicationTimelineAnimationBehavior) {
+    CLKComplicationTimelineAnimationBehaviorNever,
+    CLKComplicationTimelineAnimationBehaviorGrouped,
+    CLKComplicationTimelineAnimationBehaviorAlways
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+typedef NS_ENUM(NSInteger, CLKComplicationColumnAlignment)  {
+    CLKComplicationColumnAlignmentLeading = 0,
+    CLKComplicationColumnAlignmentTrailing = 1,
+    CLKComplicationColumnAlignmentLeft API_DEPRECATED_WITH_REPLACEMENT("CLKComplicationColumnAlignmentLeading", watchos(2.0, 2.1)) = CLKComplicationColumnAlignmentLeading,
+    CLKComplicationColumnAlignmentRight API_DEPRECATED_WITH_REPLACEMENT("CLKComplicationColumnAlignmentTrailing", watchos(2.0, 2.1)) = CLKComplicationColumnAlignmentTrailing,
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+typedef NS_ENUM(NSInteger, CLKComplicationRingStyle)  {
+    CLKComplicationRingStyleClosed,
+    CLKComplicationRingStyleOpen,
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+
+typedef NS_ENUM(NSInteger, CLKGaugeProviderStyle) {
+    CLKGaugeProviderStyleRing,
+    CLKGaugeProviderStyleFill,
+} API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios);
+
+extern float const CLKSimpleGaugeProviderFillFractionEmpty API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios);
+
+
+#pragma mark - Launch Keys
+
+extern NSString * const CLKLaunchedTimelineEntryDateKey API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+extern NSString * const CLKLaunchedComplicationIdentifierKey API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+#pragma mark - Multiple Complication Support
+extern NSString * const CLKDefaultComplicationIdentifier API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+extern NSArray<NSNumber *> *CLKAllComplicationFamilies(void) API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_REFINED_FOR_SWIFT;
+
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  CLKFullColorImageProvider.h
+//  ClockKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIImage.h>
+#import <ClockKit/CLKDefines.h>
+#import <ClockKit/CLKImageProvider.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKFullColorImageProvider : NSObject <NSCopying>
+
+- (instancetype)init API_DEPRECATED("Use initializers that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Use factory methods that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
+- (instancetype)initWithFullColorImage:(UIImage *)image API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithFullColorImage:(UIImage *)image
+                   tintedImageProvider:(CLKImageProvider * _Nullable)tintedImageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
+
++ (instancetype)providerWithFullColorImage:(UIImage *)image;
++ (instancetype)providerWithFullColorImage:(UIImage *)image
+                       tintedImageProvider:(CLKImageProvider * _Nullable)tintedImageProvider API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios);
+
+@property (nonatomic, retain) UIImage *image;
+/// Optional image provider for monochrome contexts. If nil, the full color image is desaturated.
+@property (nonatomic, nullable, retain) CLKImageProvider *tintedImageProvider API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios);
+
+/// Text for accessibility.
+@property (nonatomic, nullable, retain) NSString *accessibilityLabel;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,70 @@
+//
+//  CLKGaugeProvider.h
+//  ClockKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIColor.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKGaugeProvider : NSObject <NSCopying>
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, assign, readonly) CLKGaugeProviderStyle style;
+
+@property (nonatomic, nullable, readonly) NSArray<UIColor *> *gaugeColors;
+@property (nonatomic, nullable, readonly) NSArray<NSNumber *> *gaugeColorLocations;
+
+/// Text for accessibility.
+@property (nonatomic, nullable, retain) NSString *accessibilityLabel;
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKSimpleGaugeProvider : CLKGaugeProvider
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                           gaugeColors:(NSArray<UIColor *> *_Nullable)gaugeColors
+                   gaugeColorLocations:(NSArray<NSNumber *> *_Nullable)gaugeColorLocations
+                          fillFraction:(float)fillFraction;
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                            gaugeColor:(UIColor *)color
+                          fillFraction:(float)fillFraction;
+
+@property (nonatomic, assign, readonly) float fillFraction;
+
+@end
+
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
+@interface CLKTimeIntervalGaugeProvider : CLKGaugeProvider
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                           gaugeColors:(NSArray<UIColor *> *_Nullable)gaugeColors
+                   gaugeColorLocations:(NSArray<NSNumber *> *_Nullable)gaugeColorLocations
+                             startDate:(NSDate *)startDate
+                               endDate:(NSDate *)endDate;
+
++ (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
+                           gaugeColors:(NSArray<UIColor *> *_Nullable)gaugeColors
+                   gaugeColorLocations:(NSArray<NSNumber *> *_Nullable)gaugeColorLocations
+                             startDate:(NSDate *)startDate
+                     startFillFraction:(float)startFillFraction
+                               endDate:(NSDate *)endDate
+                       endFillFraction:(float)endFillFraction;
+
+@property (nonatomic, readonly) NSDate *startDate;
+@property (nonatomic, readonly) NSDate *endDate;
+@property (nonatomic, readonly) float startFillFraction;
+@property (nonatomic, readonly) float endFillFraction;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,51 @@
+//
+//  CLKImageProvider.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIImage.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKImageProvider : NSObject <NSCopying>
+
+- (instancetype)init API_DEPRECATED("Use initializers that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Use factory methods that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
+- (instancetype)initWithOnePieceImage:(UIImage *)onePieceImage API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithOnePieceImage:(UIImage *)onePieceImage
+              twoPieceImageBackground:(UIImage * __nullable)twoPieceImageBackground
+              twoPieceImageForeground:(UIImage * __nullable)twoPieceImageForeground API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
++ (instancetype)imageProviderWithOnePieceImage:(UIImage *)onePieceImage;
+
++ (instancetype)imageProviderWithOnePieceImage:(UIImage *)onePieceImage
+                       twoPieceImageBackground:(UIImage * __nullable)twoPieceImageBackground
+                       twoPieceImageForeground:(UIImage * __nullable)twoPieceImageForeground;
+
+/// Image to be used in single-color contexts, e.g. single-color faces.
+@property (nonatomic, retain) UIImage *onePieceImage;
+
+/// Tint color, honored in multicolor contexts.
+/// Not honored for tinted graphic complications.
+@property (nonatomic, nullable, retain) UIColor *tintColor;
+
+/// Background image to be used in multicolor or tinted contexts, e.g. multicolor modular, tinted graphic complications.
+/// If supplied, a twoPieceImageForeground is required as well.
+@property (nonatomic, nullable, retain) UIImage *twoPieceImageBackground;
+
+/// Foreground image to be used in multicolor or tinted contexts.
+/// Overlaid on top of twoPieceImageBackground.
+/// If supplied, a twoPieceImageBackground is required as well.
+@property (nonatomic, nullable, retain) UIImage *twoPieceImageForeground;
+
+/// Text for accessibility.
+@property (nonatomic, nullable, retain) NSString *accessibilityLabel;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,216 @@
+//
+//  CLKTextProvider.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <ClockKit/CLKDefines.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIColor;
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKTextProvider : NSObject <NSCopying>
+
+- (instancetype)init API_DEPRECATED("Use initializers that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Use factory methods that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
+// By passing one or more CLKTextProviders in the format substitutions, you can add text around the output of a text provider.
+// In certain multi-color contexts, it can provide multi-color text to the template by nesting text providers with different tint colors.
++ (CLKTextProvider *)textProviderWithFormat:(NSString *)format, ... NS_FORMAT_FUNCTION(1, 2);
+
+@property (nonatomic, retain) UIColor *tintColor;
+
+@property (nonatomic, copy, nullable) NSString *accessibilityLabel;
+
+@end
+
+
+#pragma mark - Simple
+
+// Simple text providers display arbitrary text. If shortText is provided, we will fall back on it before truncating.
+// If accessibilityLabel is provided, it will be used in place of the text property for VoiceOver.
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKSimpleTextProvider : CLKTextProvider
+
+- (instancetype)initWithText:(NSString *)text API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithText:(NSString *)text shortText:(NSString * __nullable)shortText API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithText:(NSString *)text shortText:(NSString * __nullable)shortText accessibilityLabel:(NSString * __nullable)accessibilityLabel API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
++ (instancetype)textProviderWithText:(NSString *)text;
++ (instancetype)textProviderWithText:(NSString *)text shortText:(NSString * __nullable)shortText;
++ (instancetype)textProviderWithText:(NSString *)text shortText:(NSString * __nullable)shortText accessibilityLabel:(NSString * __nullable)accessibilityLabel;
+
+@property (nonatomic, copy) NSString *text;
+@property (nonatomic, copy, nullable) NSString *shortText;
+
+@end
+
+
+#pragma mark - Date
+
+// Date text providers can display any subset of the following calendar units:
+//    NSCalendarUnitYear
+//    NSCalendarUnitMonth
+//    NSCalendarUnitDay
+//    NSCalendarUnitWeekday
+// Unsupported calendar units will be ignored.
+//
+// We will attempt to include all of the requested units in the output string, but will drop units before truncating.
+//
+// For example, if you ask for Weekday, Month, and Day units, and the locale is English-US, we would attempt the following outputs in order, space permitting:
+//    Wednesday, December 23
+//    Wednesday, Dec 23
+//    Wed, Dec 23
+//    Dec 23
+//    23
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKDateTextProvider : CLKTextProvider
+
+- (instancetype)initWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits timeZone:(NSTimeZone * __nullable)timeZone API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
++ (instancetype)textProviderWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits;
++ (instancetype)textProviderWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits timeZone:(NSTimeZone * __nullable)timeZone;
+
+@property (nonatomic, retain) NSDate *date;
+@property (nonatomic) NSCalendarUnit calendarUnits;
+@property (nonatomic, nullable, retain) NSTimeZone *timeZone;
+@property (nonatomic) BOOL uppercase;
+
+@end
+
+
+#pragma mark - Time
+
+// Time text providers will display a time in one of the following two formats, depending on the available space:
+//   11:23PM
+//   11:23
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKTimeTextProvider : CLKTextProvider
+
+- (instancetype)initWithDate:(NSDate *)date API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithDate:(NSDate *)date timeZone:(NSTimeZone * __nullable)timeZone API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
++ (instancetype)textProviderWithDate:(NSDate *)date;
++ (instancetype)textProviderWithDate:(NSDate *)date timeZone:(NSTimeZone * __nullable)timeZone;
+
+@property (nonatomic, retain) NSDate *date;
+@property (nonatomic, nullable, retain) NSTimeZone *timeZone;
+
+@end
+
+
+#pragma mark - Time Interval
+
+// Time interval text providers will display a date range in a variety of different ways, depending on the size of the interval and the available space:
+//
+// Some examples:
+//   If one date is in the AM and the other is in the PM:
+//      9:30AM - 3:30PM
+//   If both dates are in the AM (or PM):
+//      9:30 - 10:30AM
+//      9:30 - 10:30PM
+//   If interval is greater than 24 hours:
+//      Jan 1 - Jan 7
+//      1/1 - 1/7
+//
+// If space is constrained, this text provider will fall back on showing only the startDate before truncating.
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKTimeIntervalTextProvider : CLKTextProvider
+
+- (instancetype)initWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate timeZone:(NSTimeZone * __nullable)timeZone API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
++ (instancetype)textProviderWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate;
++ (instancetype)textProviderWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate timeZone:(NSTimeZone * __nullable)timeZone;
+
+@property (nonatomic, retain) NSDate *startDate;
+@property (nonatomic, retain) NSDate *endDate;
+@property (nonatomic, nullable, retain) NSTimeZone *timeZone;
+
+@end
+
+
+#pragma mark - Relative Date
+
+// Relative date text providers display the difference between now and the provided date.
+//
+// They support the following calendar units:
+//    NSCalendarUnitYear
+//    NSCalendarUnitMonth
+//    NSCalendarUnitWeekOfMonth (used to mean "quantity of weeks")
+//    NSCalendarUnitDay
+//    NSCalendarUnitHour
+//    NSCalendarUnitMinute
+//    NSCalendarUnitSecond
+//
+// Three formatting styles are supported.
+//    Natural:
+//       0 mins
+//       2hrs 7mins
+//       13mins 5secs
+//       3wks 4days
+//       2yrs 3mos
+//    Offset:
+//       Now
+//       +14 seconds
+//       -59 minutes
+//       +2 hours
+//       -6 days
+//       +12 weeks
+//    Timer (only supports hours, minutes, seconds):
+//       0:14
+//       2:32
+//       21:15:59
+
+typedef NS_ENUM(NSInteger, CLKRelativeDateStyle) {
+    CLKRelativeDateStyleNatural,
+    CLKRelativeDateStyleOffset,
+    CLKRelativeDateStyleTimer,
+    CLKRelativeDateStyleNaturalAbbreviated API_AVAILABLE(watchos(5.0)),
+    CLKRelativeDateStyleOffsetShort API_AVAILABLE(watchos(6.0)),
+    CLKRelativeDateStyleNaturalFull API_AVAILABLE(watchos(6.0)),
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKRelativeDateTextProvider : CLKTextProvider
+
+- (instancetype)initWithDate:(NSDate *)date style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithDate:(NSDate *)date relativeToDate:(NSDate * __nullable)relativeDate style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
++ (instancetype)textProviderWithDate:(NSDate *)date style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits;
++ (instancetype)textProviderWithDate:(NSDate *)date relativeToDate:(NSDate * __nullable)relativeToDate style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+@property (nonatomic, retain) NSDate *date;
+@property (nonatomic, nullable, retain) NSDate *relativeToDate API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+@property (nonatomic) CLKRelativeDateStyle relativeDateStyle;
+@property (nonatomic) NSCalendarUnit calendarUnits;
+
+@end
+
+
+#pragma mark - Localizable
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+@interface CLKTextProvider (Localizable)
+
+// Creates a localizable simple text provider with a strings file key for the text and (optionally) a strings file key for shorter fallback text.
++ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
++ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey shortTextKey:(NSString * __nullable)shortTextKey API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
+
+// Creates a localizable text provider with a strings file key that resolves to a format, and text provider replacement arguments.
+// Since the replacement arguments must all be text providers, the only allowable format specifiers are %@ and variants. (Reordering specifiers like %1@ are supported.)
++ (instancetype)localizableTextProviderWithStringsFileFormatKey:(NSString *)formatKey textProviders:(NSArray<CLKTextProvider *> *)textProviders API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h	2020-08-13 13:17:13.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  CLKWatchFaceLibrary.h
+//  ClockKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <ClockKit/CLKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+extern NSString * const CLKWatchFaceLibraryErrorDomain API_AVAILABLE(watchos(7.0), ios(14.0)) NS_SWIFT_NAME(CLKWatchFaceLibrary.ErrorDomain);
+typedef NS_ENUM(NSInteger, CLKWatchFaceLibraryErrorCode)  {
+    CLKWatchFaceLibraryErrorCodeNotFileURL = 1,
+    CLKWatchFaceLibraryErrorCodeInvalidFile = 2,
+    CLKWatchFaceLibraryErrorCodePermissionDenied = 3,
+    CLKWatchFaceLibraryErrorCodeFaceNotAvailable = 4,
+} API_AVAILABLE(watchos(7.0), ios(14.0)) NS_SWIFT_NAME(CLKWatchFaceLibrary.ErrorCode);
+
+API_AVAILABLE(watchos(7.0), ios(14.0))
+@interface CLKWatchFaceLibrary : NSObject
+
+// Use this method to import a watch face with the given file URL.
+// The completionHandler will always be called on the main thread.
+- (void)addWatchFaceAtURL:(NSURL *)fileURL completionHandler:(void (^)(NSError * _Nullable))handler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	2020-08-13 09:32:58.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  ClockKit.h
+//  ClockKit
+//
+//  Copyright © 2015 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+#import <ClockKit/CLKComplication.h>
+#import <ClockKit/CLKComplicationDataSource.h>
+#import <ClockKit/CLKComplicationServer.h>
+#import <ClockKit/CLKComplicationTemplate.h>
+#import <ClockKit/CLKComplicationTimelineEntry.h>
+#import <ClockKit/CLKDefines.h>
+#import <ClockKit/CLKImageProvider.h>
+#import <ClockKit/CLKTextProvider.h>
+
+#import <ClockKit/CLKGaugeProvider.h>
+#import <ClockKit/CLKFullColorImageProvider.h>
+
+#import <ClockKit/CLKWatchFaceLibrary.h>
+#import <ClockKit/CLKComplicationDescriptor.h>

```