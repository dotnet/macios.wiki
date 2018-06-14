#IntentsUI.framework
https://github.com/xamarin/xamarin-macios/pull/4262

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2018-04-27 19:52:19.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2018-05-31 01:40:34.000000000 -0700
@@ -16,15 +16,15 @@
 
 @interface INImage (IntentsUI)
 
-+ (instancetype)imageWithCGImage:(CGImageRef)imageRef API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
-+ (instancetype)imageWithUIImage:(UIImage *)image API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
++ (instancetype)imageWithCGImage:(CGImageRef)imageRef API_AVAILABLE(ios(10.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
++ (instancetype)imageWithUIImage:(UIImage *)image API_AVAILABLE(ios(10.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
 
 /*!
  @abstract Returns the image size at which the image for an INIntentResponse will be displayed
  */
-+ (CGSize)imageSizeForIntentResponse:(INIntentResponse *)response API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
++ (CGSize)imageSizeForIntentResponse:(INIntentResponse *)response API_AVAILABLE(ios(10.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
 
-- (void)fetchUIImageWithCompletion:(void (^)(UIImage * _Nullable image))completion;
+- (void)fetchUIImageWithCompletion:(void (^)(UIImage * _Nullable image))completion API_AVAILABLE(ios(11.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h	2018-05-31 01:40:34.000000000 -0700
@@ -0,0 +1,51 @@
+//
+//  INUIAddVoiceShortcutViewController.h
+//  IntentsUI
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+@class INShortcut;
+@class INVoiceShortcut;
+@protocol INUIAddVoiceShortcutViewControllerDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract A view controller that will take the user through the setup flow to add a shortcut to Siri.
+ @discussion First create the @c INShortcut object that represents the shortcut the user wants to perform. Then create an @c INUIAddVoiceShortcutViewController object and set its delegate. Then, present the view controller modally from another view controller in your app. The delegate must dismiss the view controller when the user completes the set up.
+ */
+API_AVAILABLE(ios(12.0))
+API_UNAVAILABLE(watchos, tvos)
+@interface INUIAddVoiceShortcutViewController : UIViewController
+
+@property (nonatomic, nullable, weak) id<INUIAddVoiceShortcutViewControllerDelegate> delegate;
+
+/*!
+ @param shortcut The shortcut is what will be run when the resulting voice shortcut is invoked. It also provides the suggested invocation phrase, via the @c suggestedInvocationPhrase property on the intent or user activity.
+ */
+- (instancetype)initWithShortcut:(INShortcut *)shortcut;
+
+@end
+
+API_AVAILABLE(ios(12.0))
+API_UNAVAILABLE(watchos, tvos)
+@protocol INUIAddVoiceShortcutViewControllerDelegate <NSObject>
+
+/*!
+ @abstract Called after the user finishes the setup flow for the voice shortcut, with either the successfully-added voice shortcut, or an error.
+ @discussion Your implementation of this method should dismiss the view controller.
+ */
+- (void)addVoiceShortcutViewController:(INUIAddVoiceShortcutViewController *)controller didFinishWithVoiceShortcut:(nullable INVoiceShortcut *)voiceShortcut error:(nullable NSError *)error;
+
+/*!
+ @abstract Called if the user cancels the setup flow; the voice shortcut was not added.
+ @discussion Your implementation of this method should dismiss the view controller.
+ */
+- (void)addVoiceShortcutViewControllerDidCancel:(INUIAddVoiceShortcutViewController *)controller;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h	2018-05-31 01:40:34.000000000 -0700
@@ -0,0 +1,56 @@
+//
+//  INUIEditVoiceShortcutViewController.h
+//  IntentsUI
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+@class INVoiceShortcut;
+@protocol INUIEditVoiceShortcutViewControllerDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract A view controller that shows the details of a voice shortcut, and lets the user edit the phrase.
+ @discussion To have the user edit a voice shortcut, create an @c INUIEditVoiceShortcutViewController object with the @c INVoiceShortcut that they wish to edit, and set its delegate. Then, present the view controller modally from another view controller in your app. Your delegate must dismiss the view controller when the user finishes editing.
+ */
+API_AVAILABLE(ios(12.0))
+API_UNAVAILABLE(watchos, tvos)
+@interface INUIEditVoiceShortcutViewController : UIViewController
+
+@property (nonatomic, nullable, weak) id<INUIEditVoiceShortcutViewControllerDelegate> delegate;
+
+/*!
+ @param voiceShortcut The voice shortcut to be edited.
+ */
+- (instancetype)initWithVoiceShortcut:(INVoiceShortcut *)voiceShortcut;
+
+@end
+
+API_AVAILABLE(ios(12.0))
+API_UNAVAILABLE(watchos, tvos)
+@protocol INUIEditVoiceShortcutViewControllerDelegate <NSObject>
+
+/*!
+ @abstract Called if the user updates the voice shortcut, with either the successfully-updated voice shortcut, or an error.
+ @discussion Your implementation of this method should dismiss the view controller.
+ */
+- (void)editVoiceShortcutViewController:(INUIEditVoiceShortcutViewController *)controller didUpdateVoiceShortcut:(nullable INVoiceShortcut *)voiceShortcut error:(nullable NSError *)error;
+
+/*!
+ @abstract Called if the user deletes the voice shortcut.
+ @discussion Your implementation of this method should dismiss the view controller.
+ */
+- (void)editVoiceShortcutViewController:(INUIEditVoiceShortcutViewController *)controller didDeleteVoiceShortcutWithIdentifier:(NSUUID *)deletedVoiceShortcutIdentifier;
+
+/*!
+ @abstract Called if the user cancelled; no changes were made to the voice shortcut.
+ @discussion Your implementation of this method should dismiss the view controller.
+ */
+- (void)editVoiceShortcutViewControllerDidCancel:(INUIEditVoiceShortcutViewController *)controller;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h	2018-04-27 19:52:19.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h	2018-05-31 01:41:11.000000000 -0700
@@ -16,17 +16,19 @@
 typedef NS_ENUM(NSUInteger, INUIHostedViewContext) {
     INUIHostedViewContextSiriSnippet,
     INUIHostedViewContextMapsCard,
-} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+} API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos, tvos);
 
 typedef NS_ENUM(NSUInteger, INUIInteractiveBehavior) {
     INUIInteractiveBehaviorNone,
     INUIInteractiveBehaviorNextView, // Show UI representing navigation to a new view, such as a navigation chevron
     INUIInteractiveBehaviorLaunch, // Show UI representing a launch to leave the context, such as a button
     INUIInteractiveBehaviorGenericAction, // Show UI representing a generic follow-on action within the context, such as a large tap target
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx, watchos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx, watchos, tvos)
 @protocol INUIHostedViewControlling <NSObject>
 
 @optional
@@ -41,7 +43,7 @@
  
  @see  INInteraction
  */
-- (void)configureWithInteraction:(INInteraction *)interaction context:(INUIHostedViewContext)context completion:(void (^)(CGSize desiredSize))completion API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+- (void)configureWithInteraction:(INInteraction *)interaction context:(INUIHostedViewContext)context completion:(void (^)(CGSize desiredSize))completion;
 
 /*!
  @abstract Perform configuration of UI based on the provided INInteraction and INParameter objects.
@@ -56,16 +58,16 @@
  @see  INParameter
  @see  INInteraction
  */
-- (void)configureViewForParameters:(NSSet <INParameter *> *)parameters ofInteraction:(INInteraction *)interaction interactiveBehavior:(INUIInteractiveBehavior)interactiveBehavior context:(INUIHostedViewContext)context completion:(void (^)(BOOL success, NSSet <INParameter *> *configuredParameters, CGSize desiredSize))completion API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx);
+- (void)configureViewForParameters:(NSSet <INParameter *> *)parameters ofInteraction:(INInteraction *)interaction interactiveBehavior:(INUIInteractiveBehavior)interactiveBehavior context:(INUIHostedViewContext)context completion:(void (^)(BOOL success, NSSet <INParameter *> *configuredParameters, CGSize desiredSize))completion API_AVAILABLE(ios(11.0));
 
 @end
 
 @interface NSExtensionContext (INUIHostedViewControlling)
 
-@property (nonatomic, assign, readonly) CGSize hostedViewMinimumAllowedSize API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
-@property (nonatomic, assign, readonly) CGSize hostedViewMaximumAllowedSize API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+@property (nonatomic, assign, readonly) CGSize hostedViewMinimumAllowedSize API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos, tvos);
+@property (nonatomic, assign, readonly) CGSize hostedViewMaximumAllowedSize API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx, watchos, tvos);
 
-- (NSString *)interfaceParametersDescription API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx);
+- (NSString *)interfaceParametersDescription API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h	2018-04-27 19:52:19.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h	2018-05-31 01:40:35.000000000 -0700
@@ -5,8 +5,12 @@
 //  Copyright (c) 2016 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
+API_AVAILABLE(ios(10.0))
+API_UNAVAILABLE(macosx, watchos, tvos)
 @protocol INUIHostedViewSiriProviding <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h	2018-04-27 19:52:19.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h	2018-05-31 01:40:35.000000000 -0700
@@ -14,5 +14,7 @@
 FOUNDATION_EXPORT const unsigned char IntentsUIVersionString[];
 
 #import <IntentsUI/INImage+IntentsUI.h>
+#import <IntentsUI/INUIAddVoiceShortcutViewController.h>
+#import <IntentsUI/INUIEditVoiceShortcutViewController.h>
 #import <IntentsUI/INUIHostedViewControlling.h>
 #import <IntentsUI/INUIHostedViewSiriProviding.h>

```