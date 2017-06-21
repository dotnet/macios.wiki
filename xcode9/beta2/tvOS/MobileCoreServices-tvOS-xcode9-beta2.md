#MobileCoreServices.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h	2017-05-20 02:03:26.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MobileCoreServices.framework/Headers/UTCoreTypes.h	2017-06-14 00:28:38.000000000 -0400
@@ -51,7 +51,9 @@
  *  kUTTypeContent
  *
  *    base type for anything containing user-viewable document content
- *    (documents, pasteboard data, and document packages)
+ *    (documents, pasteboard data, and document packages.) Types describing
+ *    files or packages must also conform to kUTTypeData or kUTTypePackage
+ *    in order for the system to bind documents to them.
  *
  *    UTI: public.content
  *

```