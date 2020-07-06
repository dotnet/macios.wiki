#ClockKit.framework
https://github.com/xamarin/xamarin-macios/pull/9010

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplication.h	2020-06-18 10:56:33.000000000 -0400
@@ -8,7 +8,22 @@
 #import <Foundation/Foundation.h>
 #import <ClockKit/CLKDefines.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplication : NSObject <NSCopying>
+
+/// The family of this complication.
 @property (nonatomic, readonly) CLKComplicationFamily family;
 
+/// The identifier of this complication.
+@property (nonatomic, readonly) NSString *identifier API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+/// An optional dictionary, defined in this complication's CLKComplicationDescriptor.
+@property (nonatomic, readonly, nullable) NSDictionary *userInfo API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+/// An optional user activity, defined in this complication's CLKComplicationDescriptor.
+@property (nonatomic, readonly, nullable) NSUserActivity *userActivity API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2020-03-09 19:10:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDataSource.h	2020-06-18 10:55:34.000000000 -0400
@@ -14,53 +14,100 @@
 @class CLKTextProvider;
 @class CLKComplicationTemplate;
 @class CLKComplicationTimelineEntry;
+@class CLKComplicationDescriptor;
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @protocol CLKComplicationDataSource <NSObject>
 
 #pragma mark Timeline Configuration
 
-/// Provide the time travel directions your complication supports (forward, backward, both, or none).
-@required
-- (void)getSupportedTimeTravelDirectionsForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTimeTravelDirections directions))handler;
-
-/// Depending on which time travel directions you support, you will be asked for the start/end dates of your timeline (or both, or neither).
-/// The start/end dates will determine at what point during time travel we dim out your data to indicate that the timeline does not continue in this direction.
-/// Timeline entries after the timeline end date or before the timeline start date will not be displayed.
+/// If you provide an end date then we will ask you for future entries up to the date.
+/// If you return nil or do not implement this method we will only ask for your current timeline entry.
+/// Timeline entries after the timeline end date will not be displayed.
 @optional
-- (void)getTimelineStartDateForComplication:(CLKComplication *)complication withHandler:(void(^)(NSDate * __nullable date))handler;
-- (void)getTimelineEndDateForComplication:(CLKComplication *)complication withHandler:(void(^)(NSDate * __nullable date))handler;
+- (void)getTimelineEndDateForComplication:(CLKComplication *)complication
+                              withHandler:(void(^)(NSDate * __nullable date))handler;
 
 /// Indicate whether your complication's data should be hidden when the watch is locked.
 @optional
-- (void)getPrivacyBehaviorForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationPrivacyBehavior behavior))handler;
+- (void)getPrivacyBehaviorForComplication:(CLKComplication *)complication
+                              withHandler:(void(^)(CLKComplicationPrivacyBehavior behavior))handler;
 
 /// Indicate your complication's animation behavior when transitioning between timeline entries.
 @optional
-- (void)getTimelineAnimationBehaviorForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTimelineAnimationBehavior behavior))handler;
+- (void)getTimelineAnimationBehaviorForComplication:(CLKComplication *)complication
+                                        withHandler:(void(^)(CLKComplicationTimelineAnimationBehavior behavior))handler;
 
 /// Provide the entry that should currently be displayed during always on time.
 /// If you pass back nil, we will continue to show the current timeline entry if it exists.
 @optional
 - (void)getAlwaysOnTemplateForComplication:(CLKComplication *)complication
-    withHandler:(void(^)(CLKComplicationTemplate * __nullable))handler;
+                               withHandler:(void(^)(CLKComplicationTemplate * __nullable))handler;
+
 
 #pragma mark Timeline Population
 
 /// Provide the entry that should currently be displayed.
 /// If you pass back nil, we will conclude you have no content loaded and will stop talking to your until you next call -reloadTimelineForComplication:.
 @required
-- (void)getCurrentTimelineEntryForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTimelineEntry * __nullable))handler;
+- (void)getCurrentTimelineEntryForComplication:(CLKComplication *)complication
+                                   withHandler:(void(^)(CLKComplicationTimelineEntry * __nullable))handler;
 
