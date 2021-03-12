#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/10851

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	2021-02-15 02:36:10.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	2021-02-25 08:26:15.000000000 -0500
@@ -51,7 +51,7 @@
 /// the values for separator visibility and insets according to the current state of the item.
 ///
 /// @return The configuration to use for separators at \c itemIndexPath.
-typedef UIListSeparatorConfiguration *_Nonnull (^UICollectionLayoutListItemSeparatorHandler)(NSIndexPath *_Nonnull indexPath, UIListSeparatorConfiguration *_Nonnull sectionSeparatorConfiguration) API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+typedef UIListSeparatorConfiguration *_Nonnull (^UICollectionLayoutListItemSeparatorHandler)(NSIndexPath *_Nonnull indexPath, UIListSeparatorConfiguration *_Nonnull sectionSeparatorConfiguration) API_AVAILABLE(ios(14.5), watchos(7.4)) API_UNAVAILABLE(tvos);
 
 
 /// A list configuration can be used to layout a section inside a UICollectionViewCompositionalLayout as a list.
@@ -74,12 +74,12 @@
 @property (nonatomic) BOOL showsSeparators API_UNAVAILABLE(tvos);
 
 /// The preferred configuration for separators. Used as a baseline for a section in a list using this \c UICollectionLayoutListConfiguration
-@property (nonatomic, copy) UIListSeparatorConfiguration *separatorConfiguration API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+@property (nonatomic, copy) UIListSeparatorConfiguration *separatorConfiguration API_AVAILABLE(ios(14.5), watchos(7.4)) API_UNAVAILABLE(tvos);
 
 /// This handler is executed when the list section is configuring separator appearance for an item. The index path for the item being configured and
 /// a resolved separator configuration are passed in to this block. The configuration returned from this block will be treated as the final
 /// separator configuration for this item.
-@property (nonatomic, copy, nullable) UICollectionLayoutListItemSeparatorHandler itemSeparatorHandler API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+@property (nonatomic, copy, nullable) UICollectionLayoutListItemSeparatorHandler itemSeparatorHandler API_AVAILABLE(ios(14.5), watchos(7.4)) API_UNAVAILABLE(tvos);
 
 /// The background color of the section.
 /// Defaults to nil, indicating the system background color for the specified appearance is used.
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h	2021-02-15 02:36:01.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h	2021-02-25 02:58:23.000000000 -0500
@@ -16,18 +16,18 @@
 
 /// An identifier that is associated with the source of the attribution. For example, you may choose to use this as a campaign identifier to measure the effectiveness of different advertisement campaigns.
 ///
-/// This field corresponds to the `source-id` field of a web attribution.
+/// This field corresponds to `source_id` in the subsequent attribution report.
 @property (nonatomic, assign, readonly) uint8_t sourceIdentifier;
 
 /// The destination URL of an attribution. For example, the link opened when an advertisement is tapped.
 ///
-/// This field corresponds to the `attribute-on` field of a web attribution.
+/// This field corresponds to `attributed_on_site` in the subsequent attribution report.
 @property (nonatomic, copy, readonly) NSURL *destinationURL;
 
 /// The URL to which the attribution report will be sent. You do not provide this field at creation time. Instead, you must define the URL
 /// as a string in your app's Info.plist under the `NSAdvertisingAttributionReportEndpoint` key.
 ///
-/// This field corresponds to the `source-site` field of a web attribution.
+/// This field corresponds to `source_site` in the subsequent attribution report.
 @property (nonatomic, nullable, copy, readonly) NSURL *reportEndpoint;
 
 /// A high-level description of the source of the attribution. For example, this could be a description of the content of an advertisement a user taps on.
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h	2021-02-15 02:36:09.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h	2021-02-25 02:58:36.000000000 -0500
@@ -22,11 +22,11 @@
 
 /// Use the values from the edges in this constant to indicate to the consumer of a UIListSeparatorConfiguration that the value for that
 /// edge should be replaced with an appropriate inset.
-UIKIT_EXTERN const NSDirectionalEdgeInsets UIListSeparatorAutomaticInsets API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+UIKIT_EXTERN const NSDirectionalEdgeInsets UIListSeparatorAutomaticInsets API_AVAILABLE(ios(14.5), watchos(7.4)) API_UNAVAILABLE(tvos);
 
 /// This configuration allows for fine grained control of separator appearance in a UICollectionView List section.
 /// @see UICollectionLayoutListConfiguration.separatorConfiguration
-UIKIT_EXTERN API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos)
+UIKIT_EXTERN API_AVAILABLE(ios(14.5), watchos(7.4)) API_UNAVAILABLE(tvos)
 @interface UIListSeparatorConfiguration : NSObject <NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h	2021-02-15 02:36:07.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h	2021-02-25 02:58:32.000000000 -0500
@@ -12,7 +12,7 @@
 
 @class UISearchController;
 
-// If intending to use a UISearchController in a non-presentation manner, use this container view controller.
+// Use this container view controller for UISearchController containment or presentation on tvOS
 UIKIT_CLASS_AVAILABLE_IOS_TVOS(9_1, 9_0) @interface UISearchContainerViewController : UIViewController
 @property (nonatomic, strong, readonly) UISearchController *searchController;
 

```