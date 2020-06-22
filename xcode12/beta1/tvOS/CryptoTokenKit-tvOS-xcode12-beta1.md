#CryptoTokenKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2020-03-06 13:48:16.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKSmartCardATR.h	2020-06-18 10:47:16.000000000 -0400
@@ -5,7 +5,7 @@
 
 #import <Foundation/Foundation.h>
 
-#import "TKTLVRecord.h"
+#import <CryptoTokenKit/TKTLVRecord.h>
 
 NS_ASSUME_NONNULL_BEGIN
 

```