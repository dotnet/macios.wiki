# JavaScriptCore.framework
https://github.com/xamarin/xamarin-macios/pull/6433

``` diff
diff -ruN /tmp/75715-31464/JavaScriptCore.framework/Headers/JSValueRef.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h
--- /tmp/75715-31464/JavaScriptCore.framework/Headers/JSValueRef.h	2019-06-05 16:46:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h	2019-06-01 22:41:00.000000000 -0700
@@ -262,15 +262,6 @@
 
 /*!
 @function
-@abstract            Creates a JavaScript value of the symbol type.
-@param ctx           The execution context to use.
-@param description   A description of the newly created symbol value.
-@result              A unique JSValue of the symbol type, whose description matches the one provided.
-*/
-JS_EXPORT JSValueRef JSValueMakeSymbol(JSContextRef ctx, JSStringRef description) ;
-
-/*!
-@function
 @abstract       Creates a JavaScript value of the string type.
 @param ctx  The execution context to use.
 @param string   The JSString to assign to the newly created JSValue. The

```