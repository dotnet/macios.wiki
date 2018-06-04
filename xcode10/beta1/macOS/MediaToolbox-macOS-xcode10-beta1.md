#MediaToolbox.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h	2018-03-07 16:18:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h	2018-05-23 20:32:12.000000000 -0700
@@ -3,7 +3,7 @@
  
 	Framework:  MediaToolbox
  
-	Copyright 2015 Apple Inc. All rights reserved.
+	Copyright © 2015-2018 Apple Inc. All rights reserved.
  
 */
 
@@ -19,9 +19,9 @@
 
 #pragma pack(push, 4)
 
-MT_EXPORT CFStringRef CM_NULLABLE MTCopyLocalizedNameForMediaType( CMMediaType mediaType );
+MT_EXPORT CFStringRef CM_RETURNS_RETAINED CM_NULLABLE MTCopyLocalizedNameForMediaType( CMMediaType mediaType );
 
-MT_EXPORT CFStringRef CM_NULLABLE MTCopyLocalizedNameForMediaSubType( CMMediaType mediaType, FourCharCode mediaSubType );
+MT_EXPORT CFStringRef CM_RETURNS_RETAINED CM_NULLABLE MTCopyLocalizedNameForMediaSubType( CMMediaType mediaType, FourCharCode mediaSubType );
 
 #pragma pack(pop)
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes	2018-05-23 20:29:18.000000000 -0700
@@ -0,0 +1,9 @@
+---
+Name: MediaToolbox
+SwiftVersions:
+- Version: 4
+  Functions:
+  - Name: MTCopyLocalizedNameForMediaType
+    RetainCountConvention: none
+  - Name: MTCopyLocalizedNameForMediaSubType
+    RetainCountConvention: none

```