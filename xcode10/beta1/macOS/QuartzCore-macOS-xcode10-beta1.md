#QuartzCore.framework
https://github.com/xamarin/xamarin-macios/pull/4571

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAAnimation.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -11,9 +11,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * CAAnimationCalculationMode NS_STRING_ENUM;
+typedef NSString * CAAnimationRotationMode NS_STRING_ENUM;
+typedef NSString * CATransitionType NS_STRING_ENUM;
+typedef NSString * CATransitionSubtype NS_STRING_ENUM;
+
 /** The base animation class. **/
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CAAnimation : NSObject
     <NSSecureCoding, NSCopying, CAMediaTiming, CAAction>
 {
@@ -71,7 +76,7 @@
 
 /** Subclass for property-based animations. **/
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CAPropertyAnimation : CAAnimation
 
 /* Creates a new animation object with its `keyPath' property set to
@@ -110,7 +115,7 @@
 
 /** Subclass for basic (single-keyframe) animations. **/
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CABasicAnimation : CAPropertyAnimation
 
 /* The objects defining the property values being interpolated between.
@@ -146,7 +151,7 @@
 
 /** General keyframe animation class. **/
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CAKeyframeAnimation : CAPropertyAnimation
 
 /* An array of objects providing the value of the animation function for
@@ -183,7 +188,7 @@
  * `paced' or `cubicPaced' the `keyTimes' and `timingFunctions'
  * properties of the animation are ignored and calculated implicitly. */
 
-@property(copy) NSString *calculationMode;
+@property(copy) CAAnimationCalculationMode calculationMode;
 
 /* For animations with the cubic calculation modes, these properties
  * provide control over the interpolation scheme. Each keyframe may
@@ -213,33 +218,33 @@
  * no path object is supplied is undefined. `autoReverse' rotates to
  * match the tangent plus 180 degrees. */
 
-@property(nullable, copy) NSString *rotationMode;
+@property(nullable, copy) CAAnimationRotationMode rotationMode;
 
 @end
 
 /* `calculationMode' strings. */
 
-CA_EXTERN NSString * const kCAAnimationLinear
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAnimationDiscrete
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAnimationPaced
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAnimationCubic
-    CA_AVAILABLE_STARTING (10.7, 4.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAnimationCubicPaced
-    CA_AVAILABLE_STARTING (10.7, 4.0, 9.0, 2.0);
+CA_EXTERN CAAnimationCalculationMode const kCAAnimationLinear
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAAnimationCalculationMode const kCAAnimationDiscrete
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAAnimationCalculationMode const kCAAnimationPaced
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAAnimationCalculationMode const kCAAnimationCubic
+    API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAAnimationCalculationMode const kCAAnimationCubicPaced
+    API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
 /* `rotationMode' strings. */
 
-CA_EXTERN NSString * const kCAAnimationRotateAuto
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAnimationRotateAutoReverse
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+CA_EXTERN CAAnimationRotationMode const kCAAnimationRotateAuto
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAAnimationRotationMode const kCAAnimationRotateAutoReverse
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /** Subclass for mass-spring animations. */
 
-CA_CLASS_AVAILABLE (10.11, 9.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface CASpringAnimation : CABasicAnimation
 
 /* The mass of the object attached to the end of the spring. Must be greater
@@ -275,20 +280,20 @@
 
 /** Transition animation subclass. **/
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CATransition : CAAnimation
 
 /* The name of the transition. Current legal transition types include
  * `fade', `moveIn', `push' and `reveal'. Defaults to `fade'. */
 
-@property(copy) NSString *type;
+@property(copy) CATransitionType type;
 
 /* An optional subtype for the transition. E.g. used to specify the
  * transition direction for motion-based transitions, in which case
  * the legal values are `fromLeft', `fromRight', `fromTop' and
  * `fromBottom'. */
 
-@property(nullable, copy) NSString *subtype;
+@property(nullable, copy) CATransitionSubtype subtype;
 
 /* The amount of progress through to the transition at which to begin
  * and end execution. Legal values are numbers in the range [0,1].
@@ -311,30 +316,30 @@
 
 /* Common transition types. */
 
-CA_EXTERN NSString * const kCATransitionFade
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCATransitionMoveIn
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCATransitionPush
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCATransitionReveal
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+CA_EXTERN CATransitionType const kCATransitionFade
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CATransitionType const kCATransitionMoveIn
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CATransitionType const kCATransitionPush
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CATransitionType const kCATransitionReveal
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Common transition subtypes. */
 
-CA_EXTERN NSString * const kCATransitionFromRight
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCATransitionFromLeft
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCATransitionFromTop
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCATransitionFromBottom
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+CA_EXTERN CATransitionSubtype const kCATransitionFromRight
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CATransitionSubtype const kCATransitionFromLeft
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CATransitionSubtype const kCATransitionFromTop
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CATransitionSubtype const kCATransitionFromBottom
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /** Animation subclass for grouped animations. **/
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CAAnimationGroup : CAAnimation
 
 /* An array of CAAnimation objects. Each member of the array will run
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CABase.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #ifndef CABASE_H
@@ -14,65 +14,14 @@
 #include <float.h>
 
 #include <CoreFoundation/CoreFoundation.h>
-#include <ApplicationServices/ApplicationServices.h>
 
-#include <Availability.h>
-#include <TargetConditionals.h>
-
-#define GET_CA_AVAIL_MACRO(_1,_2,_3,_4,NAME,...) NAME
-#define GET_CA_AVAIL_IOS_MACRO(_1,_2,_3,NAME,...) NAME
-#define CA_CLASS_AVAILABLE(...) __attribute__((visibility("default"))) GET_CA_AVAIL_MACRO(__VA_ARGS__, CA_AVAILABLE_STARTING4, CA_AVAILABLE_STARTING3, CA_AVAILABLE_STARTING2, CA_AVAILABLE_STARTING1)(__VA_ARGS__)
-#define CA_AVAILABLE_STARTING(...) GET_CA_AVAIL_MACRO(__VA_ARGS__, CA_AVAILABLE_STARTING4, CA_AVAILABLE_STARTING3, CA_AVAILABLE_STARTING2, CA_AVAILABLE_STARTING1)(__VA_ARGS__)
-#define CA_AVAILABLE_STARTING1(m) __OSX_AVAILABLE(m)
-#define CA_AVAILABLE_STARTING2(m,i) __OSX_AVAILABLE(m) __IOS_AVAILABLE(i)
-#define CA_AVAILABLE_STARTING3(m,i,t) __OSX_AVAILABLE(m) __IOS_AVAILABLE(i) __TVOS_AVAILABLE(t)
-#define CA_AVAILABLE_STARTING4(m,i,t,w) __OSX_AVAILABLE(m) __IOS_AVAILABLE(i) __TVOS_AVAILABLE(t) __WATCHOS_AVAILABLE(w)
-
-#define CA_CLASS_AVAILABLE_IOS(...) __attribute__((visibility("default"))) GET_CA_AVAIL_IOS_MACRO(__VA_ARGS__, CA_AVAILABLE_IOS_STARTING3, CA_AVAILABLE_IOS_STARTING2, CA_AVAILABLE_IOS_STARTING1)(__VA_ARGS__)
-#define CA_AVAILABLE_IOS_STARTING(...) GET_CA_AVAIL_IOS_MACRO(__VA_ARGS__, CA_AVAILABLE_IOS_STARTING3, CA_AVAILABLE_IOS_STARTING2, CA_AVAILABLE_IOS_STARTING1)(__VA_ARGS__)
-#define CA_AVAILABLE_IOS_STARTING1(i) __IOS_AVAILABLE(i)
-#define CA_AVAILABLE_IOS_STARTING2(i,t) __IOS_AVAILABLE(i) __TVOS_AVAILABLE(t)
-#define CA_AVAILABLE_IOS_STARTING3(i,t,w) __IOS_AVAILABLE(i) __TVOS_AVAILABLE(t) __WATCHOS_AVAILABLE(w)
-
-#define GET_CA_AVAIL_BUT_DEPR_MACRO(_1,_2,_3,_4,_5,_6,_7,_8,_9,NAME,...) NAME
-#define GET_CA_AVAIL_BUT_DEPR_IOS_MACRO(_1,_2,_3,_4,_5,_6,_7,NAME,...) NAME
-#define CA_AVAILABLE_BUT_DEPRECATED(...) GET_CA_AVAIL_BUT_DEPR_MACRO(__VA_ARGS__, CA_AVAILABLE_BUT_DEPRECATED9, CA_AVAILABLE_BUT_DEPRECATED8, CA_AVAILABLE_BUT_DEPRECATED7, CA_AVAILABLE_BUT_DEPRECATED6, CA_AVAILABLE_BUT_DEPRECATED5, CA_AVAILABLE_BUT_DEPRECATED4, CA_AVAILABLE_BUT_DEPRECATED3, CA_AVAILABLE_BUT_DEPRECATED2, CA_AVAILABLE_BUT_DEPRECATED1)(__VA_ARGS__)
-#define CA_AVAILABLE_BUT_DEPRECATED1(m0)
-#define CA_AVAILABLE_BUT_DEPRECATED2(m0,m1)
-#define CA_AVAILABLE_BUT_DEPRECATED3(m0,m1,w) __OSX_DEPRECATED(m0,m1,w)
-#define CA_AVAILABLE_BUT_DEPRECATED4(m0,m1,i0,i1)
-#define CA_AVAILABLE_BUT_DEPRECATED5(m0,m1,i0,i1,w) __OSX_DEPRECATED(m0,m1,w) __IOS_DEPRECATED(i0,i1,w)
-#define CA_AVAILABLE_BUT_DEPRECATED6(m0,m1,i0,i1,t0,t1)
-#define CA_AVAILABLE_BUT_DEPRECATED7(m0,m1,i0,i1,t0,t1,w) __OSX_DEPRECATED(m0,m1,w) __IOS_DEPRECATED(i0,i1,w) __TVOS_DEPRECATED(t0,t1,w)
-#define CA_AVAILABLE_BUT_DEPRECATED8(m0,m1,i0,i1,t0,t1,w0,w1)
-#define CA_AVAILABLE_BUT_DEPRECATED9(m0,m1,i0,i1,t0,t1,w0,w1,w) __OSX_DEPRECATED(m0,m1,w) __IOS_DEPRECATED(i0,i1,w) __TVOS_DEPRECATED(t0,t1,w) __WATCHOS_DEPRECATED(w0,w1,w)
-
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS(...) GET_CA_AVAIL_BUT_DEPR_IOS_MACRO(__VA_ARGS__, CA_AVAILABLE_BUT_DEPRECATED_IOS7, CA_AVAILABLE_BUT_DEPRECATED_IOS6, CA_AVAILABLE_BUT_DEPRECATED_IOS5, CA_AVAILABLE_BUT_DEPRECATED_IOS4, CA_AVAILABLE_BUT_DEPRECATED_IOS3, CA_AVAILABLE_BUT_DEPRECATED_IOS2, CA_AVAILABLE_BUT_DEPRECATED_IOS1)(__VA_ARGS__)
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS1(i0)
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS2(i0,i1)
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS3(i0,i1,w) __IOS_DEPRECATED(i0,i1,w)
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS4(i0,i1,t0,t1)
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS5(i0,i1,t0,t1,w) __IOS_DEPRECATED(i0,i1,w) __TVOS_DEPRECATED(t0,t1,w)
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS6(i0,i1,t0,t1,w0,w1)
-#define CA_AVAILABLE_BUT_DEPRECATED_IOS7(i0,i1,t0,t1,w0,w1,w) __IOS_DEPRECATED(i0,i1,w) __TVOS_DEPRECATED(t0,t1,w) __WATCHOS_DEPRECATED(w0,w1,w)
-
-#ifdef CA_BUILDING_CA
-# undef __OSX_AVAILABLE_STARTING
-# undef __OSX_AVAILABLE_BUT_DEPRECATED
-# undef CA_AVAILABLE_STARTING
-# undef CA_AVAILABLE_IOS_STARTING
-# undef CA_AVAILABLE_BUT_DEPRECATED_STARTING
-# undef CA_AVAILABLE_BUT_DEPREDATED_IOS
-#endif
-#ifndef __OSX_AVAILABLE_STARTING
-# define __OSX_AVAILABLE_STARTING(m0,i)
-# define __OSX_AVAILABLE_BUT_DEPRECATED(m0,m1,i0,i1)
-# define CA_AVAILABLE_STARTING(...)
-# define CA_AVAILABLE_IOS_STARTING(...)
-# define CA_AVAILABLE_BUT_DEPRECATED_STARTING(...)
-# define CA_AVAILABLE_BUT_DEPREDATED_IOS(...)
+#if TARGET_OS_MAC
+#include <CoreGraphics/CoreGraphics.h>
 #endif
 
+#include <os/availability.h>
+#include <TargetConditionals.h>
+
 #if TARGET_OS_OSX
 # define CA_OSX_VERSION(v) ((v) > 0 && MAC_OS_X_VERSION_MIN_REQUIRED >= (v))
 #else
@@ -136,6 +85,14 @@
 # endif
 #endif
 
+#ifdef CA_BUILD_TESTABLE
+#  define CA_TESTABLE CA_EXTERN
+#  define CA_TESTABLE_CLASS __attribute__((visibility("default")))
+#else
+#  define CA_TESTABLE CA_HIDDEN
+#  define CA_TESTABLE_CLASS CA_HIDDEN
+#endif
+
 #ifndef CA_PURE
 # if CA_GNUC (3, 0)
 #  define CA_PURE __attribute__ ((pure))
@@ -188,13 +145,19 @@
 # endif
 #endif
 
+#if defined(__has_attribute) && __has_attribute(objc_boxable)
+# define CA_BOXABLE __attribute__((objc_boxable))
+#else
+# define CA_BOXABLE
+#endif
+
 CA_EXTERN_C_BEGIN
 
 /* Returns the current CoreAnimation absolute time. This is the result of
  * calling mach_absolute_time () and converting the units to seconds. */
 
 CA_EXTERN CFTimeInterval CACurrentMediaTime (void)
-    __OSX_AVAILABLE_STARTING (__MAC_10_5, __IPHONE_2_0);
+    API_AVAILABLE (macos(10.5), ios(2.0));
 
 CA_EXTERN_C_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAConstraintLayoutManager.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -56,7 +56,7 @@
 
 /** The constraint-based layout manager. **/
 
-CA_CLASS_AVAILABLE (10.5)
+API_AVAILABLE(macos(10.5))
 @interface CAConstraintLayoutManager : NSObject <CALayoutManager>
 
 /* Returns a new layout manager object. */
@@ -67,7 +67,7 @@
 
 /** The class representing a single layout constraint. **/
 
-CA_CLASS_AVAILABLE (10.5)
+API_AVAILABLE(macos(10.5))
 @interface CAConstraint : NSObject <NSSecureCoding>
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h	2018-04-25 16:44:59.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h	2018-05-30 21:11:04.000000000 -0700
@@ -1,13 +1,13 @@
 /* CoreAnimation - CAEmitterCell.h
 
-   Copyright (c) 2007-2017, Apple Inc.
+   Copyright (c) 2007-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.6, 5.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0))
 @interface CAEmitterCell : NSObject <NSSecureCoding, CAMediaTiming>
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAEmitterLayer.h
 
-   Copyright (c) 2007-2017, Apple Inc.
+   Copyright (c) 2007-2018, Apple Inc.
    All rights reserved. */
 
 /* Particle emitter layer.
@@ -16,11 +16,15 @@
 
 #import <QuartzCore/CALayer.h>
 
+typedef NSString * CAEmitterLayerEmitterShape NS_STRING_ENUM;
+typedef NSString * CAEmitterLayerEmitterMode NS_STRING_ENUM;
+typedef NSString * CAEmitterLayerRenderMode NS_STRING_ENUM;
+
 @class CAEmitterCell;
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.6, 5.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0))
 @interface CAEmitterLayer : CALayer
 
 /* The array of emitter cells attached to the layer. Each object must
@@ -55,13 +59,13 @@
  * `point' (the default), `line', `rectangle', `circle', `cuboid' and
  * `sphere'. */
 
-@property(copy) NSString *emitterShape;
+@property(copy) CAEmitterLayerEmitterShape emitterShape;
 
 /* A string defining how particles are created relative to the emission
  * shape. Current options are `points', `outline', `surface' and
  * `volume' (the default). */
 
-@property(copy) NSString *emitterMode;
+@property(copy) CAEmitterLayerEmitterMode emitterMode;
 
 /* A string defining how particles are composited into the layer's
  * image. Current options are `unordered' (the default), `oldestFirst',
@@ -69,7 +73,7 @@
  * `additive'. The first four use source-over compositing, the last
  * uses additive compositing. */
 
-@property(copy) NSString *renderMode;
+@property(copy) CAEmitterLayerRenderMode renderMode;
 
 /* When true the particles are rendered as if they directly inhabit the
  * three dimensional coordinate space of the layer's superlayer, rather
@@ -103,41 +107,41 @@
 
 /** `emitterShape' values. **/
 
-CA_EXTERN NSString * const kCAEmitterLayerPoint
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerLine
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerRectangle
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerCuboid
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerCircle
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerSphere
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
+CA_EXTERN CAEmitterLayerEmitterShape const kCAEmitterLayerPoint
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterShape const kCAEmitterLayerLine
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterShape const kCAEmitterLayerRectangle
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterShape const kCAEmitterLayerCuboid
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterShape const kCAEmitterLayerCircle
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterShape const kCAEmitterLayerSphere
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
 
 /** `emitterMode' values. **/
 
-CA_EXTERN NSString * const kCAEmitterLayerPoints
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerOutline
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerSurface
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerVolume
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
+CA_EXTERN CAEmitterLayerEmitterMode const kCAEmitterLayerPoints
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterMode const kCAEmitterLayerOutline
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterMode const kCAEmitterLayerSurface
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerEmitterMode const kCAEmitterLayerVolume
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
 
 /** `renderMode' values. **/
 
-CA_EXTERN NSString * const kCAEmitterLayerUnordered
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerOldestFirst
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerOldestLast
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerBackToFront
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAEmitterLayerAdditive
-    CA_AVAILABLE_STARTING (10.6, 5.0, 9.0, 2.0);
+CA_EXTERN CAEmitterLayerRenderMode const kCAEmitterLayerUnordered
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerRenderMode const kCAEmitterLayerOldestFirst
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerRenderMode const kCAEmitterLayerOldestLast
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerRenderMode const kCAEmitterLayerBackToFront
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAEmitterLayerRenderMode const kCAEmitterLayerAdditive
+    API_AVAILABLE(macos(10.6), ios(5.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,17 +1,20 @@
 /* CoreAnimation - CAGradientLayer.h
 
-   Copyright (c) 2008-2017, Apple Inc.
+   Copyright (c) 2008-2018, Apple Inc.
    All rights reserved. */
 
 /* The gradient layer draws a color gradient over its background color,
  * filling the shape of the layer (i.e. including rounded corners). */
 
 #import <QuartzCore/CALayer.h>
+#import <QuartzCore/CAMediaTimingFunction.h>
 #import <Foundation/NSArray.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.6, 3.0, 9.0, 2.0)
+typedef NSString * CAGradientLayerType NS_STRING_ENUM;
+
+API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0))
 @interface CAGradientLayer : CALayer
 
 /* The array of CGColorRef objects defining the color of each gradient
@@ -39,16 +42,33 @@
 @property CGPoint startPoint;
 @property CGPoint endPoint;
 
-/* The kind of gradient that will be drawn. Currently the only allowed
- * value is `axial' (the default value). */
+/* The kind of gradient that will be drawn. Currently, the only allowed
+ * values are `axial' (the default value), `radial', and `conic'. */
 
-@property(copy) NSString *type;
+@property(copy) CAGradientLayerType type;
 
 @end
 
 /** `type' values. **/
 
-CA_EXTERN NSString * const kCAGradientLayerAxial
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAGradientLayerType const kCAGradientLayerAxial
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+
+/* Radial gradient. The gradient is defined as an ellipse with its
+ * center at 'startPoint' and its width and height defined by
+ * '(endPoint.x - startPoint.x) * 2' and '(endPoint.y - startPoint.y) *
+ * 2' respectively. */
+
+CA_EXTERN CAGradientLayerType const kCAGradientLayerRadial
+    API_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
+
+/* Conic gradient. The gradient is centered at 'startPoint' and its 0-degrees
+ * direction is defined by a vector spanned between 'startPoint' and
+ * 'endPoint'. When 'startPoint' and 'endPoint' overlap the results are
+ * undefined. The gradient's angle increases in the direction of rotation of
+ * positive x-axis towards positive y-axis. */
+
+CA_EXTERN CAGradientLayerType const kCAGradientLayerConic
+    API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CALayer.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CAMediaTiming.h>
@@ -16,6 +16,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * CALayerContentsGravity NS_STRING_ENUM;
+typedef NSString * CALayerContentsFormat NS_STRING_ENUM;
+typedef NSString * CALayerContentsFilter NS_STRING_ENUM;
+
 /* Bit definitions for `autoresizingMask' property. */
 
 typedef NS_OPTIONS (unsigned int, CAAutoresizingMask)
@@ -51,7 +55,7 @@
 
 /** The base layer class. **/
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CALayer : NSObject <NSSecureCoding, CAMediaTiming>
 {
 @private
@@ -241,7 +245,7 @@
  * the behavior is undefined. Note that the returned array is not
  * guaranteed to retain its elements. */
 
-@property(nullable, copy) NSArray<CALayer *> *sublayers;
+@property(nullable, copy) NSArray<__kindof CALayer *> *sublayers;
 
 /* Add 'layer' to the end of the receiver's sublayers array. If 'layer'
  * already has a superlayer, it will be removed before being added. */
@@ -283,7 +287,7 @@
  * undefined. Nested masks (mask layers with their own masks) are
  * unsupported. */
 
-@property(nullable, strong) CALayer *mask;
+@property(nullable, strong) __kindof CALayer *mask;
 
 /* When true an implicit mask matching the layer bounds is applied to
  * the layer (including the effects of the `cornerRadius' property). If
@@ -311,7 +315,7 @@
  * isn't a CATransformLayer (transform layers don't have a 2D
  * coordinate space in which the point could be specified). */
 
-- (nullable CALayer *)hitTest:(CGPoint)p;
+- (nullable __kindof CALayer *)hitTest:(CGPoint)p;
 
 /* Returns true if the bounds of the layer contains point 'p'. */
 
@@ -342,7 +346,7 @@
  * `resize'. Note that "bottom" always means "Minimum Y" and "top"
  * always means "Maximum Y". */
 
-@property(copy) NSString *contentsGravity;
+@property(copy) CALayerContentsGravity contentsGravity;
 
 /* Defines the scale factor applied to the contents of the layer. If
  * the physical size of the contents is '(w, h)' then the logical size
@@ -353,7 +357,7 @@
  * as large as the layer bounds). Defaults to one. Animatable. */
 
 @property CGFloat contentsScale
-  CA_AVAILABLE_STARTING (10.7, 4.0, 9.0, 2.0);
+  API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
 /* A rectangle in normalized image coordinates defining the scaled
  * center part of the `contents' image.
@@ -380,8 +384,8 @@
  * -drawLayerInContext. Defaults to kCAContentsFormatRGBA8Uint. Note that this
  * does not affect the interpretation of the `contents' property directly. */
 
-@property(copy) NSString *contentsFormat
-  CA_AVAILABLE_STARTING (10.12, 10.0, 10.0, 3.0);
+@property(copy) CALayerContentsFormat contentsFormat
+  API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
 /* The filter types to use when rendering the `contents' property of
  * the layer. The minification filter is used when to reduce the size
@@ -389,8 +393,8 @@
  * image data. Currently the allowed values are `nearest' and `linear'.
  * Both properties default to `linear'. */
 
-@property(copy) NSString *minificationFilter;
-@property(copy) NSString *magnificationFilter;
+@property(copy) CALayerContentsFilter minificationFilter;
+@property(copy) CALayerContentsFilter magnificationFilter;
 
 /* The bias factor added when determining which levels of detail to use
  * when minifying using trilinear filtering. The default value is 0.
@@ -438,7 +442,7 @@
  * default value is NO. */
 
 @property BOOL drawsAsynchronously
-  CA_AVAILABLE_STARTING (10.8, 6.0, 9.0, 2.0);
+  API_AVAILABLE(macos(10.8), ios(6.0), watchos(2.0), tvos(9.0));
 
 /* Called via the -display method when the `contents' property is being
  * updated. Default implementation does nothing. The context may be
@@ -467,6 +471,18 @@
 
 @property CAEdgeAntialiasingMask edgeAntialiasingMask;
 
+/* When true this layer is allowed to antialias its edges, as requested
+ * by the edgeAntialiasingMask.
+ *
+ * The default value is read from the CALayerAllowsEdgeAntialiasing
+ * property in the main bundle's Info.plist. On iOS, if that property
+ * is not found, the UIViewEdgeAntialiasing property will be used
+ * instead. If no value is found in the Info.plist the default value is
+ * YES on macOS and NO on iOS. */
+
+@property BOOL allowsEdgeAntialiasing
+    API_AVAILABLE(macos(10.10), ios(2.0), watchos(2.0), tvos(9.0));
+
 /* The background color of the layer. Default value is nil. Colors
  * created from tiled patterns are supported. Animatable. */
 
@@ -482,7 +498,7 @@
  * `cornerRadius' property. Defaults to all four corners. */
 
 @property CACornerMask maskedCorners
-  CA_AVAILABLE_STARTING (10.13, 11.0, 11.0, 4.0);
+  API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /* The width of the layer's border, inset from the layer bounds. The
  * border is composited above the layer's content and sublayers and
@@ -502,6 +518,20 @@
 
 @property float opacity;
 
+/* When true, and the layer's opacity property is less than one, the
+ * layer is allowed to composite itself as a group separate from its
+ * parent. This gives the correct results when the layer contains
+ * multiple opaque components, but may reduce performance.
+ *
+ * The default value is read from the CALayerAllowsGroupOpacity
+ * property in the main bundle's Info.plist. On iOS, if that property
+ * is not found, the UIViewGroupOpacity property will be used instead.
+ * If no value is found in the Info.plist the default value is YES on
+ * macOS and NO on iOS. */
+
+@property BOOL allowsGroupOpacity
+    API_AVAILABLE(macos(10.10), ios(2.0), watchos(2.0), tvos(9.0));
+
 /* A filter object used to composite the layer with its (possibly
  * filtered) background. Default value is nil, which implies source-
  * over compositing. Animatable.
@@ -736,7 +766,7 @@
  * if no such animation exists. Attempting to modify any properties of
  * the returned object will result in undefined behavior. */
 
-- (nullable CAAnimation *)animationForKey:(NSString *)key;
+- (nullable __kindof CAAnimation *)animationForKey:(NSString *)key;
 
 
 /** Miscellaneous properties. **/
@@ -830,7 +860,7 @@
  * be called if the delegate implements -displayLayer. */
 
 - (void)layerWillDraw:(CALayer *)layer
-  CA_AVAILABLE_STARTING (10.12, 10.0, 10.0, 3.0);
+  API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
 /* Called by the default -layoutSublayers implementation before the layout
  * manager is checked. Note that if the delegate method is invoked, the
@@ -839,7 +869,7 @@
 - (void)layoutSublayersOfLayer:(CALayer *)layer;
 
 /* If defined, called by the default implementation of the
- * -actionForKey: method. Should return an object implementating the
+ * -actionForKey: method. Should return an object implementing the
  * CAAction protocol. May return 'nil' if the delegate doesn't specify
  * a behavior for the current event. Returning the null object (i.e.
  * '[NSNull null]') explicitly forces no further search. (I.e. the
@@ -851,64 +881,64 @@
 
 /** Layer `contentsGravity' values. **/
 
-CA_EXTERN NSString * const kCAGravityCenter
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityTop
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityBottom
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityLeft
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityRight
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityTopLeft
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityTopRight
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityBottomLeft
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityBottomRight
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityResize
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityResizeAspect
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAGravityResizeAspectFill
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+CA_EXTERN CALayerContentsGravity const kCAGravityCenter
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityTop
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityBottom
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityLeft
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityRight
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityTopLeft
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityTopRight
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityBottomLeft
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityBottomRight
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityResize
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityResizeAspect
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsGravity const kCAGravityResizeAspectFill
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /** Layer `contentsFormat` values. **/
 
-CA_EXTERN NSString * const kCAContentsFormatRGBA8Uint /* RGBA UInt8 per component */
-  CA_AVAILABLE_STARTING (10.12, 10.0, 10.0, 3.0);
-CA_EXTERN NSString * const kCAContentsFormatRGBA16Float /* RGBA half-float 16-bit per component */
-  CA_AVAILABLE_STARTING (10.12, 10.0, 10.0, 3.0);
-CA_EXTERN NSString * const kCAContentsFormatGray8Uint /* Grayscale with alpha (if not opaque) UInt8 per component */
-  CA_AVAILABLE_STARTING (10.12, 10.0, 10.0, 3.0);
+CA_EXTERN CALayerContentsFormat const kCAContentsFormatRGBA8Uint /* RGBA UInt8 per component */
+  API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
+CA_EXTERN CALayerContentsFormat const kCAContentsFormatRGBA16Float /* RGBA half-float 16-bit per component */
+  API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
+CA_EXTERN CALayerContentsFormat const kCAContentsFormatGray8Uint /* Grayscale with alpha (if not opaque) UInt8 per component */
+  API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
 /** Contents filter names. **/
 
-CA_EXTERN NSString * const kCAFilterNearest
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAFilterLinear
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+CA_EXTERN CALayerContentsFilter const kCAFilterNearest
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CALayerContentsFilter const kCAFilterLinear
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Trilinear minification filter. Enables mipmap generation. Some
  * renderers may ignore this, or impose additional restrictions, such
  * as source images requiring power-of-two dimensions. */
 
-CA_EXTERN NSString * const kCAFilterTrilinear
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CALayerContentsFilter const kCAFilterTrilinear
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /** Layer event names. **/
 
 CA_EXTERN NSString * const kCAOnOrderIn
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 CA_EXTERN NSString * const kCAOnOrderOut
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /** The animation key used for transitions. **/
 
 CA_EXTERN NSString * const kCATransition
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAMediaTiming.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CABase.h>
@@ -27,6 +27,8 @@
 
 @class NSString;
 
+typedef NSString * CAMediaTimingFillMode NS_STRING_ENUM;
+
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol CAMediaTiming
@@ -72,19 +74,19 @@
  * are `backwards', `forwards', `both' and `removed'. Defaults to
  * `removed'. */
 
-@property(copy) NSString *fillMode;
+@property(copy) CAMediaTimingFillMode fillMode;
 
 @end
 
 /* `fillMode' options. */
 
-CA_EXTERN NSString * const kCAFillModeForwards
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAFillModeBackwards
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAFillModeBoth
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAFillModeRemoved
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+CA_EXTERN CAMediaTimingFillMode const kCAFillModeForwards
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAMediaTimingFillMode const kCAFillModeBackwards
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAMediaTimingFillMode const kCAFillModeBoth
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAMediaTimingFillMode const kCAFillModeRemoved
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAMediaTimingFunction.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CAMediaTiming.h>
@@ -10,13 +10,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * CAMediaTimingFunctionName NS_STRING_ENUM;
+
 /* Represents one segment of a function describing a timing curve. The
  * function maps an input time normalized to the range [0,1] to an
  * output time also in the range [0,1]. E.g. these functions are used
  * to define the pacing of an animation over its duration (or over the
  * duration of one keyframe). */
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CAMediaTimingFunction : NSObject <NSSecureCoding>
 {
 @private
@@ -28,7 +30,7 @@
  * `easeInEaseOut' and `default' (the curve used by implicit animations
  * created by Core Animation). */
 
-+ (instancetype)functionWithName:(NSString *)name;
++ (instancetype)functionWithName:(CAMediaTimingFunctionName)name;
 
 /* Creates a timing function modelled on a cubic Bezier curve. The end
  * points of the curve are at (0,0) and (1,1), the two points 'c1' and
@@ -47,15 +49,15 @@
 
 /** Timing function names. **/
 
-CA_EXTERN NSString * const kCAMediaTimingFunctionLinear
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAMediaTimingFunctionEaseIn
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAMediaTimingFunctionEaseOut
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAMediaTimingFunctionEaseInEaseOut
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAMediaTimingFunctionDefault
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAMediaTimingFunctionName const kCAMediaTimingFunctionLinear
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAMediaTimingFunctionName const kCAMediaTimingFunctionEaseIn
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAMediaTimingFunctionName const kCAMediaTimingFunctionEaseOut
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAMediaTimingFunctionName const kCAMediaTimingFunctionEaseInEaseOut
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAMediaTimingFunctionName const kCAMediaTimingFunctionDefault
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAMetalLayer.h
 
-   Copyright (c) 2013-2017, Apple Inc.
+   Copyright (c) 2013-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -40,7 +40,7 @@
 /* Note: The default value of the `opaque' property for CAMetalLayer
  * instances is true. */
 
-CA_CLASS_AVAILABLE (10.11, 8.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.11), ios(8.0), watchos(2.0), tvos(9.0))
 @interface CAMetalLayer : CALayer
 {
 @private
@@ -89,7 +89,7 @@
 /* Controls the number maximum number of drawables in the swap queue. The default value is 3.
  * Values set outside of range [2, 3] are ignored and an exception will be thrown. */
 
-@property NSUInteger maximumDrawableCount CA_AVAILABLE_STARTING (10.13.2, 11.2, 11.2, 4.2);
+@property NSUInteger maximumDrawableCount API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2));
 
 /* When false (the default value) changes to the layer's render buffer
  * appear on-screen asynchronously to normal layer updates. When true,
@@ -113,13 +113,13 @@
 /* This property controls if this layer and its drawables will be synchronized
  * to the display's Vsync. The default value is YES. */
 
-@property BOOL displaySyncEnabled CA_AVAILABLE_STARTING (10.13);
+@property BOOL displaySyncEnabled API_AVAILABLE(macos(10.13));
 
 /* Controls if `-nextDrawable' is allowed to timeout after 1 second and return nil if
  * the system does not have a free drawable available. The default value is YES.
  * If set to NO, then `-nextDrawable' will block forever until a free drawable is available. */
 
-@property BOOL allowsNextDrawableTimeout CA_AVAILABLE_STARTING (10.13, 11.0, 11.0, 4.0);
+@property BOOL allowsNextDrawableTimeout API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAOpenGLLayer.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -9,7 +9,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.5)
+#ifndef GL_SILENCE_DEPRECATION
+API_DEPRECATED("OpenGL is deprecated", macos(10.5, 10.14))
+#else
+API_AVAILABLE(macos(10.5))
+#endif
 @interface CAOpenGLLayer : CALayer
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CARemoteLayerClient.h
 
-   Copyright (c) 2010-2017, Apple Inc.
+   Copyright (c) 2010-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CABase.h>
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.7)
+API_AVAILABLE(macos(10.7))
 @interface CARemoteLayerClient : NSObject
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CARemoteLayerServer.h
 
