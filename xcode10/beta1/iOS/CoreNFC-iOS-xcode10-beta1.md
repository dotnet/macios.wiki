#CoreNFC.framework
https://github.com/xamarin/xamarin-macios/pull/4246

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.h	2018-04-27 19:03:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/CoreNFC.h	2018-05-31 01:40:25.000000000 -0700
@@ -12,6 +12,7 @@
 #import <CoreNFC/NFCReaderSession.h>
 #import <CoreNFC/NFCTag.h>
 #import <CoreNFC/NFCNDEFReaderSession.h>
+#import <CoreNFC/NSUserActivity+CoreNFC.h>
 #if __has_include(<CoreNFC/NFCISO15693Tag.h>)
 #import <CoreNFC/NFCISO15693Tag.h>
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NSUserActivity+CoreNFC.h	2018-05-31 01:40:26.000000000 -0700
@@ -0,0 +1,31 @@
+//
+//  NSUserActivity+CoreNFC.h
+//  CoreNFC NSUserActivity category
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+#ifndef NSUserActivity_CoreNFC_h
+#define NSUserActivity_CoreNFC_h
+
+#ifndef CoreNFC_H
+#error Please import <CoreNFC/CoreNFC.h> from your source file
+#endif
+
+#import <Foundation/Foundation.h>
+
+@class NFCNDEFMessage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface NSUserActivity (CoreNFC)
+/*!
+ *  @property ndefMessagePayload
+ *  @discussion The NFC NDEF message with an Universial Link object that triggers the application launch.
+ */
+@property (readonly, nonnull, nonatomic) NFCNDEFMessage *ndefMessagePayload API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos, macos, tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif

```