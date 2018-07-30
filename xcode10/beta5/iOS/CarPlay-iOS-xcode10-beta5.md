#CarPlay.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-07-12 05:48:31.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-07-28 01:15:36.000000000 -0400
@@ -68,6 +68,9 @@
 
  @param identifier An identifier corresponding to one of the voice control states used to initialize this template.
 
+ @note The Voice Control template applies a rate-limit for voice control states; the template will
+ ignore voice control state changes that occur too rapidly or frequently in a short period of time.
+
  @warning You must first present this voice control template through your @c CPInterfaceController before
  activating a voice control state, otherwise this method will have no effect.
  When the Voice Control template is first presented, the first state you specify in

```