#PencilKit.framework

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h	2026-07-11 04:26:04
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokeRenderState.h	2026-08-04 10:01:09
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