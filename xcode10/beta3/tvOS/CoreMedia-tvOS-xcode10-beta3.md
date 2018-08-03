#CoreMedia.framework
https://github.com/xamarin/xamarin-macios/pull/4567

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2018-06-14 08:50:02.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2018-06-29 12:41:43.000000000 -0400
@@ -139,6 +139,9 @@
     
 #pragma pack(push, 4)
 
+#define COREMEDIA_TRUE (1 && 1)
+#define COREMEDIA_FALSE (0 && 1)
+
 #if TARGET_OS_MAC
 	#define CM_EXPORT extern
 	#define VT_EXPORT extern
@@ -160,40 +163,68 @@
 #endif
 
 #ifndef COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION
-#define COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION 1
+#define COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION COREMEDIA_TRUE
 #endif
 
 #if ! COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
 #else
-#if (TARGET_OS_OSX || TARGET_OS_WINDOWS) && TARGET_CPU_X86_64
+#if (TARGET_OS_OSX || 0 || TARGET_OS_WINDOWS) && TARGET_CPU_X86_64
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
 #else
 	typedef uintptr_t CMBaseClassVersion, CMStructVersion;
 #endif
 #endif
 
-#define COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS	(__cplusplus && __cplusplus >= 201103L && (__has_extension(cxx_strong_enums) || __has_feature(objc_fixed_enum))) || (!__cplusplus && __has_feature(objc_fixed_enum))
+#if (__cplusplus && __cplusplus >= 201103L && (__has_extension(cxx_strong_enums) || __has_feature(objc_fixed_enum))) || (!__cplusplus && __has_feature(objc_fixed_enum))
+#define COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS COREMEDIA_TRUE
+#else
+#define COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS COREMEDIA_FALSE
+#endif
 
 #if (TARGET_OS_IPHONE || TARGET_OS_MAC) && defined(__has_feature)
 #if __has_feature(nullability)
-	#define COREMEDIA_DECLARE_NULLABILITY 1
+	#define COREMEDIA_DECLARE_NULLABILITY COREMEDIA_TRUE
 #endif
 #if __has_feature(assume_nonnull)
-	#define COREMEDIA_DECLARE_NULLABILITY_BEGIN_END 1
+	#define COREMEDIA_DECLARE_NULLABILITY_BEGIN_END COREMEDIA_TRUE
 #endif
 #if __has_feature(objc_bridge_id)
-	#define COREMEDIA_DECLARE_BRIDGED_TYPES 1
+	#define COREMEDIA_DECLARE_BRIDGED_TYPES COREMEDIA_TRUE
 #endif
 #if __has_feature(attribute_cf_returns_retained)
-	#define COREMEDIA_DECLARE_RETURNS_RETAINED 1
+	#define COREMEDIA_DECLARE_RETURNS_RETAINED COREMEDIA_TRUE
 #endif
 #if __has_feature(attribute_cf_returns_on_parameters)
-	#define COREMEDIA_DECLARE_RETURNS_RETAINED_ON_PARAMETERS 1
-	#define COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS 1
+	#define COREMEDIA_DECLARE_RETURNS_RETAINED_ON_PARAMETERS COREMEDIA_TRUE
+	#define COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS COREMEDIA_TRUE
 #endif
 #endif // (TARGET_OS_IPHONE || TARGET_OS_MAC) && defined(__has_feature)
 
+#ifndef COREMEDIA_DECLARE_NULLABILITY
+#define COREMEDIA_DECLARE_NULLABILITY COREMEDIA_FALSE
+#endif
+
+#ifndef COREMEDIA_DECLARE_NULLABILITY_BEGIN_END
+#define COREMEDIA_DECLARE_NULLABILITY_BEGIN_END COREMEDIA_FALSE
+#endif
+
+#ifndef COREMEDIA_DECLARE_BRIDGED_TYPES
+#define COREMEDIA_DECLARE_BRIDGED_TYPES COREMEDIA_FALSE
+#endif
+
+#ifndef COREMEDIA_DECLARE_RETURNS_RETAINED
+#define COREMEDIA_DECLARE_RETURNS_RETAINED COREMEDIA_FALSE
+#endif
+
+#ifndef COREMEDIA_DECLARE_RETURNS_RETAINED_ON_PARAMETERS
+#define COREMEDIA_DECLARE_RETURNS_RETAINED_ON_PARAMETERS COREMEDIA_FALSE
+#endif
+
+#ifndef COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS
+#define COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS COREMEDIA_FALSE
+#endif
+
 #if COREMEDIA_DECLARE_NULLABILITY
 #define CM_NULLABLE __nullable
 #define CM_NONNULL __nonnull
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes	2018-06-13 02:10:11.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes	2018-06-27 00:10:04.000000000 -0400
@@ -264,6 +264,19 @@
   SwiftName: "CMMemoryPoolFlush(_:)"
 - Name: CMMemoryPoolInvalidate
   SwiftName: "CMMemoryPoolInvalidate(_:)"
