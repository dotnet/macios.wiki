#CryptoTokenKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2020-02-29 04:37:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2020-06-06 06:21:59.000000000 -0400
@@ -5,7 +5,7 @@
 
 #import <Foundation/Foundation.h>
 
-#import "TKTLVRecord.h"
+#import <CryptoTokenKit/TKTLVRecord.h>
 
 NS_ASSUME_NONNULL_BEGIN
 

```