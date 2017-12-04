#NetworkExtension.framework

``` diff
diff -ruN /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h
--- /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h	2017-10-29 23:32:13.000000000 -0400
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h	2017-10-30 18:21:47.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2016 Apple Inc.
+ * Copyright (c) 2016-2017 Apple Inc.
  * All rights reserved.
  */
 
@@ -18,13 +18,13 @@
 
 /*!
  * @property sourceAppUniqueIdentifier
- * @discussion A byte string that uniquely identifies the binary for each build of the source application of the flow.
+ * @discussion A byte string that uniquely identifies the binary for each build of the source application of the flow. The data object may be empty in cases where the flow originates from a system process.
  */
 @property (readonly) NSData *sourceAppUniqueIdentifier NS_AVAILABLE(10_11, 9_0);
 
 /*!
  * @property sourceAppSigningIdentifier
- * @discussion A string containing the signing identifier (almost always equivalent to the bundle identifier) of the source app of the flow.
+ * @discussion A string containing the signing identifier (almost always equivalent to the bundle identifier) of the source app of the flow. The string may be empty in cases where the flow originates from a system process.
  */
 @property (readonly) NSString *sourceAppSigningIdentifier NS_AVAILABLE(10_11, 9_0);
 

```