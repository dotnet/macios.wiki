#AppKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2017-07-28 04:28:07.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2017-08-16 23:09:04.000000000 -0400
@@ -3428,6 +3428,12 @@
     Availability: available
   - Name: NSTextWritingDirectionOverride
     Availability: available
+  - Name: NSMixedState
+    Availability: available
+  - Name: NSOffState
+    Availability: available
+  - Name: NSOnState
+    Availability: available
   - Name: NSEventDurationForever
     SwiftName: NSEventDurationForever
   - Name: NSFontIdentityMatrix
@@ -8169,6 +8175,12 @@
   Availability: nonswift
 - Name: NSTextWritingDirectionOverride
   Availability: nonswift
+- Name: NSMixedState
+  Availability: nonswift
+- Name: NSOffState
+  Availability: nonswift
+- Name: NSOnState
+  Availability: nonswift
 - Name: NSRelevancyLevelIndicatorStyle
   Availability: nonswift
   AvailabilityMsg: "Use '.relevancy' instead"

```