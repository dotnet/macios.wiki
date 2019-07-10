# Foundation.framework
https://github.com/xamarin/xamarin-macios/pull/6538

``` diff
diff -ruN /tmp/59035-583/Foundation.framework/Headers/NSURLRequest.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h
--- /tmp/59035-583/Foundation.framework/Headers/NSURLRequest.h	2019-06-17 14:07:01.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h	2019-06-14 02:37:32.000000000 -0400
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
 
 
```