-/// The owning complication will use these methods to extend its timeline backwards or forwards.
-/// @param date The date of the first/last entry we already have. Return the batch of entries before/after this date.
+/// The owning complication will use these methods to extend its timeline forward.
+/// @param date The date of the last entry we already have. Return the batch of entries after this date.
 /// @param limit Maximum number of entries to return.
 @optional
-- (void)getTimelineEntriesForComplication:(CLKComplication *)complication beforeDate:(NSDate *)date limit:(NSUInteger)limit
-                              withHandler:(void(^)(NSArray<CLKComplicationTimelineEntry *> * __nullable entries))handler;
-- (void)getTimelineEntriesForComplication:(CLKComplication *)complication afterDate:(NSDate *)date limit:(NSUInteger)limit
+- (void)getTimelineEntriesForComplication:(CLKComplication *)complication
+                                afterDate:(NSDate *)date
+                                    limit:(NSUInteger)limit
                               withHandler:(void(^)(NSArray<CLKComplicationTimelineEntry *> * __nullable entries))handler;
 
 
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
 #pragma mark Update Scheduling
 
 /// These methods will no longer be called for clients adopting the WKRefreshBackgroundTask APIs, which are the recommended means of scheduling updates.
@@ -69,33 +116,18 @@
 /// Return the date when you would next like to be given the opportunity to update your complication content.
 /// We will make an effort to launch you at or around that date, subject to power and budget limitations.
 @optional
-- (void)getNextRequestedUpdateDateWithHandler:(void(^)(NSDate * __nullable updateDate))handler CLK_DEPRECATED_WATCHOS(2.0, 4.0, "Use WKRefreshBackgroundTask instead");
+- (void)getNextRequestedUpdateDateWithHandler:(void(^)(NSDate * __nullable updateDate))handler API_DEPRECATED("Use WKRefreshBackgroundTask instead", watchos(2.0, 4.0));
 
 /// This method will be called when you are woken due to a requested update. If your complication data has changed you can
 /// then call -reloadTimelineForComplication: or -extendTimelineForComplication: to trigger an update.
 @optional
-- (void)requestedUpdateDidBegin CLK_DEPRECATED_WATCHOS(2.0, 4.0, "Use WKRefreshBackgroundTask instead");
+- (void)requestedUpdateDidBegin API_DEPRECATED("Use WKRefreshBackgroundTask instead", watchos(2.0, 4.0));
 
 /// This method will be called when we would normally wake you for a requested update but you are out of budget. You can can
 /// trigger one more update at this point (by calling -reloadTimelineForComplication: or -extendTimelineForComplication:) but
 /// this will be the last time you will be woken until your budget is replenished.
 @optional
