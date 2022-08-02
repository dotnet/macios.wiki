# CoreML.framework
https://github.com/xamarin/xamarin-macios/pull/9411

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h	2020-07-30 08:15:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelCollection.h	2020-08-13 13:18:20.000000000 -0400
@@ -20,12 +20,15 @@
 ML_EXPORT
 @interface MLModelCollection : NSObject
 
-/// The identifier of the model collection you want to access, as configured in CloudKit. This parameter must not be nil.
-@property (readonly, nonatomic) NSString *identifier;
+/// The identifier of the model collection you want to access, as configured in the Core ML Model Deployment dashboard.
+@property (readonly, nonatomic, copy) NSString *identifier;
 
 /// Information about the models downloaded in the collection, or an empty dictionary if the collection has not been downloaded.
 @property (readonly, nonatomic, copy) NSDictionary<NSString *, MLModelCollectionEntry *> *entries;
 
+/// The identifier for the currently downloaded deployment, corresponding to a recent deployment on the Core ML Model Deployment dashboard.
+@property (readonly, nonatomic, copy) NSString *deploymentID;
+
 /*!
   Request access to a model collection. If the collection is not downloaded on the device, it is requested
   from Core ML Model Deployment.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2020-07-30 08:15:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModelError.h	2020-08-13 07:35:48.000000000 -0400
@@ -81,20 +81,12 @@
     */
     MLModelErrorParameters API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) = 7,
 
-    /*!  Core ML throws/returns this error when the framework encounters an error in the model
-      encryption subsystem.
-
-      Since only the CoreML model compiler performs the encryption, the client should not get this
-      error.
-    */
-    MLModelErrorModelEncryption API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 8,
-
     /*!  Core ML throws/returns this error when the framework fails to download the model decryption
       key.
 
       The typical cause for this error is a network connection issue to the key server.
     */
-    MLModelErrorModelKeyFetch API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 9,
+    MLModelErrorModelDecryptionKeyFetch API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 8,
 
     /*!  Core ML throws/returns this error when the framework encounters an error in the model
       decryption subsystem.
@@ -105,7 +97,7 @@
       For example, a model loading method will throw/return the error when it uses incorrect model
       decryption key.
     */
-    MLModelErrorModelDecryption API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+    MLModelErrorModelDecryption API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 9,
 
     /*!  Core ML throws/returns this error when the framework encounters an error in the model
       collection deployment subsystem.
@@ -113,7 +105,7 @@
       The typical cause for this error is the network connectability issue to the model deployment
       server.
     */
-    MLModelErrorModelCollection API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
+    MLModelErrorModelCollection API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
 } API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 NS_ASSUME_NONNULL_END

```