-   Copyright (c) 2010-2017, Apple Inc.
+   Copyright (c) 2010-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.7)
+API_AVAILABLE(macos(10.7))
 @interface CARemoteLayerServer : NSObject
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CARenderer.h
 
-   Copyright (c) 2007-2017, Apple Inc.
+   Copyright (c) 2007-2018, Apple Inc.
    All rights reserved. */
 
 /* This class lets an application manually drive the rendering of a
@@ -38,7 +38,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.5)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CARenderer : NSObject
 {
 @private
@@ -49,13 +49,19 @@
  * Core OpenGL context. 'dict' is an optional dictionary of parameters.  */
 
 + (CARenderer *)rendererWithCGLContext:(void *)ctx
-    options:(nullable NSDictionary *)dict;
+    options:(nullable NSDictionary *)dict
+#ifndef GL_SILENCE_DEPRECATION
+    API_DEPRECATED("+rendererWithMTLTexture", macos(10.5, 10.14));
+#else
+    API_AVAILABLE(macos(10.5));
+#endif
 
 /* Create a new renderer object. Its render target is the specified
  * texture. 'dict' is an optional dictionary of parameters.  */
 
 + (CARenderer *)rendererWithMTLTexture:(id<MTLTexture>)tex
-    options:(nullable NSDictionary *)dict CA_AVAILABLE_STARTING(10.13, 11.0, 11.0, 4.0);
+    options:(nullable NSDictionary *)dict
+    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /* The root layer associated with the renderer. */
 
