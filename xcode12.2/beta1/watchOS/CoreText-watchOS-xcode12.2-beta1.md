#CoreText.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2020-08-21 13:21:35.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTDefines.h	2020-09-13 18:16:57.000000000 -0400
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