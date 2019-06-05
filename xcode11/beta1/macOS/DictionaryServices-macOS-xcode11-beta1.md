#DictionaryServices.framework

``` diff
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/DictionaryServices.framework/Headers/DictionaryServices.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/DictionaryServices.framework/Headers/DictionaryServices.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/DictionaryServices.framework/Headers/DictionaryServices.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/DictionaryServices.framework/Headers/DictionaryServices.h	2019-05-18 17:49:33.000000000 -0700
@@ -39,8 +39,7 @@
 				The result range can be used as an input parameter of DCSCopyTextDefinition()
 				and HIDictionaryWindowShow() in Carbon framework.
 */
-extern CFRange DCSGetTermRangeInString( DCSDictionaryRef __nullable dictionary, CFStringRef textString, CFIndex offset )
- AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+extern CFRange DCSGetTermRangeInString( DCSDictionaryRef __nullable dictionary, CFStringRef textString, CFIndex offset ) API_AVAILABLE(macos(10.5), ios(5.0));
 
 /*!
 	@function	DCSCopyTextDefinition
@@ -53,8 +52,7 @@
 				Range of the target word or phrase in textString
 	@result		Returns a definition of the specified term in range in plain text
 */
-extern CFStringRef __nullable DCSCopyTextDefinition( DCSDictionaryRef __nullable dictionary, CFStringRef textString, CFRange range )
- AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER;
+extern CFStringRef __nullable DCSCopyTextDefinition( DCSDictionaryRef __nullable dictionary, CFStringRef textString, CFRange range ) API_AVAILABLE(macos(10.5), ios(5.0));
 
 CF_ASSUME_NONNULL_END
 CF_EXTERN_C_END

```