@@ -96,6 +102,9 @@
 
 - (void)endFrame;
 
+/* Change the renderer's destination Metal texture. */
+
+- (void)setDestination:(id<MTLTexture>)tex;
 @end
 
 /** Options for the renderer options dictionary. **/
@@ -103,6 +112,13 @@
 /* The CGColorSpaceRef object defining the output color space. */
 
 CA_EXTERN NSString * const kCARendererColorSpace
-    CA_AVAILABLE_STARTING (10.6, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
+
+/* The Metal Command Queue object against which to submit work.
+ * The client can issue blits and other synchronization operations
+ * to this queue after rendering if necessary. */
+
+CA_EXTERN NSString * const kCARendererMetalCommandQueue
+    API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAReplicatorLayer.h
 
-   Copyright (c) 2008-2017, Apple Inc.
+   Copyright (c) 2008-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -15,7 +15,7 @@
  * instance of z replicator layer's sublayers. This may change in the
  * future. */
 
-CA_CLASS_AVAILABLE (10.6, 3.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0))
 @interface CAReplicatorLayer : CALayer
 
 /* The number of copies to create, including the source object.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,13 +1,15 @@
 /* CoreAnimation - CAScrollLayer.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+typedef NSString * CAScrollLayerScrollMode NS_STRING_ENUM;
+
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CAScrollLayer : CALayer
 
 /* Changes the origin of the layer to point 'p'. */
