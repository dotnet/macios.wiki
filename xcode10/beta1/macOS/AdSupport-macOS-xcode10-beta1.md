#AdSupport.framework
## Sebastien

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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.apinotes	2018-05-15 12:30:37.000000000 -0700
@@ -0,0 +1,14 @@
+Name: AdSupport
+Tags:
+SwiftVersions:
+- Version: 3.0
+  Classes:
+  - Name: ASIdentifierManager
+    Methods:
+      - Selector: "sharedManager"
+        MethodKind:     Class
+        NullabilityOfRet: U
+    Properties:
+      - Name: advertisingIdentifier
+        PropertyKind:   Instance
+        Nullability: U
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AdSupport.framework/Headers/AdSupport.h	2018-05-15 12:30:59.000000000 -0700
@@ -0,0 +1,14 @@
+/*
+    File: AdSupport.h
+ 
+    Framework: AdSupport
+ 
+    Copyright (c) 2012, Apple Inc. All rights reserved.
+*/
+
+#ifndef AdSupport_AdSupport_h
+#define AdSupport_AdSupport_h
+
+#import <AdSupport/ASIdentifierManager.h>
+
+#endif
\ No newline at end of file

```