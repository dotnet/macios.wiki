#CoreText.framework

``` diff
diff -ruN /tmp/4000-14591/CoreText.framework/Headers/CTFontManagerErrors.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h
--- /tmp/4000-14591/CoreText.framework/Headers/CTFontManagerErrors.h	2019-09-10 16:31:51.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h	2019-08-19 23:31:25.000000000 -0400
@@ -77,6 +77,9 @@
                 The file could not be registered because of a duplicated font name.
     @constant   kCTFontManagerErrorInvalidFilePath
                 The file is not in an allowed location. It must be either in the application's bundle or an on-demand resource.
+    @constant   kCTFontManagerErrorExceededResourceLimit
+                The operation failed due to a system limitation.
+
 */
 typedef CF_ENUM(CFIndex, CTFontManagerError) {
     kCTFontManagerErrorFileNotFound             = 101,
@@ -84,6 +87,7 @@
     kCTFontManagerErrorUnrecognizedFormat       = 103,
     kCTFontManagerErrorInvalidFontData          = 104,
     kCTFontManagerErrorAlreadyRegistered        = 105,
+    kCTFontManagerErrorExceededResourceLimit    = 106,
     kCTFontManagerErrorNotRegistered            = 201,
     kCTFontManagerErrorInUse                    = 202,
     kCTFontManagerErrorSystemRequired           = 203,
diff -ruN /tmp/4000-14591/CoreText.framework/Headers/CTFramesetter.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h
--- /tmp/4000-14591/CoreText.framework/Headers/CTFramesetter.h	2019-09-10 16:31:51.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h	2019-08-13 03:23:34.000000000 -0400
@@ -2,7 +2,7 @@
  *  CTFramesetter.h
  *  CoreText
  *
- *  Copyright (c) 2003-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2003-2019 Apple Inc. All rights reserved.
  *
  */
 
@@ -55,8 +55,7 @@
     @param      typesetter
                 The typesetter to be used by the newly-created framesetter.
 
-    @result     This function will return a reference to a CTFramesetter if
-                the call was successful. Otherwise, it will return NULL.
+    @result     This function will return a reference to a CTFramesetter object.
 
     @seealso    CTTypesetterCreateWithAttributedStringAndOptions
 */
@@ -73,16 +72,14 @@
     @discussion The resultant framesetter object can be used to create and
                 fill text frames with the CTFramesetterCreateFrame call.
 
-    @param      string
-                The run with which you want to construct the framesetter
-                object with.
+    @param      attrString
+                The attributed string to construct the framesetter with.
 
-    @result     This function will return a reference to a CTFramesetter if
-                the call was successful. Otherwise, it will return NULL.
+    @result     This function will return a reference to a CTFramesetter object.
 */
 
 CTFramesetterRef CTFramesetterCreateWithAttributedString(
-    CFAttributedStringRef string ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CFAttributedStringRef attrString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */

```