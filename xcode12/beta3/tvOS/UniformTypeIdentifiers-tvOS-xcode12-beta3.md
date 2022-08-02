# UniformTypeIdentifiers.framework
https://github.com/xamarin/xamarin-macios/pull/9181

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h	2020-07-01 15:12:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h	2020-07-16 19:34:29.000000000 -0400
@@ -1062,6 +1062,15 @@
 */
 UT_EXPORT UTType *const UTTypeZIP NS_REFINED_FOR_SWIFT;
 
+/**
+	\brief An Apple Archive.
+
+	UTI: com.apple.archive
+
+	conforms to: public.data, public.archive
+*/
+UT_EXPORT UTType *const UTTypeAppleArchive NS_REFINED_FOR_SWIFT;
+
 #pragma mark - Document types
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTDefines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTDefines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTDefines.h	2020-07-01 15:08:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTDefines.h	2020-07-16 19:34:29.000000000 -0400
@@ -22,7 +22,7 @@
 #endif // !defined(UT_EXPORT_CLASS)
 
 #if !defined(UT_AVAILABLE_BEGIN)
-	#define UT_AVAILABLE_BEGIN API_AVAILABLE_BEGIN(macos(10.16), macCatalyst(14.0), ios(14.0), watchos(7.0), tvos(14.0))
+	#define UT_AVAILABLE_BEGIN API_AVAILABLE_BEGIN(macos(11.0), macCatalyst(14.0), ios(14.0), watchos(7.0), tvos(14.0))
 #endif // !defined(UT_AVAILABLE_BEGIN)
 #if !defined(UT_AVAILABLE_END)
 	#define UT_AVAILABLE_END API_AVAILABLE_END

```