#EventKitUI.framework
##issoto

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h	2022-02-10 04:36:31.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h	2022-05-21 09:14:33.000000000 -0400
@@ -22,6 +22,7 @@
 };
 
 @protocol EKCalendarChooserDelegate;
+@class EKGroupInfo;
 
 EVENTKITUI_EXTERN @interface EKCalendarChooser : UIViewController
 
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h	2022-02-23 07:58:01.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h	2022-05-31 14:51:02.000000000 -0400
@@ -11,15 +11,15 @@
 
 @interface UIFont (EKDayOccurrenceView)
 
-@property (nonatomic, readonly, class) UIFont *ek_defaultOccurrenceSecondaryTextFont
+@property (nullable, nonatomic, readonly, class) UIFont *ek_defaultOccurrenceSecondaryTextFont
 API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
 API_UNAVAILABLE(macos, macCatalyst, watchos);
 
-+ (UIFont *)ek_defaultOccurrencePrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
++ (nullable UIFont *)ek_defaultOccurrencePrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
 API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
 API_UNAVAILABLE(macos, macCatalyst, watchos);
 
-+ (UIFont *)ek_defaultOccurrenceSmallPrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
++ (nullable UIFont *)ek_defaultOccurrenceSmallPrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
 API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
 API_UNAVAILABLE(macos, macCatalyst, watchos);
 

```