@@ -21,7 +23,7 @@
 /* Defines the axes in which the layer may be scrolled. Possible values
  * are `none', `vertically', `horizontally' or `both' (the default). */
 
-@property(copy) NSString *scrollMode;
+@property(copy) CAScrollLayerScrollMode scrollMode;
 
 @end
 
@@ -46,13 +48,13 @@
 
 /* `scrollMode' values. */
 
-CA_EXTERN NSString * const kCAScrollNone
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAScrollVertically
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAScrollHorizontally
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAScrollBoth
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+CA_EXTERN CAScrollLayerScrollMode const kCAScrollNone
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAScrollLayerScrollMode const kCAScrollVertically
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAScrollLayerScrollMode const kCAScrollHorizontally
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAScrollLayerScrollMode const kCAScrollBoth
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,12 +1,16 @@
 /* CoreAnimation - CAShapeLayer.h
 
-   Copyright (c) 2008-2017, Apple Inc.
+   Copyright (c) 2008-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * CAShapeLayerFillRule NS_STRING_ENUM;
+typedef NSString * CAShapeLayerLineJoin NS_STRING_ENUM;
+typedef NSString * CAShapeLayerLineCap NS_STRING_ENUM;
+
 /* The shape layer draws a cubic Bezier spline in its coordinate space.
  *
  * The spline is described using a CGPath object and may have both fill
@@ -30,7 +34,7 @@
  * Note: rasterization may favor speed over accuracy, e.g. pixels with
  * multiple intersecting path segments may not give exact results. */
 
