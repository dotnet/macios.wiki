# CoreAudioTypes.framework
https://github.com/xamarin/xamarin-macios/pull/6919

``` diff
diff -ruN /tmp/92554-22398/CoreAudioTypes.framework/Headers/AudioSessionTypes.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h
--- /tmp/92554-22398/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2019-07-02 15:16:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2019-06-28 06:33:33.000000000 -0400
@@ -56,6 +56,8 @@
         The operation failed because the associated session has been destroyed.
     @var        AVAudioSessionErrorCodeUnspecified
         An unspecified error has occurred.
+	@var		AVAudioSessionErrorCodeSessionNotActive
+		The operation failed because the session is not active.
  */
 typedef CF_ENUM(NSInteger, AVAudioSessionErrorCode) {
     AVAudioSessionErrorCodeNone = 0,
@@ -72,6 +74,7 @@
     AVAudioSessionErrorCodeResourceNotAvailable = '!res',  // 0x21726573, 561145203
     AVAudioSessionErrorCodeUnspecified = 'what',           // 0x77686174, 2003329396
     AVAudioSessionErrorCodeExpiredSession = '!ses',        // 0x21736573, 561210739
+    AVAudioSessionErrorCodeSessionNotActive = 'inac',      // 0x696e6163, 1768841571
 };
 
 enum {
diff -ruN /tmp/92554-22398/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h
--- /tmp/92554-22398/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2019-07-02 15:16:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2019-06-28 06:38:46.000000000 -0400
@@ -1326,7 +1326,8 @@
 
 	kAudioChannelLayoutTag_Atmos_7_1_4              = (192U<<16) | 12,                       // L R C LFE Ls Rs Rls Rrs Ltf Rtf Ltr Rtr
 	kAudioChannelLayoutTag_Atmos_9_1_6              = (193U<<16) | 16,                       // L R C LFE Ls Rs Rls Rrs Lw Rw Ltf Rtf Ltm Rtm Ltr Rtr
-	
+	kAudioChannelLayoutTag_Atmos_5_1_2              = (194U<<16) | 8,                        // L R C LFE Ls Rs Ltm Rtm
+
     kAudioChannelLayoutTag_DiscreteInOrder          = (147U<<16) | 0,                        // needs to be ORed with the actual number of channels
 	
     kAudioChannelLayoutTag_BeginReserved            = 0xF0000000,                            // Channel layout tag values in this range are reserved for internal use

```