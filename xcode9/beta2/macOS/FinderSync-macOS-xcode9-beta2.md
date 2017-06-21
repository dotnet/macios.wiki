#FinderSync.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2017-05-20 00:48:45.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2017-06-14 20:25:21.000000000 -0400
@@ -79,13 +79,18 @@
 
 /* Collaboration, starting in macOS 10.13.
 */
-- (NSArray <NSFileProviderMessageInterfaceName> *)supportedMessageInterfaceNamesForItemWithURL:(NSURL *)itemURL;
+#if !defined(HAS_FSE_COLLABORATION_V2) || HAS_FSE_COLLABORATION_V2
+- (NSArray <NSFileProviderServiceName> *)supportedServiceNamesForItemWithURL:(NSURL *)itemURL;
+- (nullable NSXPCListenerEndpoint *)makeListenerEndpointForServiceName:(NSFileProviderServiceName)serviceName andReturnError:(NSError * _Nullable __autoreleasing *)error;
+#endif
 
-- (Protocol *)protocolForMessageInterface:(NSFileProviderMessageInterface *)messageInterface;
+- (void)valuesForAttributes:(NSArray<NSURLResourceKey> *)attributes forItemWithURL:(NSURL *)itemURL completion:(void(^)(NSDictionary<NSURLResourceKey, id> *, NSError * _Nullable))completion;
 
+// Collaboration V1 (deprecated, will be removed before High Sierra ships)
+- (NSArray <NSFileProviderMessageInterfaceName> *)supportedMessageInterfaceNamesForItemWithURL:(NSURL *)itemURL;
+- (Protocol *)protocolForMessageInterface:(NSFileProviderMessageInterface *)messageInterface;
 - (id)exportedObjectForMessageInterface:(NSFileProviderMessageInterface *)messageInterface itemURL:(NSURL *)itemURL error:(NSError **)error;
 
-- (void)valuesForAttributes:(NSArray<NSURLResourceKey> *)attributes forItemWithURL:(NSURL *)itemURL completion:(void(^)(NSDictionary<NSURLResourceKey, id> *, NSError * _Nullable))completion;
 @end
 
 /* The extension's NSExtensionPrincipalClass must be a subclass of FIFinderSync.

```