#CarbonCore.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h	2020-02-29 02:21:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h	2020-06-09 02:58:51.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   TextEncoding-related types and constants, and prototypes for related functions
  
-     Copyright:  © 1995-2019 Apple Inc. All rights reserved.
+     Copyright:  © 1995-2020 Apple Inc. All rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -176,7 +176,8 @@
   kTextEncodingUnicodeV9_0      = 0x0113, /* Adds Tangut and 5 other scripts, 72 emoji.*/
   kTextEncodingUnicodeV10_0     = 0x0114, /* Adds CJK Ext F, Hentaigana, 4 scripts, Bitcoin sign, 56 emoji...*/
   kTextEncodingUnicodeV11_0     = 0x0115, /* Adds Georgian Mtavruli capitals, 7 scripts, Copyleft, 66 emoji...*/
-  kTextEncodingUnicodeV12_1     = 0x0116  /* Adds 4 new scripts, more letters for 5, Marca reg., 61 emoji...*/
+  kTextEncodingUnicodeV12_1     = 0x0116, /* Adds 4 new scripts, more letters for 5, Marca reg., 61 emoji...*/
+  kTextEncodingUnicodeV13_0     = 0x0117  /* Adds 4 new scripts, more letters for 3, CJK Ext G, 55 emoji...*/
 };
 
 /* ISO 8-bit and 7-bit encodings begin at 0x200*/
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r	2020-02-29 02:20:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r	2020-06-09 02:46:45.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   TextEncoding-related types and constants, and prototypes for related functions
  
-     Copyright:  © 1995-2019 Apple Inc. All rights reserved.
+     Copyright:  © 1995-2020 Apple Inc. All rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -103,6 +103,7 @@
 #define kTextEncodingUnicodeV10_0 		0x0114				/*  Adds CJK Ext F, Hentaigana, 4 scripts, Bitcoin sign, 56 emoji...*/
 #define kTextEncodingUnicodeV11_0 		0x0115				/*  Adds Georgian Mtavruli capitals, 7 scripts, Copyleft, 66 emoji...*/
 #define kTextEncodingUnicodeV12_1 		0x0116				/*  Adds 4 new scripts, more letters for 5, Marca reg., 61 emoji...*/
+#define kTextEncodingUnicodeV13_0 		0x0117				/*  Adds 4 new scripts, more letters for 3, CJK Ext G, 55 emoji...*/
 
 #define kTextEncodingISOLatin1 			0x0201				/*  ISO 8859-1, Western European */
 #define kTextEncodingISOLatin2 			0x0202				/*  ISO 8859-2, Central European */

```