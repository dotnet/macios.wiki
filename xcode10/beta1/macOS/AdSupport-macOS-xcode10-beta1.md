#AdSupport.framework
https://github.com/xamarin/xamarin-macios/pull/4213

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2018-05-15 12:30:59.000000000 -0700
@@ -0,0 +1,23 @@
+/*
+ File: ASIdentifierManager.h
+ 
+ Framework: AdSupport
+ 
+ Copyright (c) 2012, Apple Inc. All rights reserved.
+*/
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+
+NS_CLASS_AVAILABLE(10_14, 6_0)
+@interface ASIdentifierManager : NSObject
+
++ (ASIdentifierManager * _Nonnull)sharedManager;
+
+- (void)clearAdvertisingIdentifier API_UNAVAILABLE(ios, tvos);
+
+@property (nonnull, nonatomic, readonly) NSUUID *advertisingIdentifier;
+@property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled;
+
+
+@end

```