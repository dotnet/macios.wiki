#WebKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKContentWorld.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKContentWorld.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKContentWorld.h	2020-08-21 13:00:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKContentWorld.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,77 +0,0 @@
-/*
- * Copyright (C) 2020 Apple Inc. All rights reserved.
- *
- * Redistribution and use in source and binary forms, with or without
- * modification, are permitted provided that the following conditions
- * are met:
- * 1. Redistributions of source code must retain the above copyright
- *    notice, this list of conditions and the following disclaimer.
- * 2. Redistributions in binary form must reproduce the above copyright
- *    notice, this list of conditions and the following disclaimer in the
- *    documentation and/or other materials provided with the distribution.
- *
- * THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
- * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
- * THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
- * PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
- * BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
- * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
- * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
- * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
- * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
- * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
- * THE POSSIBILITY OF SUCH DAMAGE.
- */
-
-#import <WebKit/WKFoundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*! @abstract A WKContentWorld object allows you to separate your application's interaction with content displayed in a WKWebView into different roles that cannot interfere with one another.
-@discussion WKContentWorld objects should be treated as namespaces. This is useful for keeping your application's web content environment separate from the environment of the web page content itself,
-as well as managing multiple different environments within your own application.
-For example:
-- If you have complex scripting logic to bridge your web content to your application but your web content also has complex scripting libraries of its own,
-  you avoid possible conflicts by using a client WKContentWorld.
-- If you are writing a general purpose web browser that supports JavaScript extensions, you would use a different client WKContentWorld for each extension.
-
-Since a WKContentWorld object is a namespace it does not contain any data itself.
-For example:
-- If you store a variable in JavaScript in the scope of a particular WKContentWorld while viewing a particular web page document, after navigating to a new document that variable will be gone.
-- If you store a variable in JavaScript in the scope of a particular WKContentWorld in one WKWebView, that variable will not exist in the same world in another WKWebView.
-*/
-WK_EXTERN API_AVAILABLE(macos(11.0), ios(14.0))
-@interface WKContentWorld : NSObject
-
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
-
-/*! @abstract Retrieve the main world that page content itself uses.
-@discussion When interacting with page content in a WKWebView using the page content world you can disrupt the operation of page content (e.g. by conflicting with variable names in JavaScript set by the web page content itself).
-*/
-@property (class, nonatomic, readonly) WKContentWorld *pageWorld;
-
-/*! @abstract Retrieve the default world for API client use.
-@discussion When using a content world different from the page content world you can still manipulate the DOM and built-in DOM APIs but without conflicting with other aspects of the page content (e.g. JavaScript from the web page content itself)
-Repeated calls will retrieve the same WKContentWorld instance.
-*/
-@property (class, nonatomic, readonly) WKContentWorld *defaultClientWorld;
-
-/*! @abstract Retrieves a named content world for API client use.
-@param name The name of the WKContentWorld to retrieve.
-@discussion When using a content world different from the page content world you can still manipulate the DOM and built-in DOM APIs but without conflicting with other aspects of the page content (e.g. JavaScript from the web page content itself)
-As long as a particular named WKContentWorld instance has not been deallocated, repeated calls with the same name will retrieve that same WKContentWorld instance.
-Each named content world is distinct from all other named content worlds, the defaultClientWorld, and the pageWorld.
-The name can be used to keep distinct worlds identifiable anywhere a world might be surfaced in a user interface. For example, the different worlds used in your application will be surfaced by name in the WebKit Web Inspector.
-*/
-+ (WKContentWorld *)worldWithName:(NSString *)name NS_SWIFT_NAME(world(name:));
-
-/*! @abstract The name of the WKContentWorld
-@discussion The pageWorld and defaultClientWorld instances will have a nil name.
-All other instances will have the non-nil name they were accessed by.
-*/
-@property (nullable, nonatomic, readonly, copy) NSString *name;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKError.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKError.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKError.h	2020-08-21 12:56:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKError.h	2020-08-10 13:40:40.000000000 -0400
@@ -45,8 +45,6 @@
  @constant WKErrorContentRuleListStoreVersionMismatch  Indicates that the WKUserContentRuleList version did not match the latest.
  @constant WKErrorAttributedStringContentFailedToLoad  Indicates that the attributed string content failed to load.
  @constant WKErrorAttributedStringContentLoadTimedOut  Indicates that loading attributed string content timed out.
