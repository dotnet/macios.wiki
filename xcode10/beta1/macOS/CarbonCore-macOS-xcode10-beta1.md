#CarbonCore.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h	2018-02-24 16:39:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h	2018-05-15 12:19:50.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   TextEncoding-related types and constants, and prototypes for related functions
  
-     Copyright:  � 1995-2017 Apple Inc. All rights reserved.
+     Copyright:  � 1995-2018 Apple Inc. All rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -173,7 +173,9 @@
   kTextEncodingUnicodeV6_3      = 0x0110, /* Adds new bidi controls.*/
   kTextEncodingUnicodeV7_0      = 0x0111, /* Adds RUBLE SIGN, symbols from Wingdings/Webdings.*/
   kTextEncodingUnicodeV8_0      = 0x0112, /* Adds LARI SIGN, lowercase Cherokee, emoji modifiers, CJK Ext E, 6 scripts.*/
-  kTextEncodingUnicodeV9_0      = 0x0113  /* Adds Tangut and 5 other scripts, 72 emoji.*/
+  kTextEncodingUnicodeV9_0      = 0x0113, /* Adds Tangut and 5 other scripts, 72 emoji.*/
+  kTextEncodingUnicodeV10_0     = 0x0114, /* Adds CJK Ext F, Hentaigana, 4 scripts, Bitcoin sign, 56 emoji...*/
+  kTextEncodingUnicodeV11_0     = 0x0115  /* Adds Georgian Mtavruli capitals, 7 scripts, Copyleft, 66 emoji...*/
 };
 
 /* ISO 8-bit and 7-bit encodings begin at 0x200*/
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r	2018-02-24 16:39:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r	2018-05-15 12:17:54.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   TextEncoding-related types and constants, and prototypes for related functions
  
-     Copyright:  © 1995-2017 Apple Inc. All rights reserved.
+     Copyright:  © 1995-2018 Apple Inc. All rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -100,6 +100,8 @@
 #define kTextEncodingUnicodeV7_0 		0x0111				/*  Adds RUBLE SIGN, symbols from Wingdings/Webdings. */
 #define kTextEncodingUnicodeV8_0 		0x0112				/*  Adds LARI SIGN, lowercase Cherokee, emoji modifiers, CJK Ext E, 6 scripts. */
 #define kTextEncodingUnicodeV9_0 		0x0113				/*  Adds Tangut and 5 other scripts, 72 emoji. */
+#define kTextEncodingUnicodeV10_0 		0x0114				/*  Adds CJK Ext F, Hentaigana, 4 scripts, Bitcoin sign, 56 emoji...*/
+#define kTextEncodingUnicodeV11_0 		0x0115				/*  Adds Georgian Mtavruli capitals, 7 scripts, Copyleft, 66 emoji...*/
 
 #define kTextEncodingISOLatin1 			0x0201				/*  ISO 8859-1, Western European */
 #define kTextEncodingISOLatin2 			0x0202				/*  ISO 8859-2, Central European */

```