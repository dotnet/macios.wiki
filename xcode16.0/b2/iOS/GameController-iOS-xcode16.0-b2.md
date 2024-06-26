#GameController.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventInteraction.h /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventInteraction.h
--- /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventInteraction.h	2024-05-30 11:59:21
+++ /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventInteraction.h	2024-06-15 12:26:15
@@ -31,12 +31,6 @@
  *  determines whether the system will deliver game controller events through
  *  the Game Controller framework instead of through the UIEvent & UIResponder
  *  chain.
- *
- *  On iOS, iPadOS, and tvOS, while a view with the \c GCEventInteraction, is
- *  the first responder, or is part of the current responder chain, the 
- *  interaction's \c handledEventTypes property determines whether the system
- *  will deliver game controller events through the Game Controller framework
- *  instead of through the UIEvent & UIResponder chain.
  */
 API_AVAILABLE(macCatalyst(18.0), ios(18.0), visionos(2.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos)
 @interface GCEventInteraction : NSObject <UIInteraction>

```