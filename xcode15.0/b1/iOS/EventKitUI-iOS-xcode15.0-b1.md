#EventKitUI.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h	2023-03-04 21:30:13
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKCalendarChooser.h	2023-05-19 23:21:52
@@ -22,7 +22,6 @@
 };
 
 @protocol EKCalendarChooserDelegate;
-@class EKGroupInfo;
 
 EVENTKITUI_EXTERN @interface EKCalendarChooser : UIViewController
 
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h	2023-03-09 19:10:22
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventEditViewController.h	2023-05-19 23:09:32
@@ -41,7 +41,9 @@
 */
 @protocol EKEventEditViewDelegate;
 
+#ifdef __APPLE_BLEACH_SDK__
 NS_EXTENSION_UNAVAILABLE_IOS("EventKitUI is not supported in extensions")
+#endif
 EVENTKITUI_CLASS_AVAILABLE(4_0)
 @interface EKEventEditViewController : UINavigationController
 
@@ -80,7 +82,9 @@
     @abstract   Delegate protocol for event edit view controller.
 */
 
+#ifdef __APPLE_BLEACH_SDK__
 NS_EXTENSION_UNAVAILABLE_IOS("EventKitUI is not supported in extensions")
+#endif
 @protocol EKEventEditViewDelegate <NSObject>
 @required
 
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h	2023-03-09 23:51:58
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EKEventViewController.h	2023-05-19 23:21:52
@@ -32,7 +32,9 @@
 */
 @protocol EKEventViewDelegate;
 
+#ifdef __APPLE_BLEACH_SDK__
 NS_EXTENSION_UNAVAILABLE_IOS("EventKitUI is not supported in extensions")
+#endif
 EVENTKITUI_CLASS_AVAILABLE(4_0)
 @interface EKEventViewController : UIViewController
 
@@ -67,7 +69,9 @@
 
 @end
 
+#ifdef __APPLE_BLEACH_SDK__
 NS_EXTENSION_UNAVAILABLE_IOS("EventKitUI is not supported in extensions")
+#endif
 @protocol EKEventViewDelegate <NSObject>
 @required
 
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h	2023-03-09 23:51:58
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/EventKitUIDefines.h	2023-05-19 23:21:52
@@ -6,6 +6,8 @@
  *
  */
 
+#include <Availability.h>
+
 #ifdef __cplusplus
 #define EVENTKITUI_EXTERN               extern "C" __attribute__((visibility ("default")))
 #else
@@ -37,3 +39,18 @@
 #define EKUI_IS_SIMULATOR (0)
 #endif
 #endif
+
+
+// Macro to enable extensions to use classes / protocols starting on a certain iOS version.
+
+#if defined(__has_feature)
+  #if __has_feature(attribute_availability_app_extension)
+    #define __EKUI_IOS_EXTENSION_AVAILABLE(_vers,_msg)  __OS_AVAILABILITY_MSG(ios_app_extension,introduced=_vers,_msg)
+  #else
+    #define __EKUI_IOS_EXTENSION_AVAILABLE(_vers,_msg)
+  #endif
+#else
+    #define __EKUI_IOS_EXTENSION_AVAILABLE(_vers,_msg)
+#endif
+
+#define EKUI_EXTENSION_AVAILABLE_IOS(_vers, _msg)  __EKUI_IOS_EXTENSION_AVAILABLE(_vers, _msg)
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h	2023-03-09 23:51:58
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/EventKitUI.framework/Headers/UIFont+EKDayOccurrenceView.h	1969-12-31 19:00:00
@@ -1,28 +0,0 @@
-//
-//  UIFont+EKDayOccurrenceView.h
-//  EventKit
-//
-//  Copyright 2019 Apple Inc. All rights reserved.
-//
-
-#import <UIKit/UIKit.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@interface UIFont (EKDayOccurrenceView)
-
-@property (nullable, nonatomic, readonly, class) UIFont *ek_defaultOccurrenceSecondaryTextFont
-API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
-API_UNAVAILABLE(macos, macCatalyst, watchos);
-
-+ (nullable UIFont *)ek_defaultOccurrencePrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
-API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
-API_UNAVAILABLE(macos, macCatalyst, watchos);
-
-+ (nullable UIFont *)ek_defaultOccurrenceSmallPrimaryTextFontForSizeClass:(UIUserInterfaceSizeClass)sizeClass
-API_DEPRECATED("No replacement. This is not intended for third party use and will return nil.", ios(13.0, 13.4))
-API_UNAVAILABLE(macos, macCatalyst, watchos);
-
-@end
-
-NS_ASSUME_NONNULL_END

```