+#pragma mark .. CMMetadata
+- Name: CMMetadataCreateIdentifierForKeyAndKeySpace
+  SwiftName: "CMMetadataCreateIdentifierForKeyAndKeySpace(allocator:key:keySpace:identifierOut:)"
+- Name: CMMetadataCreateKeyFromIdentifier
+  SwiftName: "CMMetadataCreateKeyFromIdentifier(allocator:identifier:keyOut:)"
+- Name: CMMetadataCreateKeyFromIdentifierAsCFData
+  SwiftName: "CMMetadataCreateKeyFromIdentifierAsCFData(allocator:identifier:keyOut:)"
+- Name: CMMetadataCreateKeySpaceFromIdentifier
+  SwiftName: "CMMetadataCreateKeySpaceFromIdentifier(allocator:identifier:keySpaceOut:)"
+- Name: CMMetadataDataTypeRegistryRegisterDataType
+  SwiftName: "CMMetadataDataTypeRegistryRegisterDataType(_:description:conformingDataTypes:)"
+- Name: CMMetadataDataTypeRegistryDataTypeConformsToDataType
+  SwiftName: "CMMetadataDataTypeRegistryDataTypeConformsToDataType(_:conformsTo:)"
 #pragma mark .. CMSampleBuffer
 - Name: CMSampleBufferCreate
   SwiftName: "CMSampleBufferCreate(allocator:dataBuffer:dataReady:makeDataReadyCallback:refcon:formatDescription:sampleCount:sampleTimingEntryCount:sampleTimingArray:sampleSizeEntryCount:sampleSizeArray:sampleBufferOut:)"
@@ -422,6 +435,12 @@
   SwiftName: "CMTimebaseSetTimerDispatchSourceNextFireTime(_:timerSource:fireTime:flags:)"
 - Name: CMTimebaseSetTimerDispatchSourceToFireImmediately
   SwiftName: "CMTimebaseSetTimerDispatchSourceToFireImmediately(_:timerSource:)"
+- Name: CMSyncGetRelativeRate
+  SwiftName: "CMSyncGetRelativeRate(_:relativeTo:)"
+- Name: CMSyncGetRelativeRateAndAnchorTime
+  SwiftName: "CMSyncGetRelativeRateAndAnchorTime(_:relativeTo:relativeRateOut:anchorTimeOut:relativeToAnchorTimeOut:)"
+- Name: CMSyncConvertTime
+  SwiftName: "CMSyncConvertTime(_:from:to:)"
 - Name: CMTimebaseNotificationBarrier
   SwiftName: "CMTimebaseNotificationBarrier(_:)"
 #pragma mark .. CMSimpleQueue
@@ -484,7 +503,7 @@
 - Name: CMTimeRangeGetUnion
   SwiftName: "CMTimeRangeGetUnion(_:otherRange:)"
 - Name: CMTimeRangeGetIntersection
-  SwiftName: "CMTimeRangeGetIntersection(_:_otherRange:)"
+  SwiftName: "CMTimeRangeGetIntersection(_:otherRange:)"
 - Name: CMTimeRangeContainsTime
   SwiftName: "CMTimeRangeContainsTime(_:time:)"
 - Name: CMTimeRangeContainsTimeRange
@@ -860,6 +879,19 @@
     SwiftName: "CMMemoryPoolFlush(_:)"
   - Name: CMMemoryPoolInvalidate
     SwiftName: "CMMemoryPoolInvalidate(_:)"
+#pragma mark .. CMMetadata (v4)
+  - Name: CMMetadataCreateIdentifierForKeyAndKeySpace
+    SwiftName: "CMMetadataCreateIdentifierForKeyAndKeySpace(_:_:_:_:)"
+  - Name: CMMetadataCreateKeyFromIdentifier
+    SwiftName: "CMMetadataCreateKeyFromIdentifier(_:_:_:)"
+  - Name: CMMetadataCreateKeyFromIdentifierAsCFData
+    SwiftName: "CMMetadataCreateKeyFromIdentifierAsCFData(_:_:_:)"
+  - Name: CMMetadataCreateKeySpaceFromIdentifier
+    SwiftName: "CMMetadataCreateKeySpaceFromIdentifier(_:_:_:)"
+  - Name: CMMetadataDataTypeRegistryRegisterDataType
+    SwiftName: "CMMetadataDataTypeRegistryRegisterDataType(_:_:_:)"
+  - Name: CMMetadataDataTypeRegistryDataTypeConformsToDataType
+    SwiftName: "CMMetadataDataTypeRegistryDataTypeConformsToDataType(_:_:)"
 #pragma mark .. CMSampleBuffer (v4)
   - Name: CMSampleBufferCreate
     SwiftName: "CMSampleBufferCreate(_:_:_:_:_:_:_:_:_:_:_:_:)"
@@ -1046,6 +1078,12 @@
     SwiftName: "CMTimebaseSetTimerDispatchSourceNextFireTime(_:_:_:_:)"
   - Name: CMTimebaseSetTimerDispatchSourceToFireImmediately
     SwiftName: "CMTimebaseSetTimerDispatchSourceToFireImmediately(_:_:)"
+  - Name: CMSyncGetRelativeRate
+    SwiftName: "CMSyncGetRelativeRate(_:_:)"
+  - Name: CMSyncGetRelativeRateAndAnchorTime
+    SwiftName: "CMSyncGetRelativeRateAndAnchorTime(_:_:_:_:_:)"
+  - Name: CMSyncConvertTime
+    SwiftName: "CMSyncConvertTime(_:_:_:)"
   - Name: CMTimebaseNotificationBarrier
     SwiftName: "CMTimebaseNotificationBarrier(_:)"
 #pragma mark .. CMTime (v4)

```