#LocalAuthenticationEmbeddedUI.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LocalAuthenticationEmbeddedUI.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LocalAuthenticationEmbeddedUI.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LocalAuthenticationEmbeddedUI.h	2023-03-04 17:25:34
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthenticationEmbeddedUI.framework/Headers/LocalAuthenticationEmbeddedUI.h	2023-05-19 22:50:42
@@ -2,6 +2,7 @@
 //  Copyright © 2021 Apple. All rights reserved.
 //
 
-#import <LocalAuthenticationEmbeddedUI/LAAuthenticationView.h>
+#import <TargetConditionals.h>
 #import <LocalAuthenticationEmbeddedUI/LAPresentationContext.h>
 #import <LocalAuthenticationEmbeddedUI/LARight+UI.h>
+#import <LocalAuthenticationEmbeddedUI/LAAuthenticationView.h>

```