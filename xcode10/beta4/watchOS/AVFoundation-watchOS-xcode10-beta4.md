#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2018-06-29 18:41:27.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2018-07-12 09:23:24.000000000 +0200
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
 
-	Copyright 2017 Apple Inc. All rights reserved.
+	Copyright 2017-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -20,7 +20,7 @@
  @discussion	Certain display modes are more suitable for certain types of content.
  */
 
-API_AVAILABLE(macos(NA), ios(NA), watchos(NA), tvos(11.2))
+API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos, watchos)
 @interface AVDisplayCriteria : NSObject <NSCopying>
 {
 @private
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-25 15:11:19.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-07-11 08:45:14.000000000 +0200
@@ -203,6 +203,17 @@
       MethodKind: Class
       Availability: nonswift
       AvailabilityMsg: 'use object initializers instead'
+- Name: AVCaptureSession
+  Methods:
+    - Selector: 'canAddConnection:'
+      SwiftName: 'canAddConnection(_:)'
+      MethodKind: Instance
+    - Selector: 'addConnection:'
+      SwiftName: 'addConnection(_:)'
+      MethodKind: Instance
+    - Selector: 'removeConnection:'
+      SwiftName: 'removeConnection(_:)'
+      MethodKind: Instance
 - Name: AVCaptureStillImageOutput
   Methods:
   - Selector: 'new'
@@ -2359,6 +2370,17 @@
       MethodKind: Class
       Availability: available
       NullabilityOfRet: N
+  - Name: AVCaptureSession
+    Methods:
+      - Selector: 'canAddConnection:'
+        SwiftName: 'canAdd(_:)'
+        MethodKind: Instance
+      - Selector: 'addConnection:'
+        SwiftName: 'add(_:)'
+        MethodKind: Instance
+      - Selector: 'removeConnection:'
+        SwiftName: 'remove(_:)'
+        MethodKind: Instance
   - Name: AVContentKeyRequest
     Methods:
     - Selector: 'makeStreamingContentKeyRequestDataForApp:contentIdentifier:options:completionHandler:'

```