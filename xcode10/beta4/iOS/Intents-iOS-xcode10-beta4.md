#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/4482

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2018-06-29 16:30:45.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntent.h	2018-07-12 11:48:42.000000000 +0200
@@ -27,8 +27,8 @@
 @property (readwrite, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *suggestedInvocationPhrase API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
 
 // Set an image associated with a parameter on the receiver. This image will be used in display of the receiver throughout the system.
-- (void)setImage:(INImage * _Nullable)image forParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
-- (INImage * _Nullable)imageForParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14));
+- (void)setImage:(INImage * _Nullable)image forParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)) NS_REFINED_FOR_SWIFT;
+- (INImage * _Nullable)imageForParameterNamed:(NSString *)parameterName API_AVAILABLE(ios(12.0), watchos(5.0), macosx(10.14)) NS_REFINED_FOR_SWIFT;
 
 // The image most relevant for display to the receiver, accounting for both parameter-associated images and other images defined in the receiver.
 - (INImage * _Nullable)keyImage;
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2018-06-29 16:30:45.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentErrors.h	2018-07-12 11:48:42.000000000 +0200
@@ -47,7 +47,8 @@
     INIntentErrorImageProxyTimeout = 6007,
     INIntentErrorImageServiceFailure = 6008,
     INIntentErrorImageScalingFailed = 6009,
-    
+    INIntentErrorPermissionDenied = 6010,
+
     // Voice Shortcuts
     INIntentErrorVoiceShortcutCreationFailed = 7000,
     INIntentErrorVoiceShortcutGetFailed = 7001,
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2018-06-29 16:30:46.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson.h	2018-07-12 11:48:42.000000000 +0200
@@ -59,7 +59,8 @@
 @end
 
 typedef NS_ENUM(NSInteger, INPersonSuggestionType) {
-    INPersonSuggestionTypeSocialProfile = 1,
+    INPersonSuggestionTypeNone API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0)) = 0,
+    INPersonSuggestionTypeSocialProfile,
     INPersonSuggestionTypeInstantMessageAddress
 };
 

```