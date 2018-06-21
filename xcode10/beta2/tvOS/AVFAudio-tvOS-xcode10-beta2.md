#AVFAudio.framework
https://github.com/xamarin/xamarin-macios/pull/4313

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2018-05-31 04:40:01.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2018-06-14 00:57:05.000000000 -0400
@@ -16,6 +16,11 @@
 #import <AudioToolbox/MusicPlayer.h>
 #endif
 
+#if __has_include(<AudioToolbox/AUAudioUnit.h>) && __OBJC2__
+#define AVAUDIOENGINE_HAVE_AUAUDIOUNIT 1
+#import <AudioToolbox/AUAudioUnit.h>
+#endif
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class AVAudioFormat, AVAudioNode, AVAudioInputNode, AVAudioOutputNode, AVAudioMixerNode;
@@ -639,6 +644,119 @@
 */
 @property (readonly, nonatomic) AVAudioFramePosition manualRenderingSampleTime API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
+#if AVAUDIOENGINE_HAVE_AUAUDIOUNIT
+/*! @method connectMIDI:to:format:block:
+    @abstract
+        Establish a MIDI only connection between two nodes.
+    @param sourceNode
+        The source node.
+    @param destinationNode
+        The destination node.
+    @param format
+        If non-nil, the format of the source node's output bus is set to this format.
+        In all cases, the format of the source nodes' output bus has to match with the
+        destination nodes' output bus format.
+        Although the output bus of the source is not in use, the format needs to be set
+        in order to be able to use the sample rate for MIDI event timing calculations.
+    @param tapBlock
+        If non-nil, this block is called from the source node's `AUMIDIOutputEventBlock`
+        on the realtime thread. The host can tap the MIDI data of the source node through
+        this block. May be nil.
+    @discussion
+        Use this method to establish a MIDI only connection between a source node and a
+        destination node that has MIDI input capability.
+
+        The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
+        The destination node types can be `kAudioUnitType_MusicDevice`,
+        `kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
+
+        Note that any pre-existing MIDI connection involving the destination will be broken.
+
+        Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
+        will be overwritten when making the MIDI connection.
+ */
+- (void)connectMIDI:(AVAudioNode *)sourceNode to:(AVAudioNode *)destinationNode format:(AVAudioFormat * __nullable)format block:(AUMIDIOutputEventBlock __nullable)tapBlock API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/*! @method connectMIDI:toNodes:format:block:
+    @abstract
+        Establish a MIDI only connection between a source node and multiple destination nodes.
+    @param sourceNode
+        The source node.
+    @param destinationNodes
+        An array of AVAudioNodes specifying destination nodes.
+    @param format
+        If non-nil, the format of the source node's output bus is set to this format.
+        In all cases, the format of the source nodes' output bus has to match with the
+        destination nodes' output bus format.
+        Although the output bus of the source is not in use, the format needs to be set
+        in order to be able to use the sample rate for MIDI event timing calculations.
+    @param tapBlock
+        If non-nil, this block is called from the source node's `AUMIDIOutputEventBlock`
+        on the realtime thread. The host can tap the MIDI data of the source node through
+        this block. May be nil.
+    @discussion
+        Use this method to establish a MIDI only connection between a source node and
+        multiple destination nodes.
+
+        The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
+        The destination node types can be `kAudioUnitType_MusicDevice`,
+        `kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
+
+        MIDI connections made using this method are either one-to-one (when a single
+        destination connection is specified) or one-to-many (when multiple connections are
+        specified), but never many-to-one.
+
+        Note that any pre-existing connection involving the destination will be broken.
+
+        Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
+        will be overwritten when making the MIDI connection.
+ */
+- (void)connectMIDI:(AVAudioNode *)sourceNode toNodes:(NSArray<AVAudioNode *> *)destinationNodes format:(AVAudioFormat * __nullable)format block:(AUMIDIOutputEventBlock __nullable)tapBlock API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/*! @method disconnectMIDI:from:
+    @abstract
+        Remove a MIDI connection between two nodes.
+    @param sourceNode
+        The node whose MIDI output is to be disconnected.
+    @param destinationNode
+        The node whose MIDI input is to be disconnected.
+    @discussion
+        If a tap block is installed on the source node, it will be removed when the last
+        connection from the source node is removed.
+ */
+- (void)disconnectMIDI:(AVAudioNode *)sourceNode from:(AVAudioNode *)destinationNode API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/*! @method disconnectMIDI:fromNodes:
+    @abstract
+        Remove a MIDI connection between one source node and multiple destination nodes.
+    @param sourceNode
+        The node whose MIDI output is to be disconnected.
+    @param destinationNodes
+        An array of AVAudioNodes specifying nodes whose MIDI input is to be disconnected.
+    @discussion
+        If a tap block is installed on the source node, it will be removed when the last
+        connection from the source node is removed.
+ */
+- (void)disconnectMIDI:(AVAudioNode *)sourceNode fromNodes:(NSArray<AVAudioNode *> *)destinationNodes API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/*! @method disconnectMIDIInput:
+    @abstract
+        Disconnects all input MIDI connections of this node.
+    @param node
+        The node whose MIDI input is to be disconnected.
+*/
+- (void)disconnectMIDIInput:(AVAudioNode *)node API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/*! @method disconnectMIDIOutput:
+    @abstract
+        Disconnects all output MIDI connections of this node.
+    @param node
+        The node whose MIDI outputs are to be disconnected.
+*/
+- (void)disconnectMIDIOutput:(AVAudioNode *)node API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+#endif // AVAUDIOENGINE_HAVE_AUAUDIOUNIT
+
 @end // AVAudioEngine
 
 /*!	@constant AVAudioEngineConfigurationChangeNotification
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2018-05-31 00:10:51.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2018-06-14 05:00:13.000000000 -0400
@@ -426,7 +426,7 @@
  will also cause a route picker to be presented to the user in cases where an appropriate output route has not already been selected automatically.
  watchOS apps using AVAudioSessionRouteSharingPolicyLongForm should be prepared for this method to fail if no eligible audio route can be activated.
  */
-- (void)activateWithOptions:(AVAudioSessionActivationOptions)options completionHandler:(void (^)(NSError *))handler API_AVAILABLE(watchos(5.0)) API_PROHIBITED(ios, tvos) API_UNAVAILABLE(macos);
+- (void)activateWithOptions:(AVAudioSessionActivationOptions)options completionHandler:(void (^)(NSError * nullable))handler API_AVAILABLE(watchos(5.0)) API_PROHIBITED(ios, tvos) API_UNAVAILABLE(macos);
 
 // Get the list of categories available on the device.  Certain categories may be unavailable on particular devices.  For example,
 // AVAudioSessionCategoryRecord will not be available on devices that have no support for audio input.

```