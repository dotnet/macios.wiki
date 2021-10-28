#CFNetwork.framework

``` diff
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFFTPStream.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFFTPStream.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFFTPStream.h	2021-09-10 05:45:32.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFFTPStream.h	2021-10-22 20:13:47.000000000 -0400
@@ -313,7 +313,7 @@
  *  
  *  Result:
  *	A pointer to the CF read stream created, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	read stream.
  *  
  */
@@ -353,7 +353,7 @@
  *	parsed:
  *	  A pointer to a CFDictionary pointer.  The dictionary holds the
  *	  extracted resource information.  When parsing fails, a NULL
- *	  pointer will be returned.  It is caller's responsibilty to
+ *	  pointer will be returned.  It is caller's responsibility to
  *	  release the memory allocated for the dictionary.
  *  
  *  Result:
@@ -395,7 +395,7 @@
  *  
  *  Result:
  *	A pointer to the CF write stream created, or NULL if failed. It
- *	is caller's responsibilty to release the memory allocated for the
+ *	is caller's responsibility to release the memory allocated for the
  *	write stream.
  *  
  */
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPAuthentication.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPAuthentication.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPAuthentication.h	2021-09-10 05:45:33.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPAuthentication.h	2021-10-22 20:33:10.000000000 -0400
@@ -283,7 +283,7 @@
  *	
  *	error:
  *	  Reference to a CFStreamError which will be populated with the
- *	  error information should one occurr during the application of
+ *	  error information should one occur during the application of
  *	  the credentials. Pass NULL if not interested in the failure
  *	  reason.  The error domain will be kCFStreamErrorDomainHTTP, and
  *	  the error code will be one of those define in CFHTTPStream.h or
@@ -331,7 +331,7 @@
  *	
  *	error:
  *	  Reference to a CFStreamError which will be populated with the
- *	  error information should one occurr during the application of
+ *	  error information should one occur during the application of
  *	  the credentials. Pass NULL if not interested in the failure
  *	  reason.  The error domain will be kCFStreamErrorDomainHTTP, and
  *	  the error code will be one of those define in CFHTTPStream.h or
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h	2021-09-10 05:45:33.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h	2021-10-22 20:33:09.000000000 -0400
@@ -191,7 +191,7 @@
  *  
  *  Result:
  *	A pointer to the CFHTTPMessage created, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	message.
  *  
  */
@@ -230,7 +230,7 @@
  *  
  *  Result:
  *	A pointer to the CFHTTPMessage created, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	message.
  *  
  */
@@ -266,7 +266,7 @@
  *  
  *  Result:
  *	A pointer to the CFHTTPMessage created, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	message.
  *  
  */
@@ -297,7 +297,7 @@
  *  
  *  Result:
  *	A pointer to the CFHTTPMessage created, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	message.
  *  
  */
@@ -347,7 +347,7 @@
  *  
  *  Result:
  *	A pointer to a CFString, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the string.
+ *	responsibility to release the memory allocated for the string.
  *  
  */
 CFN_EXPORT CFStringRef 
@@ -371,7 +371,7 @@
  *  
  *  Result:
  *	A pointer to a CFData, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the data.
+ *	responsibility to release the memory allocated for the data.
  *  
  */
 CFN_EXPORT __nullable CFDataRef
@@ -423,7 +423,7 @@
  *  
  *  Result:
  *	A pointer to a CFString, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the string.
+ *	responsibility to release the memory allocated for the string.
  *  
  */
 CFN_EXPORT __nullable CFStringRef
@@ -447,7 +447,7 @@
  *  
  *  Result:
  *	A pointer to a CFDictionary, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the dictionary.
+ *	responsibility to release the memory allocated for the dictionary.
  *  
  */
 CFN_EXPORT __nullable CFDictionaryRef
@@ -543,7 +543,7 @@
  *  
  *  Discussion:
  *	Creates a self-contained copy of a CFHTTPMessage. This would be
- *	suitable for persistant storage or for transmitting over the
+ *	suitable for persistent storage or for transmitting over the
  *	network independently.
  *  
  *  Mac OS X threading:
@@ -552,11 +552,11 @@
  *  Parameters:
  *	
  *	request:
- *	  A pointer to the CFHTTPMessage to be seralized.
+ *	  A pointer to the CFHTTPMessage to be serialized.
  *  
  *  Result:
  *	A pointer to a CFData, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the data.
+ *	responsibility to release the memory allocated for the data.
  *  
  */
 CFN_EXPORT __nullable CFDataRef
@@ -583,7 +583,7 @@
  *  
  *  Result:
  *	A pointer to a CFURL, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the url.
+ *	responsibility to release the memory allocated for the url.
  *  
  */
 CFN_EXPORT __nullable CFURLRef
@@ -606,7 +606,7 @@
  *  
  *  Result:
  *	A pointer to a CFString, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the string.
+ *	responsibility to release the memory allocated for the string.
  *  
  */
 CFN_EXPORT __nullable CFStringRef
@@ -651,7 +651,7 @@
  *  
  *  Result:
  *	A pointer to a CFString, or NULL if failed. It is caller's
- *	responsibilty to release the memory allocated for the string.
+ *	responsibility to release the memory allocated for the string.
  *  
  */
 CFN_EXPORT Boolean 
@@ -708,7 +708,7 @@
  *  
  *  Result:
  *	A CFString indicating the status code, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	string.
  *  
  */
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPStream.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPStream.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPStream.h	2021-09-18 08:45:04.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPStream.h	2021-10-22 20:29:58.000000000 -0400
@@ -67,7 +67,7 @@
   kCFStreamErrorHTTPRedirectionLoop = -2,
 
   /*
-   * Could not retreive url for request/response.
+   * Could not retrieve url for request/response.
    */
   kCFStreamErrorHTTPBadURL	  = -3
 };
@@ -89,7 +89,7 @@
  *  Discussion:
  *	Stream property key, for copy operations. The response header
  *	value is the CFURL from the final request; will only differ from
- *	the URL in the original request if an autoredirection has
+ *	the URL in the original request if an auto-redirection has
  *	occurred.
  *  
  */
@@ -239,7 +239,7 @@
  *  
  *  Result:
  *	A pointer to the CF read stream created, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	read stream.
  *  
  */
@@ -258,7 +258,7 @@
  *	CFReadStreamCreateForHTTPRequest() when the body of the request
  *	is larger than you wish to be resident in memory.  Note that
  *	because streams cannot be reset, read streams created this way
- *	cannot have autoredirection enabled.  If the Content-Length
+ *	cannot have auto-redirection enabled.  If the Content-Length
  *	header is set in requestHeaders, it is assumed that the caller
  *	got the length right and that requestBody will report
  *	end-of-stream after precisely Content-Length bytes have been read
@@ -285,7 +285,7 @@
  *  
  *  Result:
  *	A pointer to the CF read stream created, or NULL if failed. It is
- *	caller's responsibilty to release the memory allocated for the
+ *	caller's responsibility to release the memory allocated for the
  *	read stream.
  *  
  */
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h	2021-09-09 16:46:02.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h	2021-10-21 17:42:14.000000000 -0400
@@ -50,12 +50,12 @@
 typedef CF_ENUM(int, CFNetDiagnosticStatusValues) {
 
   /*
-   * There is no status, but no error has occured
+   * There is no status, but no error has occurred
    */
   kCFNetDiagnosticNoErr	= 0,
 
   /*
-   * An error occured that prevented the call from completing
+   * An error occurred that prevented the call from completing
    */
   kCFNetDiagnosticErr = -66560L,
 
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h	2021-09-18 08:45:04.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h	2021-10-21 17:38:35.000000000 -0400
@@ -99,7 +99,7 @@
 typedef CF_ENUM(int, CFNetServicesError) {
 
   /*
-   * An error of unknown type has occured.
+   * An error of unknown type has occurred.
    */
   kCFNetServicesErrorUnknown	= -72000L,
 
@@ -418,7 +418,7 @@
  *	  dot (e.g. "_ftp._tcp").  The application protocol name should
  *	  be 14 characters or less, and should only contain lower-case
  *	  letters, digits, and hyphens.  New service types should be
- *	  registered at <htp://www.dns-sd.org/ServiceTypes.html>.  This
+ *	  registered at <http://www.dns-sd.org/ServiceTypes.html>.  This
  *	  value must be non-NULL.
  *	
  *	name:
@@ -618,7 +618,7 @@
  *	timeout:
  *	  CFTimeInterval representing the maximum amount of time to take
  *	  to perform the resolve.  If the resolve can not be performed
- *	  within this timeout, the function or callback will recieve a
+ *	  within this timeout, the function or callback will receive a
  *	  timeout error.  Values less than or equal to zero indicate an
  *	  infinite timeout.
  *	
@@ -867,7 +867,7 @@
  *  
  *  Result:
  *	CFDataRef containing the flattened form of the keys and values. 
- *	If the dictionary could not be flattend, NULL will be returned.
+ *	If the dictionary could not be flattened, NULL will be returned.
  *  
  */
 CFN_EXPORT __nullable CFDataRef
@@ -1226,7 +1226,7 @@
  *	Starts a search for domains.  The browser will either try to find
  *	"Browse" domains or will search for "Registration" domains.  If
  *	there is already an outstanding search, it will return FALSE.  In
- *	syncronous mode, this call blocks until the search is stopped. 
+ *	synchronous mode, this call blocks until the search is stopped.
  *	It will return FALSE if there is an error performing the search.
  *	It will return TRUE otherwise.  In asynchronous mode, this call
  *	will return TRUE or FALSE depending if the underlying network
@@ -1266,7 +1266,7 @@
  *  Discussion:
  *	Starts a search for a service type on the given domain.  If there
  *	is already an outstanding search, it will return FALSE.  In
- *	syncronous mode, this call blocks until the search is stopped. 
+ *	synchronous mode, this call blocks until the search is stopped.
  *	It will return FALSE if there is an error performing the search
  *	or if there is some other error.  It will return TRUE otherwise.
  *	In asynchronous mode, this call will return TRUE or FALSE
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h	2021-09-10 05:45:33.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h	2021-10-21 17:42:14.000000000 -0400
@@ -232,7 +232,8 @@
  *  Discussion:
  *	When an error of kCFNetServicesErrorDNSServiceFailure is
  *	returned, this key's value is set to a CFNumber containing the
- *	value returned from DNS; interret it using the values dns_sd.h
+ *	value returned from DNS; interpret it using the values in
+ *	<dns_sd.h>.
  *  
  */
 CFN_EXPORT const CFStringRef kCFDNSServiceFailureKey CF_AVAILABLE(10_5, 2_0);
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFProxySupport.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFProxySupport.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFProxySupport.h	2021-09-09 16:49:07.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFProxySupport.h	2021-10-21 17:42:14.000000000 -0400
@@ -128,7 +128,7 @@
  *	
  *	proxyList:
  *	  Upon success, the list of proxies returned by the
- *	  autoconfiguration script.  The list has the same format as
+ *	  auto-configuration script.  The list has the same format as
  *	  returned by CFProxyCopyProxiesForURL, above, except that no
  *	  entry may be of type kCFProxyTypeAutoConfigurationURL.  Note
  *	  that if the client wishes to keep this list, they must retain
@@ -143,7 +143,7 @@
  *  CFNetworkCopyProxiesForAutoConfigurationScript()
  *  
  *  Discussion:
- *	Synchronously executes the given proxy autoconfiguration script
+ *	Synchronously executes the given proxy auto-configuration script
  *	and returns a valid proxyList and NULL error upon success or a
  *	NULL proxyList and valid error on failure.
  *  
@@ -153,7 +153,7 @@
  *	  A CFString containing the code of the script to be executed.
  *	
  *	targetURL:
- *	  The URL that should be input in to the autoconfiguration script.
+ *	  The URL that should be input in to the auto-configuration script.
  *	
  *	error:
  *	  A return argument that will contain a valid error in case of
@@ -189,7 +189,7 @@
  *	  A CFString containing the code of the script to be executed.
  *	
  *	targetURL:
- *	  The URL that should be passed to the autoconfiguration script.
+ *	  The URL that should be passed to the auto-configuration script.
  *	
  *	cb:
  *	  A client callback to notify the caller of completion.
@@ -279,7 +279,7 @@
  *  
  *  Discussion:
  *	Key for the proxy's PAC script
- *	The value is a CFString that contains the full JavaScript soure text for the PAC file.
+ *	The value is a CFString that contains the full JavaScript source text for the PAC file.
  *  
  */
 CFN_EXPORT const CFStringRef kCFProxyAutoConfigurationJavaScriptKey CF_AVAILABLE(10_7, 3_0);
@@ -316,7 +316,7 @@
 	kCFProxyTypeHTTPS - the proxy is a tunneling proxy as used for HTTPS
 	kCFProxyTypeSOCKS - the proxy is a SOCKS proxy
 	kCFProxyTypeFTP - the proxy is an FTP proxy
-	kCFProxyTypeAutoConfigurationURL - the proxy is specified by a proxy autoconfiguration (PAC) file
+	kCFProxyTypeAutoConfigurationURL - the proxy is specified by a proxy auto-configuration (PAC) file
 */
 
 /*
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h	2021-09-18 08:45:04.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h	2021-10-22 20:13:48.000000000 -0400
@@ -187,7 +187,7 @@
  *  Discussion:
  *  Stream property value, for both set and copy operations.
  *  The value is a CFBooleanRef which indicates whether the connection
- *  is allowed to use the built-in celluar radios.  A value of kCFBooleanTrue 
+ *  is allowed to use the built-in cellular radios.  A value of kCFBooleanTrue
  *  disallows use of cellular interfaces.  kCFBooleanFalse (the default)
  *  allows use of cellular interfaces.
  *  
@@ -200,7 +200,7 @@
  *  Discussion:
  *  Stream property key for copy operations.  Returns a CFBooleanRef value
  *  of kCFBooleanTrue if the stream has connected using the built in cellular radios.
- *  It returns kCFBooleanFalse if the stream is conneceted over a non-cellular
+ *  It returns kCFBooleanFalse if the stream is connected over a non-cellular
  *  interface or has not yet established a connection.
  */
 CFN_EXPORT const CFStringRef kCFStreamPropertyConnectionIsCellular CF_AVAILABLE(10_8, 6_0);
@@ -224,7 +224,7 @@
  *  Discussion:
  *  Stream property key for copy operations.  Returns a CFBooleanRef value
  *  of kCFBooleanTrue if the stream has connected using an "expensive" interface.
- *  It returns kCFBooleanFalse if the stream is conneceted over an "inexpensive"
+ *  It returns kCFBooleanFalse if the stream is connected over an "inexpensive"
  *  interface.  If the connection has not been established yet NULL will be returned.
  */
 CFN_EXPORT const CFStringRef kCFStreamPropertyConnectionIsExpensive API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));

```