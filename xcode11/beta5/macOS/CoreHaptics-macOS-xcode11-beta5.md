#CoreHaptics.framework

``` diff
diff -ruN /tmp/16603-10181/CoreHaptics.framework/Headers/CHHapticParameter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h
--- /tmp/16603-10181/CoreHaptics.framework/Headers/CHHapticParameter.h	2019-07-29 14:47:26.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h	2019-07-25 17:45:57.000000000 -0400
@@ -38,14 +38,15 @@
 		Range: 0.0 (least sharp) to 1.0 (most sharp).
 
  	@constant	CHHapticEventParameterIDAttackTime
-		The attack time adjuster for an event's envelope.
+		The attack time adjuster for a Continuous event's envelope.
 		Range: 0.0 to 1.0, with default: 0.0 (shortest attack time).  Higher values increase the time exponentially.
 		Not all event types respond to this parameter.
  
 	@constant	CHHapticEventParameterIDDecayTime
-		The decay time adjuster for a Transient event's envelope.
+		The decay time adjuster for a Continuous event's envelope.
 		Range: 0.0 to 1.0, with default: 0.0 (shortest decay time).  Higher values increase the time exponentially.
-		Not all Transient event types respond to this parameter.
+		For envelope decay to take effect, the `CHHapticEventParameterIDSustained` parameter must be set to 0.0.
+ 		Not all event types respond to this parameter.
  
 	@constant	CHHapticEventParameterIDReleaseTime
 		The release time adjuster for a Continuous event's envelope.

```