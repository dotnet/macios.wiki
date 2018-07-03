#Foundation.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2018-06-09 20:04:33.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2018-06-26 00:47:37.000000000 -0400
@@ -1713,6 +1713,10 @@
   SwiftName: background
 - Name: NSURLNetworkServiceTypeVoice
   SwiftName: voice
+- Name: NSURLNetworkServiceTypeCallSignaling
+  SwiftName: callSignaling
+- Name: NSURLNetworkServiceTypeResponsiveData
+  SwiftName: responsiveData
 - Name: NSXMLEntityGeneralKind
   SwiftName: general
 - Name: NSXMLEntityParsedKind
@@ -1807,6 +1811,9 @@
     SwiftName: NSAttributedStringKey
   - Name: NSRunLoopMode
     SwiftName: RunLoopMode
+  Enumerators:
+  - Name: NSURLNetworkServiceTypeCallSignaling
+    SwiftName: networkServiceTypeCallSignaling
 - Version: 3
   Classes:
   - Name: NSDimension

```