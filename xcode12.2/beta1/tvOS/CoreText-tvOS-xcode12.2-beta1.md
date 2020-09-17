#CoreText.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2020-08-21 13:03:29.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2020-09-13 14:47:07.000000000 -0400
@@ -2,13 +2,14 @@
  *  CTDefines.h
  *  CoreText
  *
- *  Copyright (c) 2010-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2010-2020 Apple Inc. All rights reserved.
  *
  */
 
 #ifndef __CTDEFINES__
 #define __CTDEFINES__
 
+#include <TargetConditionals.h>
 #include <Availability.h>
 
 #ifndef __has_feature

```