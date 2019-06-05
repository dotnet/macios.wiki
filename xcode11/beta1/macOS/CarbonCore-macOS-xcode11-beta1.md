#CarbonCore.framework

``` diff
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h	2019-06-05 16:02:19.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.h	2019-05-18 17:37:49.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   TextEncoding-related types and constants, and prototypes for related functions
  
-     Copyright:  � 1995-2018 Apple Inc. All rights reserved.
+     Copyright:  © 1995-2019 Apple Inc. All rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -175,7 +175,8 @@
   kTextEncodingUnicodeV8_0      = 0x0112, /* Adds LARI SIGN, lowercase Cherokee, emoji modifiers, CJK Ext E, 6 scripts.*/
   kTextEncodingUnicodeV9_0      = 0x0113, /* Adds Tangut and 5 other scripts, 72 emoji.*/
   kTextEncodingUnicodeV10_0     = 0x0114, /* Adds CJK Ext F, Hentaigana, 4 scripts, Bitcoin sign, 56 emoji...*/
-  kTextEncodingUnicodeV11_0     = 0x0115  /* Adds Georgian Mtavruli capitals, 7 scripts, Copyleft, 66 emoji...*/
+  kTextEncodingUnicodeV11_0     = 0x0115, /* Adds Georgian Mtavruli capitals, 7 scripts, Copyleft, 66 emoji...*/
+  kTextEncodingUnicodeV12_1     = 0x0116  /* Adds 4 new scripts, more letters for 5, Marca reg., 61 emoji...*/
 };
 
 /* ISO 8-bit and 7-bit encodings begin at 0x200*/
@@ -1032,9 +1033,9 @@
  *      language code, if the language can be unambiguously derived
  *      from the text encoding specification, for example, Japanese,
  *      and you did not set the parameter to NULL. If you do not
- *      specify NULL on input and the language is ambiguous�that is,
+ *      specify NULL on input and the language is ambiguous—that is,
  *      the function cannot accurately derive it from the text encoding
- *      specification�the function returns a value of
+ *      specification—the function returns a value of
  *      kTextLanguageDontCare.
  *  
  *  Availability:
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r
--- /tmp/59329-18111/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r	2019-02-22 19:03:12.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/TextCommon.r	2019-05-18 17:32:54.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   TextEncoding-related types and constants, and prototypes for related functions
  
-     Copyright:  © 1995-2018 Apple Inc. All rights reserved.
+     Copyright:  © 1995-2019 Apple Inc. All rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -102,6 +102,7 @@
 #define kTextEncodingUnicodeV9_0 		0x0113				/*  Adds Tangut and 5 other scripts, 72 emoji. */
 #define kTextEncodingUnicodeV10_0 		0x0114				/*  Adds CJK Ext F, Hentaigana, 4 scripts, Bitcoin sign, 56 emoji...*/
 #define kTextEncodingUnicodeV11_0 		0x0115				/*  Adds Georgian Mtavruli capitals, 7 scripts, Copyleft, 66 emoji...*/
+#define kTextEncodingUnicodeV12_1 		0x0116				/*  Adds 4 new scripts, more letters for 5, Marca reg., 61 emoji...*/
 
 #define kTextEncodingISOLatin1 			0x0201				/*  ISO 8859-1, Western European */
 #define kTextEncodingISOLatin2 			0x0202				/*  ISO 8859-2, Central European */

```