-- (void)requestedUpdateBudgetExhausted CLK_DEPRECATED_WATCHOS(2.0, 4.0, "Use WKRefreshBackgroundTask instead");
-
-
-#pragma mark - Descriptions and Sample Templates
-
-/// These methods will be called once per supported complication when your extension is installed, and the results cached.
-
-/// Provide a localizable template (that is, a template populated with localizable text providers) showing sample data for this complication. The template
-/// should as much as possible reflect what your complication would normally look like, but the data should be fake.
-/// If you pass back nil, we will use the default placeholder template (which is a combination of your icon and app name).
-@optional
-- (void)getLocalizableSampleTemplateForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
-
-/// Deprecated.
-@optional
-- (void)getPlaceholderTemplateForComplication:(CLKComplication *)complication withHandler:(void(^)(CLKComplicationTemplate * __nullable complicationTemplate))handler CLK_DEPRECATED_WATCHOS(2.0, 3.0, "Use getLocalizableSampleTemplateForComplication:withHandler: instead");
+- (void)requestedUpdateBudgetExhausted API_DEPRECATED("Use WKRefreshBackgroundTask instead", watchos(2.0, 4.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationDescriptor.h	2020-06-18 10:56:33.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationServer.h	2020-06-18 10:56:33.000000000 -0400
@@ -7,12 +7,15 @@
 
 #import <Foundation/Foundation.h>
 
+#import <ClockKit/CLKDefines.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class CLKComplication;
 
-extern NSString * const CLKComplicationServerActiveComplicationsDidChangeNotification;
+extern NSString * const CLKComplicationServerActiveComplicationsDidChangeNotification API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationServer : NSObject
 
 + (instancetype)sharedInstance;
@@ -25,6 +28,8 @@
 - (void)reloadTimelineForComplication:(CLKComplication *)complication;
 - (void)extendTimelineForComplication:(CLKComplication *)complication;
 
+- (void)reloadComplicationDescriptors API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
 @end
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2020-03-09 19:10:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTemplate.h	2020-06-18 10:55:34.000000000 -0400
@@ -17,333 +17,1040 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplate : NSObject <NSCopying>
+
+- (instancetype)init API_DEPRECATED("Initializing a template without parameters is deprecated in watchOS 7.0. Use an init with parameters instead.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Creating a template without parameters is deprecated in watchOS 7.0. Use a factory method with parameters instead.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
 @property (nonatomic, copy, nullable) UIColor *tintColor;
+
 @end
 
+
 #pragma mark - Modular Small
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularSmallSimpleText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularSmallSimpleImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularSmallRingText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularSmallRingImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularSmallStackText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *line1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
 @property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularSmallStackImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *line1ImageProvider;
-@property (nonatomic, copy) CLKTextProvider  *line2TextProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
 @property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularSmallColumnsText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
 @property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
+
 @property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
 @property (nonatomic) BOOL highlightColumn2;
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
 @end
 
+
 #pragma mark - Modular Large
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularLargeStandardBody : CLKComplicationTemplate
-@property (nonatomic, copy)  CLKTextProvider  *headerTextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *body1TextProvider;
-@property (nonatomic, copy, nullable) CLKTextProvider  *body2TextProvider; // optional. if omitted, the first line of body text will be allowed to wrap.
+
 @property (nonatomic, copy, nullable) CLKImageProvider *headerImageProvider;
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
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularLargeTallBody : CLKComplicationTemplate
-@property (nonatomic, copy) CLKTextProvider  *headerTextProvider;
-@property (nonatomic, copy) CLKTextProvider  *bodyTextProvider;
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
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularLargeTable : CLKComplicationTemplate
-@property (nonatomic, copy)  CLKTextProvider  *headerTextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row1Column1TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row1Column2TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row2Column1TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row2Column2TextProvider;
+
 @property (nonatomic, copy, nullable) CLKImageProvider *headerImageProvider;
+@property (nonatomic, copy) CLKTextProvider *headerTextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
+
 @property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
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
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateModularLargeColumns : CLKComplicationTemplate
-@property (nonatomic, copy)  CLKTextProvider  *row1Column1TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row1Column2TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row2Column1TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row2Column2TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row3Column1TextProvider;
-@property (nonatomic, copy)  CLKTextProvider  *row3Column2TextProvider;
+
 @property (nonatomic, copy, nullable) CLKImageProvider *row1ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
 @property (nonatomic, copy, nullable) CLKImageProvider *row2ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
 @property (nonatomic, copy, nullable) CLKImageProvider *row3ImageProvider;
+@property (nonatomic, copy) CLKTextProvider *row3Column1TextProvider;
+@property (nonatomic, copy) CLKTextProvider *row3Column2TextProvider;
+
 @property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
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
 @end
 
 
 #pragma mark - Utilitarian Small
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateUtilitarianSmallSquare : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateUtilitarianSmallRingText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateUtilitarianSmallRingImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
 
 #pragma mark - Utilitarian Small  &  Utilitarian Small Flat
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateUtilitarianSmallFlat : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @property (nonatomic, copy, nullable) CLKImageProvider *imageProvider;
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
 @end
 
+
 #pragma mark - Utilitarian Large
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateUtilitarianLargeFlat : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @property (nonatomic, copy, nullable) CLKImageProvider *imageProvider;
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
 @end
 
 
 #pragma mark - Circular Small
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateCircularSmallSimpleText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateCircularSmallSimpleImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateCircularSmallRingText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateCircularSmallRingImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateCircularSmallStackText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *line1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateCircularSmallStackImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *line1ImageProvider;
 @property (nonatomic, copy) CLKTextProvider  *line2TextProvider;
+
+- (instancetype)initWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+
 #pragma mark - Extra Large
 
-CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateExtraLargeSimpleText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateExtraLargeSimpleImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateExtraLargeRingText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                        fillFraction:(float)fillFraction
+                           ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            fillFraction:(float)fillFraction
+                               ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateExtraLargeRingImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *imageProvider;
 @property (nonatomic) float fillFraction;
 @property (nonatomic) CLKComplicationRingStyle ringStyle;
+
+- (instancetype)initWithImageProvider:(CLKImageProvider *)imageProvider
+                         fillFraction:(float)fillFraction
+                            ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKImageProvider *)imageProvider
+                             fillFraction:(float)fillFraction
+                                ringStyle:(CLKComplicationRingStyle)ringStyle API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateExtraLargeStackText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *line1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
 @property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateExtraLargeStackImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKImageProvider *line1ImageProvider;
-@property (nonatomic, copy) CLKTextProvider  *line2TextProvider;
+@property (nonatomic, copy) CLKTextProvider *line2TextProvider;
+
 @property (nonatomic) BOOL highlightLine2;
+
+- (instancetype)initWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)
+API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateExtraLargeColumnsText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *row1Column1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *row1Column2TextProvider;
 @property (nonatomic, copy) CLKTextProvider *row2Column1TextProvider;
 @property (nonatomic, copy) CLKTextProvider *row2Column2TextProvider;
+
 @property (nonatomic) CLKComplicationColumnAlignment column2Alignment;
 @property (nonatomic) BOOL highlightColumn2;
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
 @end
 
+
 #pragma mark - Graphic Corner
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCornerGaugeText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @property (nonatomic, copy, nullable) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
 @property (nonatomic, copy, nullable) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
-
 @property (nonatomic, copy) CLKTextProvider *outerTextProvider;
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                    outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                 trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                    outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                        outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                     trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                        outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCornerGaugeImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @property (nonatomic, copy, nullable) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
 @property (nonatomic, copy, nullable) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
-
 @property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                 trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      leadingTextProvider:(nullable CLKTextProvider *)leadingTextProvider
+                     trailingTextProvider:(nullable CLKTextProvider *)trailingTextProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCornerTextImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *textProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                       imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCornerStackText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKTextProvider *innerTextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKTextProvider *outerTextProvider;
+
+- (instancetype)initWithInnerTextProvider:(CLKTextProvider *)innerTextProvider
+                        outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithInnerTextProvider:(CLKTextProvider *)innerTextProvider
+                            outerTextProvider:(CLKTextProvider *)outerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCornerCircularImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+
 #pragma mark - Graphic Circular
 
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircular : CLKComplicationTemplate
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularImage : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithImageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularOpenGaugeRangeText : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @property (nonatomic, copy) CLKTextProvider *leadingTextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKTextProvider *trailingTextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  leadingTextProvider:(CLKTextProvider *)leadingTextProvider
+                 trailingTextProvider:(CLKTextProvider *)trailingTextProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      leadingTextProvider:(CLKTextProvider *)leadingTextProvider
+                     trailingTextProvider:(CLKTextProvider *)trailingTextProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularOpenGaugeSimpleText : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @property (nonatomic, copy) CLKTextProvider *bottomTextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                   bottomTextProvider:(CLKTextProvider *)bottomTextProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                       bottomTextProvider:(CLKTextProvider *)bottomTextProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularOpenGaugeImage : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @property (nonatomic, copy) CLKFullColorImageProvider *bottomImageProvider;
 @property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                  bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                      bottomImageProvider:(CLKFullColorImageProvider *)bottomImageProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularClosedGaugeText : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @property (nonatomic, copy) CLKTextProvider *centerTextProvider; // Supports multi-color text.
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                       centerTextProvider:(CLKTextProvider *)centerTextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularClosedGaugeImage : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
 @property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                        imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithGaugeProvider:(CLKGaugeProvider *)gaugeProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0)
