#NotificationCenter.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h	2018-10-19 17:06:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NotificationCenter.framework/Headers/NCWidgetProviding.h	2019-06-01 16:40:58.000000000 -0400
@@ -23,7 +23,7 @@
     NCUpdateResultNewData,
     NCUpdateResultNoData,
     NCUpdateResultFailed
-} NS_ENUM_AVAILABLE_IOS(8_0);
+} __API_AVAILABLE(ios(8.0));
 
 // 'NCWidgetProviding' is an optional protocol for further customizing aspects of the provided content. 
 
@@ -42,18 +42,11 @@
 
 // If implemented, called when the active display mode changes.
 // The widget may wish to change its preferredContentSize to better accommodate the new display mode.
-- (void)widgetActiveDisplayModeDidChange:(NCWidgetDisplayMode)activeDisplayMode withMaximumSize:(CGSize)maxSize NS_AVAILABLE_IOS(10_0);
+- (void)widgetActiveDisplayModeDidChange:(NCWidgetDisplayMode)activeDisplayMode withMaximumSize:(CGSize)maxSize __API_AVAILABLE(ios(10.0));
 
 // Widgets wishing to customize the default margin insets can return their preferred values.
 // Widgets that choose not to implement this method will receive the default margin insets.
-- (UIEdgeInsets)widgetMarginInsetsForProposedMarginInsets:(UIEdgeInsets)defaultMarginInsets NS_DEPRECATED_IOS(8_0, 10_0, "This method will not be called on widgets linked against iOS versions 10.0 and later.");
-
-@end
-
-@interface UIVibrancyEffect (NCWidgetAdditions)
-
-+ (UIVibrancyEffect *)widgetPrimaryVibrancyEffect NS_AVAILABLE_IOS(10_0); // For use with select supporting text and glyphs.
-+ (UIVibrancyEffect *)widgetSecondaryVibrancyEffect NS_AVAILABLE_IOS(10_0); // For use with select supporting text and glyphs where further diminution is required.
+- (UIEdgeInsets)widgetMarginInsetsForProposedMarginInsets:(UIEdgeInsets)defaultMarginInsets __API_DEPRECATED("This method will not be called on widgets linked against iOS versions 10.0 and later.", ios(8.0, 10.0));
 
 @end
 
@@ -61,16 +54,25 @@
 
 // Widgets can change the largest display mode they make available from the default 'NCWidgetDisplayModeCompact' by messaging the extension context.
 // Modifying this property more than once during the lifetime of the widget (perhaps due to changes in the amount of available content) is supported.
-@property (nonatomic, assign) NCWidgetDisplayMode widgetLargestAvailableDisplayMode NS_AVAILABLE_IOS(10_0);
-@property (nonatomic, assign, readonly) NCWidgetDisplayMode widgetActiveDisplayMode NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, assign) NCWidgetDisplayMode widgetLargestAvailableDisplayMode __API_AVAILABLE(ios(10.0));
+@property (nonatomic, assign, readonly) NCWidgetDisplayMode widgetActiveDisplayMode __API_AVAILABLE(ios(10.0));
 
-- (CGSize)widgetMaximumSizeForDisplayMode:(NCWidgetDisplayMode)displayMode NS_AVAILABLE_IOS(10_0);
+- (CGSize)widgetMaximumSizeForDisplayMode:(NCWidgetDisplayMode)displayMode __API_AVAILABLE(ios(10.0));
+
+@end
+
+@interface UIVibrancyEffect (NCWidgetAdditions)
+
++ (UIVibrancyEffect *)widgetEffectForVibrancyStyle:(UIVibrancyEffectStyle)vibrancyStyle __API_AVAILABLE(ios(13.0));
 
 @end
 
 @interface UIVibrancyEffect (NCWidgetDeprecated)
 
-+ (UIVibrancyEffect *)notificationCenterVibrancyEffect NS_DEPRECATED_IOS(8_0, 10_0, "Please use '-[UIVibrancyEffect widgetPrimaryVibrancyEffect]' instead.");
++ (UIVibrancyEffect *)widgetPrimaryVibrancyEffect __API_DEPRECATED_WITH_REPLACEMENT("widgetEffectForVibrancyStyle:", ios(10.0, 13.0)); // For use with select supporting text and glyphs.
++ (UIVibrancyEffect *)widgetSecondaryVibrancyEffect __API_DEPRECATED_WITH_REPLACEMENT("widgetEffectForVibrancyStyle:", ios(10.0, 13.0)); // For use with select supporting text and glyphs where further diminution is required.
+
++ (UIVibrancyEffect *)notificationCenterVibrancyEffect __API_DEPRECATED_WITH_REPLACEMENT("widgetEffectForVibrancyStyle:", ios(8.0, 10.0));
 
 @end
 

```