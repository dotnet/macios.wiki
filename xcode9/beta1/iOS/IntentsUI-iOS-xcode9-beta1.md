#IntentsUI.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2016-09-28 03:42:47.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2017-05-20 02:53:05.000000000 -0400
@@ -12,6 +12,8 @@
 
 @class INIntentResponse;
 
+NS_ASSUME_NONNULL_BEGIN
+
 @interface INImage (IntentsUI)
 
 + (instancetype)imageWithCGImage:(CGImageRef)imageRef API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
@@ -23,3 +25,5 @@
 + (CGSize)imageSizeForIntentResponse:(INIntentResponse *)response API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h	2016-09-28 03:42:47.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewControlling.h	2017-05-20 02:53:05.000000000 -0400
@@ -9,11 +9,15 @@
 
 @class INInteraction;
 
+@class INParameter;
+
 typedef NS_ENUM(NSUInteger, INUIHostedViewContext) {
     INUIHostedViewContextSiriSnippet,
     INUIHostedViewContextMapsCard,
 } API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
 
+NS_ASSUME_NONNULL_BEGIN
+
 @protocol INUIHostedViewControlling <NSObject>
 
 /*!
@@ -26,7 +30,23 @@
  
  @see  INInteraction
  */
-- (void)configureWithInteraction:(INInteraction *)interaction context:(INUIHostedViewContext)context completion:(void (^)(CGSize desiredSize))completion;
+- (void)configureWithInteraction:(INInteraction *)interaction context:(INUIHostedViewContext)context completion:(void (^)(CGSize desiredSize))completion API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
+
+@optional
+
+/*!
+ @abstract Perform configuration of UI based on the provided INInteraction and INParameter objects.
+ @discussion When configuration is complete for the given parameters and interaction, the hosted view controller should call the completion block with whether it was successful, the parameters it configured itself with, and its view's desired size. The size of the view will ultimately be constrained between hostedViewMinimumAllowedSize and hostedViewMaximumAllowedSize of the extension context.
+ 
+ @param  parameters The parameters of the interaction for which to configure the view
+ @param  interaction The input interaction
+ @param  context The hosting context for this interaction. The hosted view will be displayed alongside this context -- for instance, a Siri result snippet, or a place card within Maps.
+ @param  completion The response handling block takes the following: A) a success boolean, which tells the hosted view context if this view was successfully configured, B) the set of parameters that this view was successfully configured for, and C) a desiredSize for this view to be sized at within the hosted view context.
+ 
+ @see  INParameter
+ @see  INInteraction
+ */
+- (void)configureViewForParameters:(NSSet <INParameter *> *)parameters ofInteraction:(INInteraction *)interaction context:(INUIHostedViewContext)context completion:(void (^)(BOOL success, NSSet <INParameter *> *configuredParameters, CGSize desiredSize))completion API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx);
 
 @end
 
@@ -36,3 +56,5 @@
 @property (nonatomic, assign, readonly) CGSize hostedViewMaximumAllowedSize API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macosx);
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h	2016-09-28 03:42:47.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIHostedViewSiriProviding.h	2017-05-20 02:53:05.000000000 -0400
@@ -5,6 +5,8 @@
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
+NS_ASSUME_NONNULL_BEGIN
+
 @protocol INUIHostedViewSiriProviding <NSObject>
 
 @optional
@@ -14,3 +16,5 @@
 @property (nonatomic, assign, readonly) BOOL displaysPaymentTransaction;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.apinotes	2017-05-20 02:53:05.000000000 -0400
@@ -0,0 +1,34 @@
+---
+Name: IntentsUI
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: INImage
+    Methods:
+    - Selector: 'imageWithCGImage:'
+      MethodKind: Class
+      NullabilityOfRet: U
+      Parameters:
+      - Position: 0
+        Nullability: U
+    - Selector: 'imageWithUIImage:'
+      MethodKind: Class
+      NullabilityOfRet: U
+      Parameters:
+      - Position: 0
+        Nullability: U
+    - Selector: 'imageSizeForIntentResponse:'
+      MethodKind: Class
+      Parameters:
+      - Position: 0
+        Nullability: U
+  Protocols:
+  - Name: INUIHostedViewControlling
+    Methods:
+    - Selector: 'configureWithInteraction:context:completion:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: U
+
+

```