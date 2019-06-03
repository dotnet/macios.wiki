#Speech.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionRequest.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionRequest.h	2019-06-01 16:42:32.000000000 -0400
@@ -12,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // A request for a speech recognition from an audio source
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFSpeechRecognitionRequest : NSObject
 
 @property (nonatomic) SFSpeechRecognitionTaskHint taskHint;
@@ -27,10 +27,16 @@
 // String which can be used to identify the receiver by the developer
 @property (nonatomic, copy, nullable) NSString *interactionIdentifier;
 
+// If true, speech recogition will not send any audio over the Internet
+// This will reduce accuracy but enables certain applications where it is
+// inappropriate to transmit user speech to a remote service.
+// Default is false
+@property (nonatomic) BOOL requiresOnDeviceRecognition API_AVAILABLE(ios(13), macos(10.15));
+
 @end
 
 // A request to recognize speech from a recorded audio file
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFSpeechURLRecognitionRequest : SFSpeechRecognitionRequest
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -43,7 +49,7 @@
 @end
 
 // A request to recognize speech from arbitrary audio buffers
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFSpeechAudioBufferRecognitionRequest : SFSpeechRecognitionRequest
 
 // Preferred audio format for optimal speech recognition
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionResult.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionResult.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionResult.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionResult.h	2019-06-01 16:42:32.000000000 -0400
@@ -11,7 +11,7 @@
 @class SFTranscription;
 
 // A recognized utterance, corresponding to a segment of recorded audio with speech and containing one or more transcriptions hypotheses
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFSpeechRecognitionResult : NSObject <NSCopying, NSSecureCoding>
 
 @property (nonatomic, readonly, copy) SFTranscription *bestTranscription;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h	2019-06-01 16:42:32.000000000 -0400
@@ -8,6 +8,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class SFVoiceAnalytics;
 @class SFSpeechRecognitionResult;
 @class SFTranscription;
 
@@ -17,9 +18,9 @@
     SFSpeechRecognitionTaskStateFinishing = 2,      // No more audio is being recorded, but more recognition results may arrive
     SFSpeechRecognitionTaskStateCanceling = 3,      // No more recognition reuslts will arrive, but recording may not have stopped yet
     SFSpeechRecognitionTaskStateCompleted = 4,      // No more results will arrive, and recording is stopped.
-} API_AVAILABLE(ios(10.0));
+} API_AVAILABLE(ios(10.0), macos(10.15));
 
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFSpeechRecognitionTask : NSObject
 
 @property (nonatomic, readonly) SFSpeechRecognitionTaskState state;
@@ -40,7 +41,7 @@
 @end
 
 // Recognition result receiver, to be used for complex or multi-utterance speech recognition requests
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @protocol SFSpeechRecognitionTaskDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTaskHint.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTaskHint.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTaskHint.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTaskHint.h	2019-06-01 16:42:32.000000000 -0400
@@ -11,4 +11,4 @@
     SFSpeechRecognitionTaskHintDictation = 1,       // General dictation/keyboard-style
     SFSpeechRecognitionTaskHintSearch = 2,          // Search-style requests
     SFSpeechRecognitionTaskHintConfirmation = 3,    // Short, confirmation-style requests ("Yes", "No", "Maybe")
-} API_AVAILABLE(ios(10.0));
+} API_AVAILABLE(ios(10.0), macos(10.15));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognizer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognizer.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognizer.h	2019-06-01 16:42:32.000000000 -0400
@@ -5,7 +5,7 @@
 //
 
 
-#import <AVFoundation/AVAudioBuffer.h>
+#import <AVFoundation/AVFoundation.h>
 #import <Foundation/Foundation.h>
 
 #import <Speech/SFSpeechRecognitionTaskHint.h>
@@ -24,9 +24,9 @@
     SFSpeechRecognizerAuthorizationStatusDenied,
     SFSpeechRecognizerAuthorizationStatusRestricted,
     SFSpeechRecognizerAuthorizationStatusAuthorized,
-} API_AVAILABLE(ios(10.0));
+} API_AVAILABLE(ios(10.0), macos(10.15));
 
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFSpeechRecognizer : NSObject
 
 // Locales which support speech recognition.
@@ -42,6 +42,9 @@
 @property (nonatomic, readonly, getter=isAvailable) BOOL available;
 @property (nonatomic, readonly, copy) NSLocale *locale;
 