-CA_CLASS_AVAILABLE (10.6, 3.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0))
 @interface CAShapeLayer : CALayer
 
 /* The path defining the shape to be rendered. If the path extends
@@ -50,7 +54,7 @@
 /* The fill rule used when filling the path. Options are `non-zero' and
  * `even-odd'. Defaults to `non-zero'. */
 
-@property(copy) NSString *fillRule;
+@property(copy) CAShapeLayerFillRule fillRule;
 
 /* The color to fill the path's stroked outline, or nil for no stroking.
  * Defaults to nil. Animatable. */
@@ -80,12 +84,12 @@
 /* The cap style used when stroking the path. Options are `butt', `round'
  * and `square'. Defaults to `butt'. */
 
-@property(copy) NSString *lineCap;
+@property(copy) CAShapeLayerLineCap lineCap;
 
 /* The join style used when stroking the path. Options are `miter', `round'
  * and `bevel'. Defaults to `miter'. */
 
-@property(copy) NSString *lineJoin;
+@property(copy) CAShapeLayerLineJoin lineJoin;
 
 /* The phase of the dashing pattern applied when creating the stroke.
  * Defaults to zero. Animatable. */
@@ -101,27 +105,27 @@
 
 /* `fillRule' values. */
 
-CA_EXTERN NSString *const kCAFillRuleNonZero
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString *const kCAFillRuleEvenOdd
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAShapeLayerFillRule const kCAFillRuleNonZero
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAShapeLayerFillRule const kCAFillRuleEvenOdd
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /* `lineJoin' values. */
 
