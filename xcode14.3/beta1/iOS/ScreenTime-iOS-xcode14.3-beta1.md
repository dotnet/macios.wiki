#ScreenTime.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h	2022-11-10 19:17:37
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h	2023-02-12 14:12:42
@@ -10,8 +10,11 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macos(11.0), ios(14.0))
+/// The configuration for this device.
 @interface STScreenTimeConfiguration : NSObject
 
+/// A Boolean that indicates whether the device is currently enforcing child
+/// restrictions.
 @property (readonly) BOOL enforcesChildRestrictions;
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -20,15 +23,26 @@
 @end
 
 API_AVAILABLE(macos(11.0), ios(14.0))
+/// The object you use to observe changes to the current configuration.
+///
+/// Use this class to start and stop observing the current configuration. For
+/// example, you can opt to disable private browsing in your web browser’s view
+/// controller when ``STScreenTimeConfiguration/enforcesChildRestrictions`` is
+/// `true`.
 @interface STScreenTimeConfigurationObserver : NSObject
 
+/// Creates a configuration observer that reports updates on the queue you
+/// specify.
+///
+/// - Parameters:
+///   - updateQueue: The queue on which to report updates.
 - (instancetype)initWithUpdateQueue:(dispatch_queue_t)updateQueue NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(updateQueue:));
+/// Starts observing changes to the current configuration.
 - (void)startObserving;
+/// Stops observing changes to the current configuration.
 - (void)stopObserving;
 
-/// The current Screen Time configuration.
-///
-/// The configuration's properties are automatically updated via KVO on the update queue.
+/// The configuration being observed.
 @property (readonly, nullable, strong) STScreenTimeConfiguration *configuration;
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	2022-11-10 19:17:37
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	2023-02-12 14:12:42
@@ -9,23 +9,47 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/// The object you use to delete web-usage data.
+///
+/// This class provides an easy way for you to delete web history, including:
+///
+/// - All history
+/// - History associated to a specific URL
+/// - History during a specific time interval
 API_AVAILABLE(macos(11.0), ios(14.0))
 @interface STWebHistory : NSObject
 
-/// Creates a web history that will delete web usage for the given bundle identifier.
+/// Creates a web history instance to delete web-usage data associated to the
+/// bundle identifier you specify.
 ///
-/// Using a bundle identifier other than @c NSBundle.mainBundle.bundleIdentifier is only supported for
-/// web browsers that have been properly registered with Screen Time.
+/// The default value for `bundleIdentifier` is `Bundle.main.bundleIdentifier`.
+/// This is the recommended identifier to use, except for example, if a helper
+/// process is presenting web UI and you want to group that web-usage under the
+/// main app’s bundle identifier.
 ///
-/// @param bundleIdentifier Used to facilitate deletion of a parent web browser's history from one of its
-/// helper processes or extensions.
-/// @param error Any error that occurred during initialization.
+/// - Parameters:
+///   - bundleIdentifier: The bundle identifier.
+///   - error: Any error that occurred while changing the bundle identifier.
 - (nullable instancetype)initWithBundleIdentifier:(NSString *)bundleIdentifier error:(NSError **)error;
 // -init uses NSBundle.mainBundle.bundleIdentifier as the bundle identifier.
 
-/// @param url The URL for which to delete Screen Time usage history. The full URL is used, i.e. the scheme, path, et al. are significant.
+/// Deletes all the web history for the URL you specify.
+///
+/// The framework references the entire URL to determine which web-usage data to
+/// delete.
+///
+/// - Parameters:
+///   - url: The URL associated with the web history to delete.
 - (void)deleteHistoryForURL:(NSURL *)url NS_SWIFT_NAME(deleteHistory(for:));
+
+/// Deletes web history that occurred during the date interval you specify.
+///
+/// - Parameters:
+///   - interval: The date interval of web history you want to delete.
 - (void)deleteHistoryDuringInterval:(NSDateInterval *)interval NS_SWIFT_NAME(deleteHistory(during:));
+
+/// Deletes all web history associated with the bundle identifier you specified
+/// during initialization.
 - (void)deleteAllHistory;
 
 @end
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2022-11-10 19:17:37
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2023-02-12 14:12:42
@@ -22,29 +22,54 @@
 @interface STWebpageController : UIViewController
 #endif
 
-/// Suppresses the recording of web usage.
+/// A Boolean that indicates whether the webpage controller is not recording web
+/// usage.
 ///
-/// When this property is set to @c YES, the current usage recording is stopped, and no further usage is recorded in Screen Time.
+/// Set to `YES` to stop recording and reporting web-usage data.
 @property (nonatomic) BOOL suppressUsageRecording;
 
+/// The URL for the webpage.
+///
+/// Set this value to the webpage’s URL when the user navigates to a new URL.
 @property (nullable, nonatomic, copy) NSURL *URL;
-/// Whether or not there are one or more videos that are currently playing in the webpage.
+
+/// A Boolean that indicates whether there are one or more videos currently
+/// playing in the webpage.
+///
+/// The default value is `NO`. Set this value when the webpage starts or
+/// stops playing video.
+///
+/// - Important: Set this value to `NO` prior to changing
+/// ``STWebpageController/URL`` if the new webpage at that URL stops currently
+/// playing media and won’t immediately start playing new media.
 @property (nonatomic) BOOL URLIsPlayingVideo NS_SWIFT_NAME(urlIsPlayingVideo);
-/// Whether or not the webpage has a video displayed in a floating Picture in Picture window.
+
+/// A Boolean that indicates whether the webpage is currently displaying a
+/// floating picture in picture window.
+///
+/// The default value is `NO`. Set this value when the webpage starts or
+/// stops displaying a Picture in Picture window.
+///
+/// - Important: Set this value to `NO` prior to changing
+/// ``STWebpageController/URL`` if the new webpage at that URL ends all
+/// currently displayed Picture in Picture windows, and won’t immediately
+/// display a new one.
 @property (nonatomic) BOOL URLIsPictureInPicture NS_SWIFT_NAME(urlIsPictureInPicture);
-/// If @c URL is blocked or not.
+
+/// A Boolean that indicates whether a parent or guardian has blocked the URL.
 ///
-/// This property can be used for pausing media and ending any Picture in Picture video. It will change at a random delay (for user privacy reasons)
-/// after the URL should be blocked, and is KVO-compliant.
+/// When a parent or guardian blocks the webpage’s URL, the webpage controller
+/// displays a blocking UI and then sets this property to `YES`.
 @property (readonly) BOOL URLIsBlocked NS_SWIFT_NAME(urlIsBlocked);
 
 /// Changes the bundle identifier used to report web usage.
 ///
 /// This is only supported for web browsers that have been properly registered with Screen Time.
 ///
-/// @param bundleIdentifier Defaults to @c NSBundle.mainBundle.bundleIdentifier but can be changed to facilitate reporting web usage
-/// for a parent web browser from one of its helper processes or extensions.
-/// @param error Any error that occurred while changing the bundle identifier.
+/// - Parameters:
+///   - bundleIdentifier: The bundle identifier that can be changed to facilitate web usage
+///     reporting for a parent web browser from one of its helper processes or extensions.
+///   - error: Any error that occurred while changing the bundle identifier.
 - (BOOL)setBundleIdentifier:(NSString *)bundleIdentifier error:(NSError **)error;
 
 - (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;

```