+API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularStackText : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKTextProvider *line1TextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+
+- (instancetype)initWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                        line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1TextProvider:(CLKTextProvider *)line1TextProvider
+                            line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0)
+API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicCircularStackImage : CLKComplicationTemplateGraphicCircular
+
 @property (nonatomic, copy) CLKFullColorImageProvider *line1ImageProvider;
 @property (nonatomic, copy) CLKTextProvider *line2TextProvider; // Supports multi-color text.
+
+- (instancetype)initWithLine1ImageProvider:(CLKFullColorImageProvider *)line1ImageProvider
+                         line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithLine1ImageProvider:(CLKFullColorImageProvider *)line1ImageProvider
+                             line2TextProvider:(CLKTextProvider *)line2TextProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
+
 #pragma mark - Graphic Bezel
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicBezelCircularText : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKComplicationTemplateGraphicCircular *circularTemplate;
 @property (nonatomic, copy, nullable) CLKTextProvider *textProvider;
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
 @end
 
+
 #pragma mark - Graphic Rectangular
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
-@interface CLKComplicationTemplateGraphicRectangularLargeImage : CLKComplicationTemplate
+API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)
+@interface CLKComplicationTemplateGraphicRectangularFullImage : CLKComplicationTemplate
+
 @property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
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
 @property (nonatomic, copy) CLKTextProvider *textProvider; // Supports multi-color text.
