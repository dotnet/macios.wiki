#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-08-21 12:58:11.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-09-13 14:47:04.000000000 -0400
@@ -1451,12 +1451,15 @@
 	@var  			name
 						UNUSED - set to zero - UTF8 encoded C string (originally). 
 	@var  			unitName
-						Only valid if kAudioUnitParameterUnit_CustomUnit is set. If kAudioUnitParameterUnit_CustomUnit
-						is set, this field must contain a valid CFString.
+						Only valid if the unit field equals kAudioUnitParameterUnit_CustomUnit, in
+						which case, unitName must contain a valid CFStringRef. As with cfNameString,
+						if (flags & kAudioUnitParameterFlag_CFNameRelease) is non-zero, the
+						AudioUnit must return a +1 reference to this string, and the host must
+						release it.
 	@var  			clumpID
 						Only valid if kAudioUnitParameterFlag_HasClump is set.
 	@var  			cfNameString
-						Only valid if kAudioUnitParameterFlag_HasCFNameString i set.
+						Only valid if kAudioUnitParameterFlag_HasCFNameString is set.
 	@var  			unit				
 						If the "unit" field contains a value not in the enum above, then assume 
 						kAudioUnitParameterUnit_Generic

```