+// True if this recognition can handle requests with requiresOnDeviceRecognition set to true
+@property (nonatomic) BOOL supportsOnDeviceRecognition API_AVAILABLE(ios(13));
+
 @property (nonatomic, weak) id<SFSpeechRecognizerDelegate> delegate;
 
 // Default task for requests, overrides SFSpeechRecognitionTaskHintUnspecified for requests
@@ -64,7 +67,7 @@
 
 @end
 
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @protocol SFSpeechRecognizerDelegate <NSObject>
 @optional
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscription.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscription.h	2019-06-01 16:42:31.000000000 -0400
@@ -10,7 +10,7 @@
 @class SFTranscriptionSegment;
 
 // A hypothesized text form of a speech recording
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFTranscription : NSObject <NSCopying, NSSecureCoding>
 
 // Contains the entire recognition, formatted into a single user-displayable string
@@ -18,6 +18,12 @@
 
 @property (nonatomic, readonly, copy) NSArray<SFTranscriptionSegment *> *segments;
 
+// Measures the number of words spoken per minute
+@property (nonatomic, readonly) double speakingRate API_AVAILABLE(ios(13.0), macos(10.15));
+
+// Measures average pause between words (in seconds)
+@property (nonatomic, readonly) NSTimeInterval averagePauseDuration API_AVAILABLE(ios(13.0), macos(10.15));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscriptionSegment.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscriptionSegment.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscriptionSegment.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFTranscriptionSegment.h	2019-06-01 16:42:31.000000000 -0400
@@ -7,8 +7,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class SFVoiceAnalytics;
+
 // Substrings of a hypothesized transcription
-API_AVAILABLE(ios(10.0))
+API_AVAILABLE(ios(10.0), macos(10.15))
 @interface SFTranscriptionSegment : NSObject <NSCopying, NSSecureCoding>
 
 @property (nonatomic, readonly, copy) NSString *substring;
@@ -24,6 +26,8 @@
 // Other possible interpretations of this segment
 @property (nonatomic, readonly) NSArray<NSString *> *alternativeSubstrings;
 
+@property (nonatomic, nullable, readonly) SFVoiceAnalytics *voiceAnalytics API_AVAILABLE(ios(13.0), macos(10.15));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFVoiceAnalytics.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFVoiceAnalytics.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFVoiceAnalytics.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFVoiceAnalytics.h	2019-06-01 16:42:32.000000000 -0400
@@ -0,0 +1,39 @@
+//  SFVoiceAnalytics.h
+//  Copyright (c) 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// An acoustic feature
+API_AVAILABLE(ios(13), macos(10.15))
+@interface SFAcousticFeature : NSObject <NSCopying, NSSecureCoding>
+
+// Array of feature values per audio frame, corresponding to a segment of recorded audio
+@property (nonatomic, readonly, copy) NSArray<NSNumber *> *acousticFeatureValuePerFrame;
+
+// Duration of an audio frame
+@property (nonatomic, readonly) NSTimeInterval frameDuration;
+
+@end
+
+// Voice analytics corresponding to a segment of recorded audio
+API_AVAILABLE(ios(13), macos(10.15))
+@interface SFVoiceAnalytics : NSObject <NSCopying, NSSecureCoding>
+
+// Jitter measures vocal stability and is measured as an absolute difference between consecutive periods, divided by the average period. It is expressed as a percentage
+@property (nonatomic, readonly, copy) SFAcousticFeature *jitter;
+
+// Shimmer measures vocal stability and is measured in decibels
+@property (nonatomic, readonly, copy) SFAcousticFeature *shimmer;
+
+// Pitch measures the highness and lowness of tone and is measured in logarithm of normalized pitch estimates
+@property (nonatomic, readonly, copy) SFAcousticFeature *pitch;
+
+// Voicing measures the probability of whether a frame is voiced or not and is measured as a probability
+@property (nonatomic, readonly, copy) SFAcousticFeature *voicing;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/Speech.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/Speech.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/Speech.h	2018-10-19 17:06:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/Speech.h	2019-06-01 16:42:32.000000000 -0400
@@ -6,6 +6,7 @@
 
 #import <Foundation/Foundation.h>
 
+#import <Speech/SFVoiceAnalytics.h>
 #import <Speech/SFSpeechRecognitionResult.h>
 #import <Speech/SFSpeechRecognitionRequest.h>
 #import <Speech/SFSpeechRecognitionTask.h>

```