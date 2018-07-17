#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2018-06-29 16:30:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2018-07-12 06:47:02.000000000 +0200
@@ -53,11 +53,7 @@
 @class AVMetadataItem;
 @class AVMediaSelection;
 @class AVCompositionTrack;
-
-#if TARGET_OS_TV
 @class AVDisplayCriteria;
-#endif // TARGET_OS_TV
-
 @class AVAssetInternal;
 
 NS_CLASS_AVAILABLE(10_7, 4_0)
@@ -97,13 +93,11 @@
 */
 @property (nonatomic, readonly) CGSize naturalSize NS_DEPRECATED(10_7, 10_8, 4_0, 5_0);
 
-#if TARGET_OS_TV
 /*!
  @property	preferredDisplayCriteria
  @abstract	Guides to a display mode that is optimal for playing this particular asset.
  */
-@property (nonatomic, readonly) AVDisplayCriteria *preferredDisplayCriteria API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios, macos, watchos);
-#endif // TARGET_OS_TV
+@property (nonatomic, readonly) AVDisplayCriteria *preferredDisplayCriteria API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-25 15:11:19.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-07-11 08:45:14.000000000 +0200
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