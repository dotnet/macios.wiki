#JavaScriptCore.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSContext.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSContext.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSContext.h	2016-08-11 00:04:01.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSContext.h	2017-01-19 00:55:35.000000000 -0500
@@ -125,8 +125,9 @@
 + (NSArray *)currentArguments;
 
 /*!
-@methodgroup Global Properties
+@functiongroup Global Properties
 */
+
 /*!
 @property
 @abstract Get the global object of the context.
@@ -197,18 +198,15 @@
 @interface JSContext (SubscriptSupport)
 
 /*!
-method
+@method
 @abstract Get a particular property on the global object.
-@param key
 @result The JSValue for the global object's property.
 */
 - (JSValue *)objectForKeyedSubscript:(id)key;
 
 /*!
-method
+@method
 @abstract Set a particular property on the global object.
-@param object
-@param key
 */
 - (void)setObject:(id)object forKeyedSubscript:(NSObject <NSCopying> *)key;
 
@@ -223,7 +221,6 @@
 /*!
 @method
 @abstract Create a JSContext, wrapping its C API counterpart.
-@param jsGlobalContextRef
 @result The JSContext equivalent of the provided JSGlobalContextRef.
 */
 + (JSContext *)contextWithJSGlobalContextRef:(JSGlobalContextRef)jsGlobalContextRef;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSManagedValue.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSManagedValue.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSManagedValue.h	2016-08-11 00:04:01.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSManagedValue.h	2017-01-18 23:48:55.000000000 -0500
@@ -54,7 +54,6 @@
 /*!
 @method
 @abstract Create a JSManagedValue from a JSValue.
-@param value
 @result The new JSManagedValue.
 */
 + (JSManagedValue *)managedValueWithValue:(JSValue *)value;
@@ -63,7 +62,6 @@
 /*!
 @method
 @abstract Create a JSManagedValue.
-@param value
 @result The new JSManagedValue.
 */
 - (instancetype)initWithValue:(JSValue *)value;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSObjectRef.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSObjectRef.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSObjectRef.h	2016-10-03 01:31:42.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSObjectRef.h	2017-01-18 21:48:43.000000000 -0500
@@ -186,7 +186,7 @@
 @abstract The callback invoked when collecting the names of an object's properties.
 @param ctx The execution context to use.
 @param object The JSObject whose property names are being collected.
