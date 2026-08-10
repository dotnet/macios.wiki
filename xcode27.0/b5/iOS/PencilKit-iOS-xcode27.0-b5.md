#PencilKit.framework

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h	2026-07-11 07:49:39
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h	2026-08-04 13:59:58
@@ -12,8 +12,8 @@
 /// The render details of a stroke, including particle positioning and grain texture offset.
 ///
 /// Some state is exposed, but other state is opaque. Use `NSSecureCoding` to persist all stored information.
-NS_REFINED_FOR_SWIFT
 API_AVAILABLE(ios(27.0), macos(27.0), visionos(27.0))
+NS_SWIFT_NAME(PKStrokeRenderStateReference)
 @interface PKStrokeRenderState : NSObject <NSCopying, NSSecureCoding>
 
 /// The pre-transform position of the grain texture for strokes with a backing grain texture such as crayon.

```