- @constant WKErrorNavigationAppBoundDomain  Indicates that a navigation failed due to an app-bound domain restriction.
- @constant WKErrorJavaScriptAppBoundDomain  Indicates that JavaScript execution failed due to an app-bound domain restriction.
  */
 typedef NS_ENUM(NSInteger, WKErrorCode) {
     WKErrorUnknown = 1,
@@ -60,9 +58,6 @@
     WKErrorContentRuleListStoreVersionMismatch API_AVAILABLE(macos(10.13), ios(11.0)),
     WKErrorAttributedStringContentFailedToLoad API_AVAILABLE(macos(10.15), ios(13.0)),
     WKErrorAttributedStringContentLoadTimedOut API_AVAILABLE(macos(10.15), ios(13.0)),
-    WKErrorJavaScriptInvalidFrameTarget API_AVAILABLE(macos(11.0), ios(14.0)),
-    WKErrorNavigationAppBoundDomain API_AVAILABLE(macos(11.0), ios(14.0)),
-    WKErrorJavaScriptAppBoundDomain API_AVAILABLE(macos(11.0), ios(14.0)),
 } API_AVAILABLE(macos(10.10), ios(8.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindConfiguration.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindConfiguration.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindConfiguration.h	2020-08-13 13:17:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,51 +0,0 @@
-/*
-* Copyright (C) 2019-2020 Apple Inc. All rights reserved.
-*
-* Redistribution and use in source and binary forms, with or without
-* modification, are permitted provided that the following conditions
-* are met:
-* 1. Redistributions of source code must retain the above copyright
-*    notice, this list of conditions and the following disclaimer.
-* 2. Redistributions in binary form must reproduce the above copyright
-*    notice, this list of conditions and the following disclaimer in the
-*    documentation and/or other materials provided with the distribution.
-*
-* THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
-* AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
-* THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
-* PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
-* BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
-* CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
-* SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
-* INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
-* CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
-* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
-* THE POSSIBILITY OF SUCH DAMAGE.
-*/
-
-#import <WebKit/WKFoundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-WK_EXTERN API_AVAILABLE(macos(11.0), ios(14.0))
-@interface WKFindConfiguration : NSObject <NSCopying>
-
-/* @abstract The direction to search from the current selection
- @discussion The search will respect the writing direction of the document.
- The initial value is NO.
-*/
-@property (nonatomic) BOOL backwards;
-
-/* @abstract Whether or not the search should be case sensitive
- @discussion The initial value is NO.
-*/
-@property (nonatomic) BOOL caseSensitive;
-
-/* @abstract Whether the search should start at the beginning of the document once it reaches the end
- @discussion The initial value is YES.
-*/
-@property (nonatomic) BOOL wraps;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindResult.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindResult.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindResult.h	2020-08-13 13:17:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKFindResult.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,40 +0,0 @@
-/*
-* Copyright (C) 2019-2020 Apple Inc. All rights reserved.
-*
-* Redistribution and use in source and binary forms, with or without
-* modification, are permitted provided that the following conditions
-* are met:
-* 1. Redistributions of source code must retain the above copyright
-*    notice, this list of conditions and the following disclaimer.
-* 2. Redistributions in binary form must reproduce the above copyright
-*    notice, this list of conditions and the following disclaimer in the
-*    documentation and/or other materials provided with the distribution.
-*
-* THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
-* AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
-* THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
-* PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
-* BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
-* CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
-* SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
-* INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
-* CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
-* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
-* THE POSSIBILITY OF SUCH DAMAGE.
-*/
-
-#import <WebKit/WKFoundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-WK_EXTERN API_AVAILABLE(macos(11.0), ios(14.0))
-@interface WKFindResult : NSObject <NSCopying>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-/* @abstract Whether or not a match was found during the find operation */
-@property (nonatomic, readonly) BOOL matchFound;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKNavigationDelegate.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKNavigationDelegate.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKNavigationDelegate.h	2020-08-13 13:17:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKNavigationDelegate.h	2020-08-10 13:40:36.000000000 -0400
@@ -157,13 +157,6 @@
  */
 - (void)webViewWebContentProcessDidTerminate:(WKWebView *)webView API_AVAILABLE(macos(10.11), ios(9.0));
 
-/*! @abstract Invoked when the web view is establishing a network connection using a deprecated version of TLS.
- @param webView The web view initiating the connection.
- @param challenge The authentication challenge.
- @param decisionHandler The decision handler you must invoke to respond to indicate whether or not to continue with the connection establishment.
- */
-- (void)webView:(WKWebView *)webView authenticationChallenge:(NSURLAuthenticationChallenge *)challenge shouldAllowDeprecatedTLS:(void (^)(BOOL))decisionHandler API_AVAILABLE(macos(11.0), ios(14.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPDFConfiguration.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPDFConfiguration.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPDFConfiguration.h	2020-08-13 13:17:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPDFConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,43 +0,0 @@
-/*
- * Copyright (C) 2019 Apple Inc. All rights reserved.
- *
- * Redistribution and use in source and binary forms, with or without
- * modification, are permitted provided that the following conditions
- * are met:
- * 1. Redistributions of source code must retain the above copyright
- *    notice, this list of conditions and the following disclaimer.
- * 2. Redistributions in binary form must reproduce the above copyright
- *    notice, this list of conditions and the following disclaimer in the
- *    documentation and/or other materials provided with the distribution.
- *
- * THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
- * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
- * THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
- * PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
- * BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
- * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
- * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
- * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
- * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
- * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
- * THE POSSIBILITY OF SUCH DAMAGE.
- */
-
-#import <CoreGraphics/CGGeometry.h>
-#import <Foundation/Foundation.h>
-#import <WebKit/WKFoundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-WK_EXTERN API_AVAILABLE(macos(11.0), ios(14.0))
-@interface WKPDFConfiguration : NSObject <NSCopying>
-
-/*! @abstract The rect to capture in web page coordinates
- @discussion If the rect is set to the null rect, the bounds of the currently displayed web page will be used.
- The initial value is the null rect.
- */
-@property (nonatomic) CGRect rect NS_REFINED_FOR_SWIFT;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreferences.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreferences.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreferences.h	2020-08-13 13:17:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreferences.h	2020-08-10 13:40:38.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (C) 2014-2020 Apple Inc. All rights reserved.
+ * Copyright (C) 2014-2017 Apple Inc. All rights reserved.
  *
  * Redistribution and use in source and binary forms, with or without
  * modification, are permitted provided that the following conditions
@@ -23,9 +23,10 @@
  * THE POSSIBILITY OF SUCH DAMAGE.
  */
 
+#import <WebKit/WKFoundation.h>
+
 #import <CoreGraphics/CoreGraphics.h>
 #import <Foundation/Foundation.h>
-#import <WebKit/WKFoundation.h>
 
 /*! A WKPreferences object encapsulates the preference settings for a web
  view. The preferences object associated with a web view is specified by
@@ -39,6 +40,11 @@
  */
 @property (nonatomic) CGFloat minimumFontSize;
 
+/*! @abstract A Boolean value indicating whether JavaScript is enabled.
+ @discussion The default value is YES.
+ */
+@property (nonatomic) BOOL javaScriptEnabled;
+
 /*! @abstract A Boolean value indicating whether JavaScript can open
  windows without user interaction.
  @discussion The default value is NO in iOS and YES in OS X.
@@ -47,7 +53,8 @@
 
 /*! @abstract A Boolean value indicating whether warnings should be
  shown for suspected fraudulent content such as phishing or malware.
- @discussion The default value is YES.
+ @discussion The default value is YES. This feature is currently available
+ in the following region: China.
  */
 @property (nonatomic, getter=isFraudulentWebsiteWarningEnabled) BOOL fraudulentWebsiteWarningEnabled API_AVAILABLE(macos(10.15), ios(13.0));
 
@@ -64,11 +71,7 @@
 
 @interface WKPreferences (WKDeprecated)
 
-#if !TARGET_OS_IPHONE
 @property (nonatomic) BOOL javaEnabled API_DEPRECATED("Java is no longer supported", macos(10.10, 10.15));
 @property (nonatomic) BOOL plugInsEnabled API_DEPRECATED("Plug-ins are no longer supported", macos(10.10, 10.15));
-#endif
-
-@property (nonatomic) BOOL javaScriptEnabled API_DEPRECATED("Use WKWebPagePreferences.allowsContentJavaScript to disable content JavaScript on a per-navigation basis", macos(10.10, 11.0), ios(8.0, 14.0));
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessage.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessage.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessage.h	2020-08-13 13:17:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessage.h	2020-08-10 13:40:37.000000000 -0400
@@ -29,7 +29,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class WKContentWorld;
 @class WKFrameInfo;
 @class WKWebView;
 
@@ -55,9 +54,6 @@
  */
 @property (nonatomic, readonly, copy) NSString *name;
 
-/*! @abstract The content world from which the message was sent. */
-@property (nonatomic, readonly) WKContentWorld *world API_AVAILABLE(macos(11.0), ios(14.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessageHandlerWithReply.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessageHandlerWithReply.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessageHandlerWithReply.h	2020-08-13 13:18:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKScriptMessageHandlerWithReply.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,93 +0,0 @@
-/*
- * Copyright (C) 2020 Apple Inc. All rights reserved.
- *
- * Redistribution and use in source and binary forms, with or without
- * modification, are permitted provided that the following conditions
- * are met:
- * 1. Redistributions of source code must retain the above copyright
- *    notice, this list of conditions and the following disclaimer.
- * 2. Redistributions in binary form must reproduce the above copyright
- *    notice, this list of conditions and the following disclaimer in the
- *    documentation and/or other materials provided with the distribution.
- *
- * THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
- * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
- * THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
- * PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
- * BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
- * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
- * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
- * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
- * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
- * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
- * THE POSSIBILITY OF SUCH DAMAGE.
- */
-
-#import <WebKit/WKFoundation.h>
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class WKScriptMessage;
-@class WKUserContentController;
-
-/*! A class conforming to  the WKScriptMessageHandlerWithReply protocol provides a
-method for receiving messages from JavaScript running in a webpage and replying to them asynchronously.
-*/
-@protocol WKScriptMessageHandlerWithReply <NSObject>
-
-/*! @abstract Invoked when a script message is received from a webpage.
- @param userContentController The user content controller invoking the delegate method.
- @param message The script message received.
- @param replyHandler A block to be called with the result of processing the message.
- @discussion When the JavaScript running in your application's web content called window.webkit.messageHandlers.<name>.postMessage(<messageBody>),
- a JavaScript Promise object was returned. The values passed to the replyHandler are used to resolve that Promise.
-
- Passing a non-nil NSString value to the second parameter of the replyHandler signals an error.
- No matter what value you pass to the first parameter of the replyHandler,
- the Promise will be rejected with a JavaScript error object whose message property is set to that errorMessage string.
-
- If the second parameter to the replyHandler is nil, the first argument will be serialized into its JavaScript equivalent and the Promise will be fulfilled with the resulting value.
- If the first argument is nil then the Promise will be resolved with a JavaScript value of "undefined"
-
- Allowed non-nil result types are:
- NSNumber, NSNull, NSString, NSDate, NSArray, and NSDictionary.
- Any NSArray or NSDictionary containers can only contain objects of those types.
-
- The replyHandler can be called at most once.
- If the replyHandler is deallocated before it is called, the Promise will be rejected with a JavaScript Error object
- with an appropriate message indicating the handler was never called.
-
- Example:
-
- With a WKScriptMessageHandlerWithReply object installed with the name "testHandler", consider the following JavaScript:
- @textblock
-     var promise = window.webkit.messageHandlers.testHandler.postMessage("Fulfill me with 42");
-     await p;
-     return p;
- @/textblock
-
- And consider the following WKScriptMessageHandlerWithReply implementation:
- @textblock
-     - (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message replyHandler:(void (^)(id, NSString *))replyHandler
-     {
-        if ([message.body isEqual:@"Fulfill me with 42"])
-            replyHandler(@42, nil);
-        else
-            replyHandler(nil, @"Unexpected message received");
-     }
- @/textblock
-
- In this example:
-   - The JavaScript code sends a message to your application code with the body @"Fulfill me with 42"
-   - JavaScript execution is suspended while waiting for the resulting promise to resolve.
-   - Your message handler is invoked with that message and a block to call with the reply when ready.
-   - Your message handler sends the value @42 as a reply.
-   - The JavaScript promise is fulfilled with the value 42.
-   - JavaScript execution continues and the value 42 is returned.
- */
-- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message replyHandler:(void (^)(id _Nullable reply, NSString *_Nullable errorMessage))replyHandler API_AVAILABLE(macos(11.0), ios(14.0));
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserContentController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserContentController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserContentController.h	2020-08-13 13:17:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserContentController.h	2020-08-10 13:40:36.000000000 -0400
@@ -30,10 +30,8 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class WKContentRuleList;
-@class WKContentWorld;
 @class WKUserScript;
 @protocol WKScriptMessageHandler;
-@protocol WKScriptMessageHandlerWithReply;
 
 /*! A WKUserContentController object provides a way for JavaScript to post
  messages to a web view.
@@ -58,75 +56,19 @@
 - (void)removeAllUserScripts;
 
 /*! @abstract Adds a script message handler.
- @param scriptMessageHandler The script message handler to add.
- @param contentWorld The WKContentWorld in which to add the script message handler.
+ @param scriptMessageHandler The message handler to add.
  @param name The name of the message handler.
- @discussion Adding a script message handler adds a function
- window.webkit.messageHandlers.<name>.postMessage(<messageBody>) to all frames, available in the given WKContentWorld.
-
- The name argument must be a non-empty string.
-
- Each WKContentWorld can have any number of script message handlers, but only one per unique name.
-
- Once any script message handler has been added to a WKContentWorld for a given name, it is an error to add another
- script message handler to that WKContentWorld for that same name without first removing the previous script message handler.
-
- The above restriction applies to any type of script message handler - WKScriptMessageHandler and WKScriptMessageHandlerWithReply
- objects will conflict with each other if you try to add them to the same WKContentWorld with the same name.
- */
-- (void)addScriptMessageHandler:(id <WKScriptMessageHandler>)scriptMessageHandler contentWorld:(WKContentWorld *)world name:(NSString *)name API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*! @abstract Adds a script message handler.
- @param scriptMessageHandlerWithReply The script message handler to add.
- @param contentWorld The WKContentWorld in which to add the script message handler.
- @param name The name of the message handler.
- @discussion Adding a script message handler adds a function
- window.webkit.messageHandlers.<name>.postMessage(<messageBody>) to all frames, available in the given WKContentWorld.
-
- The name argument must be a non-empty string.
-
- Each WKContentWorld can have any number of script message handlers, but only one per unique name.
-
- Once any script message handler has been added to a WKContentWorld for a given name, it is an error to add another
- script message handler to that WKContentWorld for that same name without first removing the previous script message handler.
-
- The above restriction applies to any type of script message handler - WKScriptMessageHandlerWithReply and WKScriptMessageHandler
- objects will conflict with each other if you try to add them to the same WKContentWorld with the same name.
-
- Refer to the WKScriptMessageHandlerWithReply documentation for examples of how it is more flexible than WKScriptMessageHandler.
- */
-- (void)addScriptMessageHandlerWithReply:(id <WKScriptMessageHandlerWithReply>)scriptMessageHandlerWithReply contentWorld:(WKContentWorld *)contentWorld name:(NSString *)name API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*! @abstract Adds a script message handler to the main world used by page content itself.
- @param scriptMessageHandler The script message handler to add.
- @param name The name of the message handler.
- @discussion Calling this method is equivalent to calling addScriptMessageHandler:contentWorld:name:
- with [WKContentWorld pageWorld] as the contentWorld argument.
+ @discussion Adding a scriptMessageHandler adds a function
+ window.webkit.messageHandlers.<name>.postMessage(<messageBody>) for all
+ frames.
  */
 - (void)addScriptMessageHandler:(id <WKScriptMessageHandler>)scriptMessageHandler name:(NSString *)name;
 
 /*! @abstract Removes a script message handler.
  @param name The name of the message handler to remove.
- @param contentWorld The WKContentWorld from which to remove the script message handler.
- */
-- (void)removeScriptMessageHandlerForName:(NSString *)name contentWorld:(WKContentWorld *)contentWorld API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*! @abstract Removes a script message handler.
- @param name The name of the message handler to remove.
- @discussion Calling this method is equivalent to calling removeScriptMessageHandlerForName:contentWorld:
-  with [WKContentWorld pageWorld] as the contentWorld argument.
  */
 - (void)removeScriptMessageHandlerForName:(NSString *)name;
 
-/*! @abstract Removes all script message handlers from a given WKContentWorld.
- @param contentWorld The WKContentWorld from which to remove all script message handlers.
- */
-- (void)removeAllScriptMessageHandlersFromContentWorld:(WKContentWorld *)contentWorld API_AVAILABLE(macos(11.0), ios(14.0));
-
-/*! @abstract Removes all associated script message handlers.
- */
-- (void)removeAllScriptMessageHandlers API_AVAILABLE(macos(11.0), ios(14.0));
-
 /*! @abstract Adds a content rule list.
  @param contentRuleList The content rule list to add.
  */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserScript.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserScript.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserScript.h	2020-08-13 13:17:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKUserScript.h	2020-08-10 13:40:42.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (C) 2014-2020 Apple Inc. All rights reserved.
+ * Copyright (C) 2014 Apple Inc. All rights reserved.
  *
  * Redistribution and use in source and binary forms, with or without
  * modification, are permitted provided that the following conditions
@@ -24,17 +24,16 @@
  */
 
 #import <WebKit/WKFoundation.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
 
-@class WKContentWorld;
+#import <Foundation/Foundation.h>
 
 /*! @enum WKUserScriptInjectionTime
  @abstract when a user script should be injected into a webpage.
  @constant WKUserScriptInjectionTimeAtDocumentStart    Inject the script after the document element has been created, but before any other content has been loaded.
  @constant WKUserScriptInjectionTimeAtDocumentEnd      Inject the script after the document has finished loading, but before any subresources may have finished loading.
  */
+NS_ASSUME_NONNULL_BEGIN
+
 typedef NS_ENUM(NSInteger, WKUserScriptInjectionTime) {
     WKUserScriptInjectionTimeAtDocumentStart,
     WKUserScriptInjectionTimeAtDocumentEnd
@@ -58,18 +57,9 @@
  @param source The script source.
  @param injectionTime When the script should be injected.
  @param forMainFrameOnly Whether the script should be injected into all frames or just the main frame.
- @discussion Calling this method is the same as calling `initWithSource:injectionTime:forMainFrameOnly:inContentWorld:` with a `contentWorld` value of `WKContentWorld.pageWorld`
  */
 - (instancetype)initWithSource:(NSString *)source injectionTime:(WKUserScriptInjectionTime)injectionTime forMainFrameOnly:(BOOL)forMainFrameOnly;
 
-/*! @abstract Returns an initialized user script that can be added to a @link WKUserContentController @/link.
- @param source The script source.
- @param injectionTime When the script should be injected.
- @param forMainFrameOnly Whether the script should be injected into all frames or just the main frame.
- @param contentWorld The WKContentWorld in which to inject the script.
- */
-- (instancetype)initWithSource:(NSString *)source injectionTime:(WKUserScriptInjectionTime)injectionTime forMainFrameOnly:(BOOL)forMainFrameOnly inContentWorld:(WKContentWorld *)contentWorld API_AVAILABLE(macos(11.0), ios(14.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebView.h	2020-08-13 13:18:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebView.h	2020-08-10 13:40:40.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (C) 2014-2020 Apple Inc. All rights reserved.
+ * Copyright (C) 2014 Apple Inc. All rights reserved.
  *
  * Redistribution and use in source and binary forms, with or without
  * modification, are permitted provided that the following conditions
@@ -35,12 +35,7 @@
 
 @class WKBackForwardList;
 @class WKBackForwardListItem;
-@class WKContentWorld;
-@class WKFindConfiguration;
-@class WKFindResult;
-@class WKFrameInfo;
 @class WKNavigation;
-@class WKPDFConfiguration;
 @class WKSnapshotConfiguration;
 @class WKWebViewConfiguration;
 
@@ -221,106 +216,9 @@
  @param javaScriptString The JavaScript string to evaluate.
  @param completionHandler A block to invoke when script evaluation completes or fails.
  @discussion The completionHandler is passed the result of the script evaluation or an error.
- Calling this method is equivalent to calling `evaluateJavaScript:inFrame:inContentWorld:completionHandler:` with:
-   - A `frame` value of `nil` to represent the main frame
-   - A `contentWorld` value of `WKContentWorld.pageWorld`
 */
 - (void)evaluateJavaScript:(NSString *)javaScriptString completionHandler:(void (^ _Nullable)(_Nullable id, NSError * _Nullable error))completionHandler;
 
-/* @abstract Evaluates the given JavaScript string.
- @param javaScriptString The JavaScript string to evaluate.
- @param frame A WKFrameInfo identifying the frame in which to evaluate the JavaScript string.
- @param contentWorld The WKContentWorld in which to evaluate the JavaScript string.
- @param completionHandler A block to invoke when script evaluation completes or fails.
- @discussion The completionHandler is passed the result of the script evaluation or an error.
-
- Passing nil is equivalent to targeting the main frame.
- If the frame argument no longer represents a valid frame by the time WebKit attempts to call the JavaScript function your completion handler will be called with a WKErrorJavaScriptInvalidFrameTarget error.
- This might happen for a number of reasons, including but not limited to:
-     - The target frame has been removed from the DOM via JavaScript
-     - A parent frame has navigated, destroying all of its previous child frames
-
- No matter which WKContentWorld you use to evaluate your JavaScript string, you can make changes to the underlying web content. (e.g. the Document and its DOM structure)
- Such changes will be visible to script executing in all WKContentWorlds.
- Evaluating your JavaScript string can leave behind other changes to global state visibile to JavaScript. (e.g. `window.myVariable = 1;`)
- Those changes will only be visibile to scripts executed in the same WKContentWorld.
- evaluateJavaScript: is a great way to set up global state for future JavaScript execution in a given world. (e.g. Importing libraries/utilities that future JavaScript execution will rely on)
- Once your global state is set up, consider using callAsyncJavaScript: for more flexible interaction with the JavaScript programming model.
-*/
-- (void)evaluateJavaScript:(NSString *)javaScriptString inFrame:(nullable WKFrameInfo *)frame inContentWorld:(WKContentWorld *)contentWorld completionHandler:(void (^ _Nullable)(_Nullable id, NSError * _Nullable error))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(macos(11.0), ios(14.0));
-
-/* @abstract Calls the given JavaScript string as an async JavaScript function, passing the given named arguments to that function.
- @param functionBody The JavaScript string to use as the function body.
- @param arguments A dictionary representing the arguments to be passed to the function call.
- @param frame A WKFrameInfo identifying the frame in which to call the JavaScript function.
- @param contentWorld The WKContentWorld in which to call the JavaScript function.
- @param completionHandler A block to invoke with the return value of the function call, or with the asynchronous resolution of the function's return value.
- @discussion The functionBody string is treated as an anonymous JavaScript function body that can be called with named arguments.
- Do not format your functionBody string as a function-like callable object as you would in pure JavaScript.
- Your functionBody string should contain only the function body you want executed.
-
- For example do not pass in the string:
- @textblock
-     function(x, y, z)
-     {
-         return x ? y : z;
-     }
- @/textblock
-
- Instead pass in the string:
- @textblock
-     return x ? y : z;
- @/textblock
-
- The arguments dictionary supplies the values for those arguments which are serialized into JavaScript equivalents.
- For example:
- @textblock
-     @{ @"x" : @YES, @"y" : @1, @"z" : @"hello world" };
- @/textblock
-
- Combining the above arguments dictionary with the above functionBody string, a function with the arguments named "x", "y", and "z" is called with values true, 1, and "hello world" respectively.
-
- Allowed argument types are:
- NSNumber, NSString, NSDate, NSArray, NSDictionary, and NSNull.
- Any NSArray or NSDictionary containers can only contain objects of those types.
-
- Passing nil is equivalent to targeting the main frame.
- If the frame argument no longer represents a valid frame by the time WebKit attempts to call the JavaScript function your completion handler will be called with a WKErrorJavaScriptInvalidFrameTarget error.
- This might happen for a number of reasons, including but not limited to:
-     - The target frame has been removed from the DOM via JavaScript
-     - A parent frame has navigated, destroying all of its previous child frames
-
- No matter which WKContentWorld you use to call your JavaScript function, you can make changes to the underlying web content. (e.g. the Document and its DOM structure)
- Such changes will be visible to script executing in all WKContentWorlds.
- Calling your JavaScript function can leave behind other changes to global state visibile to JavaScript. (e.g. `window.myVariable = 1;`)
- Those changes will only be visibile to scripts executed in the same WKContentWorld.
-
- Your completion handler will be called with the explicit return value of your JavaScript function.
- If your JavaScript does not explicitly return any value, that undefined result manifests as nil being passed to your completion handler.
- If your JavaScript returns null, that result manifests as NSNull being passed to your completion handler.
-
- JavaScript has the concept of a "thenable" object, which is any JavaScript object that has a callable "then" property.
- The most well known example of a "thenable" object is a JavaScript promise.
- If your JavaScript returns a "thenable" object WebKit will call "then" on the resulting object and wait for it to be resolved.
-
- If the object resolves successfully (e.g. Calls the "fulfill" function) your completion handler will be called with the result.
- If the object rejects (e.g. Calls the "reject" function) your completion handler will be called with a WKErrorJavaScriptAsyncFunctionResultRejected error containing the reject reason in the userInfo dictionary.
- If the object is garbage collected before it is resolved, your completion handler will be called with a WKErrorJavaScriptAsyncFunctionResultUnreachable error indicating that it will never be resolved.
-
- Since the function is a JavaScript "async" function you can use JavaScript "await" on thenable objects inside your function body.
- For example:
- @textblock
-     var p = new Promise(function (f) {
-         window.setTimeout("f(42)", 1000);
-     });
-     await p;
-     return p;
- @/textblock
-
- The above function text will create a promise that will fulfull with the value 42 after a one second delay, wait for it to resolve, then return the fulfillment value of 42.
-*/
-- (void)callAsyncJavaScript:(NSString *)functionBody arguments:(nullable NSDictionary<NSString *, id> *)arguments inFrame:(nullable WKFrameInfo *)frame inContentWorld:(WKContentWorld *)contentWorld completionHandler:(void (^ _Nullable)(_Nullable id, NSError * _Nullable error))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(macos(11.0), ios(14.0));
-
 /*! @abstract Get a snapshot for the visible viewport of WKWebView.
  @param snapshotConfiguration An object that specifies how the snapshot is configured.
  @param completionHandler A block to invoke when the snapshot is ready.
@@ -334,24 +232,6 @@
 - (void)takeSnapshotWithConfiguration:(nullable WKSnapshotConfiguration *)snapshotConfiguration completionHandler:(void (^)(NSImage * _Nullable snapshotImage, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.13));
 #endif
 
-/*! @abstract Create a PDF document representation from the web page currently displayed in the WKWebView
-@param pdfConfiguration An object that specifies how the PDF capture is configured.
-@param completionHandler A block to invoke when the pdf document data is ready.
-@discussion If the WKPDFConfiguration is nil, the method will create a PDF document representing the bounds of the currently displayed web page.
-The completionHandler is passed the resulting PDF document data or an error.
-The data can be used to create a PDFDocument object.
-If the data is written to a file the resulting file is a valid PDF document.
-*/
-- (void)createPDFWithConfiguration:(nullable WKPDFConfiguration *)pdfConfiguration completionHandler:(void (^)(NSData * _Nullable pdfDocumentData, NSError * _Nullable error))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(macos(11.0), ios(14.0));
-
-/* @abstract Create WebKit web archive data representing the current web content of the WKWebView
-@param completionHandler A block to invoke when the web archive data is ready.
-@discussion WebKit web archive data represents a snapshot of web content.
-It can be used to represent web content on a pasteboard, loaded into a WKWebView directly, and saved to a file for later use.
-The uniform type identifier kUTTypeWebArchive can be used get the related pasteboard type and MIME type.
-*/
-- (void)createWebArchiveDataWithCompletionHandler:(void (^)(NSData *, NSError *))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(macos(11.0), ios(14.0));
-
 /*! @abstract A Boolean value indicating whether horizontal swipe gestures
  will trigger back-forward list navigations.
  @discussion The default value is NO.
@@ -397,41 +277,11 @@
 
 #endif
 
-/* @abstract The factor by which page content is scaled relative to the viewport.
-@discussion The default value is 1.0.
- Changing this value is equivalent to web content setting the CSS "zoom"
- property on all page content.
-*/
-@property (nonatomic) CGFloat pageZoom API_AVAILABLE(macos(11.0), ios(14.0));
-
-/* @abstract Searches the page contents for the given string.
- @param string The string to search for.
- @param configuration A set of options configuring the search.
- @param completionHandler A block to invoke when the search completes.
- @discussion If the WKFindConfiguration is nil, all of the default WKFindConfiguration values will be used.
-  A match found by the search is selected and the page is scrolled to reveal the selection.
-  The completion handler is called after the search completes.
-*/
-- (void)findString:(NSString *)string withConfiguration:(nullable WKFindConfiguration *)configuration completionHandler:(void (^)(WKFindResult *result))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(macos(11.0), ios(14.0));
-
 /* @abstract Checks whether or not WKWebViews handle the given URL scheme by default.
  @param scheme The URL scheme to check.
  */
 + (BOOL)handlesURLScheme:(NSString *)urlScheme API_AVAILABLE(macos(10.13), ios(11.0));
 
-/* @abstract The media type for the WKWebView
- @discussion The value of mediaType will override the normal value of the CSS media property.
- Setting the value to nil will restore the normal value.
- The default value is nil.
-*/
-@property (nonatomic, nullable, copy) NSString *mediaType API_AVAILABLE(macos(11.0), ios(14.0));
-
-#if !TARGET_OS_IPHONE
-/* @abstract Returns an NSPrintOperation object configured to print the contents of this WKWebView
-@param printInfo The print info object used to configure the resulting print operation.
-*/
-- (NSPrintOperation *)printOperationWithPrintInfo:(NSPrintInfo *)printInfo API_AVAILABLE(macos(11.0));
-#endif
 @end
 
 #if !TARGET_OS_IPHONE
@@ -469,7 +319,7 @@
 
 @end
 
-API_AVAILABLE(macos(11.0))
+API_AVAILABLE(macos(10.15))
 @interface WKWebView (WKNSTextFinderClient) <NSTextFinderClient>
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebViewConfiguration.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebViewConfiguration.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebViewConfiguration.h	2020-08-21 13:00:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebViewConfiguration.h	2020-08-10 13:41:37.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (C) 2014-2020 Apple Inc. All rights reserved.
+ * Copyright (C) 2014-2019 Apple Inc. All rights reserved.
  *
  * Redistribution and use in source and binary forms, with or without
  * modification, are permitted provided that the following conditions
@@ -23,9 +23,10 @@
  * THE POSSIBILITY OF SUCH DAMAGE.
  */
 
+#import <WebKit/WKFoundation.h>
+
 #import <Foundation/Foundation.h>
 #import <WebKit/WKDataDetectorTypes.h>
-#import <WebKit/WKFoundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -34,7 +35,6 @@
 @class WKUserContentController;
 @class WKWebpagePreferences;
 @class WKWebsiteDataStore;
-
 @protocol WKURLSchemeHandler;
 
 #if TARGET_OS_IPHONE
@@ -136,8 +136,6 @@
  */
 @property (null_resettable, nonatomic, copy) WKWebpagePreferences *defaultWebpagePreferences API_AVAILABLE(macos(10.15), ios(13.0));
 
-@property (nonatomic) BOOL limitsNavigationsToAppBoundDomains API_AVAILABLE(macos(11.0), ios(14.0));
-
 #if TARGET_OS_IPHONE
 /*! @abstract A Boolean value indicating whether HTML5 videos play inline
  (YES) or use the native full-screen controller (NO).
@@ -204,16 +202,14 @@
 
 @end
 
-#if TARGET_OS_IPHONE
-
 @interface WKWebViewConfiguration (WKDeprecated)
 
+#if TARGET_OS_IPHONE
 @property (nonatomic) BOOL mediaPlaybackRequiresUserAction API_DEPRECATED_WITH_REPLACEMENT("mediaTypesRequiringUserActionForPlayback", ios(8.0, 9.0));
 @property (nonatomic) BOOL mediaPlaybackAllowsAirPlay API_DEPRECATED_WITH_REPLACEMENT("allowsAirPlayForMediaPlayback", ios(8.0, 9.0));
 @property (nonatomic) BOOL requiresUserActionForMediaPlayback API_DEPRECATED_WITH_REPLACEMENT("mediaTypesRequiringUserActionForPlayback", ios(9.0, 10.0));
+#endif
 
 @end
 
-#endif
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebpagePreferences.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebpagePreferences.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebpagePreferences.h	2020-08-13 13:17:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebpagePreferences.h	2020-08-10 13:40:38.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (C) 2019-2020 Apple Inc. All rights reserved.
+ * Copyright (C) 2019 Apple Inc. All rights reserved.
  *
  * Redistribution and use in source and binary forms, with or without
  * modification, are permitted provided that the following conditions
@@ -23,9 +23,10 @@
  * THE POSSIBILITY OF SUCH DAMAGE.
  */
 
-#import <Foundation/Foundation.h>
 #import <WebKit/WKFoundation.h>
 
+#import <Foundation/Foundation.h>
+
 /*! @enum WKContentMode
  @abstract A content mode represents the type of content to load, as well as
  additional layout and rendering adaptations that are applied as a result of
@@ -56,19 +57,4 @@
  */
 @property (nonatomic) WKContentMode preferredContentMode API_AVAILABLE(ios(13.0));
 
-/* @abstract A Boolean value indicating whether JavaScript from web content is enabled
- @discussion If this value is set to NO then JavaScript referenced by the web content will not execute.
- This includes JavaScript found in inline <script> elements, referenced by external JavaScript resources,
- "javascript:" URLs, and all other forms.
-
- Even if this value is set to NO your application can still execute JavaScript using:
- - [WKWebView evaluteJavaScript:completionHandler:]
- - [WKWebView evaluteJavaScript:inContentWorld:completionHandler:]
- - [WKWebView callAsyncJavaScript:arguments:inContentWorld:completionHandler:]
- - WKUserScripts
-
- The default value is YES.
-*/
-@property (nonatomic) BOOL allowsContentJavaScript API_AVAILABLE(macos(11.0), ios(14.0));
-
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebsiteDataStore.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebsiteDataStore.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebsiteDataStore.h	2020-08-13 13:17:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWebsiteDataStore.h	2020-08-10 13:40:39.000000000 -0400
@@ -47,7 +47,6 @@
 */
 + (WKWebsiteDataStore *)nonPersistentDataStore;
 
-- (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
 /*! @abstract Whether the data store is persistent or not. */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h	2020-08-13 13:17:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h	2020-08-10 13:40:42.000000000 -0400
@@ -32,7 +32,7 @@
 #ifndef WebDownload_h
 #define WebDownload_h
 
-#if (defined TARGET_OS_MACCATALYST && TARGET_OS_MACCATALYST)
+#if (defined TARGET_OS_MACCATALYST && TARGET_OS_MACCATALYST) || (defined(TARGET_OS_WATCH) && TARGET_OS_WATCH)
 #import <CFNetwork/CFNSURLConnection.h>
 #else
 #import <Foundation/NSURLDownload.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKit.h	2020-08-10 13:40:41.000000000 -0400
@@ -28,11 +28,8 @@
 #import <WebKit/WKBackForwardListItem.h>
 #import <WebKit/WKContentRuleList.h>
 #import <WebKit/WKContentRuleListStore.h>
-#import <WebKit/WKContentWorld.h>
 #import <WebKit/WKContextMenuElementInfo.h>
 #import <WebKit/WKError.h>
-#import <WebKit/WKFindConfiguration.h>
-#import <WebKit/WKFindResult.h>
 #import <WebKit/WKFoundation.h>
 #import <WebKit/WKFrameInfo.h>
 #import <WebKit/WKHTTPCookieStore.h>
@@ -41,7 +38,6 @@
 #import <WebKit/WKNavigationDelegate.h>
 #import <WebKit/WKNavigationResponse.h>
 #import <WebKit/WKOpenPanelParameters.h>
-#import <WebKit/WKPDFConfiguration.h>
 #import <WebKit/WKPreferences.h>
 #import <WebKit/WKPreviewActionItem.h>
 #import <WebKit/WKPreviewActionItemIdentifiers.h>
@@ -49,7 +45,6 @@
 #import <WebKit/WKProcessPool.h>
 #import <WebKit/WKScriptMessage.h>
 #import <WebKit/WKScriptMessageHandler.h>
-#import <WebKit/WKScriptMessageHandlerWithReply.h>
 #import <WebKit/WKSecurityOrigin.h>
 #import <WebKit/WKSnapshotConfiguration.h>
 #import <WebKit/WKUIDelegate.h>

```