-@param accumulator A JavaScript property name accumulator in which to accumulate the names of object's properties.
+@param propertyNames A JavaScript property name accumulator in which to accumulate the names of object's properties.
 @discussion If you named your function GetPropertyNames, you would declare it like this:
 
 void GetPropertyNames(JSContextRef ctx, JSObjectRef object, JSPropertyNameAccumulatorRef propertyNames);
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSStringRef.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSStringRef.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSStringRef.h	2016-10-01 02:55:51.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSStringRef.h	2017-01-18 23:48:53.000000000 -0500
@@ -37,8 +37,9 @@
 extern "C" {
 #endif
 
-#if !defined(WIN32) && !defined(_WIN32) \
-    && !((defined(__CC_ARM) || defined(__ARMCC__)) && !defined(__linux__)) /* RVCT */
+#if !defined(_NATIVE_WCHAR_T_DEFINED) /* MSVC */ \
+    && (!defined(__WCHAR_MAX__) || (__WCHAR_MAX__ > 0xffffU)) /* ISO C/C++ */ \
+    && (!defined(WCHAR_MAX) || (WCHAR_MAX > 0xffffU)) /* RVCT */
 /*!
 @typedef JSChar
 @abstract A UTF-16 code unit. One, or a sequence of two, can encode any Unicode
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSTypedArray.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSTypedArray.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSTypedArray.h	2016-10-01 02:55:43.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSTypedArray.h	2017-01-19 00:55:50.000000000 -0500
@@ -156,7 +156,7 @@
 /*!
  @function
  @abstract         Returns a pointer to the data buffer that serves as the backing store for a JavaScript Typed Array object.
- @param buffer     The Array Buffer object whose internal backing store pointer to return.
+ @param object     The Array Buffer object whose internal backing store pointer to return.
  @param exception  A pointer to a JSValueRef in which to store an exception, if any. Pass NULL if you do not care to store an exception.
  @result           A pointer to the raw data buffer that serves as object's backing store or NULL if object is not an Array Buffer object.
  @discussion       The pointer returned by this function is temporary and is not guaranteed to remain valid across JavaScriptCore API calls.
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValue.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValue.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValue.h	2016-10-03 01:31:42.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValue.h	2017-01-19 00:55:35.000000000 -0500
@@ -68,7 +68,6 @@
 /*!
 @method
 @abstract Create a JavaScript value from a BOOL primitive.
-@param value
 @param context The JSContext in which the resulting JSValue will be created.
 @result The new JSValue representing the equivalent boolean value.
 */
@@ -77,7 +76,6 @@
 /*!
 @method
 @abstract Create a JavaScript value from a double primitive.
-@param value
 @param context The JSContext in which the resulting JSValue will be created.
 @result The new JSValue representing the equivalent boolean value.
 */
@@ -86,7 +84,6 @@
 /*!
 @method
 @abstract Create a JavaScript value from an <code>int32_t</code> primitive.
-@param value
 @param context The JSContext in which the resulting JSValue will be created.
 @result The new JSValue representing the equivalent boolean value.
 */
@@ -95,7 +92,6 @@
 /*!
 @method
 @abstract Create a JavaScript value from a <code>uint32_t</code> primitive.
-@param value
 @param context The JSContext in which the resulting JSValue will be created.
 @result The new JSValue representing the equivalent boolean value.
 */
@@ -364,28 +360,29 @@
 - (void)setValue:(id)value atIndex:(NSUInteger)index;
 
 /*!
-@methodgroup Checking JavaScript Types
+@functiongroup Checking JavaScript Types
 */
+
 /*!
-@method
+@property
 @abstract Check if a JSValue corresponds to the JavaScript value <code>undefined</code>.
 */ 
 @property (readonly) BOOL isUndefined;
 
 /*!
-@method
+@property
 @abstract Check if a JSValue corresponds to the JavaScript value <code>null</code>.
 */
 @property (readonly) BOOL isNull;
 
 /*!
-@method
+@property
 @abstract Check if a JSValue is a boolean.
 */
 @property (readonly) BOOL isBoolean;
 
 /*!
-@method
+@property
 @abstract Check if a JSValue is a number.
 @discussion In JavaScript, there is no differentiation between types of numbers.
  Semantically all numbers behave like doubles except in special cases like bit
@@ -394,25 +391,25 @@
 @property (readonly) BOOL isNumber;
 
 /*!
-@method
+@property
 @abstract Check if a JSValue is a string.
 */
 @property (readonly) BOOL isString;
 
 /*!
-@method
+@property
 @abstract Check if a JSValue is an object.
 */
 @property (readonly) BOOL isObject;
 
 /*!
-@method
+@property
 @abstract Check if a JSValue is an array.
 */ 
 @property (readonly) BOOL isArray NS_AVAILABLE(10_11, 9_0);
 
 /*!
-@method
+@property
 @abstract Check if a JSValue is a date.
 */ 
 @property (readonly) BOOL isDate NS_AVAILABLE(10_11, 9_0);
@@ -592,8 +589,6 @@
 /*!
 @method
 @abstract Creates a JSValue, wrapping its C API counterpart.
-@param value
-@param context
 @result The Objective-C API equivalent of the specified JSValueRef.
 */
 + (JSValue *)valueWithJSValueRef:(JSValueRef)value inContext:(JSContext *)context;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h	2016-10-01 02:55:51.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/JavaScriptCore.framework/Headers/JSValueRef.h	2017-01-18 21:48:43.000000000 -0500
@@ -93,7 +93,7 @@
 @param value    The JSValue whose type you want to obtain.
 @result         A value of type JSType that identifies value's type.
 */
-JS_EXPORT JSType JSValueGetType(JSContextRef ctx, JSValueRef);
+JS_EXPORT JSType JSValueGetType(JSContextRef ctx, JSValueRef value);
 
 /*!
 @function

```