+@property (nonatomic, copy) CLKFullColorImageProvider *imageProvider;
+
+- (instancetype)initWithTextProvider:(CLKTextProvider *)textProvider
+                       imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
++ (instancetype)templateWithTextProvider:(CLKTextProvider *)textProvider
+                            imageProvider:(CLKFullColorImageProvider *)imageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use initializer");
+
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicRectangularStandardBody : CLKComplicationTemplate
+
 @property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
 @property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKTextProvider *body1TextProvider; // Supports multi-color text.
-
 // Optional. if omitted, the first line of body text will be allowed to wrap.
 @property (nonatomic, copy, nullable) CLKTextProvider *body2TextProvider; // Supports multi-color text.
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
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTemplateGraphicRectangularTextGauge : CLKComplicationTemplate
+
 @property (nonatomic, copy, nullable) CLKFullColorImageProvider *headerImageProvider;
 @property (nonatomic, copy) CLKTextProvider *headerTextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKTextProvider *body1TextProvider; // Supports multi-color text.
 @property (nonatomic, copy) CLKGaugeProvider *gaugeProvider;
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
 @end
 
-NS_ASSUME_NONNULL_END
 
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
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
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
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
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
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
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
+                   centerTextProvider:(CLKTextProvider *)centerTextProvider;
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKComplicationTimelineEntry.h	2020-06-18 10:56:33.000000000 -0400
@@ -11,6 +11,7 @@
 
 @class CLKComplicationTemplate;
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKComplicationTimelineEntry : NSObject
 
 + (instancetype)entryWithDate:(NSDate *)date complicationTemplate:(CLKComplicationTemplate *)complicationTemplate;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKDefines.h	2020-06-18 10:56:33.000000000 -0400
@@ -7,61 +7,68 @@
 
 #import <Foundation/Foundation.h>
 
-#define CLK_AVAILABLE_WATCHOS_IOS(_watchOSIntro, _iOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_AVAILABLE(_iOSIntro)
-#define CLK_DEPRECATED_WATCHOS(_watchOSIntro, _watchOSDep, ...) __WATCHOS_DEPRECATED(_watchOSIntro, _watchOSDep, __VA_ARGS__)
-
 typedef NS_ENUM(NSInteger, CLKComplicationFamily) {
-    CLKComplicationFamilyModularSmall                                                         = 0,
-    CLKComplicationFamilyModularLarge                                                         = 1,
-    CLKComplicationFamilyUtilitarianSmall                                                     = 2,
-    CLKComplicationFamilyUtilitarianSmallFlat CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0) /* subset of UtilitarianSmall */ = 6,
-    CLKComplicationFamilyUtilitarianLarge                                                     = 3,
-    CLKComplicationFamilyCircularSmall                                                        = 4,
-    CLKComplicationFamilyExtraLarge CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0)                      = 7,
+    CLKComplicationFamilyModularSmall                                                                       = 0,
+    CLKComplicationFamilyModularLarge                                                                       = 1,
+    CLKComplicationFamilyUtilitarianSmall                                                                   = 2,
+    CLKComplicationFamilyUtilitarianSmallFlat API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios) /* subset of UtilitarianSmall */ = 6,
+    CLKComplicationFamilyUtilitarianLarge                                                                   = 3,
+    CLKComplicationFamilyCircularSmall                                                                      = 4,
+    CLKComplicationFamilyExtraLarge API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios)                    = 7,
     
