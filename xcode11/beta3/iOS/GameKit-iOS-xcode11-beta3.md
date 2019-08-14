# GameKit.framework
https://github.com/xamarin/xamarin-macios/pull/6773

``` diff
diff -ruN /tmp/92554-22398/GameKit.framework/Headers/GKAchievementViewController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementViewController.h
--- /tmp/92554-22398/GameKit.framework/Headers/GKAchievementViewController.h	2019-07-02 15:14:58.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKAchievementViewController.h	2019-06-28 09:41:48.000000000 -0400
@@ -17,15 +17,7 @@
 // View controller that provides the standard user interface for achievements. Present modally from the top view controller.
 NS_CLASS_DEPRECATED(10_8, 10_10, 4_1, 7_0, "Use GKGameCenterViewController instead") 
 @interface GKAchievementViewController : GKGameCenterViewController
-#if !TARGET_OS_IPHONE
-{
-    id<GKAchievementViewControllerDelegate> _achievementDelegate;
-}
-#endif
-@end
-
-@interface GKAchievementViewController ()
-@property (assign, NS_NONATOMIC_IOSONLY) id<GKAchievementViewControllerDelegate> achievementDelegate;
+@property (weak, NS_NONATOMIC_IOSONLY) id<GKAchievementViewControllerDelegate> achievementDelegate;
 @end
 
 // Optional delegate
diff -ruN /tmp/92554-22398/GameKit.framework/Headers/GKLeaderboardViewController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardViewController.h
--- /tmp/92554-22398/GameKit.framework/Headers/GKLeaderboardViewController.h	2019-07-02 15:14:59.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKLeaderboardViewController.h	2019-06-28 09:41:47.000000000 -0400
@@ -25,7 +24,7 @@
 @interface GKLeaderboardViewController ()
 @property (assign, NS_NONATOMIC_IOSONLY) GKLeaderboardTimeScope timeScope;
 @property (copy, NS_NONATOMIC_IOSONLY)   NSString *category;
-@property (assign, NS_NONATOMIC_IOSONLY) id <GKLeaderboardViewControllerDelegate> leaderboardDelegate;
+@property (weak, NS_NONATOMIC_IOSONLY) id <GKLeaderboardViewControllerDelegate> leaderboardDelegate;
 
 @end
 
diff -ruN /tmp/92554-22398/GameKit.framework/Headers/GKRemoteUIController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKRemoteUIController.h
--- /tmp/92554-22398/GameKit.framework/Headers/GKRemoteUIController.h	2019-07-02 15:14:59.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKRemoteUIController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,57 +0,0 @@
-//
-//  GKViewController.h
-//  GameCenterSettings
-//
-//  Created by Jeff Watkins on 2/6/13.
-//  Copyright (c) 2013 Apple. All rights reserved.
-//
-
-#import <UIKit/UIKit.h>
-
-@class GKRemoteUIController;
-
-typedef void (^GKRemoteUIControllerCompletionHandler)(GKRemoteUIController *controller, NSError *error);
-
-extern NSString * const GKRemoteUIApplyThemeKey;
-extern NSString * const GKRemoteUILayoutStyleKey;
-extern NSString * const GKRemoteUIErrorDomain;
-
-extern NSString * const GKRemoteUIAuthTitle;
-extern NSString * const GKRemoteUIAuthOKURL;
-extern NSString * const GKRemoteUIAuthCancelURL;
-extern NSString * const GKRemoteUIAuthUserName;
-extern NSString * const GKRemoteUIAuthPassword;
-extern NSString * const GKRemoteUIAuthErrorMessage;
-
-typedef enum {
-    GKRemoteUILayoutStylePhone,
-    GKRemoteUILayoutStyleModalPad,
-    GKRemoteUILayoutStyleFullscreenPad
-} GKRemoteUILayoutStyle;
-
-typedef enum {
-    GKRemoteUIErrorTypeCancelledByServer = 0,
-    GKRemoteUIErrorTypeNoServerImplementation = 1,
-    GKRemoteUIErrorTypeNoData = 2,
-    GKRemoteUIErrorTypeNeedsAuth = 3,
-    GKRemoteUIErrorTypeCanceledByUser = 4
-} GKRemoteUIErrorType;
-
-@protocol GKRemoteUIAuxiliaryViewDelegate <NSObject>
-@optional
-- (void)auxiliaryView:(UIView *)auxiliaryView pressedButton:(NSString *)buttonName attributes:(NSDictionary *)attributes;
-- (void)auxiliaryView:(UIView *)auxiliaryView pressedLink:(NSString *)linkURLString attributes:(NSDictionary *)attributes;
-@end
-
-@interface GKRemoteUIController : NSObject <GKRemoteUIAuxiliaryViewDelegate>
-
-@property (nonatomic, copy) GKRemoteUIControllerCompletionHandler completionHandler;
-@property (nonatomic, readonly, strong) NSError *error;
-@property (nonatomic, readonly) BOOL loading;
-@property (nonatomic, assign) BOOL shouldApplyGameCenterTheme; /// Default is YES
-
-+ (instancetype)remoteUIController;
-
-- (void)presentInParentNavigationController:(UINavigationController *)navigationController animated:(BOOL)animated;
-
-@end

```