-CA_EXTERN NSString *const kCALineJoinMiter
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString *const kCALineJoinRound
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString *const kCALineJoinBevel
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAShapeLayerLineJoin const kCALineJoinMiter
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAShapeLayerLineJoin const kCALineJoinRound
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAShapeLayerLineJoin const kCALineJoinBevel
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /* `lineCap' values. */
 
-CA_EXTERN NSString *const kCALineCapButt
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString *const kCALineCapRound
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString *const kCALineCapSquare
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAShapeLayerLineCap const kCALineCapButt
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAShapeLayerLineCap const kCALineCapRound
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAShapeLayerLineCap const kCALineCapSquare
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATextLayer.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -11,7 +11,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+typedef NSString * CATextLayerTruncationMode NS_STRING_ENUM;
+typedef NSString * CATextLayerAlignmentMode NS_STRING_ENUM;
+
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CATextLayer : CALayer
 {
 @private
@@ -50,13 +53,13 @@
  * bounds. The possible options are `none', `start', `middle' and
  * `end'. Defaults to `none'. */
 
-@property(copy) NSString *truncationMode;
+@property(copy) CATextLayerTruncationMode truncationMode;
 
 /* Describes how individual lines of text are aligned within the layer
  * bounds. The possible options are `natural', `left', `right',
  * `center' and `justified'. Defaults to `natural'. */
 
-@property(copy) NSString *alignmentMode;
+@property(copy) CATextLayerAlignmentMode alignmentMode;
 
 /* Sets allowsFontSubpixelQuantization parameter of CGContextRef
  * passed to the -drawInContext: method. Defaults to NO. */
@@ -67,26 +70,26 @@
 
 /* Truncation modes. */
 
-CA_EXTERN NSString * const kCATruncationNone
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
-CA_EXTERN NSString * const kCATruncationStart
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
-CA_EXTERN NSString * const kCATruncationEnd
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
-CA_EXTERN NSString * const kCATruncationMiddle
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
+CA_EXTERN CATextLayerTruncationMode const kCATruncationNone
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CA_EXTERN CATextLayerTruncationMode const kCATruncationStart
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CA_EXTERN CATextLayerTruncationMode const kCATruncationEnd
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CA_EXTERN CATextLayerTruncationMode const kCATruncationMiddle
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 /* Alignment modes. */
 
-CA_EXTERN NSString * const kCAAlignmentNatural
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAlignmentLeft
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAlignmentRight
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAlignmentCenter
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
-CA_EXTERN NSString * const kCAAlignmentJustified
-    CA_AVAILABLE_STARTING (10.5, 3.2, 9.0, 2.0);
+CA_EXTERN CATextLayerAlignmentMode const kCAAlignmentNatural
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CA_EXTERN CATextLayerAlignmentMode const kCAAlignmentLeft
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CA_EXTERN CATextLayerAlignmentMode const kCAAlignmentRight
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CA_EXTERN CATextLayerAlignmentMode const kCAAlignmentCenter
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CA_EXTERN CATextLayerAlignmentMode const kCAAlignmentJustified
+    API_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATiledLayer.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 /* This is a subclass of CALayer providing a way to asynchronously
@@ -26,7 +26,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CATiledLayer : CALayer
 
 /* The time in seconds that newly added images take to "fade-in" to the
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h	2018-04-27 19:18:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h	2018-05-31 01:41:16.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATransaction.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CABase.h>
@@ -28,7 +28,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
 @interface CATransaction : NSObject
 
 /* Begin a new transaction for the current thread; nests. */
@@ -112,12 +112,12 @@
 /** Transaction property ids. **/
 
 CA_EXTERN NSString * const kCATransactionAnimationDuration
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 CA_EXTERN NSString * const kCATransactionDisableActions
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 CA_EXTERN NSString * const kCATransactionAnimationTimingFunction
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 CA_EXTERN NSString * const kCATransactionCompletionBlock
-    CA_AVAILABLE_STARTING (10.6, 4.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h	2018-05-19 01:54:43.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATransform3D.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #ifndef CATRANSFORM_H
@@ -22,39 +22,39 @@
   CGFloat m41, m42, m43, m44;
 };
 
-typedef struct CATransform3D CATransform3D;
+typedef struct CA_BOXABLE CATransform3D CATransform3D;
 
 CA_EXTERN_C_BEGIN
 
 /* The identity transform: [1 0 0 0; 0 1 0 0; 0 0 1 0; 0 0 0 1]. */
 
 CA_EXTERN const CATransform3D CATransform3DIdentity
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Returns true if 't' is the identity transform. */
 
 CA_EXTERN bool CATransform3DIsIdentity (CATransform3D t)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Returns true if 'a' is exactly equal to 'b'. */
 
 CA_EXTERN bool CATransform3DEqualToTransform (CATransform3D a,
     CATransform3D b)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Returns a transform that translates by '(tx, ty, tz)':
  * t' =  [1 0 0 0; 0 1 0 0; 0 0 1 0; tx ty tz 1]. */
 
 CA_EXTERN CATransform3D CATransform3DMakeTranslation (CGFloat tx,
     CGFloat ty, CGFloat tz)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Returns a transform that scales by `(sx, sy, sz)':
  * t' = [sx 0 0 0; 0 sy 0 0; 0 0 sz 0; 0 0 0 1]. */
 
 CA_EXTERN CATransform3D CATransform3DMakeScale (CGFloat sx, CGFloat sy,
     CGFloat sz)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Returns a transform that rotates by 'angle' radians about the vector
  * '(x, y, z)'. If the vector has length zero the identity transform is
@@ -62,21 +62,21 @@
 
 CA_EXTERN CATransform3D CATransform3DMakeRotation (CGFloat angle, CGFloat x,
     CGFloat y, CGFloat z)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Translate 't' by '(tx, ty, tz)' and return the result:
  * t' = translate(tx, ty, tz) * t. */
 
 CA_EXTERN CATransform3D CATransform3DTranslate (CATransform3D t, CGFloat tx,
     CGFloat ty, CGFloat tz)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Scale 't' by '(sx, sy, sz)' and return the result:
  * t' = scale(sx, sy, sz) * t. */
 
 CA_EXTERN CATransform3D CATransform3DScale (CATransform3D t, CGFloat sx,
     CGFloat sy, CGFloat sz)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Rotate 't' by 'angle' radians about the vector '(x, y, z)' and return
  * the result. If the vector has zero length the behavior is undefined:
@@ -84,35 +84,35 @@
 
 CA_EXTERN CATransform3D CATransform3DRotate (CATransform3D t, CGFloat angle,
     CGFloat x, CGFloat y, CGFloat z)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Concatenate 'b' to 'a' and return the result: t' = a * b. */
 
 CA_EXTERN CATransform3D CATransform3DConcat (CATransform3D a, CATransform3D b)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Invert 't' and return the result. Returns the original matrix if 't'
  * has no inverse. */
 
 CA_EXTERN CATransform3D CATransform3DInvert (CATransform3D t)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Return a transform with the same effect as affine transform 'm'. */
 
 CA_EXTERN CATransform3D CATransform3DMakeAffineTransform (CGAffineTransform m)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Returns true if 't' can be represented exactly by an affine transform. */
 
 CA_EXTERN bool CATransform3DIsAffine (CATransform3D t)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /* Returns the affine transform represented by 't'. If 't' can not be
  * represented exactly by an affine transform the returned value is
  * undefined. */
 
 CA_EXTERN CGAffineTransform CATransform3DGetAffineTransform (CATransform3D t)
-    CA_AVAILABLE_STARTING (10.5, 2.0, 9.0, 2.0);
+    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 CA_EXTERN_C_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h	2018-05-19 01:54:44.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATransformLayer.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
@@ -29,7 +29,7 @@
  * their sublayers, applying the effects of the transform layer's
  * geometry when hit-testing each sublayer. */
 
-CA_CLASS_AVAILABLE (10.6, 3.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0))
 @interface CATransformLayer : CALayer
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h	2018-05-19 01:54:44.000000000 -0700
@@ -1,14 +1,16 @@
 /* CoreAnimation - CAValueFunction.h
 
-   Copyright (c) 2008-2017, Apple Inc.
+   Copyright (c) 2008-2018, Apple Inc.
    All rights reserved. */
 
 #import <QuartzCore/CABase.h>
 #import <Foundation/NSObject.h>
 
+typedef NSString * CAValueFunctionName NS_STRING_ENUM;
+
 NS_ASSUME_NONNULL_BEGIN
 
-CA_CLASS_AVAILABLE (10.6, 3.0, 9.0, 2.0)
+API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0))
 @interface CAValueFunction : NSObject <NSSecureCoding>
 {
 @protected
@@ -16,9 +18,9 @@
   void *_impl;
 }
 
-+ (nullable instancetype)functionWithName:(NSString *)name;
++ (nullable instancetype)functionWithName:(CAValueFunctionName)name;
 
-@property(readonly) NSString *name;
+@property(readonly) CAValueFunctionName name;
 
 @end
 
@@ -28,45 +30,45 @@
  * value in radians, and construct a 4x4 matrix representing the
  * corresponding rotation matrix. */
 
-CA_EXTERN NSString * const kCAValueFunctionRotateX
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAValueFunctionRotateY
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAValueFunctionRotateZ
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAValueFunctionName const kCAValueFunctionRotateX
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAValueFunctionName const kCAValueFunctionRotateY
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAValueFunctionName const kCAValueFunctionRotateZ
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /* The `scale' function takes three input values and constructs a
  * 4x4 matrix representing the corresponding scale matrix. */
 
-CA_EXTERN NSString * const kCAValueFunctionScale
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAValueFunctionName const kCAValueFunctionScale
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /* The `scaleX', `scaleY', `scaleZ' functions take a single input value
  * and construct a 4x4 matrix representing the corresponding scaling
  * matrix. */
 
-CA_EXTERN NSString * const kCAValueFunctionScaleX
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAValueFunctionScaleY
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAValueFunctionScaleZ
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAValueFunctionName const kCAValueFunctionScaleX
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAValueFunctionName const kCAValueFunctionScaleY
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAValueFunctionName const kCAValueFunctionScaleZ
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /* The `translate' function takes three input values and constructs a
  * 4x4 matrix representing the corresponding scale matrix. */
 
-CA_EXTERN NSString * const kCAValueFunctionTranslate
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAValueFunctionName const kCAValueFunctionTranslate
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /* The `translateX', `translateY', `translateZ' functions take a single
  * input value and construct a 4x4 matrix representing the corresponding
  * translation matrix. */
 
-CA_EXTERN NSString * const kCAValueFunctionTranslateX
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAValueFunctionTranslateY
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
-CA_EXTERN NSString * const kCAValueFunctionTranslateZ
-    CA_AVAILABLE_STARTING (10.6, 3.0, 9.0, 2.0);
+CA_EXTERN CAValueFunctionName const kCAValueFunctionTranslateX
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAValueFunctionName const kCAValueFunctionTranslateY
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
+CA_EXTERN CAValueFunctionName const kCAValueFunctionTranslateZ
+    API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2018-05-19 01:54:44.000000000 -0700
@@ -1,6 +1,6 @@
 /* CoreAnimation - CoreAnimation.h
 
-   Copyright (c) 2006-2017, Apple Inc.
+   Copyright (c) 2006-2018, Apple Inc.
    All rights reserved. */
 
 #ifndef COREANIMATION_H
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	2018-05-22 18:29:38.000000000 -0700
@@ -19,4 +19,265 @@
           MethodKind: Instance
           Parameters:
             - Position: 1
-              Nullability: U
\ No newline at end of file
+              Nullability: U
+
+#######################################
+###                                 ###
+###     NSString -> Swift enums     ###
+###     Swift 4                     ###
+###                                 ###
+#######################################
+- Version: 4
+  Typedefs:
+    - Name: CATransitionSubtype
+      SwiftWrapper: none
+    - Name: CAAnimationCalculationMode
+      SwiftWrapper: none
+    - Name: CATransitionType
+      SwiftWrapper: none
+    - Name: CAAnimationRotationMode
+      SwiftWrapper: none
+    - Name: CATextLayerTruncationMode
+      SwiftWrapper: none
+    - Name: CATextLayerAlignmentMode
+      SwiftWrapper: none
+    - Name: CAScrollLayerScrollMode
+      SwiftWrapper: none
+    - Name: CAMediaTimingFunctionName
+      SwiftWrapper: none
+    - Name: CAMediaTimingFillMode
+      SwiftWrapper: none
+    - Name: CALayerContentsGravity
+      SwiftWrapper: none
+    - Name: CALayerContentsFormat
+      SwiftWrapper: none
+    - Name: CALayerContentsFilter
+      SwiftWrapper: none
+    - Name: CAEmitterLayerEmitterShape
+      SwiftWrapper: none
+    - Name: CAEmitterLayerEmitterMode
+      SwiftWrapper: none
+    - Name: CAEmitterLayerRenderMode
+      SwiftWrapper: none
+    - Name: CAValueFunctionName
+      SwiftWrapper: none
+    - Name: CAGradientLayerType
+      SwiftWrapper: none
+    - Name: CAShapeLayerFillRule
+      SwiftWrapper: none
+    - Name: CAShapeLayerLineJoin
+      SwiftWrapper: none
+    - Name: CAShapeLayerLineCap
+      SwiftWrapper: none
+#
+#
+#
+  Globals:
+#
+# CALayerContentsGravity
+#
+    - Name: kCAGravityCenter
+      SwiftName: kCAGravityCenter
+    - Name: kCAGravityTop
+      SwiftName: kCAGravityTop
+    - Name: kCAGravityBottom
+      SwiftName: kCAGravityBottom
+    - Name: kCAGravityLeft
+      SwiftName: kCAGravityLeft
+    - Name: kCAGravityRight
+      SwiftName: kCAGravityRight
+    - Name: kCAGravityTopLeft
+      SwiftName: kCAGravityTopLeft
+    - Name: kCAGravityTopRight
+      SwiftName: kCAGravityTopRight
+    - Name: kCAGravityBottomLeft
+      SwiftName: kCAGravityBottomLeft
+    - Name: kCAGravityBottomRight
+      SwiftName: kCAGravityBottomRight
+    - Name: kCAGravityResize
+      SwiftName: kCAGravityResize
+    - Name: kCAGravityResizeAspect
+      SwiftName: kCAGravityResizeAspect
+    - Name: kCAGravityResizeAspectFill
+      SwiftName: kCAGravityResizeAspectFill
+#
+# CALayerContentsFormat
+#
+    - Name: kCAContentsFormatRGBA8Uint
+      SwiftName: kCAContentsFormatRGBA8Uint
+    - Name: kCAContentsFormatRGBA16Float
+      SwiftName: kCAContentsFormatRGBA16Float
+    - Name: kCAContentsFormatGray8Uint
+      SwiftName: kCAContentsFormatGray8Uint
+#
+# CAMediaTimingFillMode
+#
+    - Name: kCAFillModeForwards
+      SwiftName: kCAFillModeForwards
+    - Name: kCAFillModeBackwards
+      SwiftName: kCAFillModeBackwards
+    - Name: kCAFillModeBoth
+      SwiftName: kCAFillModeBoth
+    - Name: kCAFillModeRemoved
+      SwiftName: kCAFillModeRemoved
+#
+# CATextLayerTruncationMode
+#
+    - Name: kCATruncationNone
+      SwiftName: kCATruncationNone
+    - Name: kCATruncationStart
+      SwiftName: kCATruncationStart
+    - Name: kCATruncationEnd
+      SwiftName: kCATruncationEnd
+    - Name: kCATruncationMiddle
+      SwiftName: kCATruncationMiddle
+#
+# CATextLayerAlignmentMode
+#
+    - Name: kCAAlignmentNatural
+      SwiftName: kCAAlignmentNatural
+    - Name: kCAAlignmentLeft
+      SwiftName: kCAAlignmentLeft
+    - Name: kCAAlignmentRight
+      SwiftName: kCAAlignmentRight
+    - Name: kCAAlignmentCenter
+      SwiftName: kCAAlignmentCenter
+    - Name: kCAAlignmentJustified
+      SwiftName: kCAAlignmentJustified
+#
+# CALayerContentsFilter
+#
+    - Name: kCAFilterNearest
+      SwiftName: kCAFilterNearest
+    - Name: kCAFilterLinear
+      SwiftName: kCAFilterLinear
+    - Name: kCAFilterTrilinear
+      SwiftName: kCAFilterTrilinear
+#
+#CAShapeLayerFillRule
+#
+    - Name: kCAFillRuleNonZero
+      SwiftName: kCAFillRuleNonZero
+    - Name: kCAFillRuleEvenOdd
+      SwiftName: kCAFillRuleEvenOdd
+#
+#CAShapeLayerLineJoin
+#
+    - Name: kCALineJoinMiter
+      SwiftName: kCALineJoinMiter
+    - Name: kCALineJoinRound
+      SwiftName: kCALineJoinRound
+    - Name: kCALineJoinBevel
+      SwiftName: kCALineJoinBevel
+#
+#CAShapeLayerLineCap
+#
+    - Name: kCALineCapButt
+      SwiftName: kCALineCapButt
+    - Name: kCALineCapRound
+      SwiftName: kCALineCapRound
+    - Name: kCALineCapSquare
+      SwiftName: kCALineCapSquare
+
+####################################################
+###                                              ###
+###     Short, Swift-y names for enum values     ###
+###                                              ###
+####################################################
+Globals:
+#
+#CALayerContentsGravity
+- Name: kCAGravityCenter
+  SwiftName: center
+- Name: kCAGravityTop
+  SwiftName: top
+- Name: kCAGravityBottom
+  SwiftName: bottom
+- Name: kCAGravityLeft
+  SwiftName: left
+- Name: kCAGravityRight
+  SwiftName: right
+- Name: kCAGravityTopLeft
+  SwiftName: topLeft
+- Name: kCAGravityTopRight
+  SwiftName: topRight
+- Name: kCAGravityBottomLeft
+  SwiftName: bottomLeft
+- Name: kCAGravityBottomRight
+  SwiftName: bottomRight
+- Name: kCAGravityResize
+  SwiftName: resize
+- Name: kCAGravityResizeAspect
+  SwiftName: resizeAspect
+- Name: kCAGravityResizeAspectFill
+  SwiftName: resizeAspectFill
+#
+#CALayerContentsFormat
+- Name: kCAContentsFormatRGBA8Uint
+  SwiftName: RGBA8Uint
+- Name: kCAContentsFormatRGBA16Float
+  SwiftName: RGBA16Float
+- Name: kCAContentsFormatGray8Uint
+  SwiftName: gray8Uint
+#
+#CAMediaTimingFillMode
+- Name: kCAFillModeForwards
+  SwiftName: forwards
+- Name: kCAFillModeBackwards
+  SwiftName: backwards
+- Name: kCAFillModeBoth
+  SwiftName: both
+- Name: kCAFillModeRemoved
+  SwiftName: removed
+#
+#CATextLayerTruncationMode
+- Name: kCATruncationNone
+  SwiftName: none
+- Name: kCATruncationStart
+  SwiftName: start
+- Name: kCATruncationEnd
+  SwiftName: end
+- Name: kCATruncationMiddle
+  SwiftName: middle
+#
+#CATextLayerAlignmentMode
+- Name: kCAAlignmentNatural
+  SwiftName: natural
+- Name: kCAAlignmentLeft
+  SwiftName: left
+- Name: kCAAlignmentRight
+  SwiftName: right
+- Name: kCAAlignmentCenter
+  SwiftName: center
+- Name: kCAAlignmentJustified
+  SwiftName: justified
+#
+#CALayerContentsFilter
+- Name: kCAFilterNearest
+  SwiftName: nearest
+- Name: kCAFilterLinear
+  SwiftName: linear
+- Name: kCAFilterTrilinear
+  SwiftName: trilinear
+#
+#CAShapeLayerFillRule
+- Name: kCAFillRuleNonZero
+  SwiftName: nonZero
+- Name: kCAFillRuleEvenOdd
+  SwiftName: evenOdd
+#
+#CAShapeLayerLineJoin
+- Name: kCALineJoinMiter
+  SwiftName: miter
+- Name: kCALineJoinRound
+  SwiftName: round
+- Name: kCALineJoinBevel
+  SwiftName: bevel
+#
+#CAShapeLayerLineCap
+- Name: kCALineCapButt
+  SwiftName: butt
+- Name: kCALineCapRound
+  SwiftName: round
+- Name: kCALineCapSquare
+  SwiftName: square
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h	2018-03-01 01:51:15.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h	2018-05-19 01:54:44.000000000 -0700
@@ -1,6 +1,6 @@
 /* QuartzCore.h
 
-   Copyright (c) 2004-2017, Apple Inc.
+   Copyright (c) 2004-2018, Apple Inc.
    All rights reserved. */
 
 #ifndef QUARTZCORE_H

```