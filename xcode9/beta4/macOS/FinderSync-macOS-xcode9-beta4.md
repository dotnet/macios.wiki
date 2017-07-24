#FinderSync.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2017-06-30 00:37:53.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2017-07-13 23:49:22.000000000 -0400
@@ -79,18 +79,11 @@
 
 /* Collaboration, starting in macOS 10.13.
 */
-#if !defined(HAS_FSE_COLLABORATION_V2) || HAS_FSE_COLLABORATION_V2
 - (NSArray <NSFileProviderServiceName> *)supportedServiceNamesForItemWithURL:(NSURL *)itemURL;
 - (nullable NSXPCListenerEndpoint *)makeListenerEndpointForServiceName:(NSFileProviderServiceName)serviceName itemURL:(NSURL *)itemURL andReturnError:(NSError * _Nullable __autoreleasing *)error;
-#endif
 
 - (void)valuesForAttributes:(NSArray<NSURLResourceKey> *)attributes forItemWithURL:(NSURL *)itemURL completion:(void(^)(NSDictionary<NSURLResourceKey, id> *, NSError * _Nullable))completion;
 
-// Collaboration V1 (deprecated, will be removed before High Sierra ships)
-- (NSArray <NSFileProviderMessageInterfaceName> *)supportedMessageInterfaceNamesForItemWithURL:(NSURL *)itemURL;
-- (Protocol *)protocolForMessageInterface:(NSFileProviderMessageInterface *)messageInterface;
-- (id)exportedObjectForMessageInterface:(NSFileProviderMessageInterface *)messageInterface itemURL:(NSURL *)itemURL error:(NSError **)error;
-
 @end
 
 /* The extension's NSExtensionPrincipalClass must be a subclass of FIFinderSync.

```