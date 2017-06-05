#QuickLook.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLGenerator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLGenerator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLGenerator.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLGenerator.h	2017-05-18 21:12:06.000000000 -0400
@@ -318,7 +318,7 @@
 /*!
  *      @function QLPreviewRequestSetDocumentObject
  *      @abstract Store some object in preview request.
- *      @param thumbnail The preview request.
+ *      @param preview The preview request.
  *      @param object The object representing the document
  *      @param callbacks Callbacks to retain/release/etc. the object.
  *      @discussion You can only call this function once per request.

```