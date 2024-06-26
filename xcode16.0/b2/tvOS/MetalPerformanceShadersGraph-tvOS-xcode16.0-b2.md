#MetalPerformanceShadersGraph.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphExecutable.h /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphExecutable.h
--- /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphExecutable.h	2024-05-30 05:56:17
+++ /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphExecutable.h	2024-06-15 12:34:10
@@ -223,7 +223,7 @@
 ///   - compilationDescriptor: Compilation descriptor to be used to specialize, since the executable was created with a compilationDescriptor already this one overrides those settings to the extent it can.
 -(instancetype) initWithCoreMLPackageAtURL:(NSURL *)coreMLPackageURL
                      compilationDescriptor:(MPSGraphCompilationDescriptor * _Nullable) compilationDescriptor
-MPS_SWIFT_NAME( init(package:descriptor:) )
+MPS_SWIFT_NAME( init(coreMLPackageAtURL:descriptor:) )
 MPS_AVAILABLE_STARTING(macos(15.0), ios(18.0), tvos(18.0));
 
 @end

```