#UIKit.framework

``` diff
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2020-02-28 10:41:11.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2020-03-06 13:49:55.000000000 -0500
@@ -33,6 +33,8 @@
     UIButtonTypeRoundedRect = UIButtonTypeSystem   // Deprecated, use UIButtonTypeSystem instead
 };
 
+@class UIButton, UIPointerStyle, UIPointerEffect, UIPointerShape;
+typedef UIPointerStyle *_Nullable(^UIButtonPointerStyleProvider)(UIButton *button, UIPointerEffect *proposedEffect, UIPointerShape *proposedShape) API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIButton : UIControl <NSCoding>
 
@@ -50,6 +52,16 @@
 @property(nonatomic,readonly) UIButtonType buttonType;
 
 
+/// Enables this button's built-in pointer interaction.
+@property (nonatomic, readwrite, assign, getter = isPointerInteractionEnabled) BOOL pointerInteractionEnabled API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos);
+
+/*!
+ * @abstract Called when the system pointer hovers over this button if its pointer interaction is enabled. The
+ *           system calls this block with a proposed UIPointerEffect and UIPointerShape. You may use them to construct
+ *           a customized version of the system provided style or return an entirely custom one.
+ */
+@property (nonatomic, readwrite, copy, nullable) UIButtonPointerStyleProvider pointerStyleProvider API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT;
+
 
 // you can set the image, title color, title shadow color, and background image to use for each state. you can specify data
 // for a combined state by using the flags added together. in general, you should specify a value for the normal state to be used
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h	2020-02-28 05:32:17.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h	2020-03-06 13:48:29.000000000 -0500
@@ -9,6 +9,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UICommand.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -19,6 +20,9 @@
     UIEventTypeMotion,
     UIEventTypeRemoteControl,
     UIEventTypePresses API_AVAILABLE(ios(9.0)),
+    UIEventTypeScroll      API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos) = 10,
+    UIEventTypeHover       API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos) = 11,
+    UIEventTypeTransform   API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos) = 14,
 };
 
 typedef NS_ENUM(NSInteger, UIEventSubtype) {
@@ -41,6 +45,18 @@
     UIEventSubtypeRemoteControlEndSeekingForward    = 109,
 };
 
+/// Set of buttons pressed for the current event
+/// Raw format of: 1 << (buttonNumber - 1)
+/// UIEventButtonMaskPrimary = 1 << 0
+typedef NS_OPTIONS(NSInteger, UIEventButtonMask) {
+    UIEventButtonMaskPrimary    = 1 << 0,
+    UIEventButtonMaskSecondary  = 1 << 1
+} NS_SWIFT_NAME(UIEvent.ButtonMask) API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
+
+/// Convenience initializer for a button mask where `buttonNumber` is a one-based index of the button on the input device
+/// .button(1) == .primary
+/// .button(2) == .secondary
+UIKIT_EXTERN UIEventButtonMask UIEventButtonMaskForButtonNumber(NSInteger buttonNumber) NS_SWIFT_NAME(UIEventButtonMask.button(_:)) API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIEvent : NSObject
 
@@ -49,6 +65,8 @@
 
 @property(nonatomic,readonly) NSTimeInterval  timestamp;
 
+@property (nonatomic, readonly) UIKeyModifierFlags modifierFlags API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos);
+@property (nonatomic, readonly) UIEventButtonMask buttonMask API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
 
 @property(nonatomic, readonly, nullable) NSSet <UITouch *> *allTouches;
 - (nullable NSSet <UITouch *> *)touchesForWindow:(UIWindow *)window;
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2020-02-26 04:24:46.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2020-03-09 19:11:18.000000000 -0400
@@ -57,6 +57,12 @@
     UIRectCornerAllCorners  = ~0UL
 };
 
+typedef NS_OPTIONS(NSUInteger, UIAxis) {
+    UIAxisNeither    = 0,
+    UIAxisHorizontal = 1 << 0,
+    UIAxisVertical   = 1 << 1,
+    UIAxisBoth       = (UIAxisHorizontal | UIAxisVertical),
+} API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos);
 
 #ifdef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2020-02-28 10:44:11.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2020-03-06 13:49:58.000000000 -0500
@@ -9,6 +9,8 @@
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UICommand.h>
+#import <UIKit/UIEvent.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -76,6 +78,10 @@
 
 @property (nullable, nonatomic, copy) NSString *name API_AVAILABLE(ios(11.0), tvos(11.0)); // name for debugging to appear in logging
 
+// Values from the last event processed.
+// These values are not considered as requirements for the gesture.
+@property (nonatomic, readonly) UIKeyModifierFlags modifierFlags API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, readonly) UIEventButtonMask buttonMask API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
 
 @end
 
@@ -104,6 +110,9 @@
 // called before pressesBegan:withEvent: is called on the gesture recognizer for a new press. return NO to prevent the gesture recognizer from seeing this press
 - (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceivePress:(UIPress *)press;
 
+// called once before either -gestureRecognizer:shouldReceiveTouch: or -gestureRecognizer:shouldReceivePress:
+// return NO to prevent the gesture recognizer from seeing this event
+- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveEvent:(UIEvent *)event API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos);
 
 @end
 
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h	2020-02-28 05:32:16.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h	2020-03-06 13:48:28.000000000 -0500
@@ -42,6 +42,8 @@
 - (BOOL)shouldRequireFailureOfGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer API_AVAILABLE(ios(7.0));
 - (BOOL)shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer API_AVAILABLE(ios(7.0));
 
+// same behavior as the equivalent delegate method
+- (BOOL)shouldReceiveEvent:(UIEvent *)event API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos);
 
 // mirror of the touch-delivery methods on UIResponder
 // UIGestureRecognizers aren't in the responder chain, but observe touches hit-tested to their view and their view's subviews
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIHoverGestureRecognizer.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIHoverGestureRecognizer.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIHoverGestureRecognizer.h	2020-02-28 05:34:46.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIHoverGestureRecognizer.h	2020-03-06 13:48:25.000000000 -0500
@@ -10,7 +10,7 @@
 #import <UIKit/UIKitDefines.h>
 
 // UIHoverGestureRecognizer
-// On iOSMac, this gesture recognizer will begin recognition when the cursor
+// On macOS or iPadOS, this gesture recognizer will begin recognition when the cursor
 // (while no mouse buttons are pressed) enters its view, changes during movement
 // within the view and ends when the cursor leaves said view.
 // Note: While buttons are pressed any currently active hover gesture recognizers
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-02-28 05:32:14.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-03-06 13:50:00.000000000 -0500
@@ -458,3 +458,8 @@
 #import <UIKit/UITextFormattingCoordinator.h>
 #endif
 
+#if __has_include(<UIKit/UIPointerInteraction.h>)
+#import <UIKit/UIPointerInteraction.h>
+#import <UIKit/UIPointerStyle.h>
+#import <UIKit/UIPointerRegion.h>
+#endif
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h	2020-02-28 05:32:17.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h	2020-03-06 13:48:29.000000000 -0500
@@ -16,6 +16,16 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NS_ENUM(NSUInteger, UIScrollType) {
+    UIScrollTypeDiscrete,   // Discrete scrolls originate from devices like a scroll wheel mouse
+    UIScrollTypeContinuous, // Continuous scrolls originate from devices like trackpads
+} API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
+
+typedef NS_OPTIONS(NSInteger, UIScrollTypeMask) {
+    UIScrollTypeMaskDiscrete    = 1 << UIScrollTypeDiscrete,
+    UIScrollTypeMaskContinuous  = 1 << UIScrollTypeContinuous,
+    UIScrollTypeMaskAll         = UIScrollTypeMaskDiscrete | UIScrollTypeMaskContinuous,
+} API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(3.2)) @interface UIPanGestureRecognizer : UIGestureRecognizer 
 
@@ -27,6 +37,7 @@
 
 - (CGPoint)velocityInView:(nullable UIView *)view;                           // velocity of the pan in points/second in the coordinate system of the specified view
 
+@property(nonatomic)           UIScrollTypeMask allowedScrollTypesMask API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h	2020-03-06 13:48:29.000000000 -0500
@@ -0,0 +1,103 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIPointerInteraction.h>)
+//
+//  UIPointerInteraction.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIInteraction.h>
+#import <UIKit/UIPointerRegion.h>
+#import <UIKit/UIPointerStyle.h>
+
+@class UIPointerRegionRequest;
+@protocol UIPointerInteractionDelegate, UIPointerInteractionAnimating;
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) @interface UIPointerInteraction : NSObject <UIInteraction>
+
+@property (nonatomic, weak, readonly, nullable) id<UIPointerInteractionDelegate> delegate;
+@property (nonatomic, getter=isEnabled) BOOL enabled;
+
+- (instancetype)initWithDelegate:(nullable id<UIPointerInteractionDelegate>)delegate NS_DESIGNATED_INITIALIZER;
+
+/*!
+ * @abstract  Call this method to cause the interaction to update the pointer in response to some event.
+ */
+- (void)invalidate;
+
+@end
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) @protocol UIPointerInteractionDelegate <NSObject>
+
+@optional
+
+/*!
+ * @abstract Called as the pointer moves within the interaction's view.
+ *
+ * @param interaction    This UIPointerInteraction.
+ * @param request        Request object describing the pointer's location in the interaction's view.
+ * @param defaultRegion  Region representing the entire surface of the interaction's view.
+ *
+ * @return A UIPointerRegion in which to apply a pointer style. Return nil to indicate that this interaction should not customize the pointer for the current location.
+ */
+- (nullable UIPointerRegion *)pointerInteraction:(UIPointerInteraction *)interaction regionForRequest:(UIPointerRegionRequest *)request defaultRegion:(UIPointerRegion *)defaultRegion;
+
+/*!
+ * @abstract Called after the interaction receives a new UIPointerRegion from pointerInteraction:regionForRequest:defaultRegion:.
+ *
+ * @param interaction  This UIPointerInteraction.
+ * @param region       The UIPointerRegion for which a style is being requested.
+ *
+ * @return A UIPointerStyle describing the desired hover effect or pointer appearance for the given UIPointerRegion.
+ */
+- (nullable UIPointerStyle *)pointerInteraction:(UIPointerInteraction *)interaction styleForRegion:(UIPointerRegion *)region;
+
+/*!
+ * @abstract Called when the pointer enters a given region.
+ *
+ * @param interaction  This UIPointerInteraction.
+ * @param region       The UIPointerRegion the pointer is about to enter.
+ * @param animator     Region entrance animator. Add animations to run them alongside the pointer's entrance animation.
+ */
+- (void)pointerInteraction:(UIPointerInteraction *)interaction willEnterRegion:(UIPointerRegion *)region animator:(id<UIPointerInteractionAnimating>)animator;
+
+/*!
+ * @abstract Called when the pointer exists a given region.
+ *
+ * @param interaction  This UIPointerInteraction.
+ * @param region       The UIPointerRegion the pointer is about to exit.
+ * @param animator     Region exit animator. Add animations to run them alongside the pointer's exit animation.
+ */
+- (void)pointerInteraction:(UIPointerInteraction *)interaction willExitRegion:(UIPointerRegion *)region animator:(id<UIPointerInteractionAnimating>)animator NS_SWIFT_NAME(pointerInteraction(_:willExit:animator:));
+
+@end
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) @interface UIPointerRegionRequest : NSObject
+
+/// The location of the pointer in the interaction's view's coordinate space.
+@property (nonatomic, readonly) CGPoint location;
+
+/// Key modifier flags representing keyboard keys pressed by the user at the time of this request.
+@property (nonatomic, readonly) UIKeyModifierFlags modifiers;
+
+@end
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) @protocol UIPointerInteractionAnimating <NSObject>
+
+- (void)addAnimations:(void (^)(void))animations;
+- (void)addCompletion:(void (^)(BOOL finished))completion;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPointerInteraction.h>
+#endif
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h	2020-03-06 13:48:24.000000000 -0500
@@ -0,0 +1,38 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIPointerRegion.h>)
+//
+//  UIPointerRegion.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <CoreGraphics/CGGeometry.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) @interface UIPointerRegion : NSObject <NSCopying>
+
+@property (nonatomic, readonly) CGRect rect;
+@property (nonatomic, readonly, nullable) id<NSObject> identifier NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @abstract Creates a UIPointerRegion with the supplied rect and optional identifier.
+ *
+ * @param rect        This region's rect. Must be in the pointer interaction's view's coordinate space.
+ * @param identifier  Optional identifier that may be used to identify this region in subsequent pointer interaction delegate calls.
+*/
++ (instancetype)regionWithRect:(CGRect)rect identifier:(nullable id<NSObject>)identifier NS_REFINED_FOR_SWIFT;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#else
+#import <UIKitCore/UIPointerRegion.h>
+#endif
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h	2020-03-06 13:48:22.000000000 -0500
@@ -0,0 +1,136 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIPointerStyle.h>)
+//
+//  UIPointerStyle.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIGeometry.h>
+#import <CoreGraphics/CGGeometry.h>
+
+@class UITargetedPreview, UIBezierPath, UIPointerEffect, UIPointerShape;
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) @interface UIPointerStyle : NSObject <NSCopying>
+
+/*!
+ * @abstract Applies the provided content effect and pointer shape within the current region.
+ *
+ * @param effect  The desired pointer effect.
+ * @param shape   The desired pointer shape. If omitted, a pointer will be generated automatically from the effect's preview view.
+ */
++ (instancetype)styleWithEffect:(UIPointerEffect *)effect shape:(nullable UIPointerShape *)shape NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @abstract Morphs the pointer into the provided shape when hovering over the current region.
+ *
+ * @param shape  The desired pointer shape.
+ * @param axes   Axes along which to recenter the pointer on touch up.
+ */
++ (instancetype)styleWithShape:(UIPointerShape *)shape constrainedAxes:(UIAxis)axes NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @abstract Hides the pointer when hovering over the current region.
+ */
++ (instancetype)hiddenPointerStyle;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT @interface UIPointerEffect : NSObject <NSCopying>
+
+@property (nonatomic, copy, readonly) UITargetedPreview *preview;
+
+/*!
+ * @abstract Creates a pointer content effect with the given preview's view.
+ *
+ * @param preview  A UITargetedPreview object describing a view with which to construct the effect.
+ *
+ * @discussion UIPointerEffect attempts to determine the appropriate effect for the given preview automatically.
+ *             Use one of its subclasses to request a specific system-provided effect.
+ */
++ (instancetype)effectWithPreview:(UITargetedPreview *)preview;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/// Pointer slides under the given view and morphs into the view's shape
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT @interface UIPointerHighlightEffect : UIPointerEffect
+@end
+
+/// Pointer slides under the given view and disappears as the view scales up and gains a shadow.
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT @interface UIPointerLiftEffect : UIPointerEffect
+@end
+
+typedef NS_ENUM(NSInteger, UIPointerEffectTintMode) {
+    UIPointerEffectTintModeNone = 0,    // Indicates that no tint should be applied to the view.
+    UIPointerEffectTintModeOverlay,     // Indicates that a tint overlay should be placed above the view.
+    UIPointerEffectTintModeUnderlay,    // Indicates that a tint underlay should be placed below the view.
+} API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT;
+
+
+/// Pointer retains the system shape while over the given view. Visual changes applied to the view are dictated by the effect's properties.
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT @interface UIPointerHoverEffect : UIPointerEffect
+
+@property (nonatomic) UIPointerEffectTintMode preferredTintMode;        // Defaults to UIPointerEffectTintModeOverlay
+@property (nonatomic) BOOL prefersShadow;                               // Defaults to NO
+@property (nonatomic) BOOL prefersScaledContent;                        // Defaults to YES
+
+@end
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT @interface UIPointerShape : NSObject <NSCopying>
+
+/*!
+ * @abstract Morphs the pointer to the given path.
+ */
++ (instancetype)shapeWithPath:(UIBezierPath *)path;
+
+/*!
+ * @abstract Morphs the pointer to a rounded rectangle with the provided rect and the standard system corner radius.
+ *
+ * @param rect  CGRect describing the pointer's frame. If used alongside a content effect, this rect must be in the effect's
+ *              preview's container view's coordinate space. Otherwise, it is centered about the pointer's current location
+ *              and the rect's origin is interpreted as an offset.
+ */
++ (instancetype)shapeWithRoundedRect:(CGRect)rect;
+
+/*!
+ * @abstract Morphs the pointer to a rounded rectangle with the provided rect and cornerRadius.
+ *
+ * @param rect          CGRect describing the pointer's frame. If used alongside a content effect, this rect must be in
+ *                      the effect's preview's container view's coordinate space. Otherwise, it is centered about the
+ *                      pointer's current location and the rect's origin is interpreted as an offset.
+ * @param cornerRadius  Corner radius to apply to the pointer.
+ */
++ (instancetype)shapeWithRoundedRect:(CGRect)rect cornerRadius:(CGFloat)cornerRadius;
+
+/*!
+ * @abstract Morphs the pointer to a beam with the given length and axis.
+ *
+ * @param length  The beam's length. Limited to the region's width or height, depending on the beam's axis.
+ * @param axis    The axis along which to draw the beam. Axis must be either UIAxisVertical or UIAxisHorizontal.
+ */
++ (instancetype)beamWithPreferredLength:(CGFloat)length axis:(UIAxis)axis;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#else
+#import <UIKitCore/UIPointerStyle.h>
+#endif
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h	2020-02-28 05:32:12.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h	2020-03-06 13:48:22.000000000 -0500
@@ -24,6 +24,7 @@
 @property (nonatomic) NSUInteger  numberOfTapsRequired;       // Default is 1. The number of taps required to match
 @property (nonatomic) NSUInteger  numberOfTouchesRequired API_UNAVAILABLE(tvos);    // Default is 1. The number of fingers required to match
 
+@property (nonatomic) UIEventButtonMask buttonMaskRequired API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);  // Default is UIEventButtonMaskPrimary and cannot be 0. This property is only evaluated on indirect input devices and is the mask of pressed buttons to required to match.
 
 @end
 
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h	2020-02-28 10:41:19.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h	2020-03-06 08:28:54.000000000 -0500
@@ -20,6 +20,9 @@
     UITouchPhaseStationary,        // whenever a finger is touching the surface but hasn't moved since the previous event.
     UITouchPhaseEnded,             // whenever a finger leaves the surface.
     UITouchPhaseCancelled,         // whenever a touch doesn't end but we need to stop tracking (e.g. putting device to face)
+    UITouchPhaseRegionEntered   API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos),  // whenever a touch is entering the region of a user interface
+    UITouchPhaseRegionMoved     API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos),  // when a touch is inside the region of a user interface, but hasn’t yet made contact or left the region
+    UITouchPhaseRegionExited    API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos),  // when a touch is exiting the region of a user interface
 };
 
 typedef NS_ENUM(NSInteger, UIForceTouchCapability) {
@@ -33,6 +36,7 @@
     UITouchTypeIndirect,                     // An indirect touch (not a screen)
     UITouchTypePencil API_AVAILABLE(ios(9.1)), // Add pencil name variant
     UITouchTypeStylus API_AVAILABLE(ios(9.1)) = UITouchTypePencil, // A touch from a stylus (deprecated name, use pencil)
+    UITouchTypeIndirectPointer API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos), // A touch representing a button-based, indirect input device describing the input sequence from button press to button release
 } API_AVAILABLE(ios(9.0));
 
 typedef NS_OPTIONS(NSInteger, UITouchProperties) {

```