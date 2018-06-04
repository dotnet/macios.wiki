#MediaToolbox.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h	2018-05-10 18:16:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTFormatNames.h	2018-05-30 21:11:02.000000000 -0700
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
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.apinotes	2018-05-25 21:35:28.000000000 -0700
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