-    CLKComplicationFamilyGraphicCorner CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)                 = 8,
-    CLKComplicationFamilyGraphicBezel CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)                  = 9,
-    CLKComplicationFamilyGraphicCircular CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)               = 10,
-    CLKComplicationFamilyGraphicRectangular CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)            = 11,
-};
+    CLKComplicationFamilyGraphicCorner API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)                 = 8,
+    CLKComplicationFamilyGraphicBezel API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)                  = 9,
+    CLKComplicationFamilyGraphicCircular API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)               = 10,
+    CLKComplicationFamilyGraphicRectangular API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)            = 11,
+    CLKComplicationFamilyGraphicExtraLarge API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios)             = 12,
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
 typedef NS_OPTIONS(NSUInteger, CLKComplicationTimeTravelDirections) {
     CLKComplicationTimeTravelDirectionNone      = 0,
     CLKComplicationTimeTravelDirectionForward   = 1 << 0,
     CLKComplicationTimeTravelDirectionBackward  = 1 << 1,
-};
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
 typedef NS_ENUM(NSUInteger, CLKComplicationPrivacyBehavior) {
     CLKComplicationPrivacyBehaviorShowOnLockScreen,
     CLKComplicationPrivacyBehaviorHideOnLockScreen,
-};
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
 typedef NS_ENUM(NSUInteger, CLKComplicationTimelineAnimationBehavior) {
     CLKComplicationTimelineAnimationBehaviorNever,
     CLKComplicationTimelineAnimationBehaviorGrouped,
     CLKComplicationTimelineAnimationBehaviorAlways
-};
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
 typedef NS_ENUM(NSInteger, CLKComplicationColumnAlignment)  {
     CLKComplicationColumnAlignmentLeading = 0,
     CLKComplicationColumnAlignmentTrailing = 1,
-    CLKComplicationColumnAlignmentLeft CLK_DEPRECATED_WATCHOS(2.0, 2.1, "Use CLKComplicationColumnAlignmentLeading instead") = CLKComplicationColumnAlignmentLeading,
-    CLKComplicationColumnAlignmentRight CLK_DEPRECATED_WATCHOS(2.0, 2.1, "Use CLKComplicationColumnAlignmentTrailing instead") = CLKComplicationColumnAlignmentTrailing,
-};
+    CLKComplicationColumnAlignmentLeft API_DEPRECATED_WITH_REPLACEMENT("CLKComplicationColumnAlignmentLeading", watchos(2.0, 2.1)) = CLKComplicationColumnAlignmentLeading,
+    CLKComplicationColumnAlignmentRight API_DEPRECATED_WITH_REPLACEMENT("CLKComplicationColumnAlignmentTrailing", watchos(2.0, 2.1)) = CLKComplicationColumnAlignmentTrailing,
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
 typedef NS_ENUM(NSInteger, CLKComplicationRingStyle)  {
     CLKComplicationRingStyleClosed,
     CLKComplicationRingStyleOpen,
-};
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
 
 typedef NS_ENUM(NSInteger, CLKGaugeProviderStyle) {
     CLKGaugeProviderStyleRing,
     CLKGaugeProviderStyleFill,
-} CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0);
+} API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios);
+
+extern float const CLKSimpleGaugeProviderFillFractionEmpty API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios);
 
-extern float const CLKSimpleGaugeProviderFillFractionEmpty CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0);
 
 #pragma mark - Launch Keys
 
-extern NSString * const CLKLaunchedTimelineEntryDateKey;
+extern NSString * const CLKLaunchedTimelineEntryDateKey API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+
+extern NSString * const CLKLaunchedComplicationIdentifierKey API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+#pragma mark - Multiple Complication Support
+extern NSString * const CLKDefaultComplicationIdentifier API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
+
+extern NSArray<NSNumber *> *CLKAllComplicationFamilies(void) API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_REFINED_FOR_SWIFT;
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKFullColorImageProvider.h	2020-06-18 10:56:33.000000000 -0400
@@ -11,16 +11,24 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKFullColorImageProvider : NSObject <NSCopying>
 
