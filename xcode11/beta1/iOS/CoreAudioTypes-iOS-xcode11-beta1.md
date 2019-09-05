# CoreAudioTypes.framework
https://github.com/xamarin/xamarin-macios/pull/6919

.../System/Library/Frameworks/CoreAudio.framework/Headers/CoreAudioTypes.h moved to
.../System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h


``` diff
--- /Applications/Xcode102.app//Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/CoreAudioTypes.h	2019-03-14 11:40:48.000000000 -0400
+++ /Applications/Xcode11-beta7.app//Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioBaseTypes.h	2019-08-06 20:59:25.000000000 -0400
@@ -1,24 +1,13 @@
-/*==================================================================================================
-    File:       CoreAudio/CoreAudioTypes.h
-
-    Contains:   Definitions types common to the Core Audio APIs
-
-    Copyright:  (c) 1985-2010 by Apple, Inc., all rights reserved.
-
-    Bugs?:      For bug reports, consult the following page on
-                 the World Wide Web:
-
-                     http://developer.apple.com/bugreporter/
-
-==================================================================================================*/
-#if !defined(CoreAudio_CoreAudioTypes_h)
-#define CoreAudio_CoreAudioTypes_h
-
 /*!
-    @header CoreAudioTypes
-    This header defines the types and constants that all the CoreAudio APIs have in common.
+	@file		CoreAudioBaseTypes.h
+	@framework	CoreAudioTypes.framework
+	@copyright	(c) 1985-2019 by Apple, Inc., all rights reserved.
+    @abstract   Definition of types common to the Core Audio APIs.
 */
 
+#ifndef CoreAudioTypes_CoreAudioBaseTypes_h
+#define CoreAudioTypes_CoreAudioBaseTypes_h
+
 //==================================================================================================
 #pragma mark -
 #pragma mark Includes
@@ -26,24 +15,14 @@
 #define COREAUDIOTYPES_VERSION 20150414
 
 #include <TargetConditionals.h>
-#if !defined(__COREAUDIO_USE_FLAT_INCLUDES__)
-    #include <CoreFoundation/CFBase.h>
-#else
-    #include <CFBase.h>
-#endif
+#include <CoreFoundation/CFBase.h>
 
-// CA_PREFER_FIXED_POINT is true on iOS, but this is no longer true in general. This symbol may
-// be removed in a future release.
+// CA_PREFER_FIXED_POINT is true on iOS, but the concept is no longer true. This symbol WILL
+// be removed in a future release. (Only deprecated symbols depend on it.)
 #if !defined(CA_PREFER_FIXED_POINT)
-    #if TARGET_OS_IPHONE
-        #if (TARGET_CPU_X86 || TARGET_CPU_X86_64 || TARGET_CPU_PPC || TARGET_CPU_PPC64) && !TARGET_OS_SIMULATOR
-            #define CA_PREFER_FIXED_POINT 0
-        #else
-            #define CA_PREFER_FIXED_POINT 1
-        #endif
-    #else
-        #define CA_PREFER_FIXED_POINT 0
-    #endif
+	#if TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
+		#define CA_PREFER_FIXED_POINT 1
+	#endif
 #endif
 
 #if defined(__has_feature) && __has_feature(attribute_deprecated_with_message)
@@ -52,6 +31,9 @@
     #define CA_CANONICAL_DEPRECATED
 #endif
 
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wold-style-cast"
+
 #if defined(__cplusplus)
     #include <string.h>
 #endif
@@ -70,9 +52,9 @@
 /*!
     @enum           General Audio error codes
     @abstract       These are the error codes returned from the APIs found through Core Audio related frameworks.
-    @constant       kAudio_UnimplementedError 
+    @constant       kAudio_UnimplementedError
                         Unimplemented core routine.
-    @constant       kAudio_FileNotFoundError 
+    @constant       kAudio_FileNotFoundError
                         File not found.
     @constant       kAudio_FilePermissionError
                         File cannot be opened due to either file, directory, or sandbox permissions.
@@ -80,9 +62,9 @@
                         File cannot be opened because too many files are already open.
     @constant       kAudio_BadFilePathError
                         File cannot be opened because the specified path is malformed.
-    @constant       kAudio_ParamError 
+    @constant       kAudio_ParamError
                         Error in user parameter list.
-    @constant       kAudio_MemFullError 
+    @constant       kAudio_MemFullError
                         Not enough room in heap zone.
 */
 
@@ -96,7 +78,7 @@
     kAudio_ParamError             = -50,
     kAudio_MemFullError           = -108
 };
-      
+	
 //==================================================================================================
 #pragma mark -
 #pragma mark AudioValueRange
@@ -105,9 +87,9 @@
     @struct         AudioValueRange
     @abstract       This structure holds a pair of numbers that represent a continuous range of
                     values.
-    @field          mMinimum
+    @var            mMinimum
                         The minimum value.
-    @field          mMaximum
+    @var            mMaximum
                         The maximum value.
 */
 struct AudioValueRange
@@ -124,13 +106,13 @@
 /*!
     @struct         AudioValueTranslation
     @abstract       This stucture holds the buffers necessary for translation operations.
-    @field          mInputData
+    @var            mInputData
                         The buffer containing the data to be translated.
-    @field          mInputDataSize
+    @var            mInputDataSize
                         The number of bytes in the buffer pointed at by mInputData.
-    @field          mOutputData
+    @var            mOutputData
                         The buffer to hold the result of the translation.
-    @field          mOutputDataSize
+    @var            mOutputDataSize
                         The number of bytes in the buffer pointed at by mOutputData.
 */
 struct AudioValueTranslation
@@ -149,11 +131,11 @@
 /*!
     @struct         AudioBuffer
     @abstract       A structure to hold a buffer of audio data.
-    @field          mNumberChannels
+    @var            mNumberChannels
                         The number of interleaved channels in the buffer.
-    @field          mDataByteSize
+    @var            mDataByteSize
                         The number of bytes in the buffer pointed at by mData.
-    @field          mData
+    @var            mData
                         A pointer to the buffer of audio data.
 */
 struct AudioBuffer
@@ -167,16 +149,16 @@
 /*!
     @struct         AudioBufferList
     @abstract       A variable length array of AudioBuffer structures.
-    @field          mNumberBuffers
+    @var            mNumberBuffers
                         The number of AudioBuffers in the mBuffers array.
-    @field          mBuffers
+    @var            mBuffers
                         A variable length array of AudioBuffers.
 */
 struct AudioBufferList
 {
     UInt32      mNumberBuffers;
     AudioBuffer mBuffers[1]; // this is a variable length array of mNumberBuffers elements
-    
+	
 #if defined(__cplusplus) && defined(CA_STRICT) && CA_STRICT
 public:
     AudioBufferList() {}
@@ -204,7 +186,7 @@
         For interleaved formats, the size of a sample is mBytesPerFrame / mChannelsPerFrame.
         For non-interleaved formats, it is simply mBytesPerFrame.
 */
-#if !CA_PREFER_FIXED_POINT
+#if !defined(CA_PREFER_FIXED_POINT) || !CA_PREFER_FIXED_POINT
 CA_CANONICAL_DEPRECATED typedef Float32     AudioSampleType;
 CA_CANONICAL_DEPRECATED typedef Float32     AudioUnitSampleType;
 #else
@@ -218,13 +200,13 @@
     @abstract       A four char code indicating the general kind of data in the stream.
 */
 typedef UInt32  AudioFormatID;
-    
+	
 /*!
     @typedef        AudioFormatFlags
     @abstract       Flags that are specific to each format.
 */
 typedef UInt32  AudioFormatFlags;
-    
+	
 /*!
     @struct         AudioStreamBasicDescription
     @abstract       This structure encapsulates all the information for describing the basic
@@ -245,23 +227,23 @@
                     indivisible chunk of compressed data, for example an AAC packet will contain
                     1024 sample frames.
  
-    @field          mSampleRate
+    @var            mSampleRate
                         The number of sample frames per second of the data in the stream.
-    @field          mFormatID
+    @var            mFormatID
                         The AudioFormatID indicating the general kind of data in the stream.
-    @field          mFormatFlags
+    @var            mFormatFlags
                         The AudioFormatFlags for the format indicated by mFormatID.
-    @field          mBytesPerPacket
+    @var            mBytesPerPacket
                         The number of bytes in a packet of data.
-    @field          mFramesPerPacket
+    @var            mFramesPerPacket
                         The number of sample frames in each packet of data.
-    @field          mBytesPerFrame
+    @var            mBytesPerFrame
                         The number of bytes in a single sample frame of data.
-    @field          mChannelsPerFrame
+    @var            mChannelsPerFrame
                         The number of channels in each frame of data.
-    @field          mBitsPerChannel
+    @var            mBitsPerChannel
                         The number of bits of sample data for each channel in a frame of data.
-    @field          mReserved
+    @var            mReserved
                         Pads the structure out to force an even 8 byte alignment.
 */
 struct AudioStreamBasicDescription
@@ -311,7 +293,7 @@
     @constant       kAudioFormatMACE6
                         MACE 6:1, has no flags.
     @constant       kAudioFormatULaw
-                        µLaw 2:1, has no flags.
+                        ÂµLaw 2:1, has no flags.
     @constant       kAudioFormatALaw
                         aLaw 2:1, has no flags.
     @constant       kAudioFormatQDesign
@@ -355,9 +337,11 @@
     @constant       kAudioFormatMPEG4AAC_ELD_SBR
                         MPEG-4 AAC Enhanced Low Delay audio object with SBR extension layer, has no flags.
     @constant       kAudioFormatMPEG4AAC_HE_V2
-                        MPEG-4 High Efficiency AAC Version 2 audio object, has no flags. 
+                        MPEG-4 High Efficiency AAC Version 2 audio object, has no flags.
     @constant       kAudioFormatMPEG4AAC_Spatial
                         MPEG-4 Spatial Audio audio object, has no flags.
+    @constant       kAudioFormatMPEGD_USAC
+                        MPEG-D Unified Speech and Audio Coding, has no flags.
     @constant       kAudioFormatAMR
                         The AMR Narrow Band speech codec.
     @constant       kAudioFormatAMR_WB
@@ -409,9 +393,10 @@
     kAudioFormatMPEG4AAC_LD             = 'aacl',
     kAudioFormatMPEG4AAC_ELD            = 'aace',
     kAudioFormatMPEG4AAC_ELD_SBR        = 'aacf',
-    kAudioFormatMPEG4AAC_ELD_V2         = 'aacg',    
+    kAudioFormatMPEG4AAC_ELD_V2         = 'aacg',
     kAudioFormatMPEG4AAC_HE_V2          = 'aacp',
     kAudioFormatMPEG4AAC_Spatial        = 'aacs',
+    kAudioFormatMPEGD_USAC              = 'usac',
     kAudioFormatAMR                     = 'samr',
     kAudioFormatAMR_WB                  = 'sawb',
     kAudioFormatAudible                 = 'AUDB',
@@ -494,7 +479,7 @@
                         This constant indicates the bit position (counting from the right) of the
                         bitfield in mFormatFlags.
     @constant       kLinearPCMFormatFlagsSampleFractionMask
-                        number_fractional_bits = (mFormatFlags & 
+                        number_fractional_bits = (mFormatFlags &
                         kLinearPCMFormatFlagsSampleFractionMask) >>
                         kLinearPCMFormatFlagsSampleFractionShift
     @constant       kAppleLosslessFormatFlag_16BitSourceData
@@ -520,7 +505,7 @@
     kAudioFormatFlagIsNonInterleaved            = (1U << 5),     // 0x20
     kAudioFormatFlagIsNonMixable                = (1U << 6),     // 0x40
     kAudioFormatFlagsAreAllClear                = 0x80000000,
-    
+	
     kLinearPCMFormatFlagIsFloat                 = kAudioFormatFlagIsFloat,
     kLinearPCMFormatFlagIsBigEndian             = kAudioFormatFlagIsBigEndian,
     kLinearPCMFormatFlagIsSignedInteger         = kAudioFormatFlagIsSignedInteger,
@@ -531,7 +516,7 @@
     kLinearPCMFormatFlagsSampleFractionShift    = 7,
     kLinearPCMFormatFlagsSampleFractionMask     = (0x3F << kLinearPCMFormatFlagsSampleFractionShift),
     kLinearPCMFormatFlagsAreAllClear            = kAudioFormatFlagsAreAllClear,
-    
+	
     kAppleLosslessFormatFlag_16BitSourceData    = 1,
     kAppleLosslessFormatFlag_20BitSourceData    = 2,
     kAppleLosslessFormatFlag_24BitSourceData    = 3,
@@ -568,7 +553,7 @@
 #else
     kAudioFormatFlagsNativeEndian       = 0,
 #endif
-#if !CA_PREFER_FIXED_POINT
+#if !defined(CA_PREFER_FIXED_POINT) || !CA_PREFER_FIXED_POINT
     kAudioFormatFlagsCanonical CA_CANONICAL_DEPRECATED          = kAudioFormatFlagIsFloat | kAudioFormatFlagsNativeEndian | kAudioFormatFlagIsPacked,
     kAudioFormatFlagsAudioUnitCanonical CA_CANONICAL_DEPRECATED = kAudioFormatFlagIsFloat | kAudioFormatFlagsNativeEndian | kAudioFormatFlagIsPacked | kAudioFormatFlagIsNonInterleaved,
 #else
@@ -602,7 +587,7 @@
                 that this function does not support specifying sample formats that are either
                 unsigned integer or low-aligned.
     @param      inSampleRate
-                    
+ 
     @param      inValidBitsPerChannel
                     The number of valid bits in each sample.
     @param      inTotalBitsPerChannel
@@ -647,13 +632,13 @@
     @abstract       This structure describes the packet layout of a buffer of data where the size of
                     each packet may not be the same or where there is extraneous data between
                     packets.
-    @field          mStartOffset
+    @var            mStartOffset
                         The number of bytes from the start of the buffer to the beginning of the
                         packet.
-    @field          mVariableFramesInPacket
+    @var            mVariableFramesInPacket
                         The number of sample frames of data in the packet. For formats with a
                         constant number of frames per packet, this field is set to 0.
-    @field          mDataByteSize
+    @var            mDataByteSize
                         The number of bytes in the packet.
 */
 struct  AudioStreamPacketDescription
@@ -734,23 +719,23 @@
 /*!
     @struct         SMPTETime
     @abstract       A structure for holding a SMPTE time.
-    @field          mSubframes
+    @var            mSubframes
                         The number of subframes in the full message.
-    @field          mSubframeDivisor
+    @var            mSubframeDivisor
                         The number of subframes per frame (typically 80).
-    @field          mCounter
+    @var            mCounter
                         The total number of messages received.
-    @field          mType
+    @var            mType
                         The kind of SMPTE time using the SMPTE time type constants.
-    @field          mFlags
+    @var            mFlags
                         A set of flags that indicate the SMPTE state.
-    @field          mHours
+    @var            mHours
                         The number of hours in the full message.
-    @field          mMinutes
+    @var            mMinutes
                         The number of minutes in the full message.
-    @field          mSeconds
+    @var            mSeconds
                         The number of seconds in the full message.
-    @field          mFrames
+    @var            mFrames
                         The number of frames in the full message.
 */
 struct SMPTETime
@@ -799,20 +784,20 @@
 /*!
     @struct         AudioTimeStamp
     @abstract       A structure that holds different representations of the same point in time.
-    @field          mSampleTime
+    @var            mSampleTime
                         The absolute sample frame time.
-    @field          mHostTime
+    @var            mHostTime
                         The host machine's time base, mach_absolute_time.
-    @field          mRateScalar
+    @var            mRateScalar
                         The ratio of actual host ticks per sample frame to the nominal host ticks
                         per sample frame.
-    @field          mWordClockTime
+    @var            mWordClockTime
                         The word clock time.
-    @field          mSMPTETime
+    @var            mSMPTETime
                         The SMPTE time.
-    @field          mFlags
+    @var            mFlags
                         A set of flags indicating which representations of the time are valid.
-    @field          mReserved
+    @var            mReserved
                         Pads the structure out to force an even 8 byte alignment.
 */
 struct AudioTimeStamp
@@ -873,11 +858,11 @@
 /*!
     @struct         AudioClassDescription
     @abstract       This structure is used to describe codecs installed on the system.
-    @field          mType
+    @var            mType
                         The four char code codec type.
-    @field          mSubType
+    @var            mSubType
                         The four char code codec subtype.
-    @field          mManufacturer
+    @var            mManufacturer
                         The four char code codec manufacturer.
 */
 struct AudioClassDescription {
@@ -929,13 +914,13 @@
     kAudioChannelLabel_Right                    = 2,
     kAudioChannelLabel_Center                   = 3,
     kAudioChannelLabel_LFEScreen                = 4,
-    kAudioChannelLabel_LeftSurround             = 5,            // WAVE: "Back Left"
-    kAudioChannelLabel_RightSurround            = 6,            // WAVE: "Back Right"
+    kAudioChannelLabel_LeftSurround             = 5,
+    kAudioChannelLabel_RightSurround            = 6,
     kAudioChannelLabel_LeftCenter               = 7,
     kAudioChannelLabel_RightCenter              = 8,
     kAudioChannelLabel_CenterSurround           = 9,            // WAVE: "Back Center" or plain "Rear Surround"
-    kAudioChannelLabel_LeftSurroundDirect       = 10,           // WAVE: "Side Left"
-    kAudioChannelLabel_RightSurroundDirect      = 11,           // WAVE: "Side Right"
+    kAudioChannelLabel_LeftSurroundDirect       = 10,
+    kAudioChannelLabel_RightSurroundDirect      = 11,
     kAudioChannelLabel_TopCenterSurround        = 12,
     kAudioChannelLabel_VerticalHeightLeft       = 13,           // WAVE: "Top Front Left"
     kAudioChannelLabel_VerticalHeightCenter     = 14,           // WAVE: "Top Front Center"
@@ -958,9 +943,19 @@
     kAudioChannelLabel_DialogCentricMix         = 43,
 
     kAudioChannelLabel_CenterSurroundDirect     = 44,           // back center, non diffuse
-    
+	
     kAudioChannelLabel_Haptic                   = 45,
-
+	
+	kAudioChannelLabel_LeftTopFront             = 46,
+	kAudioChannelLabel_CenterTopFront           = 47,
+	kAudioChannelLabel_RightTopFront            = 48,
+	kAudioChannelLabel_LeftTopMiddle            = 49,
+	kAudioChannelLabel_CenterTopMiddle          = 50,
+	kAudioChannelLabel_RightTopMiddle           = 51,
+	kAudioChannelLabel_LeftTopRear              = 52,
+	kAudioChannelLabel_CenterTopRear            = 53,
+	kAudioChannelLabel_RightTopRear             = 54,
+	
     // first order ambisonic channels
     kAudioChannelLabel_Ambisonic_W              = 200,
     kAudioChannelLabel_Ambisonic_X              = 201,
@@ -974,7 +969,7 @@
     // X-Y Recording
     kAudioChannelLabel_XY_X                     = 206,
     kAudioChannelLabel_XY_Y                     = 207,
-
+	
     // Binaural Recording
     kAudioChannelLabel_BinauralLeft             = 208,
     kAudioChannelLabel_BinauralRight            = 209,
@@ -1006,10 +1001,10 @@
     kAudioChannelLabel_Discrete_14              = (1U<<16) | 14,
     kAudioChannelLabel_Discrete_15              = (1U<<16) | 15,
     kAudioChannelLabel_Discrete_65535           = (1U<<16) | 65535,
-    
+	
     // generic HOA ACN channel
     kAudioChannelLabel_HOA_ACN                  = 500,
-    
+	
     // numbered HOA ACN channels
     kAudioChannelLabel_HOA_ACN_0                = (2U << 16) | 0,
     kAudioChannelLabel_HOA_ACN_1                = (2U << 16) | 1,
@@ -1028,7 +1023,7 @@
     kAudioChannelLabel_HOA_ACN_14               = (2U << 16) | 14,
     kAudioChannelLabel_HOA_ACN_15               = (2U << 16) | 15,
     kAudioChannelLabel_HOA_ACN_65024            = (2U << 16) | 65024,    // 254th order uses 65025 channels
-    
+	
     kAudioChannelLabel_BeginReserved            = 0xF0000000,           // Channel label values in this range are reserved for internal use
     kAudioChannelLabel_EndReserved              = 0xFFFFFFFE
 };
@@ -1044,20 +1039,29 @@
     kAudioChannelBit_Right                      = (1U<<1),
     kAudioChannelBit_Center                     = (1U<<2),
     kAudioChannelBit_LFEScreen                  = (1U<<3),
-    kAudioChannelBit_LeftSurround               = (1U<<4),      // WAVE: "Back Left"
-    kAudioChannelBit_RightSurround              = (1U<<5),      // WAVE: "Back Right"
+    kAudioChannelBit_LeftSurround               = (1U<<4),
+    kAudioChannelBit_RightSurround              = (1U<<5),
     kAudioChannelBit_LeftCenter                 = (1U<<6),
     kAudioChannelBit_RightCenter                = (1U<<7),
     kAudioChannelBit_CenterSurround             = (1U<<8),      // WAVE: "Back Center"
-    kAudioChannelBit_LeftSurroundDirect         = (1U<<9),      // WAVE: "Side Left"
-    kAudioChannelBit_RightSurroundDirect        = (1U<<10),     // WAVE: "Side Right"
+    kAudioChannelBit_LeftSurroundDirect         = (1U<<9),
+    kAudioChannelBit_RightSurroundDirect        = (1U<<10),
     kAudioChannelBit_TopCenterSurround          = (1U<<11),
     kAudioChannelBit_VerticalHeightLeft         = (1U<<12),     // WAVE: "Top Front Left"
     kAudioChannelBit_VerticalHeightCenter       = (1U<<13),     // WAVE: "Top Front Center"
     kAudioChannelBit_VerticalHeightRight        = (1U<<14),     // WAVE: "Top Front Right"
     kAudioChannelBit_TopBackLeft                = (1U<<15),
     kAudioChannelBit_TopBackCenter              = (1U<<16),
-    kAudioChannelBit_TopBackRight               = (1U<<17)
+    kAudioChannelBit_TopBackRight               = (1U<<17),
+	kAudioChannelBit_LeftTopFront             	= (1U<<18),
+	kAudioChannelBit_CenterTopFront           	= (1U<<19),
+	kAudioChannelBit_RightTopFront            	= (1U<<20),
+	kAudioChannelBit_LeftTopMiddle              = (1U<<21),
+	kAudioChannelBit_CenterTopMiddle            = (1U<<22),
+	kAudioChannelBit_RightTopMiddle             = (1U<<23),
+	kAudioChannelBit_LeftTopRear                = (1U<<24),
+	kAudioChannelBit_CenterTopRear              = (1U<<25),
+	kAudioChannelBit_RightTopRear               = (1U<<26),
 };
 
 /*!
@@ -1141,6 +1145,15 @@
     // Vhl - vertical height left
     // Vhc - vertical height center
     // Vhr - vertical height right
+	// Ltf - left top front
+	// Ctf - center top front
+	// Rtf - right top front
+	// Ltm - left top middle
+	// Ctm - center top middle
+	// Rtm - right top middle
+	// Ltr - left top rear
+	// Ctr - center top rear
+	// Rtr - right top rear
     // Lt - left matrix total. for matrix encoded stereo.
     // Rt - right matrix total. for matrix encoded stereo.
 
@@ -1288,34 +1301,49 @@
     kAudioChannelLayoutTag_DTS_6_1_B                = (174U<<16) | 7,                        // C L R Rls Rrs Ts LFE
     kAudioChannelLayoutTag_DTS_6_1_C                = (175U<<16) | 7,                        // C Cs L R Rls Rrs LFE
     kAudioChannelLayoutTag_DTS_7_0                  = (176U<<16) | 7,                        // Lc C Rc L R Ls Rs
-    kAudioChannelLayoutTag_DTS_7_1                  = (177U<<16) | 8,                        // Lc C Rc L R Ls Rs LFE    
+    kAudioChannelLayoutTag_DTS_7_1                  = (177U<<16) | 8,                        // Lc C Rc L R Ls Rs LFE
     kAudioChannelLayoutTag_DTS_8_0_A                = (178U<<16) | 8,                        // Lc Rc L R Ls Rs Rls Rrs
     kAudioChannelLayoutTag_DTS_8_0_B                = (179U<<16) | 8,                        // Lc C Rc L R Ls Cs Rs
     kAudioChannelLayoutTag_DTS_8_1_A                = (180U<<16) | 9,                        // Lc Rc L R Ls Rs Rls Rrs LFE
     kAudioChannelLayoutTag_DTS_8_1_B                = (181U<<16) | 9,                        // Lc C Rc L R Ls Cs Rs LFE
     kAudioChannelLayoutTag_DTS_6_1_D                = (182U<<16) | 7,                        // C L R Ls Rs LFE Cs
-    
+
+    kAudioChannelLayoutTag_WAVE_2_1                 = kAudioChannelLayoutTag_DVD_4,          // 3 channels, L R LFE
+    kAudioChannelLayoutTag_WAVE_3_0                 = kAudioChannelLayoutTag_MPEG_3_0_A,     // 3 channels, L R C
+    kAudioChannelLayoutTag_WAVE_4_0_A               = kAudioChannelLayoutTag_ITU_2_2,        // 4 channels, L R Ls Rs
+    kAudioChannelLayoutTag_WAVE_4_0_B               = (185U<<16) | 4,                        // 4 channels, L R Rls Rrs
+    kAudioChannelLayoutTag_WAVE_5_0_A               = kAudioChannelLayoutTag_MPEG_5_0_A,     // 5 channels, L R C Ls Rs
+    kAudioChannelLayoutTag_WAVE_5_0_B               = (186U<<16) | 5,                        // 5 channels, L R C Rls Rrs
+    kAudioChannelLayoutTag_WAVE_5_1_A               = kAudioChannelLayoutTag_MPEG_5_1_A,     // 6 channels, L R C LFE Ls Rs
+    kAudioChannelLayoutTag_WAVE_5_1_B               = (187U<<16) | 6,                        // 6 channels, L R C LFE Rls Rrs
+    kAudioChannelLayoutTag_WAVE_6_1                 = (188U<<16) | 7,                        // 7 channels, L R C LFE Cs Ls Rs
+    kAudioChannelLayoutTag_WAVE_7_1                 = (189U<<16) | 8,                        // 8 channels, L R C LFE Rls Rrs Ls Rs
+
     kAudioChannelLayoutTag_HOA_ACN_SN3D             = (190U<<16) | 0,                        // Higher Order Ambisonics, Ambisonics Channel Number, SN3D normalization
                                                                                              // needs to be ORed with the actual number of channels (not the HOA order)
     kAudioChannelLayoutTag_HOA_ACN_N3D              = (191U<<16) | 0,                        // Higher Order Ambisonics, Ambisonics Channel Number, N3D normalization
                                                                                              // needs to be ORed with the actual number of channels (not the HOA order)
 
+	kAudioChannelLayoutTag_Atmos_7_1_4              = (192U<<16) | 12,                       // L R C LFE Ls Rs Rls Rrs Ltf Rtf Ltr Rtr
+	kAudioChannelLayoutTag_Atmos_9_1_6              = (193U<<16) | 16,                       // L R C LFE Ls Rs Rls Rrs Lw Rw Ltf Rtf Ltm Rtm Ltr Rtr
+	kAudioChannelLayoutTag_Atmos_5_1_2              = (194U<<16) | 8,                        // L R C LFE Ls Rs Ltm Rtm
+
     kAudioChannelLayoutTag_DiscreteInOrder          = (147U<<16) | 0,                        // needs to be ORed with the actual number of channels
-    
+	
     kAudioChannelLayoutTag_BeginReserved            = 0xF0000000,                            // Channel layout tag values in this range are reserved for internal use
     kAudioChannelLayoutTag_EndReserved              = 0xFFFEFFFF,
-    
+	
     kAudioChannelLayoutTag_Unknown                  = 0xFFFF0000                             // needs to be ORed with the actual number of channels
 };
 
 /*!
     @struct         AudioChannelDescription
     @abstract       This structure describes a single channel.
-    @field          mChannelLabel
+    @var            mChannelLabel
                         The AudioChannelLabel that describes the channel.
-    @field          mChannelFlags
+    @var            mChannelFlags
                         Flags that control the interpretation of mCoordinates.
-    @field          mCoordinates
+    @var            mCoordinates
                         An ordered triple that specifies a precise speaker location.
 */
 struct AudioChannelDescription
@@ -1329,14 +1357,14 @@
 /*!
     @struct         AudioChannelLayout
     @abstract       This structure is used to specify channel layouts in files and hardware.
-    @field          mChannelLayoutTag
+    @var            mChannelLayoutTag
                         The AudioChannelLayoutTag that indicates the layout.
-    @field          mChannelBitmap
+    @var            mChannelBitmap
                         If mChannelLayoutTag is set to kAudioChannelLayoutTag_UseChannelBitmap, this
                         field is the channel usage bitmap.
-    @field          mNumberChannelDescriptions
+    @var            mNumberChannelDescriptions
                         The number of items in the mChannelDescriptions array.
-    @field          mChannelDescriptions
+    @var            mChannelDescriptions
                         A variable length array of AudioChannelDescriptions that describe the
                         layout.
 */
@@ -1346,8 +1374,8 @@
     AudioChannelBitmap          mChannelBitmap;
     UInt32                      mNumberChannelDescriptions;
     AudioChannelDescription     mChannelDescriptions[1]; // this is a variable length array of mNumberChannelDescriptions elements
-    
-#if defined(__cplusplus) && CA_STRICT
+	
+#if defined(__cplusplus) && defined(CA_STRICT) && CA_STRICT
 public:
     AudioChannelLayout() {}
 private:
@@ -1376,11 +1404,25 @@
     #define AudioChannelLayoutTag_GetNumberOfChannels(layoutTag) ((UInt32)((layoutTag) & 0x0000FFFF))
 #endif
 
+/*!
+    @struct     AudioFormatListItem
+    @abstract   this struct is used as output from the kAudioFormatProperty_FormatList property
+    @var        mASBD
+                    an AudioStreamBasicDescription
+    @var        mChannelLayoutTag
+                    an AudioChannelLayoutTag
+*/
+struct AudioFormatListItem
+{
+    AudioStreamBasicDescription      mASBD;
+    AudioChannelLayoutTag            mChannelLayoutTag;
+};
+typedef struct AudioFormatListItem AudioFormatListItem;
 
 // Deprecated constants
 
 /*! @enum           MPEG-4 Audio Object IDs
-    @deprecated     in version 10.5
+    @ deprecated    in version 10.5
 
     @abstract       Constants that describe the various kinds of MPEG-4 audio data.
     @discussion     These constants are used in the flags field of an AudioStreamBasicDescription
@@ -1397,7 +1439,7 @@
     kMPEG4Object_TwinVQ         = 7,
     kMPEG4Object_CELP           = 8,
     kMPEG4Object_HVXC           = 9
-};    
+};
 
 //==================================================================================================
 
@@ -1405,4 +1447,6 @@
 }
 #endif
 
-#endif  //  CoreAudio_CoreAudioTypes_h
+#pragma clang diagnostic pop
+
+#endif // CoreAudioTypes_CoreAudioBaseTypes_h

```