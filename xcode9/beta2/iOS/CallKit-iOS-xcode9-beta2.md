#CallKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXError.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXError.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXError.h	2017-05-19 23:15:56.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CXError.h	2017-06-09 21:09:49.000000000 -0400
@@ -46,8 +46,8 @@
     CXErrorCodeCallDirectoryManagerErrorDuplicateEntries = 4,
     CXErrorCodeCallDirectoryManagerErrorMaximumEntriesExceeded = 5,
     CXErrorCodeCallDirectoryManagerErrorExtensionDisabled = 6,
-    CXErrorCodeCallDirectoryManagerErrorCurrentlyLoading = 7,
-    CXErrorCodeCallDirectoryManagerErrorUnexpectedIncrementalRemoval = 8,
+    CXErrorCodeCallDirectoryManagerErrorCurrentlyLoading API_AVAILABLE(ios(10.3)) = 7,
+    CXErrorCodeCallDirectoryManagerErrorUnexpectedIncrementalRemoval API_AVAILABLE(ios(11.0)) = 8,
 } API_AVAILABLE(ios(10.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.apinotes /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.apinotes
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.apinotes	2017-05-19 23:15:56.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CallKit.framework/Headers/CallKit.apinotes	2017-06-09 21:09:49.000000000 -0400
@@ -5,14 +5,6 @@
   Properties:
   - Name: 'supportedHandleTypes'
     SwiftPrivate: true
-- Name: CXCallController
-  Methods:
-  - Selector: 'requestTransactionWithActions:completion:'
-    SwiftName: requestTransaction(actions:completion:)
-    MethodKind: Instance
-  - Selector: 'requestTransactionWithAction:completion:'
-    SwiftName: requestTransaction(action:completion:)
-    MethodKind: Instance
 Tags:
 - Name: CXErrorCode
   NSErrorDomain: CXErrorDomain

```