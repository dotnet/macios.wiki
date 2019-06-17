#Foundation.framework

``` diff
diff -ruN /tmp/67513-15552/Foundation.framework/Headers/Foundation.apinotes /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes
--- /tmp/67513-15552/Foundation.framework/Headers/Foundation.apinotes	2019-05-19 21:35:37.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2019-06-08 18:14:14.000000000 -0400
@@ -1255,6 +1255,8 @@
   SwiftName: URLCache.StoragePolicy
 - Name: NSURLCredentialPersistence
   SwiftName: URLCredential.Persistence
+- Name: NSURLErrorNetworkUnavailableReason
+  Availability: nonswift
 - Name: NSURLRequestCachePolicy
   SwiftName: NSURLRequest.CachePolicy
 - Name: NSURLRequestNetworkServiceType
diff -ruN /tmp/67513-15552/Foundation.framework/Headers/NSURLError.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLError.h
--- /tmp/67513-15552/Foundation.framework/Headers/NSURLError.h	2019-06-17 14:08:01.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLError.h	2019-06-08 17:04:44.000000000 -0400
@@ -90,7 +90,7 @@
 {
     NSURLErrorNetworkUnavailableReasonCellular =    0,
     NSURLErrorNetworkUnavailableReasonExpensive =   1,
-    NSURLErrorNetworkUnavailableReasonConstrained  = 2,
+    NSURLErrorNetworkUnavailableReasonConstrained = 2,
 } API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
 /*!
diff -ruN /tmp/67513-15552/Foundation.framework/Headers/NSURLRequest.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h
--- /tmp/67513-15552/Foundation.framework/Headers/NSURLRequest.h	2019-06-17 14:08:01.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h	2019-06-14 02:37:32.000000000 -0400
@@ -301,6 +301,22 @@
  */
 @property (readonly) BOOL allowsCellularAccess  API_AVAILABLE(macos(10.8), ios(6.0), watchos(2.0), tvos(9.0));
 
+/*!
+ @abstract returns whether a connection created with this request is allowed to use
+ network interfaces which have been marked as expensive.
+ @result YES if the receiver is allowed to use an interface marked as expensive to
+ satify the request, NO otherwise.
+ */
+@property (readonly) BOOL allowsExpensiveNetworkAccess API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*!
+ @abstract returns whether a connection created with this request is allowed to use
+ network interfaces which have been marked as constrained.
+ @result YES if the receiver is allowed to use an interface marked as constrained to
+ satify the request, NO otherwise.
+ */
+@property (readonly) BOOL allowsConstrainedNetworkAccess API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 @end
 
 
@@ -390,6 +406,22 @@
  */
 @property BOOL allowsCellularAccess API_AVAILABLE(macos(10.8), ios(6.0), watchos(2.0), tvos(9.0));
 
+/*!
+ @abstract sets whether a connection created with this request is allowed to use
+ network interfaces which have been marked as expensive.
+ @discussion NO if the receiver should not be allowed to use an interface marked as expensive to
+ satify the request, YES otherwise.
+ */
+@property BOOL allowsExpensiveNetworkAccess API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*!
+ @abstract sets whether a connection created with this request is allowed to use
+ network interfaces which have been marked as constrained.
+ @discussion NO if the receiver should not be allowed to use an interface marked as constrained to
+ satify the request, YES otherwise.
+ */
+@property BOOL allowsConstrainedNetworkAccess API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 @end
 
 
diff -ruN /tmp/67513-15552/Foundation.framework/Headers/NSURLSession.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h
--- /tmp/67513-15552/Foundation.framework/Headers/NSURLSession.h	2019-06-17 14:08:01.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h	2019-06-13 23:50:40.000000000 -0400
@@ -875,8 +875,9 @@
  * earliestBeginDate property set may become stale and require alteration prior
  * to starting the network load.
  *
- * If a new request is specified, the allowsCellularAccess property from the
- * new request will not be used; the allowsCellularAccess property from the
+ * If a new request is specified, the allowsExpensiveNetworkAccess,
+ * allowsContrainedNetworkAccess, and allowsCellularAccess properties
+ * from the new request will not be used; the properties from the
  * original request will continue to be used.
  *
  * Canceling the task is equivalent to calling the task's cancel method; the

```