+- (instancetype)init API_DEPRECATED("Use initializers that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Use factory methods that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
+- (instancetype)initWithFullColorImage:(UIImage *)image API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithFullColorImage:(UIImage *)image
+                   tintedImageProvider:(CLKImageProvider * _Nullable)tintedImageProvider API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
+
 + (instancetype)providerWithFullColorImage:(UIImage *)image;
 + (instancetype)providerWithFullColorImage:(UIImage *)image
-                       tintedImageProvider:(CLKImageProvider * _Nullable)tintedImageProvider CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0);
+                       tintedImageProvider:(CLKImageProvider * _Nullable)tintedImageProvider API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios);
 
 @property (nonatomic, retain) UIImage *image;
 /// Optional image provider for monochrome contexts. If nil, the full color image is desaturated.
-@property (nonatomic, nullable, retain) CLKImageProvider *tintedImageProvider CLK_AVAILABLE_WATCHOS_IOS(6_0, 13_0);
+@property (nonatomic, nullable, retain) CLKImageProvider *tintedImageProvider API_AVAILABLE(watchos(6.0)) API_UNAVAILABLE(ios);
 
 /// Text for accessibility.
 @property (nonatomic, nullable, retain) NSString *accessibilityLabel;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKGaugeProvider.h	2020-06-18 10:56:33.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKGaugeProvider : NSObject <NSCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -26,7 +26,7 @@
 
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKSimpleGaugeProvider : CLKGaugeProvider
 
 + (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
@@ -42,7 +42,7 @@
 
 @end
 
-CLK_AVAILABLE_WATCHOS_IOS(5_0, 12_0)
+API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios)
 @interface CLKTimeIntervalGaugeProvider : CLKGaugeProvider
 
 + (instancetype)gaugeProviderWithStyle:(CLKGaugeProviderStyle)style
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKImageProvider.h	2020-06-18 10:56:33.000000000 -0400
@@ -10,8 +10,17 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKImageProvider : NSObject <NSCopying>
 
+- (instancetype)init API_DEPRECATED("Use initializers that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Use factory methods that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
+- (instancetype)initWithOnePieceImage:(UIImage *)onePieceImage API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithOnePieceImage:(UIImage *)onePieceImage
+              twoPieceImageBackground:(UIImage * __nullable)twoPieceImageBackground
+              twoPieceImageForeground:(UIImage * __nullable)twoPieceImageForeground API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
 + (instancetype)imageProviderWithOnePieceImage:(UIImage *)onePieceImage;
 
 + (instancetype)imageProviderWithOnePieceImage:(UIImage *)onePieceImage
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2020-03-09 19:10:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKTextProvider.h	2020-06-18 10:41:46.000000000 -0400
@@ -12,8 +12,12 @@
 
 @class UIColor;
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKTextProvider : NSObject <NSCopying>
 
+- (instancetype)init API_DEPRECATED("Use initializers that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
++ (instancetype)new API_DEPRECATED("Use factory methods that take parameters.", watchos(2.0, 7.0), ios(9.0, 14.0));
+
 // By passing one or more CLKTextProviders in the format substitutions, you can add text around the output of a text provider.
 // In certain multi-color contexts, it can provide multi-color text to the template by nesting text providers with different tint colors.
 + (CLKTextProvider *)textProviderWithFormat:(NSString *)format, ... NS_FORMAT_FUNCTION(1, 2);
@@ -30,8 +34,13 @@
 // Simple text providers display arbitrary text. If shortText is provided, we will fall back on it before truncating.
 // If accessibilityLabel is provided, it will be used in place of the text property for VoiceOver.
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKSimpleTextProvider : CLKTextProvider
 
+- (instancetype)initWithText:(NSString *)text API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithText:(NSString *)text shortText:(NSString * __nullable)shortText API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithText:(NSString *)text shortText:(NSString * __nullable)shortText accessibilityLabel:(NSString * __nullable)accessibilityLabel API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
 + (instancetype)textProviderWithText:(NSString *)text;
 + (instancetype)textProviderWithText:(NSString *)text shortText:(NSString * __nullable)shortText;
 + (instancetype)textProviderWithText:(NSString *)text shortText:(NSString * __nullable)shortText accessibilityLabel:(NSString * __nullable)accessibilityLabel;
@@ -60,8 +69,12 @@
 //    Dec 23
 //    23
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKDateTextProvider : CLKTextProvider
 
+- (instancetype)initWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits timeZone:(NSTimeZone * __nullable)timeZone API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
 + (instancetype)textProviderWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits;
 + (instancetype)textProviderWithDate:(NSDate *)date units:(NSCalendarUnit)calendarUnits timeZone:(NSTimeZone * __nullable)timeZone;
 
@@ -79,8 +92,12 @@
 //   11:23PM
 //   11:23
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKTimeTextProvider : CLKTextProvider
 
+- (instancetype)initWithDate:(NSDate *)date API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithDate:(NSDate *)date timeZone:(NSTimeZone * __nullable)timeZone API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
 + (instancetype)textProviderWithDate:(NSDate *)date;
 + (instancetype)textProviderWithDate:(NSDate *)date timeZone:(NSTimeZone * __nullable)timeZone;
 
@@ -106,8 +123,12 @@
 //
 // If space is constrained, this text provider will fall back on showing only the startDate before truncating.
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKTimeIntervalTextProvider : CLKTextProvider
 
+- (instancetype)initWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate timeZone:(NSTimeZone * __nullable)timeZone API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
 + (instancetype)textProviderWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate;
 + (instancetype)textProviderWithStartDate:(NSDate *)startDate endDate:(NSDate *)endDate timeZone:(NSTimeZone * __nullable)timeZone;
 
@@ -157,13 +178,19 @@
     CLKRelativeDateStyleNaturalAbbreviated API_AVAILABLE(watchos(5.0)),
     CLKRelativeDateStyleOffsetShort API_AVAILABLE(watchos(6.0)),
     CLKRelativeDateStyleNaturalFull API_AVAILABLE(watchos(6.0)),
-};
+} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKRelativeDateTextProvider : CLKTextProvider
 
