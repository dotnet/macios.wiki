#EventKitUI.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h	2019-11-04 22:25:03.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h	2020-02-03 05:17:27.000000000 -0500
@@ -1,9 +1,8 @@
 //
 //  UIFont+EKDayOccurrenceView.h
-//  EventKitUI
+//  EventKit
 //
-//  Created by harry-dev on 4/18/19.
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright 2019 Apple Inc. All rights reserved.
 //
 
 #import <UIKit/UIKit.h>
@@ -12,10 +11,17 @@
 
 @interface UIFont (EKDayOccurrenceView)
 
-@property (nonatomic, readonly, class) UIFont *ek_defaultOccurrenceSecondaryTextFont;
-
-+ (UIFont *)ek_defaultOccurrencePrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass;
-+ (UIFont *)ek_defaultOccurrenceSmallPrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass;
+@property (nonatomic, readonly, class) UIFont *ek_defaultOccurrenceSecondaryTextFont
+API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
+API_UNAVAILABLE(macos, macCatalyst, watchos);
+
++ (UIFont *)ek_defaultOccurrencePrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
+API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
+API_UNAVAILABLE(macos, macCatalyst, watchos);
+
++ (UIFont *)ek_defaultOccurrenceSmallPrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
+API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
+API_UNAVAILABLE(macos, macCatalyst, watchos);
 
 @end
 

```