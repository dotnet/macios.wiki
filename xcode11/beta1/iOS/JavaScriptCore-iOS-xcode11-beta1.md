# JavaScriptCore.framework
https://github.com/xamarin/xamarin-macios/pull/6433

``` diff
diff -ruN /tmp/68177-12107/JavaScriptCore.framework/Headers/JSValueRef.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h
--- /tmp/68177-12107/JavaScriptCore.framework/Headers/JSValueRef.h	2019-06-05 16:45:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h	2019-06-01 13:41:11.000000000 -0700
@@ -51,7 +51,7 @@
     kJSTypeNumber,
     kJSTypeString,
     kJSTypeObject,
-    kJSTypeSymbol API_AVAILABLE(macosx(10.14.4), ios(12.3))
+    kJSTypeSymbol API_AVAILABLE(macos(10.15), ios(13.0))
 } JSType;
 
 /*!
@@ -262,15 +262,6 @@
 
 /*!
 @function
-@abstract            Creates a JavaScript value of the symbol type.
-@param ctx           The execution context to use.
-@param description   A description of the newly created symbol value.
-@result              A unique JSValue of the symbol type, whose description matches the one provided.
-*/
-JS_EXPORT JSValueRef JSValueMakeSymbol(JSContextRef ctx, JSStringRef description) API_AVAILABLE(macosx(10.14.4), ios(12.2));
-
-/*!
-@function
 @abstract       Creates a JavaScript value of the string type.
 @param ctx  The execution context to use.
 @param string   The JSString to assign to the newly created JSValue. The

```