+- (instancetype)initWithDate:(NSDate *)date style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+- (instancetype)initWithDate:(NSDate *)date relativeToDate:(NSDate * __nullable)relativeDate style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios) NS_SWIFT_UNAVAILABLE("Use class factory");
+
 + (instancetype)textProviderWithDate:(NSDate *)date style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits;
++ (instancetype)textProviderWithDate:(NSDate *)date relativeToDate:(NSDate * __nullable)relativeToDate style:(CLKRelativeDateStyle)style units:(NSCalendarUnit)calendarUnits API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
 
 @property (nonatomic, retain) NSDate *date;
+@property (nonatomic, nullable, retain) NSDate *relativeToDate API_AVAILABLE(watchos(7.0)) API_UNAVAILABLE(ios);
 @property (nonatomic) CLKRelativeDateStyle relativeDateStyle;
 @property (nonatomic) NSCalendarUnit calendarUnits;
 
@@ -172,15 +199,16 @@
 
 #pragma mark - Localizable
 
+API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
 @interface CLKTextProvider (Localizable)
 
 // Creates a localizable simple text provider with a strings file key for the text and (optionally) a strings file key for shorter fallback text.
-+ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
-+ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey shortTextKey:(NSString * __nullable)shortTextKey CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
++ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
++ (instancetype)localizableTextProviderWithStringsFileTextKey:(NSString *)textKey shortTextKey:(NSString * __nullable)shortTextKey API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
 
 // Creates a localizable text provider with a strings file key that resolves to a format, and text provider replacement arguments.
 // Since the replacement arguments must all be text providers, the only allowable format specifiers are %@ and variants. (Reordering specifiers like %1@ are supported.)
-+ (instancetype)localizableTextProviderWithStringsFileFormatKey:(NSString *)formatKey textProviders:(NSArray<CLKTextProvider *> *)textProviders CLK_AVAILABLE_WATCHOS_IOS(3_0, 10_0);
++ (instancetype)localizableTextProviderWithStringsFileFormatKey:(NSString *)formatKey textProviders:(NSArray<CLKTextProvider *> *)textProviders API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/CLKWatchFaceLibrary.h	2020-06-18 10:56:33.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	2020-03-09 19:12:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ClockKit.framework/Headers/ClockKit.h	2020-06-18 10:56:33.000000000 -0400
@@ -18,3 +18,6 @@
 
 #import <ClockKit/CLKGaugeProvider.h>
 #import <ClockKit/CLKFullColorImageProvider.h>
+
+#import <ClockKit/CLKWatchFaceLibrary.h>
+#import <ClockKit/CLKComplicationDescriptor.h>

```