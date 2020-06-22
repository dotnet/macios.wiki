#CoreAudioTypes.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2020-03-06 13:49:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2020-06-18 10:55:39.000000000 -0400
@@ -9,6 +9,7 @@
 #define CoreAudioTypes_AudioSessionTypes_h
 
 #include <CoreFoundation/CFAvailability.h>
+#include <stdint.h>
 
 // Types which are binary-compatible with NS(U)Integer but without pulling in objc headers.
 #if __LP64__ || 0 || NS_BUILD_32_LIKE_64
@@ -25,8 +26,14 @@
 #endif
 
 /*!
-    @enum    AVAudioSessionErrorCode
-    @brief    Error codes returned from the AVAudioSession API.
+	@typedef	AudioSessionID
+	@brief		Defines a unique identifier for an audio session.
+*/
+typedef uint32_t AudioSessionID;
+
+/*!
+    @enum		AVAudioSessionErrorCode
+    @brief		Error codes returned from the AVAudioSession API.
     @var        AVAudioSessionErrorCodeNone
         Operation succeeded.
     @var        AVAudioSessionErrorCodeMediaServicesFailed
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2020-03-07 11:19:28.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2020-06-18 10:41:56.000000000 -0400
@@ -1319,11 +1319,13 @@
                                                                                              // needs to be ORed with the actual number of channels (not the HOA order)
     kAudioChannelLayoutTag_HOA_ACN_N3D              = (191U<<16) | 0,                        // Higher Order Ambisonics, Ambisonics Channel Number, N3D normalization
                                                                                              // needs to be ORed with the actual number of channels (not the HOA order)
-
+	
+	kAudioChannelLayoutTag_Atmos_5_1_2              = (194U<<16) | 8,                        // L R C LFE Ls Rs Ltm Rtm
+	kAudioChannelLayoutTag_Atmos_5_1_4              = (195U<<16) | 10,                       // L R C LFE Ls Rs Vhl Vhr Ltr Rtr
+	kAudioChannelLayoutTag_Atmos_7_1_2              = (196U<<16) | 10,                       // L R C LFE Ls Rs Rls Rrs Ltm Rtm
 	kAudioChannelLayoutTag_Atmos_7_1_4              = (192U<<16) | 12,                       // L R C LFE Ls Rs Rls Rrs Vhl Vhr Ltr Rtr
 	kAudioChannelLayoutTag_Atmos_9_1_6              = (193U<<16) | 16,                       // L R C LFE Ls Rs Rls Rrs Lw Rw Vhl Vhr Ltm Rtm Ltr Rtr
-	kAudioChannelLayoutTag_Atmos_5_1_2              = (194U<<16) | 8,                        // L R C LFE Ls Rs Ltm Rtm
-
+	
     kAudioChannelLayoutTag_DiscreteInOrder          = (147U<<16) | 0,                        // needs to be ORed with the actual number of channels
 	
     kAudioChannelLayoutTag_BeginReserved            = 0xF0000000,                            // Channel layout tag values in this range are reserved for internal use

```