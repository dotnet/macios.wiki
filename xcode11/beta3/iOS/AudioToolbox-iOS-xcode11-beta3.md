#AudioToolbox.framework
##mandel

``` diff
diff -ruN /tmp/92554-22398/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /tmp/92554-22398/AudioToolbox.framework/Headers/AUAudioUnit.h	2019-07-02 15:16:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2019-06-28 09:40:03.000000000 -0400
@@ -542,14 +542,18 @@
 		values are invalidated. This includes changes to currentPreset, fullState, and
 		fullStateForDocument.
  
+		Hosts should not attempt to set this property.
+
 		Subclassers should implement the parameterTree getter to expose parameters to hosts. They
 		should cache as much as possible and send KVO notifications on "parameterTree" when altering
 		the structure of the tree or the static information (ranges, etc) of parameters.
 		
 		This is similar to the v2 properties kAudioUnitProperty_ParameterList and
 		kAudioUnitProperty_ParameterInfo.
+ 
+		Note that it is not safe to modify this property in a real-time context.
 */
-@property (NS_NONATOMIC_IOSONLY, readonly, nullable) AUParameterTree *parameterTree;
+@property (NS_NONATOMIC_IOSONLY, nullable, retain) AUParameterTree *parameterTree;
 
 /*!	@method		parametersForOverviewWithCount:
 	@brief		Returns the audio unit's `count` most important parameters.
diff -ruN /tmp/92554-22398/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h
--- /tmp/92554-22398/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2019-07-02 15:16:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2019-06-28 09:40:03.000000000 -0400
@@ -208,16 +208,6 @@
 /// Block which subclassers must provide (via a getter) to implement rendering.
 @property (nonatomic, readonly) AUInternalRenderBlock internalRenderBlock;
 
-
-/// Re-declare the parameterTree as writable from the Audio Unit implementation
-
-/*! @property	parameterTree
-	@brief		An audio unit's parameters, organized in a hierarchy.
-	@discussion
-		See the description in AUAudioUnit.h
- */
-@property (NS_NONATOMIC_IOSONLY, readwrite, nullable) AUParameterTree *parameterTree;
-
 /*! @property	MIDIOutputBufferSizeHint
 	@brief		Hint to control the size of the allocated buffer for outgoing MIDI events.
 	@discussion

```