#Kernel.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AssertMacros.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AssertMacros.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AssertMacros.h	2017-06-10 17:52:57.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AssertMacros.h	2017-06-29 20:10:24.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2002-2008 by Apple Inc.. All rights reserved.
+ * Copyright (c) 2002-2017 by Apple Inc.. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  * 
@@ -213,11 +213,11 @@
    #ifdef KERNEL
       #include <libkern/libkern.h>
       #define DEBUG_ASSERT_MESSAGE(name, assertion, label, message, file, line, value) \
-                                  printf( "AssertMacros: %s, %s file: %s, line: %d\n", assertion, (message!=0) ? message : "", file, line);
+                                  printf( "AssertMacros: %s, %s file: %s, line: %d, value: %ld\n", assertion, (message!=0) ? message : "", file, line, (long) (value));
    #else
       #include <stdio.h>
       #define DEBUG_ASSERT_MESSAGE(name, assertion, label, message, file, line, value) \
-                                  fprintf(stderr, "AssertMacros: %s, %s file: %s, line: %d\n", assertion, (message!=0) ? message : "", file, line);
+                                  fprintf(stderr, "AssertMacros: %s, %s file: %s, line: %d, value: %ld\n", assertion, (message!=0) ? message : "", file, line, (long) (value));
    #endif
 #endif
 
@@ -1230,13 +1230,11 @@
  *	could collide with similarly named functions or macros in user code, including new functionality in
  *	Boost and the C++ standard library.
  *
- *	A future release of Mac OS X will no longer do this, and will require that clients move to the
- *  new macros as defined above.  However, in the interim both the new and old macros will work, unless
- *  clients define a macro __ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES before this file is included
- *  in their compilations.  Clients who do not want the older macros defined can accomplish this by adding
- *    #define __ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES 0
- *  at the top of their sources, or my adding -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 to the
- *  gcc compilation options.
+ *  macOS High Sierra and iOS 11 will now require that clients move to the new macros as defined above.
+ *
+ *  If you would like to enable the macros for use within your own project, you can define the
+ *  __ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES macro via an Xcode Build Configuration.
+ *  See "Add a build configuration (xcconfig) file" in Xcode Help. 
  *
  *  To aid users of these macros in converting their sources, the following tops script will convert usages
  *  of the old macros into the new equivalents.  To do so, in Terminal go into the directory containing the
@@ -1281,8 +1279,12 @@
  */
 
 #ifndef __ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES
-	/* If we haven't set this yet, it defaults to on.  In the next release, this will default to off. */
-	#define	__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES	1
+    #if __has_include(<AssertMacrosInternal.h>)
+        #include <AssertMacrosInternal.h>
+    #else 
+        /* In  macOS High Sierra and iOS 11, if we haven't set this yet, it now defaults to off. */
+        #define	__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES	0
+    #endif
 #endif
 
 #if	__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/Availability.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/Availability.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/Availability.h	2017-06-10 17:52:59.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/Availability.h	2017-06-29 20:10:30.000000000 -0400
@@ -373,51 +373,73 @@
  Macros for defining which versions/platform a given symbol can be used.
  
  @see http://clang.llvm.org/docs/AttributeReference.html#availability
- */
-
-/*
- * API Introductions
- *
- * Use to specify the release that a particular API became available.
- *
- * Platform names:
- *   macos, ios, tvos, watchos
+ 
+ * Note that these macros are only compatible with clang compilers that
+ * support the following target selection options:
  *
- * Examples:
- *    __API_AVAILABLE(macos(10.10))
- *    __API_AVAILABLE(macos(10.9), ios(10.0))
- *    __API_AVAILABLE(macos(10.4), ios(8.0), watchos(2.0), tvos(10.0))
+ * -mmacosx-version-min
+ * -miphoneos-version-min
+ * -mwatchos-version-min
+ * -mtvos-version-min
+ * -mbridgeos-version-min
  */
-#define __API_AVAILABLE(...) __API_AVAILABLE_GET_MACRO(__VA_ARGS__,__API_AVAILABLE5, __API_AVAILABLE4, __API_AVAILABLE3, __API_AVAILABLE2, __API_AVAILABLE1)(__VA_ARGS__)
 
+#if defined(__has_feature) && defined(__has_attribute) && __has_attribute(availability)
 
-/*
- * API Deprecations
- *
- * Use to specify the release that a particular API became unavailable.
- *
- * Platform names:
- *   macos, ios, tvos, watchos
- *
- * Examples:
- *
- *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8))
- *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8), ios(2.0, 3.0), watchos(2.0, 3.0), tvos(9.0, 10.0))
- *
- *    __API_DEPRECATED_WITH_REPLACEMENT("-setName:", tvos(10.0, 10.4), ios(9.0, 10.0))
- *    __API_DEPRECATED_WITH_REPLACEMENT("SomeClassName", macos(10.4, 10.6), watchos(2.0, 3.0))
- */
-#define __API_DEPRECATED(...) __API_DEPRECATED_MSG_GET_MACRO(__VA_ARGS__,__API_DEPRECATED_MSG6,__API_DEPRECATED_MSG5,__API_DEPRECATED_MSG4,__API_DEPRECATED_MSG3,__API_DEPRECATED_MSG2,__API_DEPRECATED_MSG1)(__VA_ARGS__)
-#define __API_DEPRECATED_WITH_REPLACEMENT(...) __API_DEPRECATED_REP_GET_MACRO(__VA_ARGS__,__API_DEPRECATED_REP6,__API_DEPRECATED_REP5,__API_DEPRECATED_REP4,__API_DEPRECATED_REP3,__API_DEPRECATED_REP2,__API_DEPRECATED_REP1)(__VA_ARGS__)
+    /*
+     * API Introductions
+     *
+     * Use to specify the release that a particular API became available.
+     *
+     * Platform names:
+     *   macos, ios, tvos, watchos
+     *
+     * Examples:
+     *    __API_AVAILABLE(macos(10.10))
+     *    __API_AVAILABLE(macos(10.9), ios(10.0))
+     *    __API_AVAILABLE(macos(10.4), ios(8.0), watchos(2.0), tvos(10.0))
+     */
+    #define __API_AVAILABLE(...) __API_AVAILABLE_GET_MACRO(__VA_ARGS__,__API_AVAILABLE5, __API_AVAILABLE4, __API_AVAILABLE3, __API_AVAILABLE2, __API_AVAILABLE1)(__VA_ARGS__)
 
-/*
- * API Unavailability
- * Use to specify that an API is unavailable for a particular platform.
- *
- * Example:
- *    __API_UNAVAILABLE(macos)
- *    __API_UNAVAILABLE(watchos, tvos)
- */
-#define __API_UNAVAILABLE(...) __API_UNAVAILABLE_GET_MACRO(__VA_ARGS__,__API_UNAVAILABLE4,__API_UNAVAILABLE3,__API_UNAVAILABLE2,__API_UNAVAILABLE1)(__VA_ARGS__)
+
+    /*
+     * API Deprecations
+     *
+     * Use to specify the release that a particular API became unavailable.
+     *
+     * Platform names:
+     *   macos, ios, tvos, watchos
+     *
+     * Examples:
+     *
+     *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8))
+     *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8), ios(2.0, 3.0), watchos(2.0, 3.0), tvos(9.0, 10.0))
+     *
+     *    __API_DEPRECATED_WITH_REPLACEMENT("-setName:", tvos(10.0, 10.4), ios(9.0, 10.0))
+     *    __API_DEPRECATED_WITH_REPLACEMENT("SomeClassName", macos(10.4, 10.6), watchos(2.0, 3.0))
+     */
+    #define __API_DEPRECATED(...) __API_DEPRECATED_MSG_GET_MACRO(__VA_ARGS__,__API_DEPRECATED_MSG6,__API_DEPRECATED_MSG5,__API_DEPRECATED_MSG4,__API_DEPRECATED_MSG3,__API_DEPRECATED_MSG2,__API_DEPRECATED_MSG1)(__VA_ARGS__)
+    #define __API_DEPRECATED_WITH_REPLACEMENT(...) __API_DEPRECATED_REP_GET_MACRO(__VA_ARGS__,__API_DEPRECATED_REP6,__API_DEPRECATED_REP5,__API_DEPRECATED_REP4,__API_DEPRECATED_REP3,__API_DEPRECATED_REP2,__API_DEPRECATED_REP1)(__VA_ARGS__)
+
+    /*
+     * API Unavailability
+     * Use to specify that an API is unavailable for a particular platform.
+     *
+     * Example:
+     *    __API_UNAVAILABLE(macos)
+     *    __API_UNAVAILABLE(watchos, tvos)
+     */
+    #define __API_UNAVAILABLE(...) __API_UNAVAILABLE_GET_MACRO(__VA_ARGS__,__API_UNAVAILABLE4,__API_UNAVAILABLE3,__API_UNAVAILABLE2,__API_UNAVAILABLE1)(__VA_ARGS__)
+#else 
+
+    /* 
+     * Evaluate to nothing for compilers that don't support clang language extensions.
+     */
+    
+    #define __API_AVAILABLE(...)
+    #define __API_DEPRECATED(...)
+    #define __API_DEPRECATED_WITH_REPLACEMENT(...)
+    #define __API_UNAVAILABLE(...)
+#endif /*  #if defined(__has_feature) && defined(__has_attribute) && __has_attribute(availability)  */
 
 #endif /* __AVAILABILITY__ */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h	2017-06-10 17:52:57.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/AvailabilityInternal.h	2017-06-29 20:10:24.000000000 -0400
@@ -25581,104 +25581,113 @@
  @see http://clang.llvm.org/docs/AttributeReference.html#availability
  */
 
-/*
- * API Introductions
- *
- * Use to specify the release that a particular API became available.
- *
- * Platform names:
- *   macos, ios, tvos, watchos, bridgeos
- *
- * Examples:
- *    __API_AVAILABLE(macos(10.10))
- *    __API_AVAILABLE(macos(10.9), ios(10.0))
- *    __API_AVAILABLE(macos(10.4), ios(8.0), watchos(2.0), tvos(10.0))
- *    __API_AVAILABLE(macos(10.4), ios(8.0), watchos(2.0), tvos(10.0), bridgeos(2.0))
- */
-#define __API_AVAILABLE_PLATFORM_macos(x) macos,introduced=x
-#define __API_AVAILABLE_PLATFORM_macosx(x) macosx,introduced=x
-#define __API_AVAILABLE_PLATFORM_ios(x) ios,introduced=x
-#define __API_AVAILABLE_PLATFORM_watchos(x) watchos,introduced=x
-#define __API_AVAILABLE_PLATFORM_tvos(x) tvos,introduced=x
-#define __API_AVAILABLE_PLATFORM_bridgeos(x) bridgeos,introduced=x
-
-#define __API_A(x) __attribute__((availability(__API_AVAILABLE_PLATFORM_##x)))
-#define __API_AVAILABLE1(x) __API_A(x)
-#define __API_AVAILABLE2(x,y) __API_A(x) __API_A(y)
-#define __API_AVAILABLE3(x,y,z)  __API_A(x) __API_A(y) __API_A(z)
-#define __API_AVAILABLE4(x,y,z,t) __API_A(x) __API_A(y) __API_A(z) __API_A(t)
-#define __API_AVAILABLE5(x,y,z,t,b) __API_A(x) __API_A(y) __API_A(z) __API_A(t) __API_A(b)
-#define __API_AVAILABLE_GET_MACRO(_1,_2,_3,_4,_5,NAME,...) NAME
+#if defined(__has_feature) && defined(__has_attribute) && __has_attribute(availability)
 
-/*
- * API Deprecations
- *
- * Use to specify the release that a particular API became unavailable.
- *
- * Platform names:
- *   macos, ios, tvos, watchos, bridgeos
- *
- * Examples:
- *
- *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8))
- *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8), ios(2.0, 3.0), watchos(2.0, 3.0), tvos(9.0, 10.0))
- *
- *    __API_DEPRECATED_WITH_REPLACEMENT("-setName:", tvos(10.0, 10.4), ios(9.0, 10.0))
- *    __API_DEPRECATED_WITH_REPLACEMENT("SomeClassName", macos(10.4, 10.6), watchos(2.0, 3.0))
- */
-#define __API_DEPRECATED_PLATFORM_macos(x,y) macos,introduced=x,deprecated=y
-#define __API_DEPRECATED_PLATFORM_macosx(x,y) macosx,introduced=x,deprecated=y
-#define __API_DEPRECATED_PLATFORM_ios(x,y) ios,introduced=x,deprecated=y
-#define __API_DEPRECATED_PLATFORM_watchos(x,y) watchos,introduced=x,deprecated=y
-#define __API_DEPRECATED_PLATFORM_tvos(x,y) tvos,introduced=x,deprecated=y
-#define __API_DEPRECATED_PLATFORM_bridgeos(x,y) bridgeos,introduced=x,deprecated=y
-
-#define __API_D(msg,x) __attribute__((availability(__API_DEPRECATED_PLATFORM_##x,message=msg)))
-#define __API_DEPRECATED_MSG2(msg,x) __API_D(msg,x)
-#define __API_DEPRECATED_MSG3(msg,x,y) __API_D(msg,x) __API_D(msg,y)
-#define __API_DEPRECATED_MSG4(msg,x,y,z) __API_DEPRECATED_MSG3(msg,x,y) __API_D(msg,z)
-#define __API_DEPRECATED_MSG5(msg,x,y,z,t) __API_DEPRECATED_MSG4(msg,x,y,z) __API_D(msg,t)
-#define __API_DEPRECATED_MSG6(msg,x,y,z,t,b) __API_DEPRECATED_MSG5(msg,x,y,z,t) __API_D(msg,b)
-#define __API_DEPRECATED_MSG_GET_MACRO(_1,_2,_3,_4,_5,_6,NAME,...) NAME
+    /*
+     * API Introductions
+     *
+     * Use to specify the release that a particular API became available.
+     *
+     * Platform names:
+     *   macos, ios, tvos, watchos, bridgeos
+     *
+     * Examples:
+     *    __API_AVAILABLE(macos(10.10))
+     *    __API_AVAILABLE(macos(10.9), ios(10.0))
+     *    __API_AVAILABLE(macos(10.4), ios(8.0), watchos(2.0), tvos(10.0))
+     *    __API_AVAILABLE(macos(10.4), ios(8.0), watchos(2.0), tvos(10.0), bridgeos(2.0))
+     */
+    #define __API_AVAILABLE_PLATFORM_macos(x) macos,introduced=x
+    #define __API_AVAILABLE_PLATFORM_macosx(x) macosx,introduced=x
+    #define __API_AVAILABLE_PLATFORM_ios(x) ios,introduced=x
+    #define __API_AVAILABLE_PLATFORM_watchos(x) watchos,introduced=x
+    #define __API_AVAILABLE_PLATFORM_tvos(x) tvos,introduced=x
+    #define __API_AVAILABLE_PLATFORM_bridgeos(x) bridgeos,introduced=x
+
+    #define __API_A(x) __attribute__((availability(__API_AVAILABLE_PLATFORM_##x)))
+    #define __API_AVAILABLE1(x) __API_A(x)
+    #define __API_AVAILABLE2(x,y) __API_A(x) __API_A(y)
+    #define __API_AVAILABLE3(x,y,z)  __API_A(x) __API_A(y) __API_A(z)
+    #define __API_AVAILABLE4(x,y,z,t) __API_A(x) __API_A(y) __API_A(z) __API_A(t)
+    #define __API_AVAILABLE5(x,y,z,t,b) __API_A(x) __API_A(y) __API_A(z) __API_A(t) __API_A(b)
+    #define __API_AVAILABLE_GET_MACRO(_1,_2,_3,_4,_5,NAME,...) NAME
+
+    /*
+     * API Deprecations
+     *
+     * Use to specify the release that a particular API became unavailable.
+     *
+     * Platform names:
+     *   macos, ios, tvos, watchos, bridgeos
+     *
+     * Examples:
+     *
+     *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8))
+     *    __API_DEPRECATED("No longer supported", macos(10.4, 10.8), ios(2.0, 3.0), watchos(2.0, 3.0), tvos(9.0, 10.0))
+     *
+     *    __API_DEPRECATED_WITH_REPLACEMENT("-setName:", tvos(10.0, 10.4), ios(9.0, 10.0))
+     *    __API_DEPRECATED_WITH_REPLACEMENT("SomeClassName", macos(10.4, 10.6), watchos(2.0, 3.0))
+     */
+    #define __API_DEPRECATED_PLATFORM_macos(x,y) macos,introduced=x,deprecated=y
+    #define __API_DEPRECATED_PLATFORM_macosx(x,y) macosx,introduced=x,deprecated=y
+    #define __API_DEPRECATED_PLATFORM_ios(x,y) ios,introduced=x,deprecated=y
+    #define __API_DEPRECATED_PLATFORM_watchos(x,y) watchos,introduced=x,deprecated=y
+    #define __API_DEPRECATED_PLATFORM_tvos(x,y) tvos,introduced=x,deprecated=y
+    #define __API_DEPRECATED_PLATFORM_bridgeos(x,y) bridgeos,introduced=x,deprecated=y
+
+    #define __API_D(msg,x) __attribute__((availability(__API_DEPRECATED_PLATFORM_##x,message=msg)))
+    #define __API_DEPRECATED_MSG2(msg,x) __API_D(msg,x)
+    #define __API_DEPRECATED_MSG3(msg,x,y) __API_D(msg,x) __API_D(msg,y)
+    #define __API_DEPRECATED_MSG4(msg,x,y,z) __API_DEPRECATED_MSG3(msg,x,y) __API_D(msg,z)
+    #define __API_DEPRECATED_MSG5(msg,x,y,z,t) __API_DEPRECATED_MSG4(msg,x,y,z) __API_D(msg,t)
+    #define __API_DEPRECATED_MSG6(msg,x,y,z,t,b) __API_DEPRECATED_MSG5(msg,x,y,z,t) __API_D(msg,b)
+    #define __API_DEPRECATED_MSG_GET_MACRO(_1,_2,_3,_4,_5,_6,NAME,...) NAME
 
-#if defined(__has_feature)
     #if __has_feature(attribute_availability_with_replacement)
         #define __API_R(rep,x) __attribute__((availability(__API_DEPRECATED_PLATFORM_##x,replacement=rep)))
     #else
         #define __API_R(rep,x) __attribute__((availability(__API_DEPRECATED_PLATFORM_##x)))
     #endif
-#else
-    #define __API_R(rep,x) __attribute__((availability(__API_DEPRECATED_PLATFORM_##x)))
-#endif
-
-#define __API_DEPRECATED_REP2(rep,x) __API_R(rep,x)
-#define __API_DEPRECATED_REP3(rep,x,y) __API_R(rep,x) __API_R(rep,y)
-#define __API_DEPRECATED_REP4(rep,x,y,z)  __API_DEPRECATED_REP3(rep,x,y) __API_R(rep,z)
-#define __API_DEPRECATED_REP5(rep,x,y,z,t) __API_DEPRECATED_REP4(rep,x,y,z) __API_R(rep,t)
-#define __API_DEPRECATED_REP6(rep,x,y,z,t,b) __API_DEPRECATED_REP5(rep,x,y,z,t) __API_R(rep,b)
-#define __API_DEPRECATED_REP_GET_MACRO(_1,_2,_3,_4,_5,_6,NAME,...) NAME
 
-/*
- * API Unavailability
- * Use to specify that an API is unavailable for a particular platform.
- *
- * Example:
- *    __API_UNAVAILABLE(macos)
- *    __API_UNAVAILABLE(watchos, tvos)
- */
-#define __API_UNAVAILABLE_PLATFORM_macos macos,unavailable
-#define __API_UNAVAILABLE_PLATFORM_macosx macosx,unavailable
-#define __API_UNAVAILABLE_PLATFORM_ios ios,unavailable
-#define __API_UNAVAILABLE_PLATFORM_watchos watchos,unavailable
-#define __API_UNAVAILABLE_PLATFORM_tvos tvos,unavailable
-#define __API_UNAVAILABLE_PLATFORM_bridgeos bridgeos,unavailable
-
-#define __API_U(x) __attribute__((availability(__API_UNAVAILABLE_PLATFORM_##x)))
-#define __API_UNAVAILABLE1(x) __API_U(x)
-#define __API_UNAVAILABLE2(x,y) __API_U(x) __API_U(y)
-#define __API_UNAVAILABLE3(x,y,z) __API_UNAVAILABLE2(x,y) __API_U(z)
-#define __API_UNAVAILABLE4(x,y,z,t) __API_UNAVAILABLE3(x,y) __API_U(b)
-#define __API_UNAVAILABLE_GET_MACRO(_1,_2,_3,_4,NAME,...) NAME
+    #define __API_DEPRECATED_REP2(rep,x) __API_R(rep,x)
+    #define __API_DEPRECATED_REP3(rep,x,y) __API_R(rep,x) __API_R(rep,y)
+    #define __API_DEPRECATED_REP4(rep,x,y,z)  __API_DEPRECATED_REP3(rep,x,y) __API_R(rep,z)
+    #define __API_DEPRECATED_REP5(rep,x,y,z,t) __API_DEPRECATED_REP4(rep,x,y,z) __API_R(rep,t)
+    #define __API_DEPRECATED_REP6(rep,x,y,z,t,b) __API_DEPRECATED_REP5(rep,x,y,z,t) __API_R(rep,b)
+    #define __API_DEPRECATED_REP_GET_MACRO(_1,_2,_3,_4,_5,_6,NAME,...) NAME
+
+    /*
+     * API Unavailability
+     * Use to specify that an API is unavailable for a particular platform.
+     *
+     * Example:
+     *    __API_UNAVAILABLE(macos)
+     *    __API_UNAVAILABLE(watchos, tvos)
+     */
+    #define __API_UNAVAILABLE_PLATFORM_macos macos,unavailable
+    #define __API_UNAVAILABLE_PLATFORM_macosx macosx,unavailable
+    #define __API_UNAVAILABLE_PLATFORM_ios ios,unavailable
+    #define __API_UNAVAILABLE_PLATFORM_watchos watchos,unavailable
+    #define __API_UNAVAILABLE_PLATFORM_tvos tvos,unavailable
+    #define __API_UNAVAILABLE_PLATFORM_bridgeos bridgeos,unavailable
+
+    #define __API_U(x) __attribute__((availability(__API_UNAVAILABLE_PLATFORM_##x)))
+    #define __API_UNAVAILABLE1(x) __API_U(x)
+    #define __API_UNAVAILABLE2(x,y) __API_U(x) __API_U(y)
+    #define __API_UNAVAILABLE3(x,y,z) __API_UNAVAILABLE2(x,y) __API_U(z)
+    #define __API_UNAVAILABLE4(x,y,z,t) __API_UNAVAILABLE3(x,y) __API_U(b)
+    #define __API_UNAVAILABLE_GET_MACRO(_1,_2,_3,_4,NAME,...) NAME
+#else 
+
+ /* 
+  * Evaluate to nothing for compilers that don't support clang language extensions.  
+  */
+    
+ #define __API_AVAILABLE_GET_MACRO(...)
+ #define __API_DEPRECATED_MSG_GET_MACRO(...)
+ #define __API_DEPRECATED_REP_GET_MACRO(...)
+ #define __API_UNAVAILABLE_GET_MACRO(...)
+#endif /* #if defined(__has_feature) && defined(__has_attribute) && __has_attribute(availability) */
 
 /*
  * Swift compiler version
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-06-14 00:14:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-06-29 23:01:03.000000000 -0400
@@ -34,7 +34,7 @@
 #include <IOKit/graphics/IOFramebufferShared.h>
 
 
-#define IOFRAMEBUFFER_REV           4
+#define IOFRAMEBUFFER_REV           5
 
 
 class IOFramebuffer;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-06-14 00:14:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-06-29 23:01:03.000000000 -0400
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     54
+#define IOGRAPHICSTYPES_REV     55
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkInterface.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkInterface.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkInterface.h	2017-06-14 00:12:11.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkInterface.h	2017-06-29 22:55:32.000000000 -0400
@@ -310,6 +310,7 @@
         uint16_t                    txStartDelayQueueLength;	/* optional */
         uint16_t                    txStartDelayTimeout;        /* optional */
         IOOptionBits                clientBehavior;
+        thread_call_t               inputEventThreadCall; // inputEvent() thread call
     };
 
     ExpansionData *         _reserved;
@@ -341,6 +342,7 @@
                                 mbuf_t * first_packet, mbuf_t * last_packet,
                                 uint32_t *  cnt, uint32_t * len);
     void            notifyDriver( uint32_t type, void * data );
+    static void     handleNetworkInputEvent(thread_call_param_t param0, thread_call_param_t param1);
 
 public:
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkStats.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkStats.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkStats.h	2017-06-14 00:12:11.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/network/IONetworkStats.h	2017-06-29 22:55:32.000000000 -0400
@@ -23,6 +23,8 @@
 #ifndef _IONETWORKSTATS_H
 #define _IONETWORKSTATS_H
 
+#include <libkern/OSTypes.h>
+
 /*! @header IONetworkStats.h
     @discussion Generic network statistics. */
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2017-06-14 00:12:28.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2017-06-29 22:55:29.000000000 -0400
@@ -102,6 +102,7 @@
 #endif
     IOReturn setDeviceASPMBits(IOPCIDevice * device, uint32_t bits);
     IOReturn setDeviceL1PMBits(IOPCIDevice * device, uint32_t bits);
+    IOReturn setDeviceCLKREQBits(IOPCIDevice * device, uint32_t bits);
 
     IOReturn setDevicePowerState(IOPCIDevice * device, IOOptionBits options,
 								 unsigned long prevState, unsigned long newState);
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/_mcontext.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/_mcontext.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/_mcontext.h	2017-06-14 00:03:49.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/_mcontext.h	2017-06-29 22:45:12.000000000 -0400
@@ -29,8 +29,9 @@
 #ifndef __I386_MCONTEXT_H_
 #define __I386_MCONTEXT_H_
 
+#include <sys/cdefs.h> /* __DARWIN_UNIX03 */
 #include <sys/appleapiopts.h>
-#include <mach/i386/_structs.h>
+#include <mach/machine/_structs.h>
 
 #ifndef _STRUCT_MCONTEXT32
 #if __DARWIN_UNIX03
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h	2017-06-14 00:03:48.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/cpuid.h	2017-06-29 22:45:12.000000000 -0400
@@ -225,12 +225,10 @@
 #define CPUID_MODEL_SKYLAKE_ULX		0x4E
 #define CPUID_MODEL_SKYLAKE_DT		0x5E
 #define CPUID_MODEL_SKYLAKE_W		0x55
-#if !defined(RC_HIDE_XNU_KABYLAKE)
 #define CPUID_MODEL_KABYLAKE            0x8E
 #define CPUID_MODEL_KABYLAKE_ULT        0x8E
 #define CPUID_MODEL_KABYLAKE_ULX        0x8E
 #define CPUID_MODEL_KABYLAKE_DT         0x9E
-#endif /* not RC_HIDE_XNU_KABYLAKE */
 
 #define CPUID_VMM_FAMILY_UNKNOWN	0x0
 #define CPUID_VMM_FAMILY_VMWARE		0x1
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h	2017-06-14 00:04:03.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/bits.h	2017-06-29 22:45:30.000000000 -0400
@@ -47,6 +47,24 @@
 #define bit_clear(x, b)			((x) &= ~BIT(b))
 #define bit_test(x, b)			((bool)((x) & BIT(b)))
 
+/* Non-atomically clear the bit and returns whether the bit value was changed */
+inline static bool
+bit_clear_if_set(uint64_t bitmap, int bit)
+{
+    bool bit_is_set = bit_test(bitmap, bit);
+    bit_clear(bitmap, bit);
+    return bit_is_set;
+}
+
+/* Non-atomically set the bit and returns whether the bit value was changed */
+inline static bool
+bit_set_if_clear(uint64_t bitmap, int bit)
+{
+    bool bit_is_set = bit_test(bitmap, bit);
+    bit_set(bitmap, bit);
+    return !bit_is_set;
+}
+
 /* Returns the most significant '1' bit, or -1 if all zeros */
 inline static int
 bit_first(uint64_t bitmap)
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2017-06-14 00:04:02.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2017-06-29 22:45:29.000000000 -0400
@@ -245,6 +245,15 @@
 #define STACKSHOT_MEM_AND_IO_SNAPSHOT_MAGIC	0xbfcabcde
 #define STACKSHOT_MICRO_SNAPSHOT_MAGIC		0x31c54011
 
+#define KF_INITIALIZED (0x1)
+#define KF_SERIAL_OVRD (0x2)
+#define KF_PMAPV_OVRD (0x4)
+#define KF_MATV_OVRD (0x8)
+#define KF_STACKSHOT_OVRD (0x10)
+#define KF_COMPRSV_OVRD (0x20)
+
+boolean_t kern_feature_override(uint32_t fmask);
+
 /*
  * Any updates to this header should be also updated in astris as it can not
  * grab this header from the SDK.
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h	2017-06-14 00:04:02.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h	2017-06-29 22:45:29.000000000 -0400
@@ -474,6 +474,8 @@
 #define STACKSHOT_KCTYPE_JETSAM_COALITION_SNAPSHOT 0x920u /* struct jetsam_coalition_snapshot */
 #define STACKSHOT_KCTYPE_JETSAM_COALITION 0x921u	/* uint64_t */
 
+#define STACKSHOT_KCTYPE_THREAD_POLICY_VERSION 0x922u /* THREAD_POLICY_INTERNAL_STRUCT_VERSION in uint32 */
+
 struct stack_snapshot_frame32 {
 	uint32_t lr;
 	uint32_t sp;
@@ -624,6 +626,33 @@
 	uint64_t ths_thread_t;
 } __attribute__((packed));
 
+
+struct thread_snapshot_v4 {
+	uint64_t ths_thread_id;
+	uint64_t ths_wait_event;
+	uint64_t ths_continuation;
+	uint64_t ths_total_syscalls;
+	uint64_t ths_voucher_identifier;
+	uint64_t ths_dqserialnum;
+	uint64_t ths_user_time;
+	uint64_t ths_sys_time;
+	uint64_t ths_ss_flags;
+	uint64_t ths_last_run_time;
+	uint64_t ths_last_made_runnable_time;
+	uint32_t ths_state;
+	uint32_t ths_sched_flags;
+	int16_t ths_base_priority;
+	int16_t ths_sched_priority;
+	uint8_t ths_eqos;
+	uint8_t ths_rqos;
+	uint8_t ths_rqos_override;
+	uint8_t ths_io_tier;
+	uint64_t ths_thread_t;
+	uint64_t ths_requested_policy;
+	uint64_t ths_effective_policy;
+} __attribute__((packed));
+
+
 struct thread_group_snapshot {
 	uint64_t tgs_id;
 	char tgs_name[16];
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_call.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_call.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_call.h	2017-06-14 00:04:08.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_call.h	2017-06-29 22:45:34.000000000 -0400
@@ -199,6 +199,22 @@
 						thread_call_param_t	param0,
 						thread_call_priority_t  pri);
 
+ /*!
+  @function thread_call_allocate_with_options
+  @abstract Allocate a thread call to execute with a specified priority.
+  @discussion Identical to thread_call_allocate, except that priority
+  and options are specified by caller.
+  @param func Callback to invoke when thread call is scheduled.
+  @param param0 First argument to pass to callback.
+  @param pri Priority of item.
+  @param options Options for item.
+  @result Thread call which can be passed to thread_call_enter variants.
+  */
+extern thread_call_t	thread_call_allocate_with_options(
+						thread_call_func_t	func,
+						thread_call_param_t	param0,
+						thread_call_priority_t  pri,
+						thread_call_options_t   options);
 
 
 /*!
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSKextLib.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSKextLib.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSKextLib.h	2017-06-14 00:04:01.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSKextLib.h	2017-06-29 22:45:22.000000000 -0400
@@ -227,6 +227,12 @@
  */
 #define kOSKextReturnStopping                        libkern_kext_err(0x1a)
 
+/*!
+ * @define   kOSKextReturnSystemPolicy
+ * @abstract The kext was prevented from loading due to system policy.
+ */
+#define kOSKextReturnSystemPolicy                    libkern_kext_err(0x1b)
+
 #if PRAGMA_MARK
 #pragma mark -
 /********************************************************************/
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/error.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/error.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/error.h	2017-06-14 00:04:22.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/error.h	2017-06-29 22:45:36.000000000 -0400
@@ -80,7 +80,7 @@
 #define	ERR_ROUTINE_NIL		(mach_error_fn_t)0
 
 
-#define	err_system(x)		(((x)&0x3f)<<26)
+#define	err_system(x)		((signed)((((unsigned)(x))&0x3f)<<26))
 #define err_sub(x)		(((x)&0xfff)<<14)
 
 #define err_get_system(err)	(((err)>>26)&0x3f)
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/_structs.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/_structs.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/_structs.h	2017-06-14 00:03:49.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/_structs.h	2017-06-29 22:45:13.000000000 -0400
@@ -32,6 +32,9 @@
 #ifndef	_MACH_I386__STRUCTS_H_
 #define	_MACH_I386__STRUCTS_H_
 
+#include <sys/cdefs.h> /* __DARWIN_UNIX03 */
+#include <machine/types.h> /* __uint8_t */
+
 /*
  * i386 is the structure that is exported to user threads for 
  * use in status/mutate calls.  This structure should never change.
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/thread_status.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/thread_status.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/thread_status.h	2017-06-14 00:03:49.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/thread_status.h	2017-06-29 22:45:13.000000000 -0400
@@ -67,7 +67,7 @@
 #ifndef	_MACH_I386_THREAD_STATUS_H_
 #define _MACH_I386_THREAD_STATUS_H_
 
-#include <mach/i386/_structs.h>
+#include <mach/machine/_structs.h>
 #include <mach/message.h>
 #include <mach/i386/fp_reg.h>
 #include <mach/i386/thread_state.h>
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/vm_param.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/vm_param.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/vm_param.h	2017-06-14 00:03:49.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/i386/vm_param.h	2017-06-29 22:45:13.000000000 -0400
@@ -137,7 +137,11 @@
 /*
  * default top of user stack... it grows down from here
  */
-#define VM_USRSTACK64		((user_addr_t) 0x00007FFF5FC00000ULL)
+#define VM_USRSTACK64		((user_addr_t) 0x00007FFEEFC00000ULL)
+
+/*
+ * XXX TODO: Obsolete?
+ */
 #define VM_DYLD64		((user_addr_t) 0x00007FFF5FC00000ULL)
 #define VM_LIB64_SHR_DATA	((user_addr_t) 0x00007FFF60000000ULL)
 #define VM_LIB64_SHR_TEXT	((user_addr_t) 0x00007FFF80000000ULL)
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine/_structs.h	2017-06-29 22:45:20.000000000 -0400
@@ -0,0 +1,38 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ * 
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ * 
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ * 
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ * 
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+
+#ifndef _MACH_MACHINE__STRUCTS_H_
+#define _MACH_MACHINE__STRUCTS_H_
+
+#if defined (__i386__) || defined(__x86_64__)
+#include "mach/i386/_structs.h"
+#else
+#error architecture not supported
+#endif
+
+#endif /* _MACH_MACHINE__STRUCTS_H_ */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine.h	2017-06-14 00:04:25.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/machine.h	2017-06-29 22:45:38.000000000 -0400
@@ -350,9 +350,7 @@
 #define CPUFAMILY_INTEL_HASWELL		0x10b282dc
 #define CPUFAMILY_INTEL_BROADWELL	0x582ed09c
 #define CPUFAMILY_INTEL_SKYLAKE		0x37fc219f
-#if !defined(RC_HIDE_XNU_KABYLAKE)
 #define CPUFAMILY_INTEL_KABYLAKE	0x0f817246
-#endif /* not RC_HIDE_XNU_KABYLAKE */
 #define CPUFAMILY_ARM_9			0xe73283ae
 #define CPUFAMILY_ARM_11		0x8ff620d8
 #define CPUFAMILY_ARM_XSCALE		0x53b005f5
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h	2017-06-14 00:04:27.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/shared_region.h	2017-06-29 22:45:40.000000000 -0400
@@ -42,10 +42,10 @@
 #define SHARED_REGION_NESTING_MIN_I386		0x00200000ULL
 #define SHARED_REGION_NESTING_MAX_I386		0xFFE00000ULL
 
-#define SHARED_REGION_BASE_X86_64		0x00007FFF70000000ULL
-#define SHARED_REGION_SIZE_X86_64		0x000000008FE00000ULL
-#define SHARED_REGION_NESTING_BASE_X86_64 	0x00007FFF70000000ULL
-#define SHARED_REGION_NESTING_SIZE_X86_64	0x000000008FE00000ULL
+#define SHARED_REGION_BASE_X86_64		0x00007FFF00000000ULL
+#define SHARED_REGION_SIZE_X86_64		0x00000000FFE00000ULL
+#define SHARED_REGION_NESTING_BASE_X86_64 	0x00007FFF00000000ULL
+#define SHARED_REGION_NESTING_SIZE_X86_64	0x00000000FFE00000ULL
 #define SHARED_REGION_NESTING_MIN_X86_64	0x0000000000200000ULL
 #define SHARED_REGION_NESTING_MAX_X86_64	0xFFFFFFFFFFE00000ULL
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h	2017-06-14 00:04:29.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/vm_statistics.h	2017-06-29 22:45:43.000000000 -0400
@@ -451,6 +451,12 @@
 
 #define VM_MEMORY_IOSURFACE 88
 
+#define VM_MEMORY_LIBNETWORK 89
+
+#define VM_MEMORY_AUDIO 90
+
+#define VM_MEMORY_VIDEOBITSTREAM 91
+
 /* Reserve 240-255 for application */
 #define VM_MEMORY_APPLICATION_SPECIFIC_1 240
 #define VM_MEMORY_APPLICATION_SPECIFIC_16 255
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach_debug/hash_info.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach_debug/hash_info.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach_debug/hash_info.h	2017-06-14 00:04:02.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach_debug/hash_info.h	2017-06-29 22:45:27.000000000 -0400
@@ -59,6 +59,8 @@
 #ifndef	_MACH_DEBUG_HASH_INFO_H_
 #define _MACH_DEBUG_HASH_INFO_H_
 
+#include <mach/machine/vm_types.h> /* natural_t */
+
 /*
  *	Remember to update the mig type definitions
  *	in mach_debug_types.defs when adding/removing fields.
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/spl.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/spl.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/spl.h	2017-06-14 00:04:00.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/machine/spl.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,65 +0,0 @@
-/*
- * Copyright (c) 2000-2007 Apple Inc. All rights reserved.
- *
- * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
- * 
- * This file contains Original Code and/or Modifications of Original Code
- * as defined in and that are subject to the Apple Public Source License
- * Version 2.0 (the 'License'). You may not use this file except in
- * compliance with the License. The rights granted to you under the License
- * may not be used to create, or enable the creation or redistribution of,
- * unlawful or unlicensed copies of an Apple operating system, or to
- * circumvent, violate, or enable the circumvention or violation of, any
- * terms of an Apple operating system software license agreement.
- * 
- * Please obtain a copy of the License at
- * http://www.opensource.apple.com/apsl/ and read it before using this file.
- * 
- * The Original Code and all software distributed under the License are
- * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
- * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
- * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
- * Please see the License for the specific language governing rights and
- * limitations under the License.
- * 
- * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
- */
-#ifndef _BSD_MACHINE_SPL_H_
-#define _BSD_MACHINE_SPL_H_
-
-#ifndef __ASSEMBLER__
-
-#if !defined(__LP64__) || defined(XNU_KERNEL_PRIVATE)
-/*
- *	Machine-dependent SPL definitions.
- *
- */
-typedef unsigned	spl_t;
-
-extern unsigned	int sploff(void);
-extern unsigned	int splhigh(void);
-extern unsigned	int splsched(void);
-extern unsigned	int splclock(void);
-extern unsigned	int splpower(void);
-extern unsigned	int splvm(void);
-extern unsigned	int splbio(void);
-extern unsigned	int splimp(void);
-extern unsigned	int spltty(void);
-extern unsigned	int splnet(void);
-extern unsigned	int splsoftclock(void);
-
-extern void	spllo(void);
-extern void	spl0(void);
-extern void	splon(unsigned int level);
-extern void	splx(unsigned int level);
-extern void	spln(unsigned int level);
-#define splstatclock()	splhigh()
-
-#endif  /* !__LP64__ || XNU_KERNEL_PRIVATE */
-
-#endif /* __ASSEMBLER__ */
-
-
-
-#endif /* _BSD_MACHINE_SPL_H_ */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/if_dl.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/if_dl.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/if_dl.h	2017-06-14 00:04:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/if_dl.h	2017-06-29 22:45:27.000000000 -0400
@@ -65,6 +65,8 @@
 #define _NET_IF_DL_H_
 #include <sys/appleapiopts.h>
 
+#include <sys/types.h>
+
 
 /*
  * A Link-Level Sockaddr may specify the interface in one of two
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h	2017-06-14 00:04:13.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h	2017-06-29 22:45:25.000000000 -0400
@@ -66,6 +66,7 @@
 #include <sys/types.h>
 #include <sys/appleapiopts.h>
 #include <machine/endian.h>
+#include <machine/types.h> /* __uint32_t */
 
 #if !defined(_POSIX_C_SOURCE) || defined(_DARWIN_C_SOURCE)
 typedef	__uint32_t tcp_seq;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h	2017-06-14 00:04:14.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h	2017-06-29 22:45:26.000000000 -0400
@@ -409,6 +409,7 @@
 	u_int32_t	tcps_mss_to_low;	/* Change MSS to low using link status report */
 	u_int32_t	tcps_ecn_fallback_droprst; /* ECN fallback caused by connection drop due to RST */
 	u_int32_t	tcps_ecn_fallback_droprxmt; /* ECN fallback due to drop after multiple retransmits */
+	u_int32_t	tcps_ecn_fallback_synrst; /* ECN fallback due to rst after syn */
 
 	u_int32_t	tcps_mptcp_rcvmemdrop;	/* MPTCP packets dropped for lack of memory */
 	u_int32_t	tcps_mptcp_rcvduppack;	/* MPTCP duplicate-only packets received */
@@ -425,6 +426,34 @@
 	u_int32_t	tcps_timer_drift_le_1000_ms;	/* Timer drift less or equal to 1000 ms */
 	u_int32_t	tcps_timer_drift_gt_1000_ms;	/* Timer drift greater than 1000 ms */
 
+	u_int32_t	tcps_mptcp_handover_attempt;	/* Total number of MPTCP-attempts using handover mode */
+	u_int32_t	tcps_mptcp_interactive_attempt;	/* Total number of MPTCP-attempts using interactive mode */
+	u_int32_t	tcps_mptcp_aggregate_attempt;	/* Total number of MPTCP-attempts using aggregate mode */
+	u_int32_t	tcps_mptcp_fp_handover_attempt; /* Same as previous three but only for first-party apps */
+	u_int32_t	tcps_mptcp_fp_interactive_attempt;
+	u_int32_t	tcps_mptcp_fp_aggregate_attempt;
+	u_int32_t	tcps_mptcp_heuristic_fallback;	/* Total number of MPTCP-connections that fell back due to heuristics */
+	u_int32_t	tcps_mptcp_fp_heuristic_fallback;	/* Same as previous but for first-party apps */
+	u_int32_t	tcps_mptcp_handover_success_wifi;	/* Total number of successfull handover-mode connections that *started* on WiFi */
+	u_int32_t	tcps_mptcp_handover_success_cell;	/* Total number of successfull handover-mode connections that *started* on Cell */
+	u_int32_t	tcps_mptcp_interactive_success;		/* Total number of interactive-mode connections that negotiated MPTCP */
+	u_int32_t	tcps_mptcp_aggregate_success;		/* Same as previous but for aggregate */
+	u_int32_t	tcps_mptcp_fp_handover_success_wifi;	/* Same as previous four, but for first-party apps */
+	u_int32_t	tcps_mptcp_fp_handover_success_cell;
+	u_int32_t	tcps_mptcp_fp_interactive_success;
+	u_int32_t	tcps_mptcp_fp_aggregate_success;
+	u_int32_t	tcps_mptcp_handover_cell_from_wifi;	/* Total number of connections that use cell in handover-mode (coming from WiFi) */
+	u_int32_t	tcps_mptcp_handover_wifi_from_cell;	/* Total number of connections that use WiFi in handover-mode (coming from cell) */
+	u_int32_t	tcps_mptcp_interactive_cell_from_wifi;	/* Total number of connections that use cell in interactive mode (coming from WiFi) */
+	u_int64_t	tcps_mptcp_handover_cell_bytes;		/* Total number of bytes sent on cell in handover-mode (on new subflows, ignoring initial one) */
+	u_int64_t	tcps_mptcp_interactive_cell_bytes;	/* Same as previous but for interactive */
+	u_int64_t	tcps_mptcp_aggregate_cell_bytes;
+	u_int64_t	tcps_mptcp_handover_all_bytes;		/* Total number of bytes sent in handover */
+	u_int64_t	tcps_mptcp_interactive_all_bytes;
+	u_int64_t	tcps_mptcp_aggregate_all_bytes;
+	u_int32_t	tcps_mptcp_back_to_wifi;	/* Total number of connections that succeed to move traffic away from cell (when starting on cell) */
+	u_int32_t	tcps_mptcp_wifi_proxy;		/* Total number of new subflows that fell back to regular TCP on cell */
+	u_int32_t	tcps_mptcp_cell_proxy;		/* Total number of new subflows that fell back to regular TCP on WiFi */
 };
 
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/os/log.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/os/log.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/os/log.h	2017-06-14 00:03:53.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/os/log.h	2017-06-29 22:45:15.000000000 -0400
@@ -48,6 +48,7 @@
 
 extern void *__dso_handle;
 
+
 OS_ALWAYS_INLINE static inline void _os_log_verify_format_str(__unused const char *msg, ...) __attribute__((format(os_log, 1, 2)));
 OS_ALWAYS_INLINE static inline void _os_log_verify_format_str(__unused const char *msg, ...) { /* placeholder */ }
 
@@ -485,6 +486,7 @@
     __asm__(""); /* avoid tailcall */                                                                                 \
 })
 
+
 /*!
  * @function _os_log_internal
  *
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h	2017-06-14 00:04:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h	2017-06-29 22:45:35.000000000 -0400
@@ -88,8 +88,11 @@
 extern void	bzero(void *, size_t);
 
 
-#if !defined(KASAN) && !defined(DISABLE_FORTIFY_SOURCE)
-
+#if defined(__MAC_OS_X_VERSION_MIN_REQUIRED) && __MAC_OS_X_VERSION_MIN_REQUIRED < __MAC_10_13
+/* older deployment target */
+#elif defined(KASAN) || (defined (_FORTIFY_SOURCE) && _FORTIFY_SOURCE == 0)
+/* FORTIFY_SOURCE disabled */
+#else /* _chk macros */
 #if __has_builtin(__builtin___memcpy_chk)
 #define memcpy(dest, src, len) __builtin___memcpy_chk(dest, src, len, __builtin_object_size(dest, 0))
 #endif
@@ -126,8 +129,7 @@
 #define bcopy(src, dest, len) __builtin___memmove_chk(dest, src, len, __builtin_object_size(dest, 0))
 #endif
 
-#endif // !defined(KASAN) && !defined(DISABLE_FORTIFY_SOURCE)
-
+#endif /* _chk macros */
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blkcnt_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blkcnt_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blkcnt_t.h	2017-06-14 00:04:29.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blkcnt_t.h	2017-06-29 22:45:36.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _BLKCNT_T 
 #define _BLKCNT_T 
+#include <sys/_types.h> /* __darwin_blkcnt_t */
 typedef __darwin_blkcnt_t        blkcnt_t; 
 #endif  /* _BLKCNT_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blksize_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blksize_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blksize_t.h	2017-06-14 00:04:29.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_blksize_t.h	2017-06-29 22:45:36.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _BLKSIZE_T 
 #define _BLKSIZE_T 
+#include <sys/_types.h> /* __darwin_blksize_t */
 typedef __darwin_blksize_t        blksize_t; 
 #endif  /* _BLKSIZE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_caddr_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_caddr_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_caddr_t.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_caddr_t.h	2017-06-29 22:45:36.000000000 -0400
@@ -0,0 +1,31 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ * 
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ * 
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ * 
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ * 
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+#ifndef _CADDR_T
+#define _CADDR_T
+typedef	char *		caddr_t;
+#endif /* _CADDR_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_clock_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_clock_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_clock_t.h	2017-06-14 00:04:29.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_clock_t.h	2017-06-29 22:45:37.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _CLOCK_T
 #define _CLOCK_T
+#include <machine/types.h> /* __darwin_clock_t */
 typedef __darwin_clock_t        clock_t;
 #endif /* _CLOCK_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ct_rune_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ct_rune_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ct_rune_t.h	2017-06-14 00:04:29.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ct_rune_t.h	2017-06-29 22:45:36.000000000 -0400
@@ -28,5 +28,6 @@
 
 #ifndef _CT_RUNE_T
 #define _CT_RUNE_T
+#include <machine/_types.h> /* __darwin_ct_rune_t */
 typedef __darwin_ct_rune_t ct_rune_t;
 #endif /* _CT_RUNE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_dev_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_dev_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_dev_t.h	2017-06-14 00:04:29.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_dev_t.h	2017-06-29 22:45:37.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _DEV_T 
 #define _DEV_T 
+#include <sys/_types.h> /* __darwin_dev_t */
 typedef __darwin_dev_t        dev_t;	/* device number */ 
 #endif  /* _DEV_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fd_def.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fd_def.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fd_def.h	2017-06-14 00:04:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fd_def.h	2017-06-29 22:45:38.000000000 -0400
@@ -27,6 +27,9 @@
  */
 #ifndef _FD_SET
 #define _FD_SET
+
+#include <machine/types.h> /* __int32_t */
+
 /*
  * Select uses bit masks of file descriptors in longs.  These macros
  * manipulate such bit fields (the filesystem macros use chars).  The
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsblkcnt_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsblkcnt_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsblkcnt_t.h	2017-06-14 00:04:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsblkcnt_t.h	2017-06-29 22:45:38.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _FSBLKCNT_T
 #define _FSBLKCNT_T
+#include <sys/_types.h> /* __darwin_fsblkcnt_t */
 typedef __darwin_fsblkcnt_t		fsblkcnt_t;
 #endif /* _FSBLKCNT_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsfilcnt_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsfilcnt_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsfilcnt_t.h	2017-06-14 00:04:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsfilcnt_t.h	2017-06-29 22:45:38.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _FSFILCNT_T
 #define _FSFILCNT_T
+#include <sys/_types.h> /* __darwin_fsfilcnt_t */
 typedef __darwin_fsfilcnt_t		fsfilcnt_t;
 #endif /* _FSFILCNT_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsid_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsid_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsid_t.h	2017-06-14 00:04:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsid_t.h	2017-06-29 22:45:38.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _FSID_T
 #define _FSID_T
+#include <sys/_types/_int32_t.h> /* int32_t */
 typedef struct fsid { int32_t val[2]; } fsid_t;	/* file system id type */
 #endif /* _FSID_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsobj_id_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsobj_id_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsobj_id_t.h	2017-06-14 00:04:30.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_fsobj_id_t.h	2017-06-29 22:45:39.000000000 -0400
@@ -28,6 +28,8 @@
 #ifndef _FSOBJ_ID_T
 #define _FSOBJ_ID_T
 
+#include <sys/_types/_u_int32_t.h> /* u_int32_t */
+
 typedef struct fsobj_id {
 	u_int32_t fid_objno;
 	u_int32_t fid_generation;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_gid_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_gid_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_gid_t.h	2017-06-14 00:04:31.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_gid_t.h	2017-06-29 22:45:39.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _GID_T 
 #define _GID_T 
+#include <sys/_types.h> /* __darwin_gid_t */
 typedef __darwin_gid_t	gid_t; 
 #endif 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_id_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_id_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_id_t.h	2017-06-14 00:04:31.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_id_t.h	2017-06-29 22:45:39.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _ID_T 
 #define _ID_T 
+#include <sys/_types.h> /* __darwin_id_t */
 typedef __darwin_id_t	id_t;		/* can hold pid_t, gid_t, or uid_t */
 #endif /* _ID_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_addr_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_addr_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_addr_t.h	2017-06-14 00:04:31.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_addr_t.h	2017-06-29 22:45:39.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _IN_ADDR_T
 #define _IN_ADDR_T
+#include <machine/types.h> /* __uint32_t */
 typedef	__uint32_t	in_addr_t;	/* base type for internet address */
 #endif /* _IN_ADDR_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_port_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_port_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_port_t.h	2017-06-14 00:04:31.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_in_port_t.h	2017-06-29 22:45:39.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _IN_PORT_T
 #define _IN_PORT_T
+#include <machine/types.h> /* __uint16_t */
 typedef	__uint16_t		in_port_t;
 #endif /* _IN_PORT_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino64_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino64_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino64_t.h	2017-06-14 00:04:31.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino64_t.h	2017-06-29 22:45:39.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _INO64_T 
 #define _INO64_T 
+#include <sys/_types.h> /* __darwin_ino64_t */
 typedef __darwin_ino64_t        ino64_t; 	/* 64bit inode number */
 #endif  /* _INO64_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino_t.h	2017-06-14 00:04:31.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ino_t.h	2017-06-29 22:45:39.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _INO_T 
 #define _INO_T 
+#include <sys/_types.h> /* __darwin_ino_t */
 typedef	__darwin_ino_t		ino_t;		/* inode number */
 #endif  /* _INO_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_intptr_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_intptr_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_intptr_t.h	2017-06-14 00:04:32.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_intptr_t.h	2017-06-29 22:45:40.000000000 -0400
@@ -27,5 +27,7 @@
  */
 #ifndef _INTPTR_T
 #define _INTPTR_T
+#include <machine/types.h> /* __darwin_intptr_t */
+
 typedef __darwin_intptr_t	intptr_t;
 #endif /* _INTPTR_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_iovec_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_iovec_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_iovec_t.h	2017-06-14 00:04:32.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_iovec_t.h	2017-06-29 22:45:40.000000000 -0400
@@ -27,6 +27,7 @@
  */
 #ifndef _STRUCT_IOVEC
 #define	_STRUCT_IOVEC
+#include <sys/_types/_size_t.h> /* size_t */
 struct iovec {
 	void *   iov_base;	/* [XSI] Base address of I/O memory region */
 	size_t	 iov_len;	/* [XSI] Size of region iov_base points to */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_key_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_key_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_key_t.h	2017-06-14 00:04:32.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_key_t.h	2017-06-29 22:45:40.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _KEY_T 
 #define _KEY_T 
+#include <machine/types.h> /* __int32_t */
 typedef __int32_t        key_t; 	/* IPC key (for Sys V IPC) */
 #endif  /* _KEY_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mach_port_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mach_port_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mach_port_t.h	2017-06-14 00:04:32.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mach_port_t.h	2017-06-29 22:45:40.000000000 -0400
@@ -46,5 +46,6 @@
 
 #ifndef _MACH_PORT_T
 #define _MACH_PORT_T
+#include <sys/_types.h> /* __darwin_mach_port_t */
 typedef __darwin_mach_port_t mach_port_t;
 #endif /* _MACH_PORT_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mbstate_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mbstate_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mbstate_t.h	2017-06-14 00:04:32.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mbstate_t.h	2017-06-29 22:45:40.000000000 -0400
@@ -28,5 +28,6 @@
 
 #ifndef _MBSTATE_T
 #define _MBSTATE_T
+#include <machine/types.h> /* __darwin_mbstate_t */
 typedef __darwin_mbstate_t mbstate_t;
 #endif /* _MBSTATE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mode_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mode_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mode_t.h	2017-06-14 00:04:32.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_mode_t.h	2017-06-29 22:45:40.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _MODE_T 
 #define _MODE_T 
+#include <sys/_types.h> /* __darwin_mode_t */
 typedef	__darwin_mode_t		mode_t;
 #endif  /* _MODE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_nlink_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_nlink_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_nlink_t.h	2017-06-14 00:04:32.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_nlink_t.h	2017-06-29 22:45:41.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _NLINK_T 
 #define _NLINK_T 
+#include <machine/types.h> /* __uint16_t */
 typedef __uint16_t        nlink_t;  	/* link count */
 #endif  /* _NLINK_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_off_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_off_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_off_t.h	2017-06-14 00:04:33.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_off_t.h	2017-06-29 22:45:41.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _OFF_T 
 #define _OFF_T 
+#include <sys/_types.h> /* __darwin_off_t */
 typedef __darwin_off_t		off_t;
 #endif  /* _OFF_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_pid_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_pid_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_pid_t.h	2017-06-14 00:04:33.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_pid_t.h	2017-06-29 22:45:41.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _PID_T 
 #define _PID_T 
+#include <sys/_types.h> /* __darwin_pid_t */
 typedef __darwin_pid_t        pid_t; 
 #endif  /* _PID_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ptrdiff_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ptrdiff_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ptrdiff_t.h	2017-06-14 00:04:33.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ptrdiff_t.h	2017-06-29 22:45:41.000000000 -0400
@@ -28,5 +28,6 @@
 
 #ifndef _PTRDIFF_T
 #define _PTRDIFF_T
+#include <machine/types.h> /* __darwin_ptrdiff_t */
 typedef __darwin_ptrdiff_t ptrdiff_t;
 #endif /* _PTRDIFF_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rsize_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rsize_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rsize_t.h	2017-06-14 00:04:33.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rsize_t.h	2017-06-29 22:45:42.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _RSIZE_T
 #define _RSIZE_T
+#include <machine/types.h> /* __darwin_size_t */
 typedef __darwin_size_t        rsize_t;
 #endif  /* _RSIZE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rune_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rune_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rune_t.h	2017-06-14 00:04:33.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_rune_t.h	2017-06-29 22:45:42.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _RUNE_T 
 #define _RUNE_T 
+#include <machine/_types.h> /* __darwin_rune_t */
 typedef __darwin_rune_t rune_t; 
 #endif /* _RUNE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sa_family_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sa_family_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sa_family_t.h	2017-06-14 00:04:33.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sa_family_t.h	2017-06-29 22:45:42.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _SA_FAMILY_T 
 #define _SA_FAMILY_T 
+#include <machine/types.h> /* __uint8_t */
 typedef __uint8_t		sa_family_t;
 #endif  /* _SA_FAMILY_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigaltstack.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigaltstack.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigaltstack.h	2017-06-14 00:04:33.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigaltstack.h	2017-06-29 22:45:42.000000000 -0400
@@ -28,11 +28,17 @@
 
 /* Structure used in sigaltstack call. */
 #ifndef _STRUCT_SIGALTSTACK
+
+#include <sys/cdefs.h> /* __DARWIN_UNIX03 */
+
 #if __DARWIN_UNIX03
 #define _STRUCT_SIGALTSTACK	struct __darwin_sigaltstack
 #else /* !__DARWIN_UNIX03 */
 #define _STRUCT_SIGALTSTACK	struct sigaltstack
 #endif /* __DARWIN_UNIX03 */
+
+#include <machine/types.h> /* __darwin_size_t */
+
 _STRUCT_SIGALTSTACK
 {
 	void            *ss_sp;	        /* signal stack base */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigset_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigset_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigset_t.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_sigset_t.h	2017-06-29 22:45:42.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _SIGSET_T 
 #define _SIGSET_T 
+#include <sys/_types.h> /* __darwin_sigset_t */
 typedef __darwin_sigset_t		sigset_t;
 #endif  /* _SIGSET_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_size_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_size_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_size_t.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_size_t.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _SIZE_T 
 #define _SIZE_T 
+#include <machine/_types.h> /* __darwin_size_t */
 typedef __darwin_size_t        size_t; 
 #endif  /* _SIZE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_socklen_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_socklen_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_socklen_t.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_socklen_t.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,6 +27,7 @@
  */
 #ifndef _SOCKLEN_T
 #define _SOCKLEN_T
+#include <machine/types.h> /* __darwin_socklen_t */
 typedef	__darwin_socklen_t	socklen_t;
 #endif
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ssize_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ssize_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ssize_t.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ssize_t.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _SSIZE_T 
 #define _SSIZE_T 
+#include <machine/types.h> /* __darwin_ssize_t */
 typedef __darwin_ssize_t        ssize_t; 
 #endif  /* _SSIZE_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_suseconds_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_suseconds_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_suseconds_t.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_suseconds_t.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _SUSECONDS_T 
 #define _SUSECONDS_T 
+#include <sys/_types.h> /* __darwin_suseconds_t */
 typedef __darwin_suseconds_t	suseconds_t;
 #endif  /* _SUSECONDS_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_time_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_time_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_time_t.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_time_t.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _TIME_T 
 #define _TIME_T 
+#include <machine/types.h> /* __darwin_time_t */
 typedef __darwin_time_t		time_t; 
 #endif  /* _TIME_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timespec.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timespec.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timespec.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timespec.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,6 +27,9 @@
  */
 #ifndef _STRUCT_TIMESPEC
 #define _STRUCT_TIMESPEC	struct timespec
+
+#include <machine/types.h> /* __darwin_time_t */
+
 _STRUCT_TIMESPEC
 {
 	__darwin_time_t	tv_sec;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,6 +27,10 @@
  */
 #ifndef _STRUCT_TIMEVAL
 #define _STRUCT_TIMEVAL		struct timeval
+
+#include <machine/types.h> /* __darwin_time_t */
+#include <sys/_types.h> /* __darwin_suseconds_t */
+
 _STRUCT_TIMEVAL
 {
 	__darwin_time_t	        tv_sec;	        /* seconds */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval32.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval32.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval32.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval32.h	2017-06-29 22:45:43.000000000 -0400
@@ -27,6 +27,9 @@
  */
 #ifndef _STRUCT_TIMEVAL32
 #define _STRUCT_TIMEVAL32	struct timeval32
+
+#include <machine/types.h> /* __int32_t */
+
 _STRUCT_TIMEVAL32
 {
 	__int32_t		tv_sec;		/* seconds */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval64.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval64.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval64.h	2017-06-14 00:04:34.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_timeval64.h	2017-06-29 22:45:44.000000000 -0400
@@ -28,6 +28,9 @@
 
 #ifndef _STRUCT_TIMEVAL64
 #define _STRUCT_TIMEVAL64
+
+#include <machine/types.h> /* __int64_t */
+
 struct timeval64
 {
 	__int64_t		tv_sec;		/* seconds */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_char.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_char.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_char.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_char.h	2017-06-29 22:45:45.000000000 -0400
@@ -0,0 +1,31 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ * 
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ * 
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ * 
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ * 
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+#ifndef _U_CHAR
+#define _U_CHAR
+typedef	unsigned char 	u_char;
+#endif /* _U_CHAR */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_int.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_int.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_int.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_int.h	2017-06-29 22:45:45.000000000 -0400
@@ -0,0 +1,31 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ * 
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ * 
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ * 
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ * 
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+#ifndef _U_INT
+#define _U_INT
+typedef	unsigned int 	u_int;
+#endif /* _U_INT */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_short.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_short.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_short.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_u_short.h	2017-06-29 22:45:45.000000000 -0400
@@ -0,0 +1,31 @@
+/*
+ * Copyright (c) 2017 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ * 
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ * 
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ * 
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ * 
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+#ifndef _U_SHORT
+#define _U_SHORT
+typedef	unsigned short 	u_short;
+#endif /* _U_SHORT */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext.h	2017-06-14 00:04:35.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext.h	2017-06-29 22:45:44.000000000 -0400
@@ -26,11 +26,19 @@
  * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
  */
 #ifndef _STRUCT_UCONTEXT
+
+#include <sys/cdefs.h> /* __DARWIN_UNIX03 */
+
 #if __DARWIN_UNIX03
 #define _STRUCT_UCONTEXT	struct __darwin_ucontext
 #else /* !__DARWIN_UNIX03 */
 #define _STRUCT_UCONTEXT	struct ucontext
 #endif /* __DARWIN_UNIX03 */
+
+#include <machine/types.h> /* __darwin_size_t */
+#include <machine/_mcontext.h> /* _STRUCT_MCONTEXT */
+#include <sys/_types.h> /* __darwin_sigset_t */
+
 _STRUCT_UCONTEXT
 {
 	int                     uc_onstack;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext64.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext64.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext64.h	2017-06-14 00:04:35.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_ucontext64.h	2017-06-29 22:45:44.000000000 -0400
@@ -26,11 +26,19 @@
  * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
  */
 #ifndef _STRUCT_UCONTEXT64
+
+#include <sys/cdefs.h> /* __DARWIN_UNIX03 */
+
 #if __DARWIN_UNIX03
 #define _STRUCT_UCONTEXT64	struct __darwin_ucontext64
 #else /* !__DARWIN_UNIX03 */
 #define _STRUCT_UCONTEXT64	struct ucontext64
 #endif /* __DARWIN_UNIX03 */
+
+#include <machine/types.h> /* __darwin_size_t */
+#include <machine/_mcontext.h> /* _STRUCT_MCONTEXT */
+#include <sys/_types.h> /* __darwin_sigset_t */
+
 _STRUCT_UCONTEXT64
 {
 	int                     uc_onstack;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uid_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uid_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uid_t.h	2017-06-14 00:04:35.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uid_t.h	2017-06-29 22:45:45.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _UID_T 
 #define _UID_T 
+#include <sys/_types.h> /* __darwin_uid_t */
 typedef __darwin_uid_t        uid_t; 
 #endif  /* _UID_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_useconds_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_useconds_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_useconds_t.h	2017-06-14 00:04:35.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_useconds_t.h	2017-06-29 22:45:45.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _USECONDS_T
 #define _USECONDS_T
+#include <sys/_types.h> /* __darwin_useconds_t */
 typedef __darwin_useconds_t	useconds_t;
 #endif /* _USECONDS_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uuid_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uuid_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uuid_t.h	2017-06-14 00:04:35.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_uuid_t.h	2017-06-29 22:45:45.000000000 -0400
@@ -27,5 +27,6 @@
  */
 #ifndef _UUID_T
 #define _UUID_T
+#include <sys/_types.h> /* __darwin_uuid_t */
 typedef __darwin_uuid_t	uuid_t;
 #endif /* _UUID_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_va_list.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_va_list.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_va_list.h	2017-06-14 00:04:36.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_va_list.h	2017-06-29 22:45:46.000000000 -0400
@@ -28,5 +28,6 @@
 
 #ifndef _VA_LIST_T
 #define _VA_LIST_T
+#include <machine/types.h> /* __darwin_va_list */
 typedef __darwin_va_list va_list;
 #endif /* _VA_LIST_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_wint_t.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_wint_t.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_wint_t.h	2017-06-14 00:04:36.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_wint_t.h	2017-06-29 22:45:46.000000000 -0400
@@ -28,5 +28,6 @@
 
 #ifndef _WINT_T
 #define _WINT_T
+#include <machine/_types.h> /* __darwin_wint_t */
 typedef __darwin_wint_t wint_t;
 #endif /* _WINT_T */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h	2017-06-14 00:05:07.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/imgact.h	2017-06-29 22:46:17.000000000 -0400
@@ -137,5 +137,6 @@
 #define	IMGPF_ALLOW_DATA_EXEC	0x00000040	/* forcibly disallow data execution */
 #define	IMGPF_VFORK_EXEC	0x00000080	/* vfork followed by exec */
 #define	IMGPF_EXEC		0x00000100	/* exec */
+#define	IMGPF_HIGH_BITS_ASLR	0x00000200	/* randomize high bits of ASLR slide */
 
 #endif	/* !_SYS_IMGACT */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kauth.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kauth.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kauth.h	2017-06-14 00:05:07.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kauth.h	2017-06-29 22:46:17.000000000 -0400
@@ -138,6 +138,8 @@
 #define	KAUTH_SET_CACHE_SIZES		(1<<4)
 #define	KAUTH_CLEAR_CACHES		(1<<5)
 
+#define	IDENTITYSVC_ENTITLEMENT		"com.apple.private.identitysvc"
+
 
 /*
  * Credentials.
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-06-14 00:05:07.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-06-29 22:46:17.000000000 -0400
@@ -206,7 +206,7 @@
 #define MACH_STACK_DEPTH        0xa	/* stack depth at switch */
 #define MACH_MOVED              0xb	/* did not use original scheduling decision */
 #define MACH_PSET_LOAD_AVERAGE  0xc
-/* unused                       0xd	*/
+#define MACH_AMP_DEBUG          0xd
 #define MACH_FAILSAFE           0xe	/* tripped fixed-pri/RT failsafe */
 #define MACH_BLOCK              0xf	/* thread block */
 #define MACH_WAIT		0x10	/* thread wait assertion */
@@ -241,6 +241,8 @@
 #define MACH_SCHED_QUANTUM_EXPIRED 0x2f /* thread quantum expired */
 #define MACH_EXEC_PROMOTE          0x30 /* Thread promoted by exec boost */
 #define MACH_EXEC_DEMOTE           0x31 /* Thread demoted from exec boost */
+#define MACH_AMP_SIGNAL_SPILL      0x32 /* AMP spill signal sent to cpuid */
+#define MACH_AMP_STEAL             0x33 /* AMP thread stolen or spilled */
 
 /* Variants for MACH_MULTIQ_DEQUEUE */
 #define MACH_MULTIQ_BOUND     1
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-06-14 00:05:12.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-06-29 22:46:24.000000000 -0400
@@ -267,6 +267,7 @@
         {0x1400028, "MACH_STACK_DEPTH"},
         {0x140002c, "MACH_MOVED"},
         {0x1400030, "MACH_PSET_LOAD_AVERAGE"},
+        {0x1400034, "MACH_AMP_DEBUG"},
         {0x1400038, "MACH_FAILSAFE"},
         {0x140003c, "MACH_BLOCK"},
         {0x1400040, "MACH_WAIT"},
@@ -300,6 +301,8 @@
         {0x14000bc, "MACH_SCHED_QUANTUM_EXPIRED"},
         {0x14000c0, "MACH_EXEC_PROMOTE"},
         {0x14000c4, "MACH_EXEC_DEMOTE"},
+        {0x14000c8, "MACH_AMP_SIGNAL_SPILL"},
+        {0x14000cc, "MACH_AMP_STEAL"},
         {0x1500000, "MACH_MSGID_INVALID"},
         {0x1600000, "MTX_SLEEP"},
         {0x1600004, "MTX_SLEEP_DEADLINE"},
@@ -2113,6 +2116,10 @@
         {0x25010038, "PERF_THD_Disp_Data_32"},
         {0x2501003c, "PERF_THD_Sched_Data1_32"},
         {0x25010040, "PERF_THD_Sched_Data2_32"},
+        {0x25010044, "PERF_THD_Inscyc_Data"},
+        {0x25010048, "PERF_THD_Inscyc_Data_32"},
+        {0x2501004c, "PERF_THD_Sched_Data_2"},
+        {0x25010050, "PERF_THD_Sched_Data2_32_2"},
         {0x25020000, "PERF_STK_KSample"},
         {0x25020004, "PERF_STK_USched"},
         {0x25020008, "PERF_STK_USample"},
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kern_control.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kern_control.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kern_control.h	2017-06-14 00:05:07.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kern_control.h	2017-06-29 22:46:17.000000000 -0400
@@ -36,6 +36,9 @@
 
 
 #include <sys/appleapiopts.h>
+#include <sys/_types/_u_char.h>
+#include <sys/_types/_u_int16_t.h>
+#include <sys/_types/_u_int32_t.h>
 
 /*
  * Define Controller event subclass, and associated events.
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mbuf.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mbuf.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mbuf.h	2017-06-14 00:05:08.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mbuf.h	2017-06-29 22:46:18.000000000 -0400
@@ -81,6 +81,9 @@
 
 #include <sys/cdefs.h>
 #include <sys/appleapiopts.h>
+#include <sys/_types/_u_int32_t.h> /* u_int32_t */
+#include <sys/_types/_u_int64_t.h> /* u_int64_t */
+#include <sys/_types/_u_short.h> /* u_short */
 
 
 /* mbuf types */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/netport.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/netport.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/netport.h	2017-06-14 00:05:08.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/netport.h	2017-06-29 22:46:18.000000000 -0400
@@ -32,6 +32,8 @@
 #ifndef	_SYS_NETPORT_H_
 #define _SYS_NETPORT_H_
 
+#include <_types/_uint32_t.h> /* uint32_t */
+
 typedef uint32_t	netaddr_t;
 
 /*
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sem.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sem.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sem.h	2017-06-14 00:05:08.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sem.h	2017-06-29 22:46:19.000000000 -0400
@@ -40,6 +40,7 @@
 
 #include <sys/cdefs.h>
 #include <sys/_types.h>
+#include <machine/types.h> /* __int32_t */
 
 /*
  * [XSI]	All of the symbols from <sys/ipc.h> SHALL be defined
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/socketvar.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/socketvar.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/socketvar.h	2017-06-14 00:05:09.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/socketvar.h	2017-06-29 22:46:19.000000000 -0400
@@ -74,6 +74,7 @@
 
 #include <sys/appleapiopts.h>
 #include <sys/cdefs.h>
+#include <sys/types.h> /* u_quad_t */
 
 typedef	u_quad_t so_gen_t;
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-06-14 00:05:12.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-06-29 22:46:24.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4481.0.0.1.1/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4532.0.0.0.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-06-14 00:05:12.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-06-29 22:46:24.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4481.0.0.1.1/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4532.0.0.0.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/types.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/types.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/types.h	2017-06-14 00:05:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/types.h	2017-06-29 22:46:21.000000000 -0400
@@ -81,9 +81,9 @@
 #include <machine/endian.h>
 
 #if !defined(_POSIX_C_SOURCE) || defined(_DARWIN_C_SOURCE)
-typedef	unsigned char		u_char;
-typedef	unsigned short		u_short;
-typedef	unsigned int		u_int;
+#include <sys/_types/_u_char.h>
+#include <sys/_types/_u_short.h>
+#include <sys/_types/_u_int.h>
 #ifndef _U_LONG
 typedef	unsigned long		u_long;
 #define _U_LONG
@@ -96,7 +96,8 @@
 typedef	int64_t			quad_t;
 typedef	quad_t *		qaddr_t;
 
-typedef	char *			caddr_t;	/* core address */
+#include <sys/_types/_caddr_t.h>   	/* core address */
+
 typedef	int32_t			daddr_t;	/* disk address */
 
 #include <sys/_types/_dev_t.h>   		/* device number */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/unpcb.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/unpcb.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/unpcb.h	2017-06-14 00:05:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/unpcb.h	2017-06-29 22:46:22.000000000 -0400
@@ -67,6 +67,7 @@
 #include <sys/queue.h>
 #include <sys/un.h>
 #include <sys/ucred.h>
+#include <sys/socketvar.h>
 
 /*
  * Protocol control block for an active
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vm.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vm.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vm.h	2017-06-14 00:05:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vm.h	2017-06-29 22:46:22.000000000 -0400
@@ -71,6 +71,10 @@
 #include <sys/appleapiopts.h>
 #include <sys/cdefs.h>
 
+
+#include <sys/_types/_caddr_t.h> /* caddr_t */
+#include <sys/_types/_int32_t.h> /* int32_t */
+
 /* just to keep kinfo_proc happy */
 /* NOTE: Pointer fields are size variant for LP64 */
 struct vmspace {
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h	2017-06-14 00:05:11.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h	2017-06-29 22:46:22.000000000 -0400
@@ -115,7 +115,7 @@
  */
 #define VNODE_READ	0x01
 #define VNODE_WRITE	0x02
-
+#define VNODE_BLOCKMAP_NO_TRACK 0x04 // APFS Fusion: Do not track this request
 
 
 /* flags for VNOP_ALLOCATE */
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2017-06-14 00:15:13.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2017-06-29 22:57:57.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Basic Algebraic Operations for AltiVec
  
-     Version:    vecLib-619.0
+     Version:    vecLib-621.0
  
      Copyright:  Copyright (c) 1999-2017 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2017-06-14 00:15:13.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2017-06-29 22:57:57.000000000 -0400
@@ -3,7 +3,7 @@
 
     Contains:   AltiVec DSP Interfaces
 
-    Version:    vecLib-619.0
+    Version:    vecLib-621.0
 
     Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
 
@@ -244,7 +244,7 @@
     vDSP_Version0 is a major version number.
     vDSP_Version1 is a minor version number.
 */
-#define vDSP_Version0   619
+#define vDSP_Version0   621
 #define vDSP_Version1   0
 
 
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2017-06-14 00:15:13.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2017-06-29 22:57:57.000000000 -0400
@@ -1,5 +1,5 @@
 /*
-vForce.h (from vecLib-619.0)
+vForce.h (from vecLib-621.0)
 Copyright (c) 1999-2017 by Apple Inc. All rights reserved.
 
 @APPLE_LICENSE_HEADER_START@
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2017-06-14 00:15:13.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2017-06-29 22:57:57.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-619.0
+     Version:    vecLib-621.0
  
      Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2017-06-14 00:15:13.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2017-06-29 22:57:57.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-619.0
+     Version:    vecLib-621.0
  
      Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
  

```