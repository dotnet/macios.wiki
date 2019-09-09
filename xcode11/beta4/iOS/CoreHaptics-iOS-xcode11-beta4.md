#CoreHaptics.framework
https://github.com/xamarin/xamarin-macios/pull/6943

``` diff
diff -ruN /tmp/17156-27388/CoreHaptics.framework/Headers/CHHapticParameter.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h
--- /tmp/17156-27388/CoreHaptics.framework/Headers/CHHapticParameter.h	2019-07-17 15:20:54.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h	2019-07-12 